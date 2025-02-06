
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
 */ package obs4cj.obstest

import std.unittest.testmacro.*
import std.unittest.*

@Test
public class testBucketTag {
  
    @TestCase
    public func testSetBucketTagging() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testsetbuckettagging")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
        createBucketRequest.setStorageClass(StorageClassEnum.COLD)
        obsClient.createBucket(createBucketRequest)
        // 设置桶标签
        var bucketTagInfo = BucketTagInfo()
        var tagSet = TagSet()
        tagSet.addTag("tag1", "value1")
        tagSet.addTag("tag2", "value2")
        bucketTagInfo.setTagSet(tagSet)
        obsClient.setBucketTagging(SetBucketTaggingRequest("testsetbuckettagging", bucketTagInfo))
        println("setBucketTagging successfully")
    }

    @TestCase
    public func testGetBucketTagging() {
        // 获取桶标签
        var bucketTagInfo = obsClient.getBucketTagging(BaseBucketRequest("testsetbuckettagging"))
        for (tag in bucketTagInfo.getTagSet().getOrThrow().getTags().getOrThrow()) {
            println("\t" + tag.getKey() + ":" + tag.getValue())
        }
        println("getBucketTagging successfully")
    }

    @TestCase
    public func testDeleteBucketTagging() {
        // 删除桶标签
        obsClient.deleteBucketTagging(BaseBucketRequest("testsetbuckettagging"))
        println("deleteBucketTagging successfully")
    }
}
