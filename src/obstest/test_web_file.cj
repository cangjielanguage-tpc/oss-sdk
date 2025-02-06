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
public class testWebFile {


  @TestCase
    public func testSetBucketWebsite() {

        

            //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testsetbucketwebsite")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
        createBucketRequest.setStorageClass(StorageClassEnum.COLD)
        obsClient.createBucket(createBucketRequest)
        // 以下代码展示了如何配置默认主页和错误页面
        var config = WebsiteConfiguration()
        // 配置默认主页
        config.setSuffix("index.html")
        // 配置错误页面
        config.setKey("error.html")
        var request = SetBucketWebsiteRequest("testsetbucketwebsite", config)
        obsClient.setBucketWebsite(request)
        println("setBucketWebsite successfully")
    }


  @TestCase
    public func testSetBucketWebsite1() {
        // 以下代码展示了如何配置重定向规则
        var config = WebsiteConfiguration()
        // 配置默认主页
        config.setSuffix("index.html")
        // 配置错误页面
        config.setKey("error.html")
        var rule = RouteRule()
        var r = Redirect()
        r.setHostName("www.example.com")
        r.setHttpRedirectCode("305")
        r.setRedirectProtocol(ProtocolEnum.HTTP)
        r.setReplaceKeyPrefixWith("replacekeyprefix")
        rule.setRedirect(r)
        var condition = RouteRuleCondition()
        condition.setHttpErrorCodeReturnedEquals("404")
        condition.setKeyPrefixEquals("keyprefix")
        rule.setCondition(condition)
        config.getRouteRules().getOrThrow().append(rule)
        var request = SetBucketWebsiteRequest("testsetbucketwebsite", config)
        obsClient.setBucketWebsite(request)
        println("setBucketWebsite successfully")
    }


  @TestCase
    public func testSetBucketWebsite2() {
           //testcode
          var buildertest = Builder()
          buildertest.setAppendable(false)
          buildertest.setBucketName("")
          buildertest.setEtag("")
          buildertest.setIsDeleteMarker(false)
          buildertest.setKey("")
          buildertest.setLastModified(DateTime.now())
          buildertest.setSize(0)
          buildertest.setVersionId("")
      
        // 以下代码展示了如何配置所有请求重定向
        var config = WebsiteConfiguration()
        var redirectAll = RedirectAllRequest()
        redirectAll.setHostName("www.baidu.com")
        redirectAll.setRedirectProtocol(ProtocolEnum.HTTP)
        config.setRedirectAllRequestsTo(redirectAll)
        var request = SetBucketWebsiteRequest("testsetbucketwebsite", config)
        obsClient.setBucketWebsite(request)
        println("setBucketWebsite successfully")
    }


  @TestCase
    public func testGetBucketWebsite() {
        // 查看桶的托管配置
        var config = obsClient.getBucketWebsite(BaseBucketRequest("testsetbucketwebsite"))
        println("Key:" + config.getKey())
        println("Suffix:" + config.getSuffix())
        for (rule in config.getRouteRules().getOrThrow()) {
            println("rule:" + rule.toString())
        }
        println("getBucketWebsite successfully")
    }


  @TestCase
    public func testDeleteBucketWebsite() {
        // 清除桶的托管配置
        obsClient.deleteBucketWebsite(BaseBucketRequest("testsetbucketwebsite"))
        println("deleteBucketWebsite successfully")
    }
}
