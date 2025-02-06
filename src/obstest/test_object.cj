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

import std.unittest.testmacro.*
import std.unittest.*

@Test
public class testObject {
    @TestCase
    public func setObjectMetadataImpl() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testobjectbucket")
        obsClient.createBucket(createBucketRequest)
        //对象流上传
        var putObjectRequest = PutObjectRequest()
        var str = "hello world  hello cangjie"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        putObjectRequest.setInput(byteStream)
        putObjectRequest.setBucketName("testobjectbucket")
        putObjectRequest.setObjectKey("testcangjieObject")
        obsClient.putObject(putObjectRequest)

        //设置对象元数据
        var request = SetObjectMetadataRequest("testobjectbucket", "testcangjieObject")
        request.setExpires("Expires")
        request.addUserMetadata("property1", "property-value1")
        var userHeaders = HashMap<String, String>()
        userHeaders.put("property2", "property-value2")
        userHeaders.put("x-obs-meta-property3", "property-value3")
        request.setUserHeaders(userHeaders)
        var metadata = obsClient.setObjectMetadataImpl(request)
        var mate = metadata.getUserMetadata("property1").getOrThrow()
        println((mate as String).getOrThrow())
    }

    @TestCase
    public func getObjectMetadata() {
        //获取对象元数据
        var getetObjectMetadataRequest = GetObjectMetadataRequest()
        getetObjectMetadataRequest.setBucketName("testobjectbucket")
        getetObjectMetadataRequest.setObjectKey("testcangjieObject")
        var ret = obsClient.getObjectMetadata(getetObjectMetadataRequest)
        println(ret.getContentType())
        println(ret.getContentLength())
        println(ret.getUserMetadata("property1").getOrThrow() as String)
        var heards = ret.getOriginalHeaders().getOrThrow()
        for ((k, v) in heards) {
            println(k)
            println(v as String)
        }
    }

    @TestCase
    public func setObjectAcl() {
        //设置对象acl
        var request = SetObjectAclRequest("testobjectbucket", "testcangjieObject", AccessControlList.REST_CANNED_PRIVATE
        )
        var response = obsClient.setObjectAcl(request)
        println(response.getStatusCode())
    }

    @TestCase
    public func getObjectAcl() {
        var request = GetObjectAclRequest("testobjectbucket", "testcangjieObject")
        //获取对象acl
        var response = obsClient.getObjectAcl(request)
        println(response.getOrThrow().getOwner().getOrThrow().getId())
        println(response.getOrThrow().getOwner().getOrThrow().getDisplayName())
        var grantAndPermissions = response.getOrThrow().getGrantAndPermissions()
        for (v in grantAndPermissions) {
            var value1 = v.getGrantee().getOrThrow()
            println(value1.getIdentifier())
            var value2 = v.getPermission().getOrThrow()
            println(value2.getPermissionString())
            println(v.isDelivered())
        }
    }
    @TestCase
    public func listObjects() {
        //对象流上传
        var putObjectRequest1 = PutObjectRequest()
        var str1 = "hello world  test cangjie"
        var byteStream1 = ByteArrayStream()
        byteStream1.write(str1.toArray())
        putObjectRequest1.setInput(byteStream1)
        putObjectRequest1.setBucketName("testobjectbucket")
        putObjectRequest1.setObjectKey("testcangjieObject1")
        obsClient.putObject(putObjectRequest1)

        //对象流上传
        var putObjectRequest2 = PutObjectRequest()
        var str2 = "hello world  test cangjie  test  listObject"
        var byteStream2 = ByteArrayStream()
        byteStream2.write(str2.toArray())
        putObjectRequest2.setInput(byteStream2)
        putObjectRequest2.setBucketName("testobjectbucket")
        putObjectRequest2.setObjectKey("testcangjieObject2")
        var obsfile2 = obsClient.putObject(putObjectRequest2)
        //列举对象
        var request = ListObjectsRequest()
        request.setMaxKeys(2)
        request.setBucketName("testobjectbucket")
        var objectListing = obsClient.listObjects(request)
        var objects = objectListing.getObjects().getOrThrow()
        for (v in objects) {
            println(v.getBucketName())
            println(v.getObjectKey())
            println(v.getOwner().getOrThrow().getId())
        }

        //testcode
        objectListing.getNextMarker()
        objectListing.getCommonPrefixes()
        objectListing.getExtendCommonPrefixes()
        objectListing.getBucketName()
        objectListing.isTruncated()
        objectListing.getPrefix()
        objectListing.getMarker()
        objectListing.getMaxKeys()
        objectListing.getDelimiter()
        objectListing.getLocation()
    }

    @TestCase
    public func deleteObject() {
        //对象流上传
        var putObjectRequest = PutObjectRequest()
        var str = "hello world  test cangjie  test  deleteObject"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        putObjectRequest.setInput(byteStream)
        putObjectRequest.setBucketName("testobjectbucket")
        putObjectRequest.setObjectKey("deleteObject")
        var obsfile = obsClient.putObject(putObjectRequest)
        //单个删除对象
        var request = DeleteObjectRequest("testobjectbucket", "deleteObject")
        var response = obsClient.deleteObject(request)
        println(response.getStatusCode())
        println(response.getObjectKey())
    }

    @TestCase
    public func deleteObjects() {

        
        //批量删除
        var listVersionsRequest = ListVersionsRequest()
        listVersionsRequest.setMaxKeys(2)
        listVersionsRequest.setBucketName("testobjectbucket")
        var ret = obsClient.listVersions(listVersionsRequest)
        var deleteRequest = DeleteObjectsRequest("testobjectbucket")
        //详细模式 false   简单模式  true   返回结果的不同
        deleteRequest.setQuiet(false)
        for (v in ret.getVersions()) {
            deleteRequest.addKeyAndVersion(v.getKey(), v.getVersionId())
        }
        var response = obsClient.deleteObjects(deleteRequest)
        var deletedObjectResults = response.getDeletedObjectResults()
        if (deletedObjectResults.isSome()) {
            for (v in deletedObjectResults.getOrThrow()) {
                println(v.getObjectKey())
            }
        }


        //testcode
        DeleteObjectsRequest().setEncodingType("")
        DeleteObjectsRequest().addKeyAndVersion("")
        Expiration(DateTime.now())
        Expiration(0)
        Expiration().setDate(DateTime.now())
        GenericRequest("").getHttpMethod()
        GenericRequest("").addUserHeaders("", "")
        GetBucketFSStatusResult().getStatus()
        GetInventoryConfigurationRequest("", "").setConfigurationId("")
        GetObjectAclRequest().getVersionId()
        GetObjectAclRequest().setObjectKey("")
        GetObjectMetadataRequest().getSseCHeader()
        GetObjectMetadataRequest().setSseCHeader(SseCHeader())
        GetObjectMetadataRequest().setVersionId("")
        GetObjectMetadataRequest().getVersionId()
        InitiateMultipartUploadRequest().setExpires(0)
        InitiateMultipartUploadRequest("", "", "").setMetadata(ObjectMetadata())
        InitiateMultipartUploadResult("", "", "").getBucketName()
        InitiateMultipartUploadResult("", "", "").getObjectKey()
        KeyAndVersion("", "").KeyAndVersion("")
        KeyAndVersion("", "").setKey("")
        KeyAndVersion("", "").setVersion("")
        LifecycleConfiguration(ArrayList<Rule>()).newRule("", "", false)
    }

    @TestCase
    public func copyObject() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testcopyobjectbucket")
        obsClient.createBucket(createBucketRequest)

           //testcode
        var expiration = Expiration()
        expiration.getDate()
        expiration.getDays()
        expiration.setDays(0)

        //对象流上传
        var putObjectRequest = PutObjectRequest()
        var str = "hello world  test cangjie  test  deleteObject"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        putObjectRequest.setInput(byteStream)
        putObjectRequest.setBucketName("testobjectbucket")
        putObjectRequest.setObjectKey("copySourceObject")
        var obsfile = obsClient.putObject(putObjectRequest)
        //复制对象
        var copyObjectRequest = CopyObjectRequest("testobjectbucket", "copySourceObject", "testcopyobjectbucket",
            "copyObject")
        var copyObjectResult = obsClient.copyObject(copyObjectRequest)
        copyObjectResult.getCopySourceVersionId()
        copyObjectResult.getLastModified()
        copyObjectResult.getObjectStorageClass()
        copyObjectResult.getVersionId()
        println(copyObjectResult.getEtag())
    }

    @TestCase
    public func copypartTest() {

            //testcode
        CacheOptionEnum.getCode("cache-with-performance")
        CacheOptionEnum.getName(CacheOptionEnum.PERFORMANCE)
        var copypartTest = CopyPartRequest("", "", "", "", "", 0)
        copypartTest.setSseCHeaderSource(SseCHeader())
        copypartTest.setSseCHeaderDestination(SseCHeader())
        copypartTest.getDestinationBucketName()
        copypartTest.getDestinationObjectKey()
        copypartTest.setVersionId("")
        copypartTest.setBucketName("")
        copypartTest.setObjectKey("")
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testcopypartsourceobject")
        obsClient.createBucket(createBucketRequest)
        //创建桶
        var createBucketRequest1 = CreateBucketRequest("cn-east-3", "testcopypartdestobject")
        obsClient.createBucket(createBucketRequest1)
        //文件上传
        var path = Path("src/obstest/breakpoint.txt")
        var file = File("src/obstest/breakpoint.txt", OpenOption.Open(true, false))
        var putObjectRequest = PutObjectRequest()
        putObjectRequest.setFile(file)
        putObjectRequest.setFileName("breakpoint.txt")
        putObjectRequest.setBucketName("testcopypartsourceobject")
        putObjectRequest.setObjectKey("copypartobjectsource")
        var obsfile = obsClient.putObject(putObjectRequest)
        println(obsfile.getObjectUrl())

        // 初始化分段上传任务
        var request = InitiateMultipartUploadRequest("testcopypartdestobject", "copypartobjectdest")
        var result = obsClient.initiateMultipartUpload(request)
        var uploadId = result.getUploadId()
        println("uploadId:" + uploadId + "\n")
        // 获取大对象信息

        var metadata = obsClient.getObjectMetadata(
            GetObjectMetadataRequest("testcopypartsourceobject", "copypartobjectsource"))
        // 每段复制100MB
        var partSize = 1000 * 1024
        var objectSize = metadata.getContentLength()
        // 计算需要复制的段数
        var partCount = objectSize / partSize + 1
        if (objectSize % partSize == 0) {
            partCount = objectSize / partSize
        }

        var partEtags: ArrayList<PartEtag> = ArrayList<PartEtag>()
        // 执行并发复制段

        for (i in 0..partCount) {
            // 复制段起始位置
            var rangeStart = i * partSize
            // 复制段结束位置
            var rangeEnd = rangeStart + partSize - 1
            if (i + 1 == partCount) {
                rangeEnd = objectSize - 1
            }
            // 分段号
            var partNumber = i + 1
            var request = CopyPartRequest()
            request.setUploadId(uploadId)
            request.setSourceBucketName("testcopypartsourceobject")
            request.setSourceObjectKey("copypartobjectsource")
            request.setDestinationBucketName("testcopypartdestobject")
            request.setDestinationObjectKey("copypartobjectdest")
            request.setByteRangeStart(rangeStart)
            request.setByteRangeEnd(rangeEnd)
            request.setPartNumber(partNumber)
            var result = CopyPartResult()
            try {
                result = obsClient.copyPart(request)
                println("Part# ${partNumber} done\n")
                partEtags.append(PartEtag(result.getEtag().getOrThrow(), result.getPartNumber().getOrThrow()))
            } catch (e: Exception) {
                e.printStackTrace()
            }
        }

        // 合并段
        var completeMultipartUploadRequest = CompleteMultipartUploadRequest("testcopypartdestobject",
            "copypartobjectdest", uploadId, partEtags)
        obsClient.completeMultipartUpload(completeMultipartUploadRequest)
        println("copyObject successfully")
    }

    @TestCase
    public func doesObjectExist() {
        //判断对象是否存在
        var exists = obsClient.doesObjectExist("testobjectbucket", "copySourceObject")
        println(exists)
    }

    @TestCase
    public func getSignedUrl() {
        //临时授权
        var request = AbstractTemporarySignatureRequest()
        request.setMethod(HttpMethodEnum.GET)
        request.setExpires(1000)
        request.setBucketName("testobjectbucket")
        request.setObjectKey("testkey")
        var requestParamsMap = HashMap<String, String>()
        requestParamsMap.put("key", "testvalue")
        requestParamsMap.put("key1111", "testvalue11111")
        request.setQueryParams(requestParamsMap)
        var hearderMap = HashMap<String, String>()
        hearderMap.put("hearderKey", "hearderValue")
        hearderMap.put("hearderKey11111", "hearderValue11111")
        request.setHeaders(hearderMap)
        request.setSpecialParam(SpecialParamEnum.ACCESSLABEL)
        var response = obsClient.createTemporarySignature(request)
        println(response.getSignedUrl())

        println("hello world")
        return 0
    }
}
