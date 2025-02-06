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
public class testBucketLog {

    @TestCase
    public func testSetBucketLogging():Unit {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testsetbucketlogging")
        obsClient.createBucket(createBucketRequest)
          //创建桶
        var createBucketRequest1 = CreateBucketRequest("cn-east-3", "testsetbucketloggingtaget")
        obsClient.createBucket(createBucketRequest1)
        // 为日志对象设置权限
        var targetBucket = "testsetbucketloggingtaget"
        // 设置桶的日志配置
        var config = BucketLoggingConfiguration()
        // 设置委托名字，需要到统一身份认证服务（IAM）创建委托
        config.setAgency("obs桶日志")
        config.setTargetBucketName(targetBucket)
        config.setLogfilePrefix("prefix")
        // 为所有用户设置对日志对象的读权限
        var grant1 = GrantAndPermission(GroupGrantee.ALL_USERS, Permission.PERMISSION_READ)
        var array = ArrayList<GrantAndPermission>()
        array.append(grant1)
        config.setTargetGrants(array.toArray())
        var request = SetBucketLoggingRequest("testsetbucketlogging", config)
        obsClient.setBucketLogging(request)
        println("setBucketLogging successfully")
    }

    @TestCase
    public func testGetBucketLogging():Unit {
        // 查看桶日志配置
        var request = BaseBucketRequest("testsetbucketlogging")
        var config: BucketLoggingConfiguration = obsClient.getBucketLogging(request)
        println("TargetBucketName:" + config.getTargetBucketName())
        println("LogfilePrefix:" + config.getLogfilePrefix())
        println("getBucketLogging successfully")
    }
}
