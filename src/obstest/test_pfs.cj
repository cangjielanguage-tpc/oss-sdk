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
public class testPfs {
    @TestCase
    public func testCreateBucket() {
        //创建并行系统
        var request = CreateBucketRequest("testpfsbucket")
        request.setBucketType(BucketTypeEnum.PFS)
        request.setLocation("cn-east-3")
        var ret = obsClient.createBucket(request)
        println(ret.getStatusCode())
    }

    @TestCase
    public func testListBuckets() {
        //testcode
        FSStatusEnum.getName(FSStatusEnum.DISABLED)
        FSStatusEnum.getName(FSStatusEnum.ENABLED)
        FSStatusEnum.getCode("Enabled")
        FSStatusEnum.getCode("Disabled")
        //testcode
        AvailableZoneEnum.getCode("3az")
        AvailableZoneEnum.getName(AvailableZoneEnum.MULTI_AZ)
        //testcode
        GroupGranteeEnum.getGroupGranteeEnumName(GroupGranteeEnum.ALL_USERS)
        GroupGranteeEnum.getGroupGranteeEnumName(GroupGranteeEnum.AUTHENTICATED_USERS)
        GroupGranteeEnum.getGroupGranteeEnumName(GroupGranteeEnum.LOG_DELIVERY)
        GroupGranteeEnum.getValueFromCode("ALL_USERS")
        GroupGranteeEnum.getValueFromCode("AUTHENTICATED_USERS")
        GroupGranteeEnum.getValueFromCode("LOG_DELIVERY")
        //列举并行系统
        var request = ListBucketsRequest()
        request.setBucketType(BucketTypeEnum.PFS)
        var buckets = obsClient.listBuckets(request)
        for (bucket in buckets.getBuckets().getOrThrow()) {
            println(bucket.getBucketName())
        }
    }

    @TestCase
    public func testListObjects() {
        //testcode
        ActionEnum.getName(ActionEnum.FALSE)
        ActionEnum.getName(ActionEnum.TRUE)
        ActionEnum.getCode("false")
        ActionEnum.getCode("true")
        //对象上传
        var putObjectRequest1 = PutObjectRequest()
        var str1 = "hello world  hello cangjie"
        var byteStream1 = ByteArrayStream()
        byteStream1.write(str1.toArray())
        putObjectRequest1.setInput(byteStream1)
        putObjectRequest1.setBucketName("testpfsbucket")
        putObjectRequest1.setObjectKey("pfsTestObject")
        var obsfile1 = obsClient.putObject(putObjectRequest1)
        println(obsfile1.getObjectUrl())

        //对象上传
        var putObjectRequest2 = PutObjectRequest()
        var str2 = "hello world  hello cangjie1"
        var byteStream2 = ByteArrayStream()
        byteStream2.write(str2.toArray())
        putObjectRequest2.setInput(byteStream2)
        putObjectRequest2.setBucketName("testpfsbucket")
        putObjectRequest2.setObjectKey("pfsTestObject1")
        var obsfile2 = obsClient.putObject(putObjectRequest2)
        println(obsfile2.getObjectUrl())

        //对象上传
        var putObjectRequest3 = PutObjectRequest()
        var str3 = "hello world  hello cangjie2"
        var byteStream3 = ByteArrayStream()
        byteStream3.write(str3.toArray())
        putObjectRequest3.setInput(byteStream3)
        putObjectRequest3.setBucketName("testpfsbucket")
        putObjectRequest3.setObjectKey("pfsTestObject2")
        var obsfile3 = obsClient.putObject(putObjectRequest3)
        println(obsfile3.getObjectUrl())

        //列举并行系统对象
        var request = ListObjectsRequest("testpfsbucket")
        request.setMaxKeys(2)
        var ret = obsClient.listObjects(request)
        for (object in ret.getObjects().getOrThrow()) {
            println(object.getObjectKey())
        }
    }

    @TestCase
    public func testModifyObject() {
        //修改写对象
        var request = ModifyObjectRequest()
        request.setBucketName("testpfsbucket")
        request.setObjectKey("pfsTestObject2")
        request.setPosition(0)
        var str = "HELLO OBS FIRST1111"
        var byteStream = ByteArrayStream()
        byteStream.write(str.toArray())
        request.setInput(byteStream)
        var result = obsClient.modifyObject(request)
    }

    @TestCase
    public func testRenameObject() {
        // 重命名对象
        var request = RenameObjectRequest()
        request.setBucketName("testpfsbucket")
        // objectKey 为原对象的完整对象名
        request.setObjectKey("pfsTestObject1")
        // newObjectKey 为目标对象的完整对象名
        request.setNewObjectKey("newPfsObject")
        var result = obsClient.renameObject(request)
        println(result.getStatusCode())
    }

    @TestCase
    public func testTruncateObject() {
        //截断对象
        var request = TruncateObjectRequest()
        request.setBucketName("testpfsbucket")
        request.setObjectKey("pfsTestObject2")
        request.setNewLength(2)
        var result = obsClient.truncateObject(request)
        println(result.getStatusCode())
    }
}
