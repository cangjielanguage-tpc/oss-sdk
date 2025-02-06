/**
 * Copyright 2024 Primeton Information Technologies, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
package obs4cj. services.client

  internal import serialization.serialization.*
internal import std. math.*
internal import std. core.*
internal import std. collection.*
internal import std. convert.*
  internal import encoding.json.*
  internal import encoding.base64.*
internal import std. fs.*
internal import std. io.SeekPosition
internal import obs4cj. services.exception.*
internal import obs4cj. logger.*
internal import std. sync.*

public class UploadResumableClient {
    var LOGGER = SdkLoggerFactory.getLogger("UploadResumableClient")

    private var obsClient = Option<ObsClient>.None

    public init(obsClient: ObsClient) {
        this.obsClient = obsClient
    }

    public func uploadFileResume(uploadFileRequest: UploadFileRequest): CompleteMultipartUploadResult {
        if (uploadFileRequest.isEnableCheckpoint()) {
            if (uploadFileRequest.getCheckpointFile().isEmpty()) {
                uploadFileRequest.setCheckpointFile(uploadFileRequest.getUploadFile() + ".uploadFile_record")
            }
        }
        try {
            return uploadFileCheckPoint(uploadFileRequest)
        } catch (e: Exception) {
            throw e
        }
    }

    private func uploadFileCheckPoint(uploadFileRequest: UploadFileRequest): CompleteMultipartUploadResult {
        var uploadCheckPoint: UploadCheckPoint = UploadCheckPoint()
        if (uploadFileRequest.isEnableCheckpoint()) {
            prepareWithCheckpoint(uploadFileRequest, uploadCheckPoint)
        } else {
            prepare(uploadFileRequest, uploadCheckPoint)
        }

        // 开始上传
        var partResults: ArrayList<PartResult> = uploadfile(uploadFileRequest, uploadCheckPoint)

        // 有错误抛出异常,无异常则合并多段
        for (partResult in partResults) {
            if (partResult.getIsFailed() && partResult.getException().isSome()) {
                // 未开启，取消多段
                if (!uploadFileRequest.isEnableCheckpoint()) {
                    this.abortMultipartUploadSilent(uploadCheckPoint.uploadID.getOrThrow(), uploadFileRequest)
                } else if (uploadCheckPoint.isAbort) {
                    this.abortMultipartUploadSilent(uploadCheckPoint.uploadID.getOrThrow(), uploadFileRequest)
                    if (uploadCheckPoint.isDeleteUploadRecordFile) {
                        ServiceUtils.deleteFileIgnoreException(uploadFileRequest.getCheckpointFile())
                    }
                }
                throw partResult.getException().getOrThrow()
            }
        }
   
     



        // 合并多段
        var completeMultipartUploadRequest: CompleteMultipartUploadRequest = CompleteMultipartUploadRequest(
            uploadFileRequest.getBucketName(), uploadFileRequest.getObjectKey(), uploadCheckPoint.uploadID.getOrThrow(),
            uploadCheckPoint.partEtags.getOrThrow())
        completeMultipartUploadRequest.setRequesterPays(uploadFileRequest.getIsRequesterPays())
        completeMultipartUploadRequest.setEncodingType(uploadFileRequest.getEncodingType())
        completeMultipartUploadRequest.setIsIgnorePort(uploadFileRequest.getIsIgnorePort())
        completeMultipartUploadRequest.setUserHeaders(uploadFileRequest.getUserHeaders())

        try {
            LOGGER.info("start complete")
            var result: CompleteMultipartUploadResult = obsClient.getOrThrow().completeMultipartUploadImpl(
                completeMultipartUploadRequest)
            if (uploadFileRequest.isEnableCheckpoint()) {
                ServiceUtils.deleteFileIgnoreException(uploadFileRequest.getCheckpointFile())
            }
            LOGGER.info("end complete")
            return result
        } catch (e: ObsException) {
            LOGGER.error(e)
            if (!uploadFileRequest.isEnableCheckpoint()) {
                this.abortMultipartUploadSilent(uploadCheckPoint.uploadID.getOrThrow(), uploadFileRequest)
            } else {
                if (e.getResponseCode() >= 300 && e.getResponseCode() < 500 && e.getResponseCode() != 408) {
                    this.abortMultipartUploadSilent(uploadCheckPoint.uploadID.getOrThrow(), uploadFileRequest)
                    ServiceUtils.deleteFileIgnoreException(uploadFileRequest.getCheckpointFile())
                }
            }
            throw e
        } catch (e: Exception) {
            LOGGER.error(e)
            throw e
        }
    }

    private func prepareWithCheckpoint(uploadFileRequest: UploadFileRequest, uploadCheckPoint: UploadCheckPoint) {
        var needRecreate = false
        try {
            uploadCheckPoint.load(uploadFileRequest.getCheckpointFile())
        } catch (e: Exception) {
            needRecreate = true
        }

        if (!needRecreate) {
            if (!(uploadFileRequest.getBucketName() == uploadCheckPoint.bucketName.getOrThrow() &&
                uploadFileRequest.getObjectKey() == uploadCheckPoint.objectKey.getOrThrow() &&
                uploadFileRequest.getUploadFile() == uploadCheckPoint.uploadFile.getOrThrow())) {
                needRecreate = true
            } else if (!uploadCheckPoint.isValid(uploadFileRequest.getUploadFile())) {
                needRecreate = true
            }
        }

        if (needRecreate) {
            if (uploadCheckPoint.bucketName.isSome() && uploadCheckPoint.objectKey.isSome() &&
                uploadCheckPoint.uploadID.isSome()) {
                var request: AbortMultipartUploadRequest = AbortMultipartUploadRequest(
                    uploadFileRequest.getBucketName(), uploadFileRequest.getObjectKey(),
                    uploadCheckPoint.uploadID.getOrThrow())
                request.setRequesterPays(uploadFileRequest.getIsRequesterPays())
                request.setUserHeaders(uploadFileRequest.getUserHeaders())
                obsClient.getOrThrow().abortMultipartUploadImpl(request)
            }
            ServiceUtils.deleteFileIgnoreException(uploadFileRequest.getCheckpointFile())
            prepare(uploadFileRequest, uploadCheckPoint)
        }
    }

    protected func abortMultipartUploadSilent(uploadId: String, uploadFileRequest: UploadFileRequest) {
        var request: AbortMultipartUploadRequest = AbortMultipartUploadRequest(uploadFileRequest.getBucketName(),
            uploadFileRequest.getObjectKey(), uploadId)
        request.setRequesterPays(uploadFileRequest.getIsRequesterPays())
        request.setUserHeaders(uploadFileRequest.getUserHeaders())
        obsClient.getOrThrow().abortMultipartUploadImpl(request)
    }

    private func uploadfile(uploadFileRequest: UploadFileRequest, uploadCheckPoint: UploadCheckPoint): ArrayList<PartResult> {
        var pieceResults: ArrayList<PartResult> = ArrayList<PartResult>()
        var futures: ArrayList<Future<PartResult>> = ArrayList<Future<PartResult>>()

        var missionList: ArrayList<Mission> = ArrayList<Mission>()

   

        var i = 0
        while (i < uploadCheckPoint.uploadParts.getOrThrow().size) {
            var uploadPart: UploadPart = uploadCheckPoint.uploadParts.getOrThrow().get(i).getOrThrow()
            if (uploadPart.isCompleted.getOrThrow()) {
                var pr: PartResult = PartResult(uploadPart.partNumber.getOrThrow(), uploadPart.offset.getOrThrow(),
                    uploadPart.size.getOrThrow())
                pr.setFailed(false)
                pieceResults.append(pr)
            } else {
                //todo  启动多线程进行分段上传  先将需要进行上传的mission准备好
                var mission = Mission(i, uploadCheckPoint, i, uploadFileRequest, this.obsClient.getOrThrow())
                missionList.append(mission)
            }
            i++
        }

        let mtx: ReentrantMutex = ReentrantMutex()

        //todo  没有线程池,进行原生线程上传
        for (mission in missionList) {
            let fut: Future<PartResult> = spawn {
                =>
                var partResult = mission.call(mtx)
                return partResult
            }
            futures.append(fut)
        }
        for (future in futures) {
            try {
                var tr: PartResult = future.get()
                pieceResults.append(tr)
            } catch (e: Exception) {
                if (!uploadFileRequest.isEnableCheckpoint()) {
                    this.abortMultipartUploadSilent(uploadCheckPoint.uploadID.getOrThrow(), uploadFileRequest)
                }
                throw e
            }
        }

        return pieceResults
    }
    private func prepare(uploadFileRequest: UploadFileRequest, uploadCheckPoint: UploadCheckPoint) {
        uploadCheckPoint.uploadFile = uploadFileRequest.getUploadFile()
        uploadCheckPoint.bucketName = uploadFileRequest.getBucketName()
        uploadCheckPoint.objectKey = uploadFileRequest.getObjectKey()
        uploadCheckPoint.uploadFileStatus = FileStatus.getFileStatus(uploadCheckPoint.uploadFile.getOrThrow(),
            uploadFileRequest.isEnableCheckSum())
        uploadCheckPoint.uploadParts = splitUploadFile(uploadCheckPoint.uploadFileStatus.getOrThrow().size.getOrThrow(),
            uploadFileRequest.getPartSize())
        uploadCheckPoint.partEtags = ArrayList<PartEtag>()

        var initiateUploadRequest = InitiateMultipartUploadRequest(uploadFileRequest.getBucketName(),
            uploadFileRequest.getObjectKey())

        initiateUploadRequest.setExtensionPermissionMap(uploadFileRequest.getExtensionPermissionMap())
        if (uploadFileRequest.getAcl().isSome()) {
            initiateUploadRequest.setAcl(uploadFileRequest.getAcl().getOrThrow())
        }

        initiateUploadRequest.setSuccessRedirectLocation(uploadFileRequest.getSuccessRedirectLocation())
        if (uploadFileRequest.getSseCHeader().isSome()) {
            initiateUploadRequest.setSseCHeader(uploadFileRequest.getSseCHeader().getOrThrow())
        }

        if (uploadFileRequest.getSseKmsHeader().isSome()) {
            initiateUploadRequest.setSseKmsHeader(uploadFileRequest.getSseKmsHeader().getOrThrow())
        }

        if (uploadFileRequest.getObjectMetadata().isSome()) {
            initiateUploadRequest.setMetadata(uploadFileRequest.getObjectMetadata().getOrThrow())
        }

        initiateUploadRequest.setRequesterPays(uploadFileRequest.getIsRequesterPays())
        initiateUploadRequest.setEncodingType(uploadFileRequest.getEncodingType())
        initiateUploadRequest.setIsEncodeHeaders(uploadFileRequest.isEncodeHeaders())
        initiateUploadRequest.setUserHeaders(uploadFileRequest.getUserHeaders())

        var initiateUploadResult: InitiateMultipartUploadResult = this.obsClient.getOrThrow().
            initiateMultipartUploadImpl(initiateUploadRequest)
        uploadCheckPoint.uploadID = initiateUploadResult.getUploadId()
        if (uploadFileRequest.isEnableCheckpoint()) {
            try {
                uploadCheckPoint.record(uploadFileRequest.getCheckpointFile())
            } catch (e: Exception) {
                LOGGER.info("breakpoint reload file  error")
                var request: AbortMultipartUploadRequest = AbortMultipartUploadRequest(
                    uploadFileRequest.getBucketName(), uploadFileRequest.getObjectKey(),
                    uploadCheckPoint.uploadID.getOrThrow())
                request.setRequesterPays(uploadFileRequest.getIsRequesterPays())
                request.setUserHeaders(uploadFileRequest.getUserHeaders())
                this.obsClient.getOrThrow().abortMultipartUploadImpl(request)
                throw e
            }
        }
    }

    private func splitUploadFile(size: Int64, partSizeReq: Int64): ArrayList<UploadPart> {
        var parts: ArrayList<UploadPart> = ArrayList<UploadPart>()
        var partSize = partSizeReq
        var partNum = size / partSize
        if (partNum >= 10000) {
            if (size % 10000 == 0) {
                partSize = size / 10000
            } else {
                partSize = size / 10000 + 1
            }

            partNum = size / partSize
        }
        if (size % partSize > 0) {
            partNum++
        }
        if (partNum == 0) {
            var part: UploadPart = UploadPart()
            part.partNumber = 1
            part.offset = 0
            part.size = 0
            part.isCompleted = false
            parts.append(part)
        } else {
            var i = 0
            while (i < partNum) {
                var part = UploadPart()
                part.partNumber = (i + 1)
                part.offset = i * partSize
                part.size = partSize
                part.isCompleted = false
                parts.append(part)
                i++
            }
            if (size % partSize > 0) {
                parts.get(parts.size - 1).getOrThrow().size = size % partSize
            }
        }

        return parts
    }
}

public class Mission {
    private var id = 0

    private static let LOGGER = SdkLoggerFactory.getLogger("UploadResumableClient")

    private var uploadCheckPoint = Option<UploadCheckPoint>.None
    private var partIndex = 0
    private var uploadFileRequest = Option<UploadFileRequest>.None
    private var obsClient = Option<ObsClient>.None

    public init() {
    }

    public init(id: Int64, uploadCheckPoint: UploadCheckPoint, partIndex: Int64, uploadFileRequest: UploadFileRequest,
        obsClient: ObsClient) {
        this.id = id
        this.uploadCheckPoint = uploadCheckPoint
        this.partIndex = partIndex
        this.uploadFileRequest = uploadFileRequest
        this.obsClient = obsClient
    }

    public func call(mtx: ReentrantMutex): PartResult {
        var tr = Option<PartResult>.None
        var uploadPart: UploadPart = uploadCheckPoint.getOrThrow().uploadParts.getOrThrow().get(partIndex).getOrThrow()
        tr = PartResult(partIndex + 1, uploadPart.offset.getOrThrow(), uploadPart.size.getOrThrow())
        if (!uploadCheckPoint.getOrThrow().isAbort) {
            try {
                var uploadPartRequest: UploadPartRequest = UploadPartRequest()
                uploadPartRequest.setBucketName(uploadFileRequest.getOrThrow().getBucketName())
                uploadPartRequest.setObjectKey(uploadFileRequest.getOrThrow().getObjectKey())
                uploadPartRequest.setUploadId(uploadCheckPoint.getOrThrow().uploadID.getOrThrow())
                uploadPartRequest.setPartSize(uploadPart.size.getOrThrow())
                uploadPartRequest.setPartNumber(uploadPart.partNumber.getOrThrow())
                uploadPartRequest.setRequesterPays(uploadFileRequest.getOrThrow().getIsRequesterPays())
                uploadPartRequest.setUserHeaders(uploadFileRequest.getOrThrow().getUserHeaders())

                var filePath = uploadFileRequest.getOrThrow().getUploadFile()
                uploadPartRequest.setFile(File(Path(filePath), OpenOption.Open(true, true)))
                uploadPartRequest.setOffset(uploadPart.offset.getOrThrow())

                LOGGER.info(
                    "partnumber  :  ${uploadPart.partNumber.getOrThrow()} == partsize  :  ${uploadPart.size.getOrThrow()}"
                )
                var result: UploadPartResult = obsClient.getOrThrow().uploadPartImpl(uploadPartRequest)

                var partEtag: PartEtag = PartEtag(result.getEtag(), result.getPartNumber())

                //todo 保证partEtags线程安全

                synchronized(mtx) {
                    uploadCheckPoint.getOrThrow().update(partIndex, partEtag, true)

                    tr.getOrThrow().setFailed(false)

                    if (uploadFileRequest.getOrThrow().isEnableCheckpoint()) {
                        uploadCheckPoint.getOrThrow().record(uploadFileRequest.getOrThrow().getCheckpointFile())
                    }
                }
            } catch (e: ObsException) {
                LOGGER.error(e)
                if (e.getResponseCode() >= 300 && e.getResponseCode() < 500 && e.getResponseCode() != 408) {
                    uploadCheckPoint.getOrThrow().isAbort = true
                }
                if (e.getResponseCode() == 403) {
                    uploadCheckPoint.getOrThrow().isDeleteUploadRecordFile = false
                }
                // 有异常打印到日志文件
                tr.getOrThrow().setFailed(true)
                tr.getOrThrow().setException(e)
            } catch (e: Exception) {
                LOGGER.error(e)
                tr.getOrThrow().setFailed(true)
                tr.getOrThrow().setException(e)
            }finally{
                mtx.unlock()
            }
        } else {
            tr.getOrThrow().setFailed(true)
        }
        return tr.getOrThrow()
    }
}

public class PartResult {
    private var partNumber = 0 // 分片序号
    private var offset = 0 // 分片在文件中的偏移
    private var length = 0 // 分片长度
    private var isFailed = false // 分片上传是否失败
    private var exception = Option<Exception>.None // 分片上传异常

    public PartResult(partNumber: Int64, offset: Int64, length: Int64) {
        this.partNumber = partNumber
        this.offset = offset
        this.length = length
    }

    public func getpartNumber() {
        return partNumber
    }

    public func setpartNumber(partNumber: Int64) {
        this.partNumber = partNumber
    }

    public func getOffset() {
        return offset
    }

    public func setOffset(offset: Int64) {
        this.offset = offset
    }

    public func getLength() {
        return length
    }

    public func setLength(length: Int64) {
        this.length = length
    }

    public func getIsFailed() {
        return isFailed
    }

    public func setFailed(isFailed: Bool) {
        this.isFailed = isFailed
    }

    public func getException() {
        return exception
    }

    public func setException(exception: Exception) {
        this.exception = exception
    }
}

public class FileStatus <: Serializable<FileStatus> {
    public var size = Option<Int64>.None // 文件大小
    public var lastModified = Option<Int64>.None // 文件最后修改时间
    public var checkSum = Option<Int64>.None // 文件checkSum

    public static func getFileStatus(uploadFile: String, checkSum: Bool): FileStatus {
        var fileStatus = FileStatus()
        let filePath: Path = Path(uploadFile)
        var file: File = File(filePath, OpenOption.Open(true, true))

        fileStatus.size = file.length
        fileStatus.lastModified = file.info.lastModificationTime.toUnixTimeStamp().toMicroseconds()
        if (checkSum) {
            try {
                fileStatus.checkSum = Int64.parse(
                    toBase64String(ServiceUtils.computeMD5Hash(file.readToEnd(), file.length, 0)))
            } catch (e: Exception) {
                throw Exception("computeMD5Hash failed.")
            }
        }
        return fileStatus
    }

    public func hashCode() {
        let prime = 31
        var result = 1
        if (checkSum.isSome()) {
            result = prime * result + checkSum.hashCode()
        } else {
            result = prime * result
        }

        result = prime * result + (lastModified.getOrThrow() ^ (lastModified.getOrThrow() >> 32))
        result = prime * result + (size.getOrThrow() ^ (size.getOrThrow() >> 32))
        return result
    }

    public func serialize(): DataModel {
        return DataModelStruct().add(field<Int64>("size", size ?? 0)).add(
            field<Int64>("lastModified", lastModified ?? DateTime.now().toUnixTimeStamp().toMilliseconds())).add(
            field<Int64>("checkSum", checkSum ?? 0))
    }

    public static func deserialize(dm: DataModel): FileStatus {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = FileStatus()
        result.size = Int64.deserialize(dms.get("size"))
        result.lastModified = Int64.deserialize(dms.get("lastModified"))
        result.checkSum = Int64.deserialize(dms.get("checkSum"))

        return result
    }
}

public class UploadPart <: Serializable<UploadPart> {
    public var partNumber = Option<Int64>.None // 分片序号
    public var offset = Option<Int64>.None // 分片在文件中的偏移量
    public var size = Option<Int64>.None // 分片大小
    public var isCompleted = Option<Bool>.None // 该分片上传是否完成

    public func serialize(): DataModel {
        return DataModelStruct().add(field<Int64>("partNumber", partNumber.getOrThrow())).add(
            field<Int64>("offset", offset.getOrThrow())).add(field<Int64>("size", size.getOrThrow())).add(
            field<Bool>("isCompleted", isCompleted.getOrThrow()))
    }

    public static func deserialize(dm: DataModel): UploadPart {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = UploadPart()
        result.partNumber = Int64.deserialize(dms.get("partNumber"))
        result.offset = Int64.deserialize(dms.get("offset"))
        result.size = Int64.deserialize(dms.get("size"))
        result.isCompleted = Bool.deserialize(dms.get("isCompleted"))

        return result
    }
}

public class UploadCheckPoint <: Serializable<UploadCheckPoint> {
    public var md5 = Option<Int64>.None
    public var uploadFile = Option<String>.None
    public var uploadFileStatus = Option<FileStatus>.None
    public var bucketName = Option<String>.None
    public var objectKey = Option<String>.None
    public var uploadID = Option<String>.None
    public var uploadParts = Option<ArrayList<UploadPart>>.None
    public var partEtags = Option<ArrayList<PartEtag>>.None
    public var isAbort = false
    public var isDeleteUploadRecordFile = true

    private func assign(tmp: UploadCheckPoint) {
        this.md5 = tmp.md5
        this.bucketName = tmp.bucketName
        this.uploadFile = tmp.uploadFile
        this.uploadFileStatus = tmp.uploadFileStatus
        this.objectKey = tmp.objectKey
        this.uploadID = tmp.uploadID
        this.uploadParts = tmp.uploadParts
        this.partEtags = tmp.partEtags
    }

    public func serialize(): DataModel {
        return DataModelStruct().add(field<Int64>("md5", md5.getOrThrow())).add(
            field<String>("uploadFile", uploadFile.getOrThrow())).add(
            field<FileStatus>("uploadFileStatus", uploadFileStatus.getOrThrow())).add(
            field<String>("bucketName", bucketName.getOrThrow())).add(field<String>("objectKey", objectKey.getOrThrow())
        ).add(field<String>("uploadID", uploadID.getOrThrow())).add(
            field<ArrayList<UploadPart>>("uploadParts", uploadParts.getOrThrow())).add(
            field<ArrayList<PartEtag>>("partEtags", partEtags.getOrThrow())).add(field<Bool>("isAbort", isAbort)).add(
            field<Bool>("isDeleteUploadRecordFile", isDeleteUploadRecordFile))
    }

    public static func deserialize(dm: DataModel): UploadCheckPoint {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = UploadCheckPoint()
        result.md5 = Int64.deserialize(dms.get("md5"))
        result.uploadFile = String.deserialize(dms.get("uploadFile"))
        result.uploadFileStatus = FileStatus.deserialize(dms.get("uploadFileStatus"))
        result.bucketName = String.deserialize(dms.get("bucketName"))
        result.objectKey = String.deserialize(dms.get("objectKey"))
        result.uploadID = String.deserialize(dms.get("uploadID"))
        result.uploadParts = ArrayList<UploadPart>.deserialize(dms.get("uploadParts"))
        result.partEtags = ArrayList<PartEtag>.deserialize(dms.get("partEtags"))
        result.isAbort = Bool.deserialize(dms.get("isAbort"))
        result.isDeleteUploadRecordFile = Bool.deserialize(dms.get("isDeleteUploadRecordFile"))

        return result
    }

    public func load(checkPointFile: String) {
        var file = Option<File>.None
        try {
            //todo  将文件反序列化成对象
            var path = Path(checkPointFile)
            file = File(path, OpenOption.Open(true, true))
            var fileContenByte = file.getOrThrow().readToEnd().toString()
            let fileJson = JsonValue.fromStr(fileContenByte)
            var dm = DataModel.fromJson(fileJson)
            var tmp = UploadCheckPoint.deserialize(dm)
            assign(tmp)
        } finally {
            if (file.isSome()) {
                file.getOrThrow().close()
            }
        }
    }

    /**
     * 把checkpoint数据写到checkpoint文件
     *
     * @param checkPointFile
     * @throws IOException
     */
    public func record(checkPointFile: String) {

        //todo  对象序列化写进文件中
        var file = Option<File>.None
        try {
            // this.md5 = hashCode()
            this.md5 = 1000
            var dataModel = this.serialize()
            var jsonData = dataModel.toJson()
            var jsonstr = jsonData.toJsonString()
            var path = Path(checkPointFile)
            if (File.exists(path)) {
                file = File(path, OpenOption.Open(true, true))
            } else {
                file = File(path, OpenOption.Create(true))
            }

            file.getOrThrow().write(jsonstr.toArray())
        } finally {
            if (file.isSome()) {
                file.getOrThrow().close()
            }
        }
    }

    /**
     * 分块上传完成，更新状态
     *
     * @param partIndex
     * @param partETag
     * @param completed
     */
    public func update(partIndex: Int64, partETag: PartEtag, completed: Bool) {
        partEtags.getOrThrow().append(partETag)
        uploadParts.getOrThrow().get(partIndex).getOrThrow().isCompleted = completed
    }

    public func isValid(uploadFile: String) {
        if (this.md5 != 1000) {
            return false
        }

        var upload = File(Path(uploadFile), OpenOption.Create(false))
        if (this.uploadFile.getOrThrow() != uploadFile || this.uploadFileStatus.getOrThrow().size != upload.length ||
            this.uploadFileStatus.getOrThrow().lastModified !=
            upload.info.lastModificationTime.toUnixTimeStamp().toMilliseconds()) {
            return false
        }

        if (this.uploadFileStatus.getOrThrow().checkSum != 0) {
            try {
                return this.uploadFileStatus.getOrThrow().checkSum.getOrThrow().toString() == toBase64String(
                    ServiceUtils.computeMD5Hash(upload.readToEnd(), upload.length, 0))
            } catch (e: Exception) {
                throw ObsException("computeMD5Hash failed.")
            }
        }

        return true
    }
}
