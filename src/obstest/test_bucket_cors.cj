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
internal import std.unittest.*

@Test
public class testBucketCros {

    @TestCase
    public func testSetBucketCors() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testsetbucketcors")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
        createBucketRequest.setStorageClass(StorageClassEnum.COLD)
        obsClient.createBucket(createBucketRequest)

        // 设置跨域规则
        var cors = BucketCors()
        var rules: ArrayList<BucketCorsRule> = ArrayList<BucketCorsRule>()
        var rule: BucketCorsRule = BucketCorsRule()
        var allowedOrigin: ArrayList<String> = ArrayList<String>()
        // 指定允许跨域请求的来源
        allowedOrigin.append("http://www.a.com")
        allowedOrigin.append("http://www.b.com")
        rule.setAllowedOrigin(allowedOrigin)
        var allowedMethod: ArrayList<String> = ArrayList<String>()
        // 指定允许的跨域请求方法(GET/PUT/DELETE/POST/HEAD)
        allowedMethod.append("GET")
        allowedMethod.append("HEAD")
        allowedMethod.append("PUT")
        rule.setAllowedMethod(allowedMethod)
        var allowedHeader: ArrayList<String> = ArrayList<String>()
        // 控制在OPTIONS预取指令中Access-Control-Request-Headers头中指定的header是否被允许使用
        allowedHeader.append("x-obs-header")
        rule.setAllowedHeader(allowedHeader)
        var exposeHeader: ArrayList<String> = ArrayList<String>()
        // 指定允许用户从应用程序中访问的header
        exposeHeader.append("x-obs-expose-header")
        rule.setExposeHeader(exposeHeader)
        // 指定浏览器对特定资源的预取(OPTIONS)请求返回结果的缓存时间,单位为秒
        rule.setMaxAgeSecond(10)
        rules.append(rule)
        cors.setRules(rules)
        var request = SetBucketCorsRequest("testsetbucketcors", cors)
        obsClient.setBucketCors(request)
        println("setBucketCors successfully")
    }

    @TestCase
    public func testGetBucketCors() {
         //testcode
        var arraycors = ArrayList<BucketCorsRule>()
        arraycors.append(BucketCorsRule())
        BucketCors(arraycors)
        // 获取跨域规则
        var request = BaseBucketRequest("testsetbucketcors")
        var cors: BucketCors = obsClient.getBucketCors(request)
        for (rule in cors.getRules().getOrThrow()) {
            println("Id:" + rule.getId())
            println("MaxAgeSecond:" + rule.getMaxAgeSecond().toString())
            println("AllowedHeader:" + rule.getAllowedHeader().toString())
            println("AllowedOrigin:" + rule.getAllowedOrigin().toString())
            println("AllowedMethod:" + rule.getAllowedMethod().toString())
            println("ExposeHeader:" + rule.getExposeHeader().toString())
        }
        println("getBucketCors successfully")
    }

    @TestCase
    public func testDeleteBucketCors() {
          //testcode
        ExtensionObjectPermissionEnum.getCode("grantReadHeader")
        ExtensionObjectPermissionEnum.getCode("grantReadAcpHeader")
        ExtensionObjectPermissionEnum.getCode("grantWriteAcpHeader")
        ExtensionObjectPermissionEnum.getCode("grantFullControlHeader")
        ExtensionObjectPermissionEnum.getName(ExtensionObjectPermissionEnum.GRANT_FULL_CONTROL)
        ExtensionObjectPermissionEnum.getName(ExtensionObjectPermissionEnum.GRANT_READ)
        ExtensionObjectPermissionEnum.getName(ExtensionObjectPermissionEnum.GRANT_READ_ACP)
        ExtensionObjectPermissionEnum.getName(ExtensionObjectPermissionEnum.GRANT_WRITE_ACP)

        SSEAlgorithmEnum.getName(SSEAlgorithmEnum.AES256)
        SSEAlgorithmEnum.getName(SSEAlgorithmEnum.KMS)
        SSEAlgorithmEnum.getCode("kms")
        SSEAlgorithmEnum.getCode("AES256")
         //testcode
        ExtensionBucketPermissionEnum.getCode("grantReadHeader")
        ExtensionBucketPermissionEnum.getCode("grantWriteHeader")
        ExtensionBucketPermissionEnum.getCode("grantReadAcpHeader")
        ExtensionBucketPermissionEnum.getCode("grantWriteAcpHeader")
        ExtensionBucketPermissionEnum.getCode("grantFullControlHeader")
        ExtensionBucketPermissionEnum.getCode("grantReadDeliveredHeader")
        ExtensionBucketPermissionEnum.getCode("grantFullControlDeliveredHeader")
        ExtensionBucketPermissionEnum.getName(ExtensionBucketPermissionEnum.GRANT_FULL_CONTROL)
        ExtensionBucketPermissionEnum.getName(ExtensionBucketPermissionEnum.GRANT_FULL_CONTROL_DELIVERED)
        ExtensionBucketPermissionEnum.getName(ExtensionBucketPermissionEnum.GRANT_READ)
        ExtensionBucketPermissionEnum.getName(ExtensionBucketPermissionEnum.GRANT_READ_ACP)
        ExtensionBucketPermissionEnum.getName(ExtensionBucketPermissionEnum.GRANT_READ_DELIVERED)
        ExtensionBucketPermissionEnum.getName(ExtensionBucketPermissionEnum.GRANT_WRITE)
        ExtensionBucketPermissionEnum.getName(ExtensionBucketPermissionEnum.GRANT_WRITE_ACP)
        // 删除跨域规则
        var request = BaseBucketRequest("testsetbucketcors")
        obsClient.deleteBucketCors(request)
        println("deleteBucketCors successfully")
    }
}
