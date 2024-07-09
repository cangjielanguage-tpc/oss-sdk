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
package services.client

from std import time.*
from std import io.*
import util.*

public class DownloadResumableClient {
    private static let LOGGER = SdkLoggerFactory.getLogger("DownloadResumableClient")
    private var obsClient = Option<ObsClient>.None

    public init(obsClient: ObsClient) {
        this.obsClient = obsClient
    }

    public func downloadFileResume(downloadFileRequest: DownloadFileRequest): DownloadFileResult {
       

        var key = downloadFileRequest.getObjectKey()

        if (downloadFileRequest.getDownloadFile().isNone()) {
            downloadFileRequest.setDownloadFile(key)
        }
        if (downloadFileRequest.isEnableCheckpoint().getOrThrow()) {
            if (downloadFileRequest.getCheckpointFile().isNone() ||
                downloadFileRequest.getCheckpointFile().getOrThrow().isEmpty()) {
                downloadFileRequest.setCheckpointFile(
                    downloadFileRequest.getDownloadFile().getOrThrow() + ".downloadFile_record")
            }
        }
        try {
            return downloadCheckPoint(downloadFileRequest)
        } catch (e: Exception) {
            throw e
        }
    }

    private func downloadCheckPoint(downloadFileRequest: DownloadFileRequest): DownloadFileResult {
        var objectMetadata: ObjectMetadata = getObjectMetadata(downloadFileRequest)

        var downloadFileResult: DownloadFileResult = DownloadFileResult()
        downloadFileResult.setObjectMetadata(objectMetadata)

        if (objectMetadata.getContentLength() == 0) {
            ServiceUtils.deleteFileIgnoreException(downloadFileRequest.getTempDownloadFile())
            ServiceUtils.deleteFileIgnoreException(downloadFileRequest.getCheckpointFile())

            var dfile: File = File(Path(downloadFileRequest.getDownloadFile().getOrThrow()), OpenOption.Create(true))
            if (dfile.info.parentDirectory.isNone()) {
                LOGGER.warn("create parent directory failed.")
            }

            return downloadFileResult
        }

        var downloadCheckPoint: DownloadCheckPoint = DownloadCheckPoint()
        if (downloadFileRequest.isEnableCheckpoint().getOrThrow()) {
            var needRecreate = false
            try {
                downloadCheckPoint.load(downloadFileRequest.getCheckpointFile().getOrThrow())
            } catch (e: Exception) {
                needRecreate = true
            }
            if (!needRecreate) {
                if (!(downloadFileRequest.getBucketName() == downloadCheckPoint.bucketName.getOrThrow() &&
                    downloadFileRequest.getObjectKey() == downloadCheckPoint.objectKey.getOrThrow() &&
                    downloadFileRequest.getDownloadFile() == downloadCheckPoint.downloadFile)) {
                    needRecreate = true
                } else if (!downloadCheckPoint.isValid(downloadFileRequest.getTempDownloadFile(), objectMetadata)) {
                    needRecreate = true
                } else if (downloadFileRequest.getVersionId().isNone()) {
                    if (downloadCheckPoint.versionId.isSome()) {
                        needRecreate = true
                    }
                } else if (downloadFileRequest.getVersionId() != downloadCheckPoint.versionId) {
                    needRecreate = true
                }
            }
            if (needRecreate) {
                if (downloadCheckPoint.tmpFileStatus.isSome()) {
                    ServiceUtils.deleteFileIgnoreException(downloadCheckPoint.tmpFileStatus.getOrThrow().tmpFilePath)
                }

                ServiceUtils.deleteFileIgnoreException(downloadFileRequest.getCheckpointFile())

                prepare(downloadFileRequest, downloadCheckPoint, objectMetadata)
            }
        } else {
            prepare(downloadFileRequest, downloadCheckPoint, objectMetadata)
        }

        // 并发下载分片
        var downloadResult: DownloadResult = download(downloadCheckPoint, downloadFileRequest)
        checkDownloadResult(downloadFileRequest, downloadCheckPoint, downloadResult)

        // 重命名临时文件
        renameTo(downloadFileRequest.getTempDownloadFile(), downloadFileRequest.getDownloadFile().getOrThrow())

        // 开启了断点下载，成功上传后删除checkpoint文件
        if (downloadFileRequest.isEnableCheckpoint().getOrThrow()) {
            ServiceUtils.deleteFileIgnoreException(downloadFileRequest.getCheckpointFile())
        }

        return downloadFileResult
    }

    private func checkDownloadResult(downloadFileRequest: DownloadFileRequest, downloadCheckPoint: DownloadCheckPoint,
        downloadResult: DownloadResult) {
        for (partResult in downloadResult.getPartResults().getOrThrow()) {
            if (partResult.getIsFailed() && partResult.getException().isSome()) {
                LOGGER.error("part is fail ")
                if (!downloadFileRequest.isEnableCheckpoint().getOrThrow()) {
                    ServiceUtils.deleteFileIgnoreException(downloadCheckPoint.tmpFileStatus.getOrThrow().tmpFilePath)
                } else if (downloadCheckPoint.isAbort) {
                    ServiceUtils.deleteFileIgnoreException(downloadCheckPoint.tmpFileStatus.getOrThrow().tmpFilePath)
                    ServiceUtils.deleteFileIgnoreException(downloadFileRequest.getCheckpointFile())
                }
                throw partResult.getException().getOrThrow()
            }
        }
    }

    private func getObjectMetadata(downloadFileRequest: DownloadFileRequest): ObjectMetadata {
        var objectMetadata = Option<ObjectMetadata>.None
        try {
            var request: GetObjectMetadataRequest = GetObjectMetadataRequest(downloadFileRequest.getBucketName(),
                downloadFileRequest.getObjectKey(), downloadFileRequest.getVersionId() ?? "")
            request.setRequesterPays(downloadFileRequest.getIsRequesterPays())
            request.setIsEncodeHeaders(downloadFileRequest.isEncodeHeaders())
            objectMetadata = this.obsClient.getOrThrow().getObjectMetadata(request)
        } catch (e: ObsException) {
            if (e.getResponseCode() >= 300 && e.getResponseCode() < 500 && e.getResponseCode() != 408) {
                ServiceUtils.deleteFileIgnoreException(downloadFileRequest.getTempDownloadFile())
                ServiceUtils.deleteFileIgnoreException(downloadFileRequest.getCheckpointFile())
            }
            throw e
        }
        return objectMetadata.getOrThrow()
    }

    private func renameTo(tempDownloadFilePath: String, downloadFilePath: String) {
        var tmpfile = File(Path(tempDownloadFilePath), OpenOption.Open(true, true))

        if (!File.exists(tmpfile.info.path)) {
            throw ObsException("tmpFile '" + tmpfile.info.path.toString() + "' does not exist")
        }
        if (File.exists(Path(downloadFilePath))) {
            try {
                File.delete(Path(downloadFilePath))
            } catch (e: Exception) {
                throw ObsException("downloadFile '" + Path(downloadFilePath).toString() + "' is exist")
            }
        }

        if (tmpfile.info.isDirectory()) {
            throw Exception("downloadPath is a directory")
        }
        try {
            //创建一个文件用来复制
            var downloadFile = File(Path(downloadFilePath), OpenOption.Create(true))
            var buffer = Array<UInt8>()
            tmpfile.copyTo(downloadFile)
        } catch (e: Exception) {
            throw Exception("renameTo  file failed")
        }

        try {
            File.delete(tmpfile.info.path)
        } catch (e: Exception) {
            LOGGER.error(
                "the tmpfile '" + tmpfile.info.path.fileName.getOrThrow() +
                "' can not delete, please delete it to ensure the download finish.")
            throw Exception(
                "the tmpfile '" + tmpfile.info.path.fileName.getOrThrow() +
                "' can not delete, please delete it to ensure the download finish.")
        }
    }

    public func download(downloadCheckPoint: DownloadCheckPoint, downloadFileRequest: DownloadFileRequest): DownloadResult {
        var taskResults: ArrayList<PartResultDown> = ArrayList<PartResultDown>()
        var downloadResult: DownloadResult = DownloadResult()
        var futures: ArrayList<Future<PartResultDown>> = ArrayList<Future<PartResultDown>>()

        var unfinishedTasks = LinkedList<Task>()
        var transferredBytes = 0
        var i = 0
        while (i < downloadCheckPoint.downloadParts.getOrThrow().size) {
            var downloadPart: DownloadPart = downloadCheckPoint.downloadParts.getOrThrow().get(i).getOrThrow()
            if (!downloadPart.isCompleted) {
                var task: Task = Task(i, "download-" + i.toString(), downloadCheckPoint, i, downloadFileRequest,
                    this.obsClient.getOrThrow())
                unfinishedTasks.append(task)
            } else {
                transferredBytes += downloadPart.end.getOrThrow() - downloadPart.offset.getOrThrow() + 1
                taskResults.append(PartResultDown(i + 1, downloadPart.offset.getOrThrow(), downloadPart.end.getOrThrow()
                ))
            }

            i++
        }
        let mtx: ReentrantMutex = ReentrantMutex()

        for (task in unfinishedTasks) {
            let fut: Future<PartResultDown> = spawn {
                =>
                var partResult = task.call(mtx)
                return partResult
            }
            futures.append(fut)
        }

        for (future in futures) {
            var tr: PartResultDown = future.get()
            taskResults.append(tr)
        }

        downloadResult.setPartResults(taskResults)

        return downloadResult
    }

    public func prepare(downloadFileRequest: DownloadFileRequest, downloadCheckPoint: DownloadCheckPoint,
        objectMetadata: ObjectMetadata) {
        downloadCheckPoint.bucketName = downloadFileRequest.getBucketName()
        downloadCheckPoint.objectKey = downloadFileRequest.getObjectKey()
        downloadCheckPoint.versionId = downloadFileRequest.getVersionId()
        downloadCheckPoint.downloadFile = downloadFileRequest.getDownloadFile()
        var objStatus: ObjectStatus = ObjectStatus()
        objStatus.size = objectMetadata.getContentLength()
        objStatus.lastModified = objectMetadata.getLastModified().getOrThrow().toUnixTimeStamp().toMilliseconds()
        objStatus.etag = objectMetadata.getEtag()
        downloadCheckPoint.objectStatus = objStatus
        downloadCheckPoint.downloadParts = splitObject(downloadCheckPoint.objectStatus.getOrThrow().size.getOrThrow(),
            downloadFileRequest.getPartSize())
        var tmpfile = Option<File>.None
        if (File.exists(downloadFileRequest.getTempDownloadFile())) {
            tmpfile = File(Path(downloadFileRequest.getTempDownloadFile()), OpenOption.Open(true, true))
        } else {
            tmpfile = File(Path(downloadFileRequest.getTempDownloadFile()), OpenOption.Create(true))
        }

        if (tmpfile.getOrThrow().info.parentDirectory.isNone()) {
            //todo  父目录不存在 ,需要创建
            LOGGER.error("The parent directory does not exist")
        }
        var randomAccessFile = Option<File>.None
        try {
            randomAccessFile = tmpfile
        //todo 设置文件长度
        } finally {
            if (randomAccessFile.isSome()) {
                try {
                    randomAccessFile.getOrThrow().close()
                } catch (e: Exception) {
                    LOGGER.warn(e, {=> "close failed."})
                }
            }
        }
        downloadCheckPoint.tmpFileStatus = TmpFileStatus(
            downloadCheckPoint.objectStatus.getOrThrow().size.getOrThrow(),
            tmpfile.getOrThrow().info.lastModificationTime.toUnixTimeStamp().toMilliseconds(),
            downloadFileRequest.getTempDownloadFile()
        )

        if (downloadFileRequest.isEnableCheckpoint().getOrThrow()) {
            try {
                downloadCheckPoint.record(downloadFileRequest.getCheckpointFile().getOrThrow())
            } catch (e: Exception) {
                ServiceUtils.deleteFileIgnoreException(tmpfile.getOrThrow().info.path.toString())
                throw e
            }
        }
    }

    public func splitObject(size: Int64, partSizeSP: Int64): ArrayList<DownloadPart> {
        var parts: ArrayList<DownloadPart> = ArrayList<DownloadPart>()
        var partSize = partSizeSP
        var piece = size / partSize
        if (piece >= 10000) {
            if (size % 10000 == 0) {
                partSize = size / 10000
            } else {
                partSize = size / 10000 + 1
            }
        }

        var offset = 0
        var i = 0
        while (offset < size) {
            var downloadPart: DownloadPart = DownloadPart()
            downloadPart.partNumber = i
            downloadPart.offset = offset
            if (offset + partSize > size) {
                downloadPart.end = size - 1
            } else {
                downloadPart.end = offset + partSize - 1
            }
            parts.append(downloadPart)
            offset += partSize
            i++
        }
        return parts
    }
}

public class Task {
    private static let LOGGER = SdkLoggerFactory.getLogger("Task")

    private var id = Option<Int64>.None
    private var name = Option<String>.None
    private var downloadCheckPoint = Option<DownloadCheckPoint>.None
    private var partIndex = Option<Int64>.None
    private var downloadFileRequest = Option<DownloadFileRequest>.None
    private var obsClient = Option<ObsClient>.None

    public init(id: Int64, name: String, downloadCheckPoint: ?DownloadCheckPoint, partIndex: Int64,
        downloadFileRequest: ?DownloadFileRequest, obsClient: ?ObsClient) {
        if (downloadCheckPoint.isNone() || downloadFileRequest.isNone() || obsClient.isNone()) {
            LOGGER.warn("some parameters is null.")
            throw Exception("some parameters is null.")
        }
        this.id = id
        this.name = name
        this.downloadCheckPoint = downloadCheckPoint
        this.partIndex = partIndex
        this.downloadFileRequest = downloadFileRequest
        this.obsClient = obsClient
    }

    public func call(mtx: ReentrantMutex): PartResultDown {
        var downloadPart: DownloadPart = downloadCheckPoint.getOrThrow().downloadParts.getOrThrow().get(
            partIndex.getOrThrow()).getOrThrow()
        var tr: PartResultDown = PartResultDown(partIndex.getOrThrow() + 1, downloadPart.offset.getOrThrow(),
            downloadPart.end.getOrThrow())

        if (downloadCheckPoint.getOrThrow().isAbort) {
            tr.setFailed(true)
            return tr
        }

        var output = Option<File>.None
        var content = Option<InputStream>.None
        var progressContent = Option<InputStream>.None

        try {
            LOGGER.debug("start task : " + downloadPart.toString())

            output = File(Path(downloadFileRequest.getOrThrow().getTempDownloadFile()), OpenOption.Open(true, true))

            output.getOrThrow().seek(SeekPosition.Begin(downloadPart.offset.getOrThrow()))

            var getObjectRequest: GetObjectRequest = createNewGetObjectRequest(downloadFileRequest.getOrThrow(),
                downloadPart)
            getObjectRequest.setIsEncodeHeaders(downloadFileRequest.getOrThrow().isEncodeHeaders())
            synchronized(mtx) {
                var object: ObsObject = obsClient.getOrThrow().getObject(getObjectRequest)

                content = object.getInputStream()
            }
            //将返回的流写到文件中
            IOUtils.copyToStream(content.getOrThrow(), output.getOrThrow())
            downloadCheckPoint.getOrThrow().update(partIndex.getOrThrow(), true,
                downloadFileRequest.getOrThrow().getTempDownloadFile())
        } catch (e: ObsException) {
            if (e.getResponseCode() >= 300 && e.getResponseCode() < 500 && e.getResponseCode() != 408) {
                downloadCheckPoint.getOrThrow().isAbort = true
            }
            signPartResultFailed(tr, e)

            LOGGER.error(
                "Task ${id}: ${name} download part  ${partIndex} failed: rangestart : ${downloadPart.offset.getOrThrow()}  === rangeEnd  ${downloadPart.end.getOrThrow()} "
            )
        } catch (e: Exception) {
            signPartResultFailed(tr, e)

            LOGGER.error(
                "Task ${id}: ${name} download part  ${partIndex} failed: rangestart : ${downloadPart.offset.getOrThrow()}  === rangeEnd  ${downloadPart.end.getOrThrow()} "
            )
        } finally {
            try {
                if (output.isSome()) {
                    output.getOrThrow().close()
                }
            } catch (e: Exception) {
                LOGGER.warn(e, {=> "output close failed."})
            }

            LOGGER.debug("end task : " + downloadPart.toString())

            if (downloadFileRequest.getOrThrow().isEnableCheckpoint().getOrThrow()) {
                synchronized(mtx) {
                    downloadCheckPoint.getOrThrow().updateTmpFile(
                        downloadFileRequest.getOrThrow().getTempDownloadFile())
                    downloadCheckPoint.getOrThrow().record(
                        downloadFileRequest.getOrThrow().getCheckpointFile().getOrThrow())
                }
            }
        }
        return tr
    }

    private func signPartResultFailed(tr: PartResultDown, e: Exception) {
        tr.setFailed(true)
        tr.setException(e)
    }

    private func createNewGetObjectRequest(
        downloadFileRequest: DownloadFileRequest,
        downloadPart: DownloadPart
    ): GetObjectRequest {
        var getObjectRequest: GetObjectRequest = GetObjectRequest(downloadFileRequest.getBucketName(),
            downloadFileRequest.getObjectKey(), downloadFileRequest.getVersionId() ?? "")

        getObjectRequest.setRequesterPays(downloadFileRequest.getIsRequesterPays())
        if (downloadFileRequest.getIfMatchTag().isSome()) {
            getObjectRequest.setIfMatchTag(downloadFileRequest.getIfMatchTag() ?? "")
        }
        if (downloadFileRequest.getIfNoneMatchTag().isSome()) {
            getObjectRequest.setIfNoneMatchTag(downloadFileRequest.getIfNoneMatchTag() ?? "")
        }
        if (downloadFileRequest.getIfModifiedSince().isSome()) {
            getObjectRequest.setIfModifiedSince(downloadFileRequest.getIfModifiedSince() ?? DateTime.now())
        }
        if (downloadFileRequest.getIfUnmodifiedSince().isSome()) {
            getObjectRequest.setIfUnmodifiedSince(downloadFileRequest.getIfUnmodifiedSince() ?? DateTime.now())
        }
        getObjectRequest.setRangeStart(downloadPart.offset.getOrThrow())
        getObjectRequest.setRangeEnd(downloadPart.end.getOrThrow())
        if (downloadFileRequest.getCacheOption().isSome()) {
            getObjectRequest.setCacheOption(downloadFileRequest.getCacheOption().getOrThrow())
        }
        if (downloadFileRequest.getTtl().isSome()) {
            getObjectRequest.setTtl(downloadFileRequest.getTtl().getOrThrow())
        }

        return getObjectRequest
    }
}

public class DownloadCheckPoint <: Serializable<DownloadCheckPoint> {
    public var md5 = Option<Int64>.None
    public var bucketName = Option<String>.None
    public var objectKey = Option<String>.None
    public var versionId = Option<String>.None
    public var downloadFile = Option<String>.None
    public var objectStatus = Option<ObjectStatus>.None
    public var tmpFileStatus = Option<TmpFileStatus>.None
    public var downloadParts = Option<ArrayList<DownloadPart>>.None
    public var isAbort = false

    public func serialize(): DataModel {
        return DataModelStruct().add(field<Int64>("md5", md5.getOrThrow())).add(
            field<String>("bucketName", bucketName.getOrThrow())).add(field<String>("objectKey", objectKey.getOrThrow())
        ).add(field<String>("versionId", versionId ?? "")).add(field<String>("downloadFile", downloadFile.getOrThrow())).
            add(field<ObjectStatus>("objectStatus", objectStatus.getOrThrow())).add(
            field<TmpFileStatus>("tmpFileStatus", tmpFileStatus.getOrThrow())).add(
            field<ArrayList<DownloadPart>>("downloadParts", downloadParts.getOrThrow())).add(
            field<Bool>("isAbort", isAbort))
    }

    public static func deserialize(dm: DataModel): DownloadCheckPoint {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = DownloadCheckPoint()
        result.md5 = Int64.deserialize(dms.get("md5"))
        result.bucketName = String.deserialize(dms.get("bucketName"))
        result.objectKey = String.deserialize(dms.get("objectKey"))
        result.versionId = String.deserialize(dms.get("versionId"))
        result.downloadFile = String.deserialize(dms.get("downloadFile"))
        result.objectStatus = ObjectStatus.deserialize(dms.get("objectStatus"))
        result.tmpFileStatus = TmpFileStatus.deserialize(dms.get("tmpFileStatus"))
        result.downloadParts = ArrayList<DownloadPart>.deserialize(dms.get("downloadParts"))
        result.isAbort = Bool.deserialize(dms.get("isAbort"))

        return result
    }

    /**
     * 从checkpoint文件中加载checkpoint数据
     *
     * @param checkPointFile
     * @throws Exception
     */
    public func load(checkPointFilePath: String) {
        var file = Option<File>.None
        try {
            //todo  将文件反序列化成对象
            var path = Path(checkPointFilePath)
            file = File(path, OpenOption.Open(true, true))
            var fileContenByte = file.getOrThrow().readToEnd().toString()
            let fileJson = JsonValue.fromStr(fileContenByte)

            var dm = DataModel.fromJson(fileJson)
            var tmp = DownloadCheckPoint.deserialize(dm)

            assign(tmp)
        } finally {
            if (file.isSome()) {
                file.getOrThrow().close()
            }
        }
    }

    private func assign(info: DownloadCheckPoint) {
        this.md5 = info.md5
        this.downloadFile = info.downloadFile
        this.bucketName = info.bucketName
        this.objectKey = info.objectKey
        this.versionId = info.versionId
        this.objectStatus = info.objectStatus
        this.tmpFileStatus = info.tmpFileStatus
        this.downloadParts = info.downloadParts
    }

    /**
     * 判断序列化文件、临时文件和实际信息是否一致
     *
     * @param tmpFilePath
     *        临时文件路径
     * @param objectMetadata
     *        对象元数据
     */
    public func isValid(tmpFilePath: String, objectMetadata: ObjectMetadata) {
        if (this.md5 != 100) {
            return false
        }
        if (objectMetadata.getContentLength() != this.objectStatus.getOrThrow().size.getOrThrow() ||
            objectMetadata.getLastModified().getOrThrow().toUnixTimeStamp().toMilliseconds() !=
            this.objectStatus.getOrThrow().lastModified.getOrThrow() || objectMetadata.getEtag() !=
            this.objectStatus.getOrThrow().etag.getOrThrow()) {
            return false
        }

        var tmpfile = File(Path(tmpFilePath), OpenOption.Create(true))
        return this.tmpFileStatus.getOrThrow().size.getOrThrow() == tmpfile.info.length
    }

    /**
     * 分片下载成功后，更新分片和临时文件信息
     *
     * @param index
     * @param completed
     * @param tmpFilePath
     * @throws IOException
     */
    public func update(index: Int64, completed: Bool, tmpFilePath: String) {
        downloadParts.getOrThrow().get(index).getOrThrow().isCompleted = completed
        var tmpfile = File(Path(tmpFilePath), OpenOption.Open(true, true))

        this.tmpFileStatus.getOrThrow().lastModified = tmpfile.info.lastModificationTime.toUnixTimeStamp().
            toMilliseconds()
    }

    /**
     * 出现网络异常时,更新临时文件的修改时间
     *
     * @param tmpFilePath
     * @throws IOException
     */
    public func updateTmpFile(tmpFilePath: String) {
        var tmpfile = File(Path(tmpFilePath), OpenOption.Open(true, true))
        this.tmpFileStatus.getOrThrow().lastModified = tmpfile.info.lastModificationTime.toUnixTimeStamp().
            toMilliseconds()
    }

    /**
     * 把DownloadCheckPoint数据写到序列化文件
     *
     * @throws IOException
     */
    public func record(checkPointFilePath: String) {

        //todo  对象序列化写进文件中
        var file = Option<File>.None
        try {
            this.md5 = 100
            var dataModel = this.serialize()
            var jsonData = dataModel.toJson()
            var jsonstr = jsonData.toJsonString()
            var path = Path(checkPointFilePath)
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
}

public class ObjectStatus <: Serializable<ObjectStatus> {
    public var size = Option<Int64>.None // 桶中对象大小
    public var lastModified = Option<Int64>.None // 对象的最后修改时间
    public var etag = Option<String>.None // 对象的Etag

    public func serialize(): DataModel {
        return DataModelStruct().add(field<Int64>("size", size.getOrThrow())).add(
            field<Int64>("lastModified", lastModified.getOrThrow())).add(field<String>("etag", etag.getOrThrow()))
    }

    public static func deserialize(dm: DataModel): ObjectStatus {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = ObjectStatus()
        result.size = Int64.deserialize(dms.get("size"))
        result.lastModified = Int64.deserialize(dms.get("lastModified"))
        result.etag = String.deserialize(dms.get("etag"))

        return result
    }
}

public class TmpFileStatus <: Serializable<TmpFileStatus> {
    public var size = Option<Int64>.None // 对象大小
    public var lastModified = Option<Int64>.None // 对象的最后修改时间
    public var tmpFilePath = Option<String>.None

    public func serialize(): DataModel {
        return DataModelStruct().add(field<Int64>("size", size.getOrThrow())).add(
            field<Int64>("lastModified", lastModified.getOrThrow())).add(
            field<String>("tmpFilePath", tmpFilePath.getOrThrow()))
    }

    public static func deserialize(dm: DataModel): TmpFileStatus {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = TmpFileStatus()
        result.size = Int64.deserialize(dms.get("size"))
        result.lastModified = Int64.deserialize(dms.get("lastModified"))
        result.tmpFilePath = String.deserialize(dms.get("tmpFilePath"))

        return result
    }

    public init() {
    }
    public init(size: Int64, lastMoidified: Int64, tmpFilePath: String) {
        this.size = size
        this.lastModified = lastMoidified
        this.tmpFilePath = tmpFilePath
    }
}

public class DownloadPart <: Serializable<DownloadPart> {
    public var partNumber = Option<Int64>.None // 分片序号，从0开始编号
    public var offset = Option<Int64>.None // 分片起始位置
    public var end = Option<Int64>.None // 分片片结束位置
    public var isCompleted = false // 该分片下载是否完成

    public func toString() {
        return "DownloadPart [partNumber=" + partNumber.getOrThrow().toString() + ", offset=" +
            offset.getOrThrow().toString() + ", end=" + end.getOrThrow().toString() + ", isCompleted=" +
            isCompleted.toString() + "]";
    }

    public func serialize(): DataModel {
        return DataModelStruct().add(field<Int64>("partNumber", partNumber.getOrThrow())).add(
            field<Int64>("offset", offset.getOrThrow())).add(field<Int64>("end", end.getOrThrow())).add(
            field<Bool>("isCompleted", isCompleted))
    }

    public static func deserialize(dm: DataModel): DownloadPart {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = DownloadPart()
        result.partNumber = Int64.deserialize(dms.get("partNumber"))
        result.offset = Int64.deserialize(dms.get("offset"))
        result.end = Int64.deserialize(dms.get("end"))
        result.isCompleted = Bool.deserialize(dms.get("isCompleted"))

        return result
    }
}

public class PartResultDown {
    private var partNumber = Option<Int64>.None // 分片序号，从1开始编号
    private var start = Option<Int64>.None // 分片开始位置
    private var end = Option<Int64>.None // 分片结束位置
    private var isFailed = false // 分片上传是否失败
    private var exception = Option<Exception>.None // 分片上传异常

    public init(partNumber: Int64, start: Int64, end: Int64) {
        this.partNumber = partNumber
        this.start = start
        this.end = end
    }

    /**
     * 获取分片的起始位置
     *
     * @return 分片的起始位置
     */
    public func getStart() {
        return start
    }

    /**
     * 设置分片的起始位置
     *
     * @param start
     *            分片起始位置
     */
    public func setStart(start: Int64) {
        this.start = start
    }

    /**
     * 获取分片的结束位置
     *
     * @return 分片的结束位置
     */
    public func getEnd() {
        return end
    }

    /**
     * 设置分片的结束位置
     *
     * @param end
     *            分片结束位置
     */
    public func setEnd(end: Int64) {
        this.end = end
    }

    /**
     * 获取分片的编号
     *
     * @return 分片的编号
     */
    public func getpartNumber() {
        return partNumber
    }

    /**
     * 获取分片的下载状态
     *
     * @return 分片的下载状态
     */
    public func getIsFailed() {
        return isFailed
    }

    /**
     * 设置分片的下载状态
     *
     * @param failed
     *            分片的下载状态
     */
    public func setFailed(failed: Bool) {
        this.isFailed = failed
    }

    /**
     * 获取分片的下载异常
     *
     * @return 分片的下载异常
     */
    public func getException() {
        return exception
    }

    /**
     * 设置分片的下载异常
     *
     * @param exception
     *            分片的下载异常
     */
    public func setException(exception: Exception) {
        this.exception = exception
    }
}

public class DownloadResult {
    private var partResults = Option<ArrayList<PartResultDown>>.None

    /**
     * 获取分片的上传最终结果
     *
     * @return 分片的上传汇总结果
     */
    public func getPartResults() {
        return partResults
    }

    /**
     * 设置分片的上传最终结果
     *
     * @param partResults
     *            分片的上传汇总结果
     */
    public func setPartResults(partResults: ArrayList<PartResultDown>) {
        this.partResults = partResults
    }
}
