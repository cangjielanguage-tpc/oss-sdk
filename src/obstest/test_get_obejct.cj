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
public class testGetObject {
    @TestCase
    public func getObject() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testgetobject")
        obsClient.createBucket(createBucketRequest)

        //流上传
        var putObjectRequest1 = PutObjectRequest()
        var str1 = "hello world  hello cangjie"
        var byteStream1 = ByteArrayStream()
        byteStream1.write(str1.toArray())
        putObjectRequest1.setInput(byteStream1)
        putObjectRequest1.setBucketName("testgetobject")
        putObjectRequest1.setObjectKey("getobjectTest")
        var obsfile1 = obsClient.putObject(putObjectRequest1)
        println(obsfile1.getObjectUrl())

        //流上传
        var putObjectRequest2 = PutObjectRequest()
        var str2 = "hello world  hello cangjie1111"
        var byteStream2 = ByteArrayStream()
        byteStream2.write(str2.toArray())
        putObjectRequest2.setInput(byteStream2)
        putObjectRequest2.setBucketName("testgetobject")
        putObjectRequest2.setObjectKey("getobjectTest1")
        var obsfile2 = obsClient.putObject(putObjectRequest2)
        println(obsfile2.getObjectUrl())

        //流上传
        var putObjectRequest3 = PutObjectRequest()
        var str3 = "hello world  hello cangjie22222"
        var byteStream3 = ByteArrayStream()
        byteStream3.write(str3.toArray())
        putObjectRequest3.setInput(byteStream3)
        putObjectRequest3.setBucketName("testgetobject")
        putObjectRequest3.setObjectKey("getobjectTest2")
        var obsfile3 = obsClient.putObject(putObjectRequest3)
        println(obsfile3.getObjectUrl())

        //流上传
        var putObjectRequest4 = PutObjectRequest()
        var str4 = "hello world  hello cangjie3333"
        var byteStream4 = ByteArrayStream()
        byteStream4.write(str4.toArray())
        putObjectRequest4.setInput(byteStream4)
        putObjectRequest4.setBucketName("testgetobject")
        putObjectRequest4.setObjectKey("getobjectTest3")
        var obsfile4 = obsClient.putObject(putObjectRequest4)
        println(obsfile4.getObjectUrl())

        //对象下载和范围下载
        var getObjectRequest = GetObjectRequest()
        getObjectRequest.rangeStart = 0
        getObjectRequest.rangeEnd = 5
        getObjectRequest.setBucketName("testgetobject")
        getObjectRequest.setObjectKey("getobjectTest")
        var obsobject = obsClient.getObject(getObjectRequest)
        var input = obsobject.getInputStream().getOrThrow()
        let output = ByteArrayStream()
        IOUtils.copyToStream(input, output)
        println(output.bytes().toString())
        println(String.fromUtf8(output.bytes()))
    }

    @TestCase
    public func getObjectSchedule() {

        //下载进度
        var getObjectRequest = GetObjectRequest()
        getObjectRequest.setProgressListener(PutProgressListener())
        getObjectRequest.setBucketName("testgetobject")
        getObjectRequest.setObjectKey("getobjectTest")
         obsClient.getObject(getObjectRequest)
    }

    @TestCase
    public func testGetObject() {
         //testcode
        var getObject = GetObjectRequest()
        getObject.getRangeEnd()
        getObject.getRangeStart()
        getObject.setIfMatchTag("")
        getObject.setProgressInterval(0)
        getObject.getProgressInterval()
        getObject.setTtl(0)
        getObject.getTtl()
        getObject.setIfModifiedSince(DateTime.now())
        getObject.setIfUnmodifiedSince(DateTime.now())
        getObject.getIfModifiedSince()
        getObject.getIfUnmodifiedSince()
        // 重写响应头
        var request = GetObjectRequest("testgetobject", "getobjectTest")
        var replaceMetadata = ObjectRepleaceMetadata()
        replaceMetadata.setContentType("image/jpeg")
        request.setReplaceMetadata(replaceMetadata)
        var obsObject = obsClient.getObject(request)
        println(obsObject.getMetadata().getOrThrow().getContentType())
        println("getObject successfully")
    }

    @TestCase
    public func testRestoreObject() {
        //创建归档存储桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testrestoreobjectbucket")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
        createBucketRequest.setStorageClass(StorageClassEnum.COLD)
        obsClient.createBucket(createBucketRequest)

        //上传对象归档
        var putObjectRequest = PutObjectRequest()
        var str = "hello world  hello cangjie"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        putObjectRequest.setInput(byteStream)
        putObjectRequest.setBucketName("testrestoreobjectbucket")
        putObjectRequest.setObjectKey("RestoreObject")
        var obsfile = obsClient.putObject(putObjectRequest)
        println(obsfile.getObjectUrl())
        //恢复归档存储
        var request: RestoreObjectRequest = RestoreObjectRequest("testrestoreobjectbucket", "RestoreObject", 1)
        request.setRestoreTier(RestoreTierEnum.EXPEDITED)
        obsClient.restoreObject(request)
        println("RestoreObject successfully")
    }

    @TestCase
    public func testGetObject1() {
        // 获取自定义元数据
        // 上传对象，设置自定义元数据
        var request = PutObjectRequest("testgetobject", "matedateTest")
        var metadata = ObjectMetadata()
        metadata.addUserMetadata("property", "property-value")
        request.setMetadata(metadata)
        obsClient.putObject(request)
        // 下载对象，获取对象自定义元数据
        var request1 = GetObjectRequest("testgetobject", "matedateTest")
        var obsObject = obsClient.getObject(request1)
        println("getObject successfully")
        // 读取对象元数据
        println(obsObject.getMetadata().getOrThrow().getContentType())
        // 获取名为property的自定义元数据
        println(obsObject.getMetadata().getOrThrow().getUserMetadata("property").getOrThrow() as String)
        // 获取所有自定义元数据
        for ((k, v) in metadata.getAllMetadata()) {
            println(k)
            println(v as String)
        }
    }

    @TestCase
    public func testDownloadFile() {
        //testcode
        var downloadFileRequestTest = DownloadFileRequest("", "")
        downloadFileRequestTest.setTaskNum(0)
        downloadFileRequestTest.getTaskNum()
        downloadFileRequestTest.setIfModifiedSince(DateTime.now())
        downloadFileRequestTest.getIfModifiedSince()
        downloadFileRequestTest.setIfUnmodifiedSince(DateTime.now())
        downloadFileRequestTest.getIfUnmodifiedSince()
        downloadFileRequestTest.setIfMatchTag("")
        downloadFileRequestTest.getIfMatchTag()
        downloadFileRequestTest.setVersionId("")
        downloadFileRequestTest.getVersionId()
        downloadFileRequestTest.setTtl(0)
        downloadFileRequestTest.getTtl()
        downloadFileRequestTest.setProgressInterval(0)
        downloadFileRequestTest.getProgressInterval()

        //文件上传
        var path = Path("src/obstest/breakpoint.txt")
        var file = File(path, OpenOption.Open(true, false))
        var putObjectRequest = PutObjectRequest()
        putObjectRequest.setFile(file)
        putObjectRequest.setFileName("breakpoint.txt")
        putObjectRequest.setBucketName("testgetobject")
        putObjectRequest.setObjectKey("breakpoint.txt")
        var obsfile = obsClient.putObject(putObjectRequest)
        println(obsfile.getObjectUrl())

        //断点下载
        var request: DownloadFileRequest = DownloadFileRequest("testgetobject", "breakpoint.txt")
        // 设置下载对象的本地文件路径
        request.setDownloadFile("./breakpoint.txt")
        request.setPartSize(10 * 4096)
        // 开启断点续传模式
        request.setEnableCheckpoint(true)
        // 进行断点续传下载
        var result: DownloadFileResult = DownloadResumableClient(obsClient).downloadFileResume(request)

        println("Etag: ${result.getObjectMetadata().getOrThrow().getEtag().getOrThrow()}")
    }

    @TestCase
    public func testGetObject2() {

        //上传图片
        var putObjectRequest = PutObjectRequest()
        var path = Path("src/obstest/testimg.jpg")
        var file = File(path, OpenOption.Open(true, false))
        putObjectRequest.setFile(file)
        putObjectRequest.setFileName("testimg.jpg")
        putObjectRequest.setBucketName("testgetobject")
        putObjectRequest.setObjectKey("testimg.jpg")
        var obsfile = obsClient.putObject(putObjectRequest)
        // 发起图片处理请求并下载
        // examplebucket为桶名，objectname.jpg为对象名 
        var request = GetObjectRequest("testgetobject", "testimg.jpg")
        // 设置图片处理参数，对图片依次进行缩放、旋转
        request.setImageProcess("image/resize,m_fixed,w_100,h_100/rotate,90")
        var obsObject = obsClient.getObject(request)
        println("getObject successfully")
    }

    @TestCase
    public func testCreateTemporarySignature() {
        var expireSeconds = 3600
        var request = TemporarySignatureRequest()
        request.setMethod(HttpMethodEnum.GET)
        request.setExpires(expireSeconds)

        request.setBucketName("testgetobject")
        request.setObjectKey("testimg.jpg")
        // 设置图片处理参数，对图片依次进行缩放、旋转
        var queryParams = HashMap<String, String>()
        queryParams.put("x-image-process", "image/resize,m_fixed,w_100,h_100/rotate,90")
        request.setQueryParams(queryParams)
        // 生成临时授权URL
        var response = obsClient.createTemporarySignature(request)
        println("getSignedUrl successfully")
        println(response.getSignedUrl())
    }
}

public class PutProgressListener <: ProgressListener {
    public override func progressChanged(status: ProgressStatus) {
        // 获取上传平均速率
        println("AverageSpeed:" + status.getAverageSpeed().toString());
        // 获取上传进度百分比
        println("TransferPercentage:" + status.getTransferPercentage().toString());
    }
}
