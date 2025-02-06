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
package obs4cj.obstest

internal import obs4cj.services.exception.*
import std.unittest.testmacro.*
import std.unittest.*

@Test
public class testPutObject {
    @TestCase
    public func putObjectByFile() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testputobject")
        obsClient.createBucket(createBucketRequest)
        //文件上传
        var path = Path("src/obstest/ObsTestFile.txt")
        var file = File(path, OpenOption.Open(true, false))
        var putObjectRequest = PutObjectRequest()
        putObjectRequest.setFile(file)
        putObjectRequest.setFileName("ObsTestFile.txt")
        putObjectRequest.setBucketName("testputobject")
        putObjectRequest.setObjectKey("filePutTest1")
        var obsfile = obsClient.putObject(putObjectRequest)
        println(obsfile.getObjectUrl())
    }

    @TestCase
    public func putObjectByInput() {
        //流上传
        var putObjectRequest = PutObjectRequest()
        var str = "hello world  hello cangjie"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        putObjectRequest.setInput(byteStream)
        putObjectRequest.setBucketName("testputobject")
        putObjectRequest.setObjectKey("PutTest2")
        var obsfile = obsClient.putObject(putObjectRequest)
        println(obsfile.getObjectUrl())
    }

    @TestCase
    public func putObjectSchedule() {

        //上传进度 todo  设置流放入请求
        var putObjectRequest = PutObjectRequest()
        putObjectRequest.setProgressListener(PutProgressListener())
        var str = "hello world"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        putObjectRequest.setInput(byteStream)
        putObjectRequest.setBucketName("testputobject")
        putObjectRequest.setObjectKey("hello1")
        obsClient.putObject(putObjectRequest)
    }

    @TestCase
    public func creatdDirectory() {
        //创建文件夹
        var keySuffixWithSlash = "parent_directory/"
        var request = PutObjectRequest()
        var str = ""
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        request.setBucketName("testputobject")
        request.setInput(byteStream)
        request.setObjectKey(keySuffixWithSlash)
        obsClient.putObject(request)
        // 在文件夹下创建对象
        var requestObject = PutObjectRequest()
        var strObject = "Hello OBS"
        var byteStreamObject = ByteArrayStream()
        byteStream.write(strObject.toArray())
        requestObject.setBucketName("testputobject")
        requestObject.setObjectKey(keySuffixWithSlash + "objectname")
        requestObject.setInput(byteStreamObject)
        obsClient.putObject(requestObject)
        println("putObject successfully")
    }

    @TestCase
    public func setMetadata() {
        // 设置对象元数据
        var metadata = ObjectMetadata()
        metadata.setContentLength(1024 * 1024) // 1MB
        var request = PutObjectRequest()
        var str = "test cangjie"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        request.setBucketName("testputobject")
        request.setInput(byteStream)
        request.setObjectKey("testkeyMeta")
        request.setMetadata(metadata)
        obsClient.putObject(request)
        println("putObject successfully")
    }

    @TestCase
    public func testMultipartUpload() {
        // 初始化分段上传任务
        var request = InitiateMultipartUploadRequest("testputobject", "multpartTest.txt")
        var result = obsClient.initiateMultipartUpload(request)
        var uploadId = result.getUploadId()

        //上传段
        var partEtags: ArrayList<PartEtag> = ArrayList<PartEtag>()
        for (i in 0..2) {
            let partNumber = Int64(i + 1)
            var uploadPartRequest = UploadPartRequest()
            uploadPartRequest.setBucketName("testputobject")
            uploadPartRequest.setObjectKey("multpartTest.txt")
            uploadPartRequest.setUploadId(uploadId)
            //内容  todo 段最小要是100kb  除了最后一段
            let data = ObsUtil.repeat(
                "testMultipartUpload/testMultipartUpload/testMultipartUpload/testMultipartUpload/testMultipartUpload",
                10100
            )
            var input = ByteArrayStream()
            input.write(data.toArray())
            uploadPartRequest.setInput(input)
            uploadPartRequest.setPartNumber(partNumber)

            var uploadPartResult = obsClient.uploadPart(uploadPartRequest)
            println("Part#" + partNumber.toString() + " done\n")
            partEtags.append(PartEtag(uploadPartResult.getEtag(), uploadPartResult.getPartNumber()))
        }

        // 合并段
        var completeMultipartUploadRequest = CompleteMultipartUploadRequest("testputobject", "multpartTest.txt",
            uploadId, partEtags)
        var result1 = obsClient.completeMultipartUpload(completeMultipartUploadRequest)
        result1.getBucketName()
        result1.getObjectKey()
        result1.getOriginalHeaders()
        result1.getRequestId()
        result1.getResponseHeaders()
        result1.getStatusCode()
        result1.getVersionId()
        println("completeMultipartUpload successfully")
    }

    @TestCase
    public func testAbortMultipartUpload() {
        //初始化分段上传任务
        var request = InitiateMultipartUploadRequest("testputobject", "AbortMultipart")
        var result = obsClient.initiateMultipartUpload(request)

        var uploadId = result.getUploadId()
        // 取消分段上传任务请求
        var request1 = AbortMultipartUploadRequest("testputobject", "AbortMultipart", uploadId)
        // 取消分段上传任务接口
        obsClient.abortMultipartUpload(request1)
        println("AbortMultipartUpload successfully")
    }

    @TestCase
    public func testListParts() {
        // 列举上传段
        var request = InitiateMultipartUploadRequest("testputobject", "testListParts.txt")
        var result = obsClient.initiateMultipartUpload(request)
        var uploadId = result.getUploadId()

        //上传段
        var partEtags: ArrayList<PartEtag> = ArrayList<PartEtag>()
        for (i in 0..2) {
            let partNumber = Int64(i + 1)
            var uploadPartRequest = UploadPartRequest()
            uploadPartRequest.setBucketName("testputobject")
            uploadPartRequest.setObjectKey("testListParts.txt")
            uploadPartRequest.setUploadId(uploadId)
            //内容  todo 段最小要是100kb  除了最后一段
            let data = ObsUtil.repeat("testListParts/testListParts/testListParts/testListParts/testListParts", 10100)
            var input = ByteArrayStream()
            input.write(data.toArray())
            uploadPartRequest.setInput(input)
            uploadPartRequest.setPartNumber(partNumber)

            var uploadPartResult = obsClient.uploadPart(uploadPartRequest)
            println("Part#" + partNumber.toString() + " done\n")
            partEtags.append(PartEtag(uploadPartResult.getEtag(), uploadPartResult.getPartNumber()))
        }

        // 列举已上传的段，其中uploadId来自于initiateMultipartUpload
        var request1 = ListPartsRequest("testputobject", "testListParts.txt")
        request1.setUploadId(uploadId)
        var result1 = obsClient.listParts(request1)
        println(result1.getInitiator().getOrThrow().getId())
        println(result1.getOwner().getOrThrow().getId())
        for (part in result1.getMultipartList().getOrThrow()) {
            // 分段号，上传时候指定
            println("PartNumber:" + part.getPartNumber().toString())
            // 段数据大小
            println("Size:" + part.getSize().toString())
            // 分段的ETag值
            println("Etag:" + part.getEtag())
            // 段的最后上传时间
            println("LastModified:" + part.getLastModified().getOrThrow().toString())
        }
        println("listParts successfully")
    }

    @TestCase
    public func testListMultipartUploads() {
         //testcode
        SpecialParamEnum.getCode("location")
        SpecialParamEnum.getCode("storageinfo")
        SpecialParamEnum.getCode("quota")
        SpecialParamEnum.getCode("acl")
        SpecialParamEnum.getCode("logging")
        SpecialParamEnum.getCode("policy")
        SpecialParamEnum.getCode("lifecycle")
        SpecialParamEnum.getCode("website")
        SpecialParamEnum.getCode("versioning")
        SpecialParamEnum.getCode("requestPayment")
        SpecialParamEnum.getCode("storagePolicy")
        SpecialParamEnum.getCode("storageClass")
        SpecialParamEnum.getCode("cors")
        SpecialParamEnum.getCode("uploads")
        SpecialParamEnum.getCode("versions")
        SpecialParamEnum.getCode("delete")
        SpecialParamEnum.getCode("restore")
        SpecialParamEnum.getCode("tagging")
        SpecialParamEnum.getCode("notification")
        SpecialParamEnum.getCode("replication")
        SpecialParamEnum.getCode("replication_progress")
        SpecialParamEnum.getCode("ruleId")
        SpecialParamEnum.getCode("append")
        SpecialParamEnum.getCode("rename")
        SpecialParamEnum.getCode("truncate")
        SpecialParamEnum.getCode("modify")
        SpecialParamEnum.getCode("fileinterface")
        SpecialParamEnum.getCode("metadata")
        SpecialParamEnum.getCode("encryption")
        SpecialParamEnum.getCode("listcontentsummary")
        SpecialParamEnum.getCode("multilistcontentsummary")
        SpecialParamEnum.getCode("getcontentsummary")
        SpecialParamEnum.getCode("accesslabel")
        SpecialParamEnum.getCode("directcoldaccess")
        SpecialParamEnum.getCode("obsbucketalias")
        SpecialParamEnum.getCode("obsalias")
        SpecialParamEnum.getCode("customdomain")
        SpecialParamEnum.getCode("inventory")
        SpecialParamEnum.getName(SpecialParamEnum.ACCESSLABEL)
        SpecialParamEnum.getName(SpecialParamEnum.ACL)
        SpecialParamEnum.getName(SpecialParamEnum.APPEND)
        SpecialParamEnum.getName(SpecialParamEnum.CORS)
        SpecialParamEnum.getName(SpecialParamEnum.CUSTOMDOMAIN)
        SpecialParamEnum.getName(SpecialParamEnum.DELETE)
        SpecialParamEnum.getName(SpecialParamEnum.DIRECTCOLDACCESS)
        SpecialParamEnum.getName(SpecialParamEnum.ENCRYPTION)
        SpecialParamEnum.getName(SpecialParamEnum.FILEINTERFACE)
        SpecialParamEnum.getName(SpecialParamEnum.GETCONTENTSUMMARY)
        SpecialParamEnum.getName(SpecialParamEnum.ID)
        SpecialParamEnum.getName(SpecialParamEnum.INVENTORY)
        SpecialParamEnum.getName(SpecialParamEnum.LIFECYCLE)
        SpecialParamEnum.getName(SpecialParamEnum.LISTCONTENTSUMMARY)
        SpecialParamEnum.getName(SpecialParamEnum.LISTCONTENTSUMMARYFS)
        SpecialParamEnum.getName(SpecialParamEnum.LOCATION)
        SpecialParamEnum.getName(SpecialParamEnum.LOGGING)
        SpecialParamEnum.getName(SpecialParamEnum.METADATA)
        SpecialParamEnum.getName(SpecialParamEnum.MODIFY)
        SpecialParamEnum.getName(SpecialParamEnum.NOTIFICATION)
        SpecialParamEnum.getName(SpecialParamEnum.OBSALIAS)
        SpecialParamEnum.getName(SpecialParamEnum.OBSBUCKETALIAS)
        SpecialParamEnum.getName(SpecialParamEnum.POLICY)
        SpecialParamEnum.getName(SpecialParamEnum.QUOTA)
        SpecialParamEnum.getName(SpecialParamEnum.RENAME)
        SpecialParamEnum.getName(SpecialParamEnum.REPLICATION)
        SpecialParamEnum.getName(SpecialParamEnum.STORAGEINFO)
        SpecialParamEnum.getName(SpecialParamEnum.WEBSITE)
        SpecialParamEnum.getName(SpecialParamEnum.VERSIONS)
        SpecialParamEnum.getName(SpecialParamEnum.RESTORE)
        SpecialParamEnum.getName(SpecialParamEnum.TAGGING)
        SpecialParamEnum.getName(SpecialParamEnum.REPLICATION_PROGRESS)
        SpecialParamEnum.getName(SpecialParamEnum.RULE_ID)
        SpecialParamEnum.getName(SpecialParamEnum.TRUNCATE)

        var request1 = InitiateMultipartUploadRequest("testputobject", "testListMultipartUploads")
        obsClient.initiateMultipartUpload(request1)
        //列举分段上传任务
        var request = ListMultipartUploadsRequest("testputobject")
        var result = obsClient.listMultipartUploads(request)
        for (upload in result.getMultipartTaskList().getOrThrow()) {
            println("UploadId:" + upload.getUploadId())
            println("ObjectKey:" + upload.getObjectKey())
            println("InitiatedDate:" + upload.getInitiatedDate().getOrThrow().toString())
        }
        println("ListMultipartUploads successfully")

        //testcode
        result.getIsTruncated()
        result.getCommonPrefixes()
        result.getUploadIdMarker()
        result.getNextKeyMarker()
        result.getNextUploadIdMarker()
        result.getBucketName()
        result.getKeyMarker()
        result.getMaxUploads()
        result.getPrefix()

    }

    @TestCase
    public func setObjectExpires() {
        //设置对象生命周期
        var request = PutObjectRequest()
        var str = "test cangjie"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        request.setBucketName("testputobject")
        request.setInput(byteStream)
        request.setObjectKey("testkeyexpires")
        // 上传对象时，设置对象30天后过期
        request.setExpires(30)
        obsClient.putObject(request)
        println("putObject successfully")
    }

    @TestCase
    public func testAppendObject() {
              //testcode
        var mu = MultipartUpload()
        mu.getBucketName()
        mu.getInitiator()
        mu.getOwner()
        mu.getObjectStorageClass()
        var putobject = PutObjectResult("", "", "", "", "", HashMap<String, Any>(), 0)
        putobject.getEtag()
        putobject.getBucketName()
        putobject.getCallbackResponseBody()
        putobject.getObjectKey()
        putobject.getObjectStorageClass()
        putobject.getVersionId()
        var bucketme = BucketMetadataInfoResult()
        bucketme.getStorageClass()
        bucketme.getLocation()
        bucketme.getObsVersion()
        bucketme.getAvailableZoneEnum()
        // 第一次追加上传
        var request = AppendObjectRequest()
        request.setBucketName("testputobject")
        request.setObjectKey("appendTest")
        //追加的位置,对象首次上传必须是0
        request.setPosition(0)
        var input1 = ByteArrayStream()
        input1.write("Hello OBS".toArray())
        request.setInput(input1)
        var result = obsClient.appendObject(request)
        // 第二次追加上传
        request.setPosition(result.getNextPosition())
        var input2 = ByteArrayStream()
        input2.write("Hello OBS Again".toArray())
        request.setInput(input2)
        result = obsClient.appendObject(request)
        result.getBucketName()
        result.getObjectKey()
        result.getObjectStorageClass()
        result.getObjectUrl()
        println("appendObject successfully")
        println("NextPosition:" + result.getNextPosition().toString())
        println("Etag:" + result.getEtag())
        // 通过获取对象属性接口获取下次追加上传的位置

        var metadata = obsClient.getObjectMetadata(GetObjectMetadataRequest("testputobject", "appendTest"))
        println("NextPosition from metadata:" + metadata.getNextPosition().toString())
    }

    @TestCase
    public func testUploadFileResume() {
        //testcode
        var completeMultipartUploadTest = CompleteMultipartUploadRequest("")
        var completeMultipartUploadTest1 = CompleteMultipartUploadRequest("", "", "", ArrayList<PartEtag>(), "")
        completeMultipartUploadTest.setPartEtag(ArrayList<PartEtag>())
        var completeMultipartUploadResultTest = CompleteMultipartUploadResult()
        completeMultipartUploadResultTest.getEtag()
        completeMultipartUploadResultTest.getLocation()
        completeMultipartUploadResultTest.getObjectUrl()
        completeMultipartUploadResultTest.setObjectKey("")
        completeMultipartUploadResultTest.setEncodingType("")
        completeMultipartUploadResultTest.getEncodingType()
        completeMultipartUploadResultTest.getCallbackResponseBody()
        AbortMultipartUploadRequest()
        var bu = BucketStoragePolicyConfiguration()
        bu.setBucketStorageClass(StorageClassEnum.COLD)
        var buv = BucketVersioningConfiguration()
        buv.getVersioningStatus()
        buv.setVersioningStatus(VersioningStatusEnum.ENABLED)
        DeleteInventoryConfigurationRequest("", "").setConfigurationId("")
        DeleteObjectRequest()
        DeleteObjectRequest("").setVersionId("")

        //testcode
        var opload = UploadFileRequest("", "")
        opload.getTaskNum()
        opload.setObjectMetadata(ObjectMetadata())
        opload.setEnableCheckSum(false)
        opload.getProgressInterval()
        opload.setProgressInterval(0)
        opload.setEncodingType("")
        var uploadpart = UploadPartRequest("", "")
        uploadpart.setSseCHeader(SseCHeader())
        uploadpart.setAttachMd5(false)
        uploadpart.setContentMd5("")
        uploadpart.isAutoClose()
        uploadpart.setAutoClose(false)
        uploadpart.setProgressInterval(0)
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testgetbucketstorage1")
        createBucketRequest.setEpid("")
        createBucketRequest.setBucketStorageClass(StorageClassEnum.COLD)
        createBucketRequest.setAvailableZone(AvailableZoneEnum.MULTI_AZ)
        createBucketRequest.setFusionAllowAlternative(ActionEnum.DEFAULT)
        createBucketRequest.setFusionAllowAlternative(ActionEnum.FALSE)

        var obsex = ObsException("")
        obsex.getClassName()

        //断点上传
        var request: UploadFileRequest = UploadFileRequest("testputobject", "breakpoint.txt")
        // 设置待上传的本地文件，localfile为待上传的本地文件路径，需要指定到具体带文件后缀的文件名
        request.setUploadFile("src/obstest/breakpoint.txt")
        // 设置分段上传时的最大并发数
        request.setTaskNum(5)
        // 设置分段大小为100kb
        request.setPartSize(10 * 1024)
        // 开启断点续传模式
        request.setEnableCheckpoint(true)
        // 进行断点续传上传
        var result: CompleteMultipartUploadResult = UploadResumableClient(obsClient).uploadFileResume(request)
    }

    @TestCase
    public func testCreatePostSignatureResponse() {
        // 生成基于表单上传的请求
        var request = PostSignatureRequest()
        // 设置表单参数
        var formParams = HashMap<String, Any>()
        // 设置对象访问权限为公共读
        formParams.put("x-obs-acl", "public-read")
        // 设置对象MIME类型
        formParams.put("content-type", "text/plain")
        request.setFormParams(formParams)
        // 设置表单上传请求有效期，单位：秒
        request.setExpires(3600)
        var response = obsClient.createPostSignatureResponse(request)
        println("createPostSignature successfully")
        // 获取表单上传请求参数
        println("Policy:" + response.getPolicy())
        println("Signature:" + response.getSignature())
    }
}
