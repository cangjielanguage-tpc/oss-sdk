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
public class testBucketLifecycle {

  @TestCase
    public func testSetBucketLifecycle() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testsetbucketlifecycle")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
        createBucketRequest.setStorageClass(StorageClassEnum.COLD)
        obsClient.createBucket(createBucketRequest)
        //设置桶生命周期
        // 设置对象转换策略
        var config = LifecycleConfiguration()
        var rule = Rule()
        rule.setEnabled(true)
        rule.setId("rule3")
        rule.setPrefix("prefix")
        var transition = Transition()
        // 指定满足前缀的对象创建30天后转换
        transition.setDays(30)
        // 指定对象转换后的存储类型
        transition.setObjectStorageClass(StorageClassEnum.WARM)
        // 直接指定满足前缀的对象转换日期
        // transition.setDate(new SimpleDateFormat("yyyy-MM-dd").parse("2018-10-31"))
        rule.getTransitions().getOrThrow().append(transition)
        var noncurrentVersionTransition = NoncurrentVersionTransition()
        // 指定满足前缀的对象成为历史版本30天后转换
        noncurrentVersionTransition.setDays(30)
        // 指定历史版本对象转换后的存储类型
        noncurrentVersionTransition.setObjectStorageClass(StorageClassEnum.COLD)
        rule.getNoncurrentVersionTransitions().getOrThrow().append(noncurrentVersionTransition)
        // 设置碎片过期时间
        var abortIncompleteMultipartUpload = AbortIncompleteMultipartUpload()
        abortIncompleteMultipartUpload.setDaysAfterInitiation(7)
        rule.setAbortIncompleteMultipartUpload(abortIncompleteMultipartUpload)
        config.addRule(rule)
        var request = SetBucketLifecycleRequest("testsetbucketlifecycle", config)
        var ret = obsClient.setBucketLifecycle(request)
        println(ret.getStatusCode())
        println("setBucketLifecycle successfully")
    }


 @TestCase
    public func testGetBucketLifecycle() {
        //获取桶生命周期
        var request = BaseBucketRequest("testsetbucketlifecycle")
        var ret = obsClient.getBucketLifecycle(request)
        var rules = ret.getRules().getOrThrow()
        for (rule in rules) {
            println(rule.getId())
            println(rule.getPrefix())
            println(rule.getEnabled())

            var transitions = rule.getTransitions().getOrThrow()
            for (transition in transitions) {
                println(transition.getDays())
                println(StorageClassEnum.getName(transition.getObjectStorageClass().getOrThrow()))
            }
            var noncurrentVersionTransitions = rule.getNoncurrentVersionTransitions().getOrThrow()
            for (noncurrentVersionTransition in noncurrentVersionTransitions) {
                println(noncurrentVersionTransition.getDays())
                println(StorageClassEnum.getName(noncurrentVersionTransition.getObjectStorageClass().getOrThrow()))
            }
            var abortIncompleteMultipartUpload = rule.getAbortIncompleteMultipartUpload().getOrThrow()
            println(abortIncompleteMultipartUpload.getDaysAfterInitiation())
        }
    }


 @TestCase
    public func testDeleteBucketLifecycle() {

        //删除桶生命周期
        var resquest = BaseBucketRequest("testsetbucketlifecycle")
        var ret = obsClient.deleteBucketLifecycle(resquest)
        println(ret.getStatusCode())
        println("deleteBucketLifecycle successfully")
    }
}
