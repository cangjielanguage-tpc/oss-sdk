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

internal import std.collection.*
internal import std.time.*
internal import std.io.*
internal import std.sync.*
internal import std.fs.*
internal import encoding.url.*
internal import crypto.crypto.*
internal import obs4cj.util.*
internal import obs4cj.services.*
internal import obs4cj.services.client.*
internal import obs4cj.services.model.*
internal import std.unittest.*
internal import encoding.xml.*
internal import std.crypto.digest.*
import std.unittest.testmacro.*
import std.unittest.*

@Test
public class bucketTest {
    @TestCase
    public func testCreatBucket() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "cangjietest1")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
        createBucketRequest.setStorageClass(StorageClassEnum.COLD)
        obsClient.createBucket(createBucketRequest)
    }

    @TestCase
    public func testCreatBucket1() {
        //testcode
        HttpMethodEnum.getCode("Get")
        HttpMethodEnum.getCode("Put")
        HttpMethodEnum.getCode("Post")
        HttpMethodEnum.getCode("Delete")
        HttpMethodEnum.getCode("Head")
        HttpMethodEnum.getCode("Options")
        HttpMethodEnum.getName(HttpMethodEnum.DELETE)
        HttpMethodEnum.getName(HttpMethodEnum.GET)
        HttpMethodEnum.getName(HttpMethodEnum.HEAD)
        HttpMethodEnum.getName(HttpMethodEnum.OPTIONS)
        HttpMethodEnum.getName(HttpMethodEnum.POST)
        HttpMethodEnum.getName(HttpMethodEnum.PUT)
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "cangjietest2")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_BUCKET_OWNER_FULL_CONTROL)
        createBucketRequest.setStorageClass(StorageClassEnum.DEEP_ARCHIVE)
        obsClient.createBucket(createBucketRequest)
    }

    @TestCase
    public func listBuckets() {
        //先创建桶进行操作
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testlistbucket")
        createBucketRequest.setAcl(AccessControlList.REST_CANNED_BUCKET_OWNER_FULL_CONTROL)
        createBucketRequest.setStorageClass(StorageClassEnum.DEEP_ARCHIVE)
        obsClient.createBucket(createBucketRequest)
        //列举桶
        var request = ListBucketsRequest()
        request.setQueryLocation(true)
        var listBucketsResult = obsClient.listBuckets(request)
        println(listBucketsResult.getStatusCode())
        for (bucket in listBucketsResult.buckets.getOrThrow()) {
            println(bucket.getBucketName())
            println(bucket.getLocation())
            if (bucket.getCreationDate().isSome()) {
                println(bucket.getCreationDate().getOrThrow())
            }
        }

        //testcode
        listBucketsResult.getOwner()
        listBucketsResult.isTruncated()
        listBucketsResult.getMarker()
        listBucketsResult.getMaxKeys()
        listBucketsResult.getNextMarker()
        ListMultipartUploadsRequest().setPrefix("")
        ListMultipartUploadsRequest().setKeyMarker("")
        ListMultipartUploadsRequest().setUploadIdMarker("")
        ListMultipartUploadsRequest().setMaxUploads(0)
        ListMultipartUploadsRequest().setEncodingType("")
        ListMultipartUploadsRequest("", 0).setDelimiter("")
        ListObjectsRequest("", 0).setPrefix("")
        ListObjectsRequest("", 0).setDelimiter("")
        ListObjectsRequest("", 0).setListTimeout(0)
        ListObjectsRequest("", "", "", "", 0).setMarker("")
        ListObjectsRequest("", "", "", "", 0, "").setEncodingType("")
        ListPartsRequest().setMaxParts(0)
        ListPartsRequest("", "", "").setPartNumberMarker(0)
        ListPartsRequest("", "", "", 0).setEncodingType("")
        ListPartsResult().getBucket()
        ListPartsResult().getKey()
        ListPartsResult().getUploadId()
        ListPartsResult().getObjectStorageClass()
        ListPartsResult().getMaxParts()
        ListPartsResult().GetIsTruncated()
        ListPartsResult().getPartNumberMarker()
        ListPartsResult().getNextPartNumberMarker()
        ListVersionsRequest().setEncodingType("")
        ListVersionsRequest().setPrefix("")
        ListVersionsRequest().setDelimiter("")
        ListVersionsRequest().setVersionIdMarker("")
        ListVersionsRequest().setKeyMarker("")
        ListVersionsRequest().setListTimeout(0)
        var listver = ListVersionsResult()
        listver.getBucketName()
        listver.getPrefix()
        listver.getKeyMarker()
        listver.getVersionIdMarker()
        listver.getMaxKeys()
        listver.getLsTruncated()
        listver.getNextKeyMarker()
        listver.getCommonPrefixes()
    }

    @TestCase
    public func deleteBucket() {
        //先创建桶进行操作
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testdeletebucket")
        obsClient.createBucket(createBucketRequest)
        //删除桶
        var response = obsClient.deleteBucket("testdeletebucket")
        println(response.getStatusCode())

        try {
            //删除桶
            var response = obsClient.deleteBucket("cangjie111")
            println(response.getStatusCode())
        } catch (e: Exception) {
        }
    }

    @TestCase
    public func headBucket() {
        //先创建桶进行操作
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testisexitbucket")
        obsClient.createBucket(createBucketRequest)

        //判断桶是否存在
        var isexit = obsClient.headBucket("testisexitbucket")
        println(isexit)
    }

    @TestCase
    public func getBucketMetadata() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketmetadata")
        obsClient.createBucket(createBucketRequest)
        //获取桶元数据
        var bucketMetadataInfoRequest = BucketMetadataInfoRequest("testbucketmetadata")
        var bucketMetadataInfoRequest1 = BucketMetadataInfoRequest("testbucketmetadata", "", ArrayList<String>())
        var getBucketFSStatusResult = obsClient.getBucketMetadata(bucketMetadataInfoRequest)
        println(getBucketFSStatusResult.getAllowHeaders())
        println(getBucketFSStatusResult.getAllowMethods())
        println(getBucketFSStatusResult.getAllowOrigin())
        println(getBucketFSStatusResult.getEpid())
    }

    @TestCase
    public func setBucketAcl() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketacl")
        obsClient.createBucket(createBucketRequest)
        //设置桶acl
        var response = obsClient.setBucketAcl("testbucketacl", AccessControlList.REST_CANNED_PRIVATE)
        println(response.getStatusCode())
    }

    @TestCase
    public func getBucketAcl() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketacl")
        obsClient.createBucket(createBucketRequest)
        //设置桶acl
        var response = obsClient.setBucketAcl("testbucketacl", AccessControlList.REST_CANNED_PRIVATE)
        println(response.getStatusCode())
        //获取桶acl
        var accessControlList = obsClient.getBucketAcl("testbucketacl")
        var grants = accessControlList.getGrantAndPermissions()
        for (grantAndPermissions in grants) {
            var grantee = grantAndPermissions.grantee.getOrThrow()
            println(grantee.getIdentifier())
            println(grantAndPermissions.permission.getOrThrow().getPermissionString())
            println(grantAndPermissions.isDelivered())
        }
    }

    @TestCase
    public func setBucketPolicy() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketpy")
        obsClient.createBucket(createBucketRequest)
        //设置桶策略
        var examplePolicy = """
        {\"Statement\":[{\"Principal\":\"*\",\"Effect\":\"Allow\",\"Action\":\"ListBucket\",\"Resource\":\"testbucketpy\"}]}
    """
        var response = obsClient.setBucketPolicy("testbucketpy", examplePolicy)
        println(response.getStatusCode())
    }

    @TestCase
    public func getBucketPolicy() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketpy1")
        obsClient.createBucket(createBucketRequest)
        //设置桶策略
        var examplePolicy = """
        {\"Statement\":[{\"Principal\":\"*\",\"Effect\":\"Allow\",\"Action\":\"ListBucket\",\"Resource\":\"testbucketpy1\"}]}
    """
        var response = obsClient.setBucketPolicy("testbucketpy1", examplePolicy)
        //获取桶策略 
        var ret = obsClient.getBucketPolicy("testbucketpy1")
        println(ret.getPolicy())
    }

    @TestCase
    public func deleteBucketPolicy() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testdeletebucketpy")
        obsClient.createBucket(createBucketRequest)
        //设置桶策略
        var examplePolicy = """
        {\"Statement\":[{\"Principal\":\"*\",\"Effect\":\"Allow\",\"Action\":\"ListBucket\",\"Resource\":\"testdeletebucketpy\"}]}
    """
        var response = obsClient.setBucketPolicy("testdeletebucketpy", examplePolicy)
        //删除桶策略
        var response1 = obsClient.deleteBucketPolicy("testdeletebucketpy")
        println(response1.getStatusCode())
    }

    @TestCase
    public func getBucketLocation() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketlocation")
        obsClient.createBucket(createBucketRequest)
        //获取桶位置
        var bucketLocationResponse = obsClient.getBucketLocation("testbucketlocation")
        println(bucketLocationResponse.getLocation())
    }

    @TestCase
    public func getBucketStorageInfo() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketstorageinfo")
        obsClient.createBucket(createBucketRequest)
        //获取桶存量信息
        var bucketStorageInfo = obsClient.getBucketStorageInfo("testbucketstorageinfo")
        println(bucketStorageInfo.getObjectNumber())
        println(bucketStorageInfo.getSize())
    }

    @TestCase
    public func setBucketQuota() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketquota")
        obsClient.createBucket(createBucketRequest)
        //设置桶配额
        var quota = BucketQuota()
        quota.setBucketQuota(1024000)
        var bucketQuota = BucketQuota(1024000)
        var setBucketQuotaRequest = SetBucketQuotaRequest("testbucketquota", bucketQuota)
        var res = obsClient.setBucketQuota(setBucketQuotaRequest)
        println(res.getStatusCode())
    }

    @TestCase
    public func getBucketQuota() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testgetbucketquota")
        obsClient.createBucket(createBucketRequest)
        //设置桶配额
        var bucketQuota = BucketQuota(2048000)
        var setBucketQuotaRequest = SetBucketQuotaRequest("testgetbucketquota", bucketQuota)
        var res = obsClient.setBucketQuota(setBucketQuotaRequest)
        //获取桶配额
        var quota = obsClient.getBucketQuota("testgetbucketquota")
        println(quota.getBucketQuota())
    }

    @TestCase
    public func setBucketStoragePolicy() {
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketstorage")
        obsClient.createBucket(createBucketRequest)
        //设置桶存储类型
        var bucketStoragePolicyConfiguration = BucketStoragePolicyConfiguration(StorageClassEnum.STANDARD)
        var request = SetBucketStoragePolicyRequest("testbucketstorage", bucketStoragePolicyConfiguration)
        var response = obsClient.setBucketStoragePolicy(request)
        println(response.getStatusCode())
    }

    @TestCase
    public func getBucketStoragePolicy() {
        //testcode
        var storageInfo1 = BucketStorageInfo()
        storageInfo1.setColdObjectNumber(0)
        storageInfo1.setColdSize(0)
        storageInfo1.setDeepArchiveObjectNumber(0)
        storageInfo1.setDeepArchiveSize(0)
        storageInfo1.setGlacierObjectNumber(0)
        storageInfo1.setGlacierSize(0)
        storageInfo1.setHighPerformanceObjectNumber(0)
        storageInfo1.setHighPerformanceSize(0)
        storageInfo1.setObjectNumber(0)
        storageInfo1.setWarmSize(0)
        storageInfo1.setWarmObjectNumber(0)
        storageInfo1.setStatusCode(0)
        storageInfo1.setStandardSize(0)
        storageInfo1.setStandardObjectNumber(0)
        //testcode
        var errorResult = ErrorResult("", "", "", "")
        errorResult.setObjectKey("")
        errorResult.getErrorCode()
        errorResult.getMessage()
        errorResult.getObjectKey()
        errorResult.getVersion()
        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testgetbucketstorage1")
        obsClient.createBucket(createBucketRequest)
        //设置桶存储类型
        var bucketStoragePolicyConfiguration = BucketStoragePolicyConfiguration(StorageClassEnum.STANDARD)
        var request = SetBucketStoragePolicyRequest("testgetbucketstorage1", bucketStoragePolicyConfiguration)
        var response = obsClient.setBucketStoragePolicy(request)
        //获取桶存储类型
        var bucketStoragePolicyConfiguration1 = obsClient.getBucketStoragePolicy("testgetbucketstorage1")
        println(StorageClassEnum.getName(bucketStoragePolicyConfiguration1.getBucketStorageClass().getOrThrow()))
    }

    @TestCase
    public func setInventoryConfiguration() {

        //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testbucketconfiguration")
        obsClient.createBucket(createBucketRequest)

        //创建存放清单桶
        var createBucketRequest1 = CreateBucketRequest("cn-east-3", "testsetinventoryconfiguration")
        obsClient.createBucket(createBucketRequest1)
        //设置桶清单规则
        // 设置相关示例参数
        var exampleBucketName = "testbucketconfiguration"
        var exampleTargetBucketName = "testsetinventoryconfiguration"
        var exampleConfigurationId = "exampleConfigId001"
        var exampleInventoryPrefix = "exampleInventoryPrefix"
        var exampleObjectPrefix = "exampleObjectPrefix"
        // 设置桶清单配置规则详细参数
        var exampleConfiguration = InventoryConfiguration()
        exampleConfiguration.setDestinationBucket(exampleTargetBucketName)
        exampleConfiguration.setConfigurationId(exampleConfigurationId)
        exampleConfiguration.setInventoryFormat(InventoryFormatOptions.CSV)
        exampleConfiguration.setFrequency(FrequencyOptions.DAILY)
        exampleConfiguration.setEnabled(true)
        exampleConfiguration.setIncludedObjectVersions(IncludedObjectVersionsOptions.CURRENT)
        exampleConfiguration.setInventoryPrefix(exampleInventoryPrefix)
        exampleConfiguration.setObjectPrefix(exampleObjectPrefix)
        // 设置清单文件中会包含的额外的对象元数据字段
        exampleConfiguration.getOptionalFields().getOrThrow().append(OptionalFieldOptions.IS_MULTIPART_UPLOADED)
        exampleConfiguration.getOptionalFields().getOrThrow().append(OptionalFieldOptions.ETAG)
        exampleConfiguration.getOptionalFields().getOrThrow().append(OptionalFieldOptions.REPLICATION_STATUS)
        var request = SetInventoryConfigurationRequest(exampleBucketName, exampleConfiguration)
        // 设置桶清单配置规则
        var response = obsClient.setInventoryConfiguration(request)
        println(response.getStatusCode())
    }

    @TestCase
    public func getInventoryConfiguration() {
        
        //获取桶清单
        // 设置相关示例参数
        var exampleBucketName = "testbucketconfiguration"
        var exampleConfigurationId = "exampleConfigId001"
        var request = GetInventoryConfigurationRequest(exampleBucketName, exampleConfigurationId)
        // 获取桶清单配置规则
        var result = obsClient.getInventoryConfiguration(request)
        var inventoryConfiguration = result.getInventoryConfiguration().getOrThrow()
        // 打印inventoryConfiguration的所有成员
        println("ConfigurationId:" + inventoryConfiguration.getConfigurationId())
        println("DestinationBucket:" + inventoryConfiguration.getDestinationBucket())
        println("InventoryFormat:" + inventoryConfiguration.getInventoryFormat())
        println("Enabled:" + inventoryConfiguration.getEnabled().toString())
        println("Frequency:" + inventoryConfiguration.getFrequency())
        println("IncludedObjectVersions:" + inventoryConfiguration.getIncludedObjectVersions())
        println("InventoryPrefix:" + inventoryConfiguration.getInventoryPrefix())
        println("ObjectPrefix:" + inventoryConfiguration.getObjectPrefix())
        println("OptionalFields:" + inventoryConfiguration.getOptionalFields().toString())
        // 打印HTTP状态码
        println("HTTP Code: " + result.getStatusCode().toString())
        println("GetInventoryConfiguration succeeded")
    }

    @TestCase
    public func listInventoryConfiguration() {
        var exampleBucketName = "testbucketconfiguration"
        var request = ListInventoryConfigurationRequest(exampleBucketName)
        // 列举桶清单配置规则
        var result = obsClient.listInventoryConfiguration(request)
        var inventoryConfigurations = result.getInventoryConfigurations().getOrThrow()
        // 打印inventoryConfigurations的所有规则的所有成员
        for (inventoryConfiguration in inventoryConfigurations) {
            println("ConfigurationId:" + inventoryConfiguration.getConfigurationId())
            println("DestinationBucket:" + inventoryConfiguration.getDestinationBucket())
            println("InventoryFormat:" + inventoryConfiguration.getInventoryFormat())
            println("Enabled:" + inventoryConfiguration.getEnabled().toString())
            println("Frequency:" + inventoryConfiguration.getFrequency())
            println("IncludedObjectVersions:" + inventoryConfiguration.getIncludedObjectVersions())
            println("InventoryPrefix:" + inventoryConfiguration.getInventoryPrefix())
            println("ObjectPrefix:" + inventoryConfiguration.getObjectPrefix())
            println("OptionalFields:" + inventoryConfiguration.getOptionalFields().toString())
            println("--------------------------------")
        }
        // 打印HTTP状态码
        println("HTTP Code: " + result.getStatusCode().toString())
        println("ListInventoryConfiguration succeeded")
    }
    @TestCase
    public func deleteInventoryConfiguration() {
        //删除桶清单
        var exampleBucketName = "testbucketconfiguration"
        var exampleConfigurationId = "exampleConfigId001"
        var request = DeleteInventoryConfigurationRequest(exampleBucketName, exampleConfigurationId)
        // 删除桶清单配置规则
        var result = obsClient.deleteInventoryConfiguration(request)
        // 打印HTTP状态码
        println("HTTP Code: " + result.getStatusCode().toString())
        println("DeleteInventoryConfiguration succeeded")
    }
}
