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
public class testBUcketVersion {
    @TestCase
    public func testSetBucketVersioning(): Unit {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testsetbucketversioning")
        obsClient.createBucket(createBucketRequest)

        //设置桶多版本状态
        var request = SetBucketVersioningRequest("testsetbucketversioning", VersioningStatusEnum.ENABLED)
        var ret = obsClient.setBucketVersioning(request)
        println(ret.getStatusCode())

        //上传多版本对象
        var putObjectRequest1 = PutObjectRequest()
        var str1 = "hello world  hello cangjie"
        var byteStream1 = ByteArrayStream()
        byteStream1.write(str1.toArray())
        putObjectRequest1.setInput(byteStream1)
        putObjectRequest1.setBucketName("testsetbucketversioning")
        putObjectRequest1.setObjectKey("versionObject")
        var obsfile1 = obsClient.putObject(putObjectRequest1)
        println(obsfile1.getObjectUrl())

        //上传多版本对象
        var putObjectRequest2 = PutObjectRequest()
        var str2 = "hello world  hello cangjie"
        var byteStream2 = ByteArrayStream()
        byteStream2.write(str2.toArray())
        putObjectRequest2.setInput(byteStream2)
        putObjectRequest2.setBucketName("testsetbucketversioning")
        putObjectRequest2.setObjectKey("versionObject")
        var obsfile2 = obsClient.putObject(putObjectRequest2)
        println(obsfile2.getObjectUrl())

        //上传多版本对象
        var putObjectRequest3 = PutObjectRequest()
        var str3 = "hello world  hello cangjie1"
        var byteStream3 = ByteArrayStream()
        byteStream3.write(str3.toArray())
        putObjectRequest3.setInput(byteStream3)
        putObjectRequest3.setBucketName("testsetbucketversioning")
        putObjectRequest3.setObjectKey("versionObject1")
        var obsfile3 = obsClient.putObject(putObjectRequest3)
        println(obsfile3.getObjectUrl())

        //上传多版本对象
        var putObjectRequest4 = PutObjectRequest()
        var str4 = "hello world  hello cangjie1"
        var byteStream4 = ByteArrayStream()
        byteStream4.write(str4.toArray())
        putObjectRequest4.setInput(byteStream4)
        putObjectRequest4.setBucketName("testsetbucketversioning")
        putObjectRequest4.setObjectKey("versionObject1")
        var obsfile4 = obsClient.putObject(putObjectRequest4)
        println(obsfile4.getObjectUrl())
    }

    @TestCase
    public func testGetBucketVersioning() {
        //获取桶对版本状态
        var request = BaseBucketRequest("testsetbucketversioning")
        var ret = obsClient.getBucketVersioning(request)
        println(ret.getStatusCode())
    }

    @TestCase
    public func testCopyObject() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testsetbucketversioningcopy")
        obsClient.createBucket(createBucketRequest)

        // 简单列举多版本对象
        var request = ListVersionsRequest()
        request.setBucketName("testsetbucketversioning")
        var result12: ListVersionsResult = obsClient.listVersions(request)
        println("listVersions successfully")
        var versionId = ""
        if (result12.getVersions().size > 0) {
            versionId = result12.getVersions().get(0).getOrThrow().getVersionId()
            var objectKey = result12.getVersions().get(0).getOrThrow().getObjectKey()

            // 复制多版本对象
            var request: CopyObjectRequest = CopyObjectRequest()
            request.setSourceBucketName("testsetbucketversioning")
            request.setSourceObjectKey(objectKey)
            // 设置要复制对象的版本号
            request.setVersionId(versionId)
            request.setDestinationBucketName("testsetbucketversioningcopy")
            request.setDestinationObjectKey("copyObjectKey")
            obsClient.copyObject(request)
            println("copyObject successfully")

            //获取多版本对象
            var getObjectRequest = GetObjectRequest()
            getObjectRequest.setBucketName("testsetbucketversioning")
            getObjectRequest.setObjectKey(objectKey)
            getObjectRequest.setVersionId(versionId)
            var obsObject = obsClient.getObject(getObjectRequest)
            var input = obsObject.getInputStream().getOrThrow()
            let output = ByteArrayStream()
            IOUtils.copyToStream(input, output)
            println(output.bytes().toString())
            println(String.fromUtf8(output.bytes()))

            //获取多版本对象
            var getObjectRequest1 = GetObjectRequest()
            getObjectRequest1.setBucketName("testsetbucketversioning")
            getObjectRequest1.setObjectKey(objectKey)
            getObjectRequest1.setVersionId(versionId)
            var obsObject1 = obsClient.getObjectVersion(getObjectRequest1)
            var input1 = obsObject1.getInputStream().getOrThrow()
            let output1 = ByteArrayStream()
            IOUtils.copyToStream(input1, output1)
            println(output1.bytes().toString())
            println(String.fromUtf8(output1.bytes()))

            // 通过预定义访问策略设置多版本对象访问权限为私有读写
            var request2 = SetObjectAclRequest("testsetbucketversioning", objectKey,
                AccessControlList.REST_CANNED_PRIVATE, versionId)
            obsClient.setObjectAcl(request2)
            var acl: AccessControlList = AccessControlList()
            var owner = Owner()
            owner.setId(ownerid)
            // 租户id，必填
            acl.setOwner(owner)
            // 为所有用户设置读权限
            acl.grantPermission(GroupGrantee.ALL_USERS, Permission.PERMISSION_READ)
            // 设置多版本对象访问权限
            var request1 = SetObjectAclRequest("testsetbucketversioning", objectKey, acl, versionId)
            obsClient.setObjectAcl(request1)
            println("setObjectAcl successfully")

            // 获取多版本对象访问权限
            var request3 = GetObjectAclRequest("testsetbucketversioning", objectKey)
            request3.setVersionId(versionId)
            var acl1 = obsClient.getObjectAcl(request3)
            println("getObjectAcl successfully")
            println(acl1.getOrThrow().toString())
        }
    }

    @TestCase
    public func testRestoreObject() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testrestoreobjectversion")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
        createBucketRequest.setStorageClass(StorageClassEnum.COLD)
        obsClient.createBucket(createBucketRequest)

        //上传多版本对象
        var putObjectRequest1 = PutObjectRequest()
        var str1 = "hello world  hello cangjie"
        var byteStream1 = ByteArrayStream()
        byteStream1.write(str1.toArray())
        putObjectRequest1.setInput(byteStream1)
        putObjectRequest1.setBucketName("testrestoreobjectversion")
        putObjectRequest1.setObjectKey("versionObject")
        var obsfile1 = obsClient.putObject(putObjectRequest1)
        println(obsfile1.getObjectUrl())

        //上传多版本对象
        var putObjectRequest2 = PutObjectRequest()
        var str2 = "hello world  hello cangjie1"
        var byteStream2 = ByteArrayStream()
        byteStream2.write(str2.toArray())
        putObjectRequest2.setInput(byteStream2)
        putObjectRequest2.setBucketName("testrestoreobjectversion")
        putObjectRequest2.setObjectKey("versionObject")
        var obsfile2 = obsClient.putObject(putObjectRequest2)
        println(obsfile2.getObjectUrl())

        //上传多版本对象
        var putObjectRequest3 = PutObjectRequest()
        var str3 = "hello world  hello cangjie111111"
        var byteStream3 = ByteArrayStream()
        byteStream3.write(str3.toArray())
        putObjectRequest3.setInput(byteStream3)
        putObjectRequest3.setBucketName("testrestoreobjectversion")
        putObjectRequest3.setObjectKey("versionObject")
        var obsfile3 = obsClient.putObject(putObjectRequest3)
        println(obsfile3.getObjectUrl())

        //上传多版本对象
        var putObjectRequest4 = PutObjectRequest()
        var str4 = "hello world  hello cangjie1111112222"
        var byteStream4 = ByteArrayStream()
        byteStream4.write(str4.toArray())
        putObjectRequest4.setInput(byteStream4)
        putObjectRequest4.setBucketName("testrestoreobjectversion")
        putObjectRequest4.setObjectKey("versionObject")
        var obsfile4 = obsClient.putObject(putObjectRequest4)
        println(obsfile4.getObjectUrl())

        // 简单列举多版本对象
        var request = ListVersionsRequest()
        request.setBucketName("testrestoreobjectversion")
        var result: ListVersionsResult = obsClient.listVersions(request)
        println("listVersions successfully")
        var versionId = ""
        if (result.getVersions().size > 0) {
            versionId = result.getVersions().get(0).getOrThrow().getVersionId()

            //恢复多版本存档
            var request: RestoreObjectRequest = RestoreObjectRequest("testrestoreobjectversion", "versionObject", 1)
            request.setRestoreTier(RestoreTierEnum.EXPEDITED)
            request.setVersionId(versionId)
            obsClient.restoreObject(request)
            println("RestoreObject successfully")
        }
    }

    @TestCase
    public func testListVersions() {
        // 简单列举多版本对象
        var request = ListVersionsRequest()
        request.setBucketName("testsetbucketversioning")
        var result: ListVersionsResult = obsClient.listVersions(request)
        println("listVersions successfully")
        for (v in result.getVersions()) {
            println("Key:" + v.getKey())
            println("Owner:" + v.getOwner().getDisplayName())
            println("isDeleteMarker:" + v.getIsDeleteMarker().toString())
        }
    }

    @TestCase
    public func testDeleteObject() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testdeletebbjectversion")
        obsClient.createBucket(createBucketRequest)

        //设置桶多版本状态
        var request1 = SetBucketVersioningRequest("testdeletebbjectversion", VersioningStatusEnum.ENABLED)
        var ret = obsClient.setBucketVersioning(request1)

        //上传多版本对象
        var putObjectRequest1 = PutObjectRequest()
        var str = "hello world  hello cangjie"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        putObjectRequest1.setInput(byteStream)
        putObjectRequest1.setBucketName("testdeletebbjectversion")
        putObjectRequest1.setObjectKey("versionObject")
        var obsfile3 = obsClient.putObject(putObjectRequest1)
        println(obsfile3.getObjectUrl())

        //上传多版本对象
        var putObjectRequest2 = PutObjectRequest()
        var str1 = "hello world  hello cangjie1"
        var byteStream1 = ByteArrayStream()
        byteStream1.write(str1.toArray())
        putObjectRequest2.setInput(byteStream1)
        putObjectRequest2.setBucketName("testdeletebbjectversion")
        putObjectRequest2.setObjectKey("versionObject")
        var obsfile4 = obsClient.putObject(putObjectRequest2)
        println(obsfile4.getObjectUrl())

        //上传多版本对象
        var putObjectRequest3 = PutObjectRequest()
        var str2 = "hello world  hello cangjie111111"
        var byteStream2 = ByteArrayStream()
        byteStream2.write(str2.toArray())
        putObjectRequest3.setInput(byteStream2)
        putObjectRequest3.setBucketName("testdeletebbjectversion")
        putObjectRequest3.setObjectKey("versionObject")
        var obsfile1 = obsClient.putObject(putObjectRequest3)
        println(obsfile1.getObjectUrl())

        //上传多版本对象
        var putObjectRequest4 = PutObjectRequest()
        var str3 = "hello world  hello cangjie1111112222"
        var byteStream3 = ByteArrayStream()
        byteStream3.write(str3.toArray())
        putObjectRequest4.setInput(byteStream3)
        putObjectRequest4.setBucketName("testdeletebbjectversion")
        putObjectRequest4.setObjectKey("versionObject")
        var obsfile2 = obsClient.putObject(putObjectRequest4)
        println(obsfile2.getObjectUrl())

        // 简单列举多版本对象
        var request = ListVersionsRequest()
        request.setBucketName("testdeletebbjectversion")
        var result: ListVersionsResult = obsClient.listVersions(request)
        println("listVersions successfully")
        var versionId = ""
        if (result.getVersions().size > 0) {
            versionId = result.getVersions().get(0).getOrThrow().getVersionId()
            var objectkey = result.getVersions().get(0).getOrThrow().getVersionId()
            // 删除单个对象
            var request = DeleteObjectRequest("testdeletebbjectversion", objectkey, versionId)
            obsClient.deleteObject(request)
            println("deleteObject successfully")
        }
    }

    @TestCase
    public func testDeleteObjects() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testdeletebbjectversion")
        obsClient.createBucket(createBucketRequest)

        //设置桶多版本状态
        var request1 = SetBucketVersioningRequest("testdeletebbjectversion", VersioningStatusEnum.ENABLED)
        obsClient.setBucketVersioning(request1)

        //上传多版本对象
        var putObjectRequest1 = PutObjectRequest()
        var str = "hello world  hello cangjie"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        putObjectRequest1.setInput(byteStream)
        putObjectRequest1.setBucketName("testdeletebbjectversion")
        putObjectRequest1.setObjectKey("versionObject")
        var obsfile1 = obsClient.putObject(putObjectRequest1)
        println(obsfile1.getObjectUrl())

        //上传多版本对象
        var putObjectRequest2 = PutObjectRequest()
        var str1 = "hello world  hello cangjie1"
        var byteStream1 = ByteArrayStream()
        byteStream1.write(str1.toArray())
        putObjectRequest2.setInput(byteStream1)
        putObjectRequest2.setBucketName("testdeletebbjectversion")
        putObjectRequest2.setObjectKey("versionObject")
        var obsfile2 = obsClient.putObject(putObjectRequest2)
        println(obsfile2.getObjectUrl())

        //上传多版本对象
        var putObjectRequest3 = PutObjectRequest()
        var str2 = "hello world  hello cangjie111111"
        var byteStream2 = ByteArrayStream()
        byteStream2.write(str2.toArray())
        putObjectRequest3.setInput(byteStream2)
        putObjectRequest3.setBucketName("testdeletebbjectversion")
        putObjectRequest3.setObjectKey("versionObject")
        var obsfile3 = obsClient.putObject(putObjectRequest3)
        println(obsfile3.getObjectUrl())

        //上传多版本对象
        var putObjectRequest4 = PutObjectRequest()
        var str3 = "hello world  hello cangjie1111112222"
        var byteStream3 = ByteArrayStream()
        byteStream3.write(str3.toArray())
        putObjectRequest4.setInput(byteStream3)
        putObjectRequest4.setBucketName("testdeletebbjectversion")
        putObjectRequest4.setObjectKey("versionObject")
        var obsfile4 = obsClient.putObject(putObjectRequest4)
        println(obsfile4.getObjectUrl())

        // 简单列举多版本对象
        var request = ListVersionsRequest()
        request.setBucketName("testdeletebbjectversion")
        var result: ListVersionsResult = obsClient.listVersions(request)
        println("listVersions successfully")
        var versionId = ""
        // 批量删除多版本对象 
        var request2 = DeleteObjectsRequest("testdeletebbjectversion")
        request2.setQuiet(false)
        var toDelete: ArrayList<KeyAndVersion> = ArrayList<KeyAndVersion>()
        for (v in result.getVersions()) {
            versionId = v.getVersionId()

            toDelete.append(KeyAndVersion(v.getObjectKey(), versionId))
        }

        request2.setKeyAndVersions(toDelete)
        var result1: DeleteObjectsResult = obsClient.deleteObjects(request2)
        println("deleteObjects successfully")
        for (result1 in result1.getDeletedObjectResults().getOrThrow()) {
            println("getDeletedObjectResults:" + result1.getObjectKey())
        }

        for (errorResults in result1.getErrorResults().getOrThrow()) {
            println("getErrorResults:" + errorResults.getObjectKey())
        }
    }
}
