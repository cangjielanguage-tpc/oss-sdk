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

package obs4cj.services.action

internal import httpclient4cj.*
internal import crypto.digest.*

internal import std.convert.*
internal import std.time.*
internal import std.collection.*
internal import encoding.hex.*

internal import encoding.xml.*

internal import std.crypto.digest.*


internal import obs4cj.util.*
internal import obs4cj.services.responseHandler.*
internal import obs4cj.services.requestHandler.*
internal import obs4cj.services.model.*
internal import obs4cj.services.*
internal import obs4cj.services.progress.*
internal import std.io.*
internal import std.core.*
internal import encoding.base64.*
internal import obs4cj.logger.*

public open class AbstractBucketClient <: AbstractRequestConvertor {
    var LOGGER = SdkLoggerFactory.getLogger("AbstractBucketClient")

    public func createBucketImpl(createBucketRequest: CreateBucketRequest): ObsBucket {
        var bucketName = createBucketRequest.getBucketName()

        //创建 Request 的Builder
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")

        //桶区域
        var location = createBucketRequest.location

        var body = Option<RequestBody>.None
        var contentLength = ""
        //区域为空
        if (!location.isEmpty()) {

            //构造body内容
            var content = XmlElement("CreateBucketConfiguration", XmlElement("Location", location).toString()).toString(
            )
            //body长度
            contentLength = content.size.toString()
            body = RealRequestBody.create(MediaType.parse("application/xml"), content)
        } else {
            body = RealRequestBody.create(Option<MediaType>.None, "")
        }

        //请求设置url和body
        ObsUtil.createRequestBuilder(body.getOrThrow(), url, "put", requestbuilder)

        var headers = RequestConvertor().transCreateBucketRequest(createBucketRequest)

        for ((k, v) in headers) {
            requestbuilder.header(k, v)
        }
        if (!location.isEmpty()) {
            requestbuilder.header("Content-Length", contentLength)
        }

        requestbuilder.header("Content-Type", "application/xml")

        requestbuilder.header("Date", ObsUtil.getNowTime())

        requestbuilder.header(CommonHeaders.HOST, hostName)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", "/" + bucketName + "/")
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )
        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()

        var bucket = ObsBucket()
        bucket.setBucketName(createBucketRequest.getBucketName())
        bucket.setLocation(createBucketRequest.getLocation())
        bucket.setAcl(createBucketRequest.getAcl() ?? AccessControlList.REST_CANNED_PRIVATE)
        bucket.setBucketStorageClass(createBucketRequest.getBucketStorageClass() ?? StorageClassEnum.STANDARD)
        setHeadersAndStatus(bucket, response, false)

        return bucket
    }

    public func deleteBucketImpl(bucketName: String): HeaderResponse {

        //创建 Request 的Builder
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", "/" + bucketName + "/")
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        return build(response)
    }

    public func headBucketImpl(bucketName: String): Bool {

        //创建 Request 的Builder
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "head", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "HEAD", "/" + bucketName + "/")
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()

      
        var responseCode = response.getCode()
        if ((responseCode >= 400 && responseCode < 500) || responseCode == 304) {
            return false
        }
        return true
    }

    public func setBucketAclImpl(bucketName: String, accessControlList: AccessControlList): HeaderResponse {

        //创建 Request 的Builder
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("acl", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")

        var map = HashMap<String, String>()
        map.put(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        //判断是通过对象acl设置还是通过xml设置acl
        var aclHeader = AbstractAuthentication.prepareRESTHeaderAclForOBSObject(bucketName, map, accessControlList)
        if (!aclHeader) {
            //使用xml进行设置acl
            var xml = ObsConvertor.transAccessControlList(accessControlList, false)
            map.put(CommonHeaders.CONTENT_LENGTH, xml.size.toString())
            var md5Instance = MD5()
            var md: Array<Byte> = digest(md5Instance, xml)
            map.put(CommonHeaders.CONTENT_MD5, toHexString(md))
            body = RealRequestBody.create(MediaType.parse("application/xml"), xml)
        }

        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        for ((k, v) in map) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "acl")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()

        return build(response)
    }

    public func getBucketAclImpl(bucketName: String): AccessControlList {

        //创建 Request 的Builder
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("acl", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)
        requestbuilder.header("Content-Type", "application/xml")

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())


        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "acl")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()

        var accessControlListHandler = AccessControlListHandler()
        var accessControlList = AccessControlList()

        let xml = XmlParser(accessControlListHandler)
        xml.parse(response.getBody().getOrThrow().getString())

        accessControlList = accessControlListHandler.getAccessControlList().getOrThrow()
        setHeadersAndStatus(accessControlList, response, false)
        return accessControlList

   
    }

    public func listAllBucketsImpl(request: ListBucketsRequest): ListBucketsResult {

        //创建 Request 的Builder
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName("", false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()
        var headers: Map<String, String> = HashMap<String, String>()
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        if (request.isQueryLocation()) {
              putHeader(headers, "", Constants.TRUE)
        }
        if (request.getBucketType().isSome()) {
            putHeader(
                headers,
                Constants.OBS_HEADER_PREFIX + "bucket-type",
                BucketTypeEnum.getName(request.getBucketType().getOrThrow())
            )
        }
        if (request.getMaxKeys() > 0) {
            requestParameters.put(ObsRequestParams.MAX_KEYS, request.getMaxKeys().toString())
        }
        if (!request.getMarker().isEmpty()) {
            requestParameters.put(ObsRequestParams.MARKER, request.getMarker())
        }

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        for ((k, v) in headers) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        var signUrl = "/"

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)

        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()

         
        var bucketHandler = ListBucketsHandler()
        var listBucketsResult = ListBucketsResult()


        let xml = XmlParser(bucketHandler)
        xml.parse(response.getBody().getOrThrow().getString())

        listBucketsResult.buckets = bucketHandler.getBuckets()
        listBucketsResult.owner = bucketHandler.getOwnner()
        listBucketsResult.marker = bucketHandler.getMarker()
        listBucketsResult.maxKeys = bucketHandler.getMaxKeys()
        listBucketsResult.truncated = bucketHandler.isTruncated()
        listBucketsResult.nextMarker = bucketHandler.getNextMarker()

        setHeadersAndStatus(listBucketsResult, response, false)

        return listBucketsResult
    }

    public func getBucketMetadataImpl(bucketMetadataInfoRequest: BucketMetadataInfoRequest): GetBucketFSStatusResult {

        //创建 Request 的Builder
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            bucketMetadataInfoRequest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "head", requestbuilder)

        if (!bucketMetadataInfoRequest.getOrigin().isEmpty()) {
            requestbuilder.header(CommonHeaders.ORIGIN, bucketMetadataInfoRequest.getOrigin())
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketMetadataInfoRequest.getBucketName(), "")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "HEAD", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var getBucketFSStatusResult = AbstractRequestConvertor().getOptionInfoResult(
            bucketMetadataInfoRequest.getBucketName(), response)
        return getBucketFSStatusResult
    }
    public func setBucketPolicyImpl(bucketName: String, examplePolicy: String): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("policy", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(MediaType.get("text/plain"), examplePolicy)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header("Content-Type", "text/plain")

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "policy")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    public func deleteBucketPolicyImpl(bucketName: String): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("policy", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "policy")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    public func setBucketQuotaImpl(setBucketQuotaRequest: SetBucketQuotaRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            setBucketQuotaRequest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("quota", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        //构造body内容
        var chirdElement = XmlElement(
            "StorageQuota",
            setBucketQuotaRequest.getBucketQuota().getOrThrow().getBucketQuota().toString()
        ).toString()
        var content = XmlElement("Quota", chirdElement).toString()
        //body长度
        var contentLength = content.size.toString()

        var body = RealRequestBody.create(MediaType.get("application/xml"), content)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header("Content-Type", "application/xml")
        requestbuilder.header("Content-Length", contentLength)

        //将body内容md5加密放在头里
        var md5Instance = MD5()
        var md5: Array<Byte> = digest(md5Instance, content)
        requestbuilder.header(CommonHeaders.CONTENT_MD5, md5.toString())

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, setBucketQuotaRequest.getBucketName(), "quota")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    public func getBucketPolicyImpl(bucketName: String): BucketPolicyResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("policy", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "policy")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var ret = BucketPolicyResponse(response.getBody().getOrThrow().getString())

        setHeadersAndStatus(ret, response, false)

        return ret
    }

    public func getBucketLocationImpl(bucketName: String): BucketLocationResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("location", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "location")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

         
        var handler = BucketLocationHandler()
        let xml = XmlParser(handler)
        xml.parse(response.getBody().getOrThrow().getString())
        var ret = BucketLocationResponse(handler.getLocation())
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    public func getBucketStorageInfoImpl(bucketName: String): BucketStorageInfo {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("storageinfo", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "storageinfo")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)
         
        var handler = BucketStorageInfoHandler()
        let xml = XmlParser(handler)
        xml.parse(response.getBody().getOrThrow().getString())

        var ret = handler.getStorageInfo()
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    public func getBucketQuotaImpl(bucketName: String): BucketQuota {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("quota", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "quota")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

         
        var handler = BucketQuotaHandler()
        let xml = XmlParser(handler)
        xml.parse(response.getBody().getOrThrow().getString())
        var ret = BucketQuota(handler.getQuota())
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    public func setBucketStorageImpl(resquest: SetBucketStoragePolicyRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            resquest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("storageClass", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        //构造body内容
        var content = XmlElement(
            "StorageClass",
            StorageClassEnum.getName(resquest.getBucketStorage().getOrThrow().getBucketStorageClass().getOrThrow())
        ).toString()
        //body长度
        var contentLength = content.size.toString()

        var body = RealRequestBody.create(MediaType.get("application/xml"), content)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header("Content-Type", "application/xml")
        requestbuilder.header("Content-Length", contentLength)

        //将body内容md5加密放在头里
        var md5Instance = MD5()
        var md5: Array<Byte> = digest(md5Instance, content)
        requestbuilder.header(CommonHeaders.CONTENT_MD5, md5.toString())

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, resquest.getBucketName(), "storageClass")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

         return build(response)
    }

    public func getBucketStoragePolicyImpl(bucketName: String): BucketStoragePolicyConfiguration {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))
        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("storageClass", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, "storageClass")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)
         
        var handler = BucketStoragePolicyHandler()
        let xml = XmlParser(handler)
        xml.parse(response.getBody().getOrThrow().getString())

        var ret = BucketStoragePolicyConfiguration(handler.getStorageClass().getOrThrow())
        setHeadersAndStatus(ret, response, false)

        return ret
    }

    //对象上传
    public func putObjectImpl(putObjectRequest: PutObjectRequest): ObsFSFile {
        var headers: HashMap<String, String> = HashMap<String, String>()
        var objectMetadata = RequestConvertor().transPutObjectRequest(putObjectRequest, headers)

        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            putObjectRequest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + putObjectRequest.getObjectKey())

        var body = RealRequestBody.create(Option<MediaType>.None, "")

        var contentType: String = ""

        if (objectMetadata.getContentType().isEmpty() &&
            (objectMetadata.getValue(CommonHeaders.CONTENT_TYPE) as String).isSome()) {
            contentType = (objectMetadata.getValue(CommonHeaders.CONTENT_TYPE) as String).getOrThrow()
        } else {
            contentType = objectMetadata.getContentType()
        }

        if (contentType.isEmpty()) {
            contentType = Mimetypes().getMimetype(putObjectRequest.getObjectKey()).getOrThrow()
        }

        //查看文件是否有值
        if (putObjectRequest.getFile().isSome()) {
            var fileinfo = putObjectRequest.getFile().getOrThrow().info
            var fileName = fileinfo.path.fileName
            contentType = Mimetypes().getMimetype(fileName.getOrThrow()).getOrThrow()
            body = RealRequestBody.create(MediaType.get(contentType), putObjectRequest.getFile().getOrThrow())
        } else if (putObjectRequest.getInput().isSome()) {
            var input = putObjectRequest.getInput().getOrThrow()
            var byte = Array<Byte>(4096, item: 0)
            let stream = ByteArrayStream()
            try {
                var rendNum = 0
                var isRead = true
                //首次读取
                var readFlag = true
                var progressManager = Option<ProgressManager>.None
                var progressInterval = 100 * 1024
                if (putObjectRequest.getProgressInterval() > 0) {
                    progressInterval = putObjectRequest.getProgressInterval()
                }
                while (isRead) {
                    rendNum = input.read(byte)
                    if (rendNum > 0) {
                        stream.write(byte.slice(0, rendNum))

                        //todo  如果有文件上传监听,进行配置
                        if (putObjectRequest.getProgressListener().isSome()) {
                            progressManager = SimpleProgressManager(
                                0,
                                0,
                                putObjectRequest.getProgressListener().getOrThrow(),
                                progressInterval
                            )
                            if (readFlag) {
                                readFlag = false
                                progressManager.getOrThrow().progressStart()
                            }
                            progressManager.getOrThrow().progressChanged(rendNum)
                        }
                    } else {
                        isRead = false
                        if (putObjectRequest.getProgressListener().isSome()) {
                            // 文件上传监听   文件读取完成了
                            progressManager.getOrThrow().progressEnd()
                        }
                    }
                }
            } catch (e: EOFException) {}
            body = RealRequestBody.create(MediaType.get(contentType), stream.readToEnd())
        } else {
            //  异常报错    文件和字节流都是空的
            LOGGER.error("input  and  file  is none")
        }

        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        //对象设置头,加密使用
        var contentLength = body.getContentLength()

        if (putObjectRequest.getUserHeaders().size > 0) {
            for ((k, v) in putObjectRequest.getUserHeaders()) {
                requestbuilder.header(k, v)
            }
        }

        var acl = putObjectRequest.getAcl()
        var isExtraAclPutRequired: Bool = false
        if (acl.isSome()) {
            isExtraAclPutRequired = !AclHeaderConvertor.prepareRESTHeaderAclForOBS(
                putObjectRequest.getBucketName(),
                headers,
                acl.getOrThrow()
            )
        }

        for ((k, v) in headers) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.CONTENT_TYPE, contentType)

        requestbuilder.header(CommonHeaders.CONTENT_LENGTH, contentLength.toString())
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        //元数据放入请求头
        renameMetadataKeys(putObjectRequest.getBucketName(), requestbuilder, headers, true)

        

        var fullUrl = "/" + putObjectRequest.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, putObjectRequest.getBucketName(), "")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)

        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var etag = ""
        if (response.getHeader(CommonHeaders.ETAG).isSome()) {
            etag = response.getHeader(CommonHeaders.ETAG).getOrThrow()
        }
        var version = ""
        if (response.getHeader("x-obs-version-id").isSome()) {
            version = response.getHeader("x-obs-version-id").getOrThrow()
        }
        var storage = Option<StorageClassEnum>.None
        if (response.getHeader("x-obs-storage-class").isSome()) {
            storage = StorageClassEnum.getCode(response.getHeader("x-obs-storage-class").getOrThrow()).getOrThrow()
        }

        var ret = ObsFSFile(
            putObjectRequest.getBucketName(),
            putObjectRequest.getObjectKey(),
            etag,
            version,
            storage,
            url
        )
        setHeadersAndStatus(ret, response, false)

        if (isExtraAclPutRequired && acl.isSome()) {
            LOGGER.info("Creating object with a non-canned ACL using REST, so an extra ACL Put is required")

            putAclImpl(
                putObjectRequest.getBucketName(),
                putObjectRequest.getObjectKey(),
                acl,
                "",
                false
            )
        }

        return ret
    }

    public func transGetObjectParams(request: GetObjectRequest, params: HashMap<String, String>) {
    

        if (request.getReplaceMetadata().isSome()) {
            if (!request.getReplaceMetadata().getOrThrow().getCacheControl().isEmpty()) {
                params.put(ObsRequestParams.RESPONSE_CACHE_CONTROL,
                    request.getReplaceMetadata().getOrThrow().getCacheControl())
            }
            if (!request.getReplaceMetadata().getOrThrow().getContentDisposition().isEmpty()) {
                params.put(ObsRequestParams.RESPONSE_CONTENT_DISPOSITION,
                    request.getReplaceMetadata().getOrThrow().getContentDisposition())
            }
            if (!request.getReplaceMetadata().getOrThrow().getContentEncoding().isEmpty()) {
                params.put(ObsRequestParams.RESPONSE_CONTENT_ENCODING,
                    request.getReplaceMetadata().getOrThrow().getContentEncoding())
            }
            if (!request.getReplaceMetadata().getOrThrow().getContentLanguage().isEmpty()) {
                params.put(ObsRequestParams.RESPONSE_CONTENT_LANGUAGE,
                    request.getReplaceMetadata().getOrThrow().getContentLanguage())
            }
            if (!request.getReplaceMetadata().getOrThrow().getContentType().isEmpty()) {
                params.put(ObsRequestParams.RESPONSE_CONTENT_TYPE,
                    request.getReplaceMetadata().getOrThrow().getContentType())
            }
            if (!request.getReplaceMetadata().getOrThrow().getExpires().isEmpty()) {
                params.put(ObsRequestParams.RESPONSE_EXPIRES, request.getReplaceMetadata().getOrThrow().getExpires())
            }
        }
        if (!request.getImageProcess().isEmpty()) {
            params.put(ObsRequestParams.X_IMAGE_PROCESS, request.getImageProcess())
        }
        if (!request.getVersionId().isEmpty()) {
            params.put(ObsRequestParams.VERSION_ID, request.getVersionId())
        }
        if (request.getCacheOption().isSome()) {
            var cacheControl = CacheOptionEnum.getName(request.getCacheOption().getOrThrow()) + ", ttl=" +
                request.getTtl().toString()
            params.put(ObsRequestParams.X_CACHE_CONTROL, cacheControl)
        }
    }

    //对象下载
    public func getObjectImpl(getObjectRequest: GetObjectRequest): ObsObject {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            getObjectRequest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + getObjectRequest.getObjectKey())
        var requestParameters: HashMap<String, String> = HashMap<String, String>()
        if (!getObjectRequest.getVersionId().isEmpty()) {
            requestParameters.put(ObsRequestParams.VERSION_ID, getObjectRequest.getVersionId())
        }

        //重写请求头
        transGetObjectParams(getObjectRequest, requestParameters)

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)
        var body = RealRequestBody.create(Option<MediaType>.None, "")

        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        //范围下载
        if (getObjectRequest.rangeStart.isSome() && getObjectRequest.rangeEnd.isSome()) {
            var rangeStart = getObjectRequest.rangeStart.getOrThrow().toString()
            var rangeEnd = getObjectRequest.rangeEnd.getOrThrow().toString()
            requestbuilder.header(CommonHeaders.RANGE, "bytes=" + rangeStart + "-" + rangeEnd)
            LOGGER.info("range info  == " + "bytes=" + rangeStart + "-" + rangeEnd)
        }

        //下载限制条件
        var hearders: Map<String, String> = HashMap<String, String>()
        RequestConvertor().transSseCHeaders(getObjectRequest.getSseCHeader(), hearders)
        RequestConvertor().transConditionGetObjectHeaders(getObjectRequest, hearders)

        for ((k, v) in hearders) {
            requestbuilder.header(k, v)
        }

        //对象设置头,加密使用
        if (getObjectRequest.getUserHeaders().size > 0) {
            for ((k, v) in getObjectRequest.getUserHeaders()) {
                requestbuilder.header(k, v)
            }
        }
        requestbuilder.header(CommonHeaders.ACCETP_ENCODING, "identity")
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = ""
        if (urlArray.size >= 2) {
            queryString = urlArray[1]
        }

        var fullUrl = "/" + getObjectRequest.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, getObjectRequest.getBucketName(), queryString)
        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        var response: Response = call.execute()

        var responseCode = response.getCode()

        RestUtils.checkResponse(responseCode, response)

        var objMetadata: ObsFSAttribute = this.getObsFSAttributeFromResponse(
            getObjectRequest.getBucketName(),
            response,
            getObjectRequest.isEncodeHeaders()
        )

        //获取返回体,将返回体数据读取到字节流数组中返回给调用方,不关闭流

        var source = response.getBody().getOrThrow().getSource()
        let stream = ByteArrayStream()
        try (r = source) {
            var isread = true
            var readNum = 0
            //首次读取
            var readFlag = true
            var progressManager = Option<ProgressManager>.None
            var progressInterval = 100 * 1024
            if (getObjectRequest.getProgressInterval() > 0) {
                progressInterval = getObjectRequest.getProgressInterval()
            }
            while (isread) {
                readNum = source.read(stream, 4096)
                if (readNum > 0) {
                    //todo  如果有文件下载监听,进行配置
                    if (getObjectRequest.getProgressListener().isSome()) {
                        progressManager = SimpleProgressManager(
                            0,
                            0,
                            getObjectRequest.getProgressListener().getOrThrow(),
                            progressInterval
                        )
                        if (readFlag) {
                            readFlag = false
                            progressManager.getOrThrow().progressStart()
                        }
                        progressManager.getOrThrow().progressChanged(readNum)
                    }
                } else {
                    isread = false
                    if (getObjectRequest.getProgressListener().isSome()) {
                        //todo  文件下载监听   文件读取完成了
                        progressManager.getOrThrow().progressEnd()
                    }
                }
            }
        } catch (e: EOFException) {
            throw e
        }
        var obsObject = ObsObject()
        obsObject.setObjectKey(getObjectRequest.getObjectKey())
        obsObject.setBucketName(getObjectRequest.getBucketName())
        obsObject.setMetadata(objMetadata)
        obsObject.setInputStream(stream)

        return obsObject
    }

    //对象元数据设置
    public func setObjectMetadataImpl(setObjectMetadataRequest: SetObjectMetadataRequest): ObsFSAttribute {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            setObjectMetadataRequest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + setObjectMetadataRequest.getObjectKey())
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("metadata", "")
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        //元数据参数组装
        var headers = RequestConvertor().transSetObjectMetadataRequest(setObjectMetadataRequest)
        //元数据放入请求头
        renameMetadataKeys(setObjectMetadataRequest.getBucketName(), requestbuilder, headers, true)

        var userHeaders = setObjectMetadataRequest.getUserHeaders()
        for ((k, v) in userHeaders) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/" + setObjectMetadataRequest.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, setObjectMetadataRequest.getBucketName(), "metadata")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var objMetadata = getObsFSAttributeFromResponse(
            setObjectMetadataRequest.getBucketName(),
            response,
            true
        )
        return objMetadata
    }

    public func getObjectMetadataImpl(request: GetObjectMetadataRequest): ObsFSAttribute {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())
        var requestParameters: Map<String, String> = HashMap<String, String>()
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "head", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), "")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "HEAD", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var objMetadata = getObsFSAttributeFromResponse(request.getBucketName(), response, true)

        return objMetadata
    }

    protected func getObsFSAttributeFromResponse(bucketName: String, response: Response, needDecode: Bool) {
        var lastModifiedDate = Option<DateTime>.None
        var lastModified = response.getHeader(CommonHeaders.LAST_MODIFIED)
        LOGGER.info(bucketName)
        if (lastModified.isSome()) {
            try {
                lastModifiedDate = ServiceUtils.parseRfc822Date(lastModified.getOrThrow())
            } catch (e: Exception) {
                LOGGER.error("Response last-modified is not well-format")
            }
        }
        var objMetadata: ObsFSAttribute = ObsFSAttribute()
        objMetadata.setLastModified(lastModifiedDate)
        if (response.getHeader(CommonHeaders.CONTENT_ENCODING).isSome()) {
            objMetadata.setContentEncoding(response.getHeader(CommonHeaders.CONTENT_ENCODING).getOrThrow())
        }

        if (response.getHeader(CommonHeaders.CONTENT_TYPE).isSome()) {
            objMetadata.setContentType(response.getHeader(CommonHeaders.CONTENT_TYPE).getOrThrow())
        }

        if (response.getHeader(CommonHeaders.CONTENT_DISPOSITION).isSome()) {
            objMetadata.setContentDisposition(response.getHeader(CommonHeaders.CONTENT_DISPOSITION).getOrThrow())
        }

        if (response.getHeader(CommonHeaders.CONTENT_LANGUAGE).isSome()) {
            objMetadata.setContentLanguage(response.getHeader(CommonHeaders.CONTENT_LANGUAGE).getOrThrow())
        }

        if (response.getHeader(CommonHeaders.CACHE_CONTROL).isSome()) {
            objMetadata.setCacheControl(response.getHeader(CommonHeaders.CACHE_CONTROL).getOrThrow())
        }

        if (response.getHeader(CommonHeaders.EXPIRES).isSome()) {
            objMetadata.setExpires(response.getHeader(CommonHeaders.EXPIRES).getOrThrow())
        }

        if (response.getHeader(CommonHeaders.HASH_CRC64ECMA).isSome()) {
            objMetadata.setCrc64(response.getHeader(CommonHeaders.HASH_CRC64ECMA).getOrThrow())
        }

        var contentLength: String = ""
        if (response.getHeader(CommonHeaders.CONTENT_LENGTH).isSome()) {
            contentLength = response.getHeader(CommonHeaders.CONTENT_LENGTH).getOrThrow()
        }
        if (!contentLength.isEmpty()) {
            try {
                objMetadata.setContentLength(Int64.parse(contentLength))
            } catch (e: Exception) {
                LOGGER.error("Response content-length is not well-format")
            }
        }
        var fsMode = response.getHeader("x-obs-mode")
        if (fsMode.isSome()) {
            objMetadata.setMode(Int64.parse(fsMode.getOrThrow()))
        }
        if (response.getHeader("x-obs-website-redirect-location").isSome()) {
            objMetadata.setWebSiteRedirectLocation(response.getHeader("x-obs-website-redirect-location").getOrThrow())
        }

        if (response.getHeader("x-obs-storage-class").isSome()) {
            objMetadata.setObjectStorageClass(
                StorageClassEnum.getCode(response.getHeader("x-obs-storage-class").getOrThrow()).getOrThrow())
        }

        var etag = response.getHeader(CommonHeaders.ETAG)
        objMetadata.setEtag(etag)
        if (etag.isSome() && !etag.getOrThrow().contains("-")) {
            var md5 = etag.getOrThrow()

            if (md5.startsWith("\"")) {
                md5 = md5[Range(1, md5.size - 1, 1, true, false, false)]
            }

            if (md5.endsWith("\"")) {
                md5 = md5[Range(0, md5.size - 2, 1, true, true, true)]
            }

            try {
                objMetadata.setContentMd5(toBase64String(fromHexString(md5).getOrThrow()))
            } catch (e: Exception) {
                LOGGER.error("toBase64  error ")
            }
        }
        if (response.getHeader("x-obs-object-type").isSome()) {
            objMetadata.setAppendable(response.getHeader("x-obs-object-type").getOrThrow() == "Appendable")
        }
        var nextPosition: String = "-1"
        if (response.getHeader("x-obs-next-append-position").isSome()) {
            nextPosition = response.getHeader("x-obs-next-append-position").getOrThrow()
        }
        objMetadata.setNextPosition(Int64.parse(nextPosition))
        if (objMetadata.getNextPosition() == -1) {
            var length = "-1"
            if (response.getHeader(CommonHeaders.CONTENT_LENGTH).isSome()) {
                length = response.getHeader(CommonHeaders.CONTENT_LENGTH).getOrThrow()
            }
            objMetadata.setNextPosition(Int64.parse(length))
        }
        setHeadersAndStatus(objMetadata, response, needDecode)
        objMetadata.setUserMetadata(
            ServiceUtils.cleanUserMetadata(objMetadata.getOriginalHeaders().getOrThrow(), needDecode))
        return objMetadata
    }

    //设置对象acl
    public func setObjectAclImpl(request: SetObjectAclRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )

        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("acl", "")
        if (!request.getVersionId().isEmpty()) {
            requestParameters.put(ObsRequestParams.VERSION_ID, request.getVersionId())
        }
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")

        var map = HashMap<String, String>()
        map.put(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)

        //判断是通过对象acl设置还是通过xml设置acl
        var aclHeader = AbstractAuthentication.prepareRESTHeaderAclForOBSObject(
            request.getBucketName(),
            map,
            request.getAcl().getOrThrow()
        )
        if (!aclHeader) {
            //使用xml进行设置acl
            var xml = ObsConvertor.transAccessControlList(request.getAcl().getOrThrow(), false)
            map.put(CommonHeaders.CONTENT_LENGTH, xml.size.toString())
            var md5Instance = MD5()
            var md: Array<Byte> = digest(md5Instance, xml)
            map.put(CommonHeaders.CONTENT_MD5, toHexString(md))
            body = RealRequestBody.create(MediaType.parse("application/xml"), xml)
        }

        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        for ((k, v) in map) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    public func getObjectAclImpl(getObjectAclRequest: GetObjectAclRequest): Option<AccessControlList> {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(getObjectAclRequest.getBucketName(), false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))

        var url = ObsUtil.addProtocol(hostName, true, "/" + getObjectAclRequest.getObjectKey())
        var requestParameters: Map<String, String> = HashMap<String, String>()
        requestParameters.put("acl", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/" + getObjectAclRequest.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, getObjectAclRequest.getBucketName(), "acl")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var accessControlListHandler = AccessControlListHandler()

        let xml = XmlParser(accessControlListHandler)
        xml.parse(response.getBody().getOrThrow().getString())
        var ret = accessControlListHandler.getAccessControlList()

        if (ret.isSome()) {
            setHeadersAndStatus(ret.getOrThrow(), response, false)
        }

        return ret
    }

    //列取对象
    public func listObjectsImpl(listObjectsRequest: ListObjectsRequest): ObjectListing {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            listObjectsRequest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )

        var url = ObsUtil.addProtocol(hostName, true, "/")
        var requestParameters: Map<String, String> = HashMap<String, String>()

        if (!listObjectsRequest.getPrefix().isEmpty()) {
            requestParameters.put(ObsRequestParams.PREFIX, listObjectsRequest.getPrefix())
        }
        if (!listObjectsRequest.getDelimiter().isEmpty()) {
            requestParameters.put(ObsRequestParams.DELIMITER, listObjectsRequest.getDelimiter())
        }
        if (listObjectsRequest.getMaxKeys() > 0) {
            requestParameters.put(ObsRequestParams.MAX_KEYS, listObjectsRequest.getMaxKeys().toString())
        }
        if (!listObjectsRequest.getMarker().isEmpty()) {
            requestParameters.put(ObsRequestParams.MARKER, listObjectsRequest.getMarker())
        }
        if (!listObjectsRequest.getEncodingType().isEmpty()) {
            requestParameters.put(ObsRequestParams.ENCODING_TYPE, listObjectsRequest.getEncodingType())
        }

        if (listObjectsRequest.getListTimeout() > 0) {
            requestbuilder.header("x-obs-list-timeout", listObjectsRequest.getListTimeout().toString())
        }

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, listObjectsRequest.getBucketName(), "")

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var listObjectsHandler = ListObjectsHandler()

        let xml = XmlParser(listObjectsHandler)
        xml.parse(response.getBody().getOrThrow().getString())
        listObjectsHandler.getObjects()

        var objectListing = ObjectListing()

        objectListing.setObjectSummaries(listObjectsHandler.getObjects())
        objectListing.setCommonPrefixes(listObjectsHandler.getCommonPrefixes())
        objectListing.setBucketName(listObjectsHandler.getBucketName())
        objectListing.setTruncated(listObjectsHandler.isListingTruncated())
        objectListing.setPrefix(listObjectsHandler.getRequestPrefix())
        objectListing.setMarker(listObjectsHandler.getRequestMarker())
        objectListing.setMaxKeys(listObjectsHandler.getRequestMaxKeys())
        objectListing.setDelimiter(listObjectsHandler.getRequestDelimiter())
        objectListing.setNextMarker(listObjectsHandler.getNextMarker())
        objectListing.setLocation(response.getHeader("x-obs-bucket-location").getOrThrow())
        objectListing.setExtendCommonPrefixes(listObjectsHandler.getExtendCommonPrefixes())

        setHeadersAndStatus(objectListing, response, false)
        return objectListing
    }

    public func deleteObjectImpl(request: DeleteObjectRequest): DeleteObjectResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )

        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        var requestParameters: Map<String, String> = HashMap<String, String>()

        if (!request.getVersionId().isEmpty()) {
            requestParameters.put(ObsRequestParams.VERSION_ID, request.getVersionId())
        }
        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = ""
        if (urlArray.size > 1) {
            queryString = urlArray[1]
        }
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var deleteMarker = false
        var versiion = ""

        if (response.getHeader("x-obs-delete-marker").isSome()) {
            deleteMarker = Bool.parse(response.getHeader("x-obs-delete-marker").getOrThrow())
        }

        if (response.getHeader("x-obs-version-id").isSome()) {
            versiion = response.getHeader("x-obs-version-id").getOrThrow().toString()
        }

        var ret = DeleteObjectResult(deleteMarker, request.getObjectKey(), versiion)


        setHeadersAndStatus(ret, response, false)

        return ret
    }

    public func doesObjectExistImpl(bucketName: String, objectKey: String): Bool {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(bucketName, false, ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow()))

        var url = ObsUtil.addProtocol(hostName, true, "/" + objectKey)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "head", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = ""
        if (urlArray.size > 1) {
            queryString = urlArray[1]
        }
        var fullUrl = "/" + objectKey
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "HEAD", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        if (response.getCode() == 200) {
            return true
        } else {
            return false
        }
    }

    public func listVersionsImpl(request: ListVersionsRequest): ListVersionsResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )

        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()
        var headers: Map<String, String> = HashMap<String, String>()

        RequestConvertor().transListVersionsRequest(request, requestParameters, headers)

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        for ((k, v) in headers) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        

        var urlArray = url.split("?")
        var queryString = ""
        if (urlArray.size > 1) {
            queryString = urlArray[1]
        }
        var fullUrl = "/"

        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var listVersionsHandler = ListVersionsHandler()

        let xml = XmlParser(listVersionsHandler)
        xml.parse(response.getBody().getOrThrow().getString())
        var ret = ListVersionsResult()

        ret.setBucketName(listVersionsHandler.getBucketName())
        ret.setPrefix(request.getPrefix())
        ret.setKeyMarker(request.getKeyMarker())
        ret.setNextKeyMarker(listVersionsHandler.getNextKeyMarker())
        ret.setVersionIdMarker(request.getVersionIdMarker())
        ret.setNextVersionIdMarker(listVersionsHandler.getNextVersionIdMarker())
        ret.setMaxKeys(listVersionsHandler.getRequestMaxKeys().toString())
        ret.setIsTruncated(listVersionsHandler.isListingTruncated())
        ret.setVersions(listVersionsHandler.getItems())
        ret.setCommonPrefixes(listVersionsHandler.getCommonPrefixes())
        ret.setLocation(response.getHeader("x-obs-bucket-location") ?? "")
        ret.setDelimiter(request.getDelimiter())

        setHeadersAndStatus(ret, response, false)
        return ret
    }

    public func deleteObjectsImpl(deleteRequest: DeleteObjectsRequest): DeleteObjectsResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            deleteRequest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("delete", "")
        var xml = ObsConvertor.transKeyAndVersion(
            deleteRequest.getKeyAndVersions(),
            deleteRequest.isQuiet(),
            deleteRequest.getEncodingType()
        )

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "post", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_LENGTH, xml.size.toString())
        var md5Instance = MD5()
        var md: Array<Byte> = digest(md5Instance, xml)
        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(md))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var queryString = "delete"
        var fullUrl = "/"

        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, deleteRequest.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "POST", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var deleteObjectsHandler = DeleteObjectsHandler()

        let xmlres = XmlParser(deleteObjectsHandler)
        xmlres.parse(response.getBody().getOrThrow().getString())

        var ret = deleteObjectsHandler.getMultipleDeleteResult()
        if (ret.isNone()) {
            ret = DeleteObjectsResult()
        }

        setHeadersAndStatus(ret.getOrThrow(), response, false)
        return ret.getOrThrow()
    }

    //对象复制
    public func copyObjectImpl(request: CopyObjectRequest): CopyObjectResult {
        var hearders = RequestConvertor().transCopyObjectRequest(request)

        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getDestinationBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getDestinationObjectKey())

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        for ((k, v) in hearders) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var queryString = ""
        var fullUrl = "/" + request.getDestinationObjectKey()

        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getDestinationBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = CopyObjectResultHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())

        var ret = CopyObjectResult(
            handler.getETag(),
            handler.getLastModified().getOrThrow(),
            response.getHeader("x-obs-version-id") ?? "",
            response.getHeader("x-obs-copy-source-version-id") ?? "",
            StorageClassEnum.getCode(response.getHeader("x-obs-storage-class") ?? "")
        )

        setHeadersAndStatus(ret, response, false)

        //判断acl
        var acl = request.getAcl()
        if (acl.isNone()) {
            return ret
        }

        var isExtraAclPutRequired: Bool = !AclHeaderConvertor.prepareRESTHeaderAclForOBS(
            request.getBucketName(),
            hearders,
            acl.getOrThrow()
        )

        if (isExtraAclPutRequired && acl.isSome()) {
            LOGGER.info("Creating object with a non-canned ACL using REST, so an extra ACL Put is required")

            putAclImpl(
                request.getDestinationBucketName(),
                request.getDestinationObjectKey(),
                acl,
                "",
                false
            )
        }

        return ret
    }

    protected func putAclImpl(
        bucketName: String,
        objectKey: String,
        acl: Option<AccessControlList>,
        versionId: String,
        isRequesterPays: Bool
    ) {
        if (acl.isSome()) {
            let requestbuilder: RequestBuilder = Request.builder()
            var hostName = ObsUtil.getHostName(
                bucketName,
                false,
                ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
            )
            var url = ObsUtil.addProtocol(hostName, true, "/" + objectKey)

            var requestParameters: Map<String, String> = HashMap<String, String>()

            requestParameters.put("acl", "")
            if (!versionId.isEmpty()) {
                requestParameters.put("versionId", versionId)
            }
            url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

            var xml: String = ObsConvertor.transAccessControlList(acl.getOrThrow(), objectKey.isEmpty())

            var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
            //请求设置url和body
            ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

            requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
            requestbuilder.header(CommonHeaders.CONTENT_LENGTH, xml.size.toString())
            requestbuilder.header(CommonHeaders.CONTENT_MD5, digest(MD5(), xml).toString())
            if (isRequesterPays) {
                requestbuilder.header("x-obs-request-payer", "requester")
            }
            requestbuilder.header(CommonHeaders.HOST, hostName)
            requestbuilder.header("Date", ObsUtil.getNowTime())

            
            var queryString = "acl"
            var fullUrl = "/" + objectKey
            var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, bucketName, queryString)

            //签名
            var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
            requestbuilder.header(
                CommonHeaders.AUTHORIZATION,
                "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
            )
            requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)
            let newrequest = requestbuilder.build()
            let call = httpClient.newCall(newrequest)
            let response = call.execute()
            var responseCode = response.getCode()
            RestUtils.checkResponse(responseCode, response)
        }
    }

    public func createTemporarySignatureResponse(request: AbstractTemporarySignatureRequest): TemporarySignatureResponse {
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName + ":443", true, "/" + request.getObjectKey() + "?")

        //添加权限
        if (request.getSpecialParam().isSome()) {
            match (request.getSpecialParam().getOrThrow()) {
                case SpecialParamEnum.STORAGECLASS => request.setSpecialParam(SpecialParamEnum.STORAGECLASS)
                case SpecialParamEnum.STORAGEPOLICY => request.setSpecialParam(SpecialParamEnum.STORAGECLASS)
                case _ => LOGGER.info("")
            }

            url += SpecialParamEnum.getName(request.getSpecialParam().getOrThrow()) + "&"
        }

        //添加key值
        url += "AccessKeyId=" + ak.getOrThrow()

        //添加失效时间

        var expire = request.getExpires()
        expire += DateTime.now().toUnixTimeStamp().toSeconds()
        url += "&Expires=" + expire.toString()

        //添加请求参数
        url = ObsUtil.addRequestParametersToUrlPath(url, request.getQueryParams().getOrThrow(), false)
        var headers: HashMap<String, String> = HashMap<String, String>()
        headers.putAll(request.getHeaders().getOrThrow())
        headers.put(CommonHeaders.HOST, hostName)

        
        var urlArray = url.split("?")
        var queryString = ""
        if (urlArray.size > 1) {
            queryString = urlArray[1]
        }
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)
        //签名
      
        var method = HttpMethodEnum.getName(request.getMethod().getOrThrow()).toAsciiUpper()
        var shaStr = AbstractAuthentication.makeServiceCanonicalStringBysignture(headers, method, signUrl, expire)
        var signature = ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        signature = signature.replace("\\+", "%2B")
        signature = signature.replace("=", "%3D")
        signature = signature.replace("/", "%2F")
        signature = signature.replace("\\/", "%2F")
        url += "&Signature=" + signature
        var temporarySignatureResponse = TemporarySignatureResponse(url)
        temporarySignatureResponse.getActualSignedRequestHeaders().getOrThrow().putAll(headers)

        return temporarySignatureResponse
    }

    //并行文件系统修改对象内容
    public func modifyObjectImpl(request: ModifyObjectRequest): ModifyObjectResult {
        var hearders = HashMap<String, String>()

        var ret = RequestConvertor().transModifyObjectRequest(request, hearders, ak, sk, endPoint)

        var acl = request.getAcl()
        var isExtraAclPutRequired: Bool = false
        if (acl.isSome()) {
            isExtraAclPutRequired = !AclHeaderConvertor.prepareRESTHeaderAclForOBS(
                request.getBucketName(),
                hearders,
                acl.getOrThrow()
            )
        }

        if (isExtraAclPutRequired && acl.isSome()) {
            LOGGER.info("Creating object with a non-canned ACL using REST, so an extra ACL Put is required")

            putAclImpl(
                request.getBucketName(),
                request.getObjectKey(),
                acl,
                "",
                false
            )
        }

        return ret
    }

    //并行文件系统修改对象名
    public func renameObjectImpl(request: RenameObjectRequest): RenameObjectResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("rename", "")
        requestParameters.put("name", request.getNewObjectKey())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "post", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "POST", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var ret = RenameObjectResult()

        setHeadersAndStatus(ret, response, false)

        return ret
    }

    //并行文件系统截断对象
    public func truncateObjectImpl(request: TruncateObjectRequest): TruncateObjectResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("truncate", "")
        requestParameters.put("length", request.getNewLength().toString())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

    
        var ret = TruncateObjectResult()

        setHeadersAndStatus(ret, response, false)

        return ret
    }

    //设置桶清单规则
    public func setInventoryConfigurationImpl(request: SetInventoryConfigurationRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("inventory", "")
        requestParameters.put("id", request.getInventoryConfiguration().getOrThrow().getConfigurationId())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transBucketInventoryConfiguration(request.getInventoryConfiguration().getOrThrow())

        var body = RealRequestBody.create(MediaType.get("text/plain"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_TEXT_PLAIN)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //获取桶清单规则
    public func getInventoryConfigurationImpl(request: GetInventoryConfigurationRequest): GetInventoryConfigurationResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("inventory", "")
        requestParameters.put("id", request.getConfigurationId())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_TEXT_PLAIN)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = InventoryConfigurationsHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())

        var ret = GetInventoryConfigurationResult()

        ret.setInventoryConfiguration(handler.getInventoryConfigurations().get(0).getOrThrow())

        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //列举桶清单规则
    public func listInventoryConfigurationImpl(request: ListInventoryConfigurationRequest): ListInventoryConfigurationResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("inventory", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_TEXT_PLAIN)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = InventoryConfigurationsHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())

        var ret = ListInventoryConfigurationResult()

        ret.setInventoryConfigurations(handler.getInventoryConfigurations())

        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //删除桶清单规则
    public func deleteInventoryConfigurationImpl(request: DeleteInventoryConfigurationRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("inventory", "")
        requestParameters.put("id", request.getConfigurationId())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_TEXT_PLAIN)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //设置桶生命周期规则
    public func setBucketLifecycleConfigurationImpl(request: SetBucketLifecycleRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("lifecycle", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transLifecycleConfiguration(request.getLifecycleConfig().getOrThrow())
        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(digest(MD5(), xml)))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

    

        return build(response)
    }

    //获取桶生命周期规则
    public func getBucketLifecycleConfigurationImpl(request: BaseBucketRequest): LifecycleConfiguration {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("lifecycle", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = BucketLifecycleConfigurationHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())
        var ret = handler.getLifecycleConfig()
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //删除桶生命周期规则
    public func deleteBucketLifecycleConfigurationImpl(request: BaseBucketRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("lifecycle", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //设置多版本状态
    public func setBucketVersioningImpl(request: SetBucketVersioningRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("versioning", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transVersioningConfiguration(
            request.getBucketName(),
            VersioningStatusEnum.getName(request.getStatus().getOrThrow())
        )

        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(digest(MD5(), xml)))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //获取桶多版本状态
    public func getBucketVersioningImpl(request: BaseBucketRequest): BucketVersioningConfiguration {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("versioning", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = BucketVersioningHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())
        var ret = handler.getVersioningStatus().getOrThrow()
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //获取多版本对象
    public func getObjectByVersion(getObjectRequest: GetObjectRequest) {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            getObjectRequest.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + getObjectRequest.getObjectKey())
        var requestParameters: Map<String, String> = HashMap<String, String>()
        //版本对象下载
        requestParameters.put("versionId", getObjectRequest.getVersionId())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")

        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        //范围下载
        if (getObjectRequest.rangeStart.isSome() && getObjectRequest.rangeEnd.isSome()) {
            var rangeStart = getObjectRequest.rangeStart.getOrThrow().toString()
            var rangeEnd = getObjectRequest.rangeEnd.getOrThrow().toString()
            requestbuilder.header(CommonHeaders.RANGE, "bytes=" + rangeStart + "-" + rangeEnd)
        }

        var headers = HashMap<String, String>()
        RequestConvertor().transSseCHeaders(getObjectRequest.getSseCHeader(), headers)
        for ((k, v) in headers) {
            requestbuilder.header(k, v)
        }
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var queryString = ""
        var urlArray = url.split("?")
        if (urlArray.size > 1) {
            queryString = urlArray[1]
        }

        var fullUrl = "/" + getObjectRequest.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, getObjectRequest.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response: Response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        //获取返回体,将返回体数据读取到字节流数组中返回给调用方,不关闭流
        var source = response.getBody().getOrThrow().getSource()
        let stream = ByteArrayStream()
        try (r = source) {
            var isread = true
            var readNum = 0
            //首次读取
            var readFlag = false
            var progressManager = Option<ProgressManager>.None
            var progressInterval = 100 * 1024
            if (getObjectRequest.getProgressInterval() > 0) {
                progressInterval = getObjectRequest.getProgressInterval()
            }
            while (isread) {
                readNum = source.read(stream, 4096)
                if (readNum > 0) {
                    //todo  如果有文件下载监听,进行配置
                    if (getObjectRequest.getProgressListener().isSome()) {
                        progressManager = SimpleProgressManager(
                            0,
                            0,
                            getObjectRequest.getProgressListener().getOrThrow(),
                            progressInterval
                        )
                        if (!readFlag) {
                            readFlag = true
                            progressManager.getOrThrow().progressStart()
                        }
                        progressManager.getOrThrow().progressChanged(readNum)
                    }
                } else {
                    isread = false
                    if (getObjectRequest.getProgressListener().isSome()) {
                        //todo  文件下载监听   文件读取完成了
                        progressManager.getOrThrow().progressEnd()
                    }
                }
            }
        } catch (e: EOFException) {}
        var obsObject = ObsObject()

        obsObject.setInputStream(stream)

        return obsObject
    }

    //恢复多版本归档对象
    public func restoreObjectImpl(request: RestoreObjectRequest): RestoreObjectResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("restore", "")
        if (!request.getVersionId().isEmpty()) {
            requestParameters.put("versionId", request.getVersionId())
        }

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transRestoreObjectRequest(request)

        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "post", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(digest(MD5(), xml)))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "POST", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var ret = RestoreObjectResult(
            request.getBucketName(),
            request.getObjectKey(),
            request.getVersionId()
        )
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //设置跨资源共享
    public func setBucketCorsImpl(request: SetBucketCorsRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("cors", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transBucketCors(request.getBucketCors().getOrThrow())
        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(digest(MD5(), xml)))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        requestbuilder.header(CommonHeaders.CONTENT_LENGTH, xml.size.toString())
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //获取跨资源共享规则
    public func getBucketCorsImpl(request: BaseBucketRequest): BucketCors {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("cors", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = BucketCorsHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())
        var ret = handler.getConfiguration()
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //删除跨资源共享规则  
    public func deleteBucketCorsImpl(request: BaseBucketRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("cors", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //设置桶日志规则
    public func setBucketLoggingConfigurationImpl(request: SetBucketLoggingRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("logging", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transBucketLoggingConfiguration(request.getLoggingConfiguration().getOrThrow())
   
        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(digest(MD5(), xml)))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //获取通日志规则
    public func getBucketLoggingConfigurationImpl(request: BaseBucketRequest): BucketLoggingConfiguration {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("logging", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = BucketLoggingHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())
        var ret = handler.getBucketLoggingStatus()
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //设置托管配置
    public func setBucketWebsiteConfigurationImpl(request: SetBucketWebsiteRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("website", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transWebsiteConfiguration(request.getWebsiteConfig().getOrThrow())
        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(digest(MD5(), xml)))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //获取托管配置
    public func getBucketWebsiteConfigurationImpl(request: BaseBucketRequest): WebsiteConfiguration {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("website", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = BucketWebsiteConfigurationHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())
        var ret = handler.getWebsiteConfig()
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //删除托管规则
    public func deleteBucketWebsiteConfigurationImpl(request: BaseBucketRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("website", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //设置桶标签
    public func setBucketTaggingImpl(request: SetBucketTaggingRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("tagging", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transBucketTagInfo(request.getBucketTagInfo().getOrThrow())

        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(digest(MD5(), xml)))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //获取桶标签
    public func getBucketTaggingImpl(request: BaseBucketRequest): BucketTagInfo {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("tagging", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = BucketTagInfoHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())
        var ret = handler.getBucketTagInfo()
        setHeadersAndStatus(ret, response, false)
        return ret
    }

    //删除桶标签
    public func deleteBucketTaggingImpl(request: BaseBucketRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("tagging", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //追加上传
    public func appendObjectImpl(request: AppendObjectRequest): AppendObjectResult {
        var hearders = HashMap<String, String>()

        var ret = RequestConvertor().transAppendObjectRequest(request, hearders, ak, sk, endPoint)

        var acl = request.getAcl()
        var isExtraAclPutRequired: Bool = false
        if (acl.isSome()) {
            isExtraAclPutRequired = !AclHeaderConvertor.prepareRESTHeaderAclForOBS(
                request.getBucketName(),
                hearders,
                acl.getOrThrow()
            )
        }

        if (isExtraAclPutRequired && acl.isSome()) {
            LOGGER.info("Creating object with a non-canned ACL using REST, so an extra ACL Put is required")

            putAclImpl(
                request.getBucketName(),
                request.getObjectKey(),
                acl,
                "",
                false
            )
        }

        return ret
    }

    //初始化上传任务
    public func initiateMultipartUploadImpl(request: InitiateMultipartUploadRequest): InitiateMultipartUploadResult {
        var requestParameters: HashMap<String, String> = HashMap<String, String>()
        var headers: HashMap<String, String> = HashMap<String, String>()
        RequestConvertor().transInitiateMultipartUploadRequest(request, requestParameters, headers)

        if (request.getAcl().isSome()) {
            AclHeaderConvertor.prepareRESTHeaderAclForOBS(
                request.getBucketName(),
                headers,
                request.getAcl().getOrThrow()
            )
        }
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "post", requestbuilder)

        for ((k, v) in headers) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "POST", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = InitiateMultipartUploadHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())
        var ret = handler.getInitiateMultipartUploadResult()
        setHeadersAndStatus(ret, response, false)

        return ret
    }

    //上传段
    public func uploadPartImpl(request: UploadPartRequest): UploadPartResult {
        var requestParameters: HashMap<String, String> = HashMap<String, String>()
        var headers: HashMap<String, String> = HashMap<String, String>()
       RequestConvertor().transUploadPartRequest(request, requestParameters, headers)

        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")

        var contentType = headers.get(CommonHeaders.CONTENT_TYPE).getOrThrow()

        //查看文件是否有值
        if (request.getInput().isSome()) {
            var input = request.getInput().getOrThrow()
            var byte = Array<Byte>(4096, item: 0)
            let stream = ByteArrayStream()
            try {
                var rendNum = 0
                var isRead = true
                //首次读取
                var readFlag = true
                var progressManager = Option<ProgressManager>.None
                var progressInterval = 100 * 1024
                if (request.getProgressInterval() > 0) {
                    progressInterval = request.getProgressInterval()
                }
                while (isRead) {
                    rendNum = input.read(byte)
                    if (rendNum > 0) {
                        stream.write(byte.slice(0, rendNum))

                        //todo  如果有文件上传监听,进行配置
                        if (request.getProgressListener().isSome()) {
                            progressManager = SimpleProgressManager(
                                0,
                                0,
                                request.getProgressListener().getOrThrow(),
                                progressInterval
                            )
                            if (readFlag) {
                                readFlag = false
                                progressManager.getOrThrow().progressStart()
                            }
                            progressManager.getOrThrow().progressChanged(rendNum)
                        }
                    } else {
                        isRead = false
                        if (request.getProgressListener().isSome()) {
                            // 文件上传监听   文件读取完成了
                            progressManager.getOrThrow().progressEnd()
                        }
                    }
                }
            } catch (e: EOFException) {}
            body = RealRequestBody.create(MediaType.get(contentType), stream.readToEnd())
        } else {
            //  异常报错    文件和字节流都是空的
            LOGGER.error("文件和字节流都是空的")
        }

        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        //对象设置头,加密使用
        if (request.getUserHeaders().size > 0) {
            for ((k, v) in request.getUserHeaders()) {
                requestbuilder.header(k, v)
            }
        }
        //请求头
        for ((k, v) in headers) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()

        let call = httpClient.newCall(newrequest)

        let response = call.execute()
        var responseCode = response.getCode()
        LOGGER.info("uploadpart  code   = ${responseCode}")
        RestUtils.checkResponse(responseCode, response)

        var ret: UploadPartResult = UploadPartResult()
        ret.setEtag(response.getHeader(CommonHeaders.ETAG) ?? "")
        ret.setPartNumber(request.getPartNumber())
        setHeadersAndStatus(ret, response, false)

        return ret
    }

    //合并段
    public func completeMultipartUploadImpl(request: CompleteMultipartUploadRequest): CompleteMultipartUploadResult {
        let requestbuilder: RequestBuilder = Request.builder()

        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )

        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("uploadId", request.getUploadId())
        if (!request.getEncodingType().isEmpty()) {
            requestParameters.put(ObsRequestParams.ENCODING_TYPE, request.getEncodingType())
        }

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var xml = ObsConvertor().transCompleteMultipartUpload(request.getPartEtag().getOrThrow())

        var body = RealRequestBody.create(MediaType.get("application/xml"), xml)
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "post", requestbuilder)

        requestbuilder.header(CommonHeaders.CONTENT_MD5, toBase64String(digest(MD5(), xml)))
        requestbuilder.header(CommonHeaders.CONTENT_TYPE, Mimetypes.MIMETYPE_XML)
        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)
        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "POST", signUrl)

        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)

        let response = call.execute()

        var responseCode = response.getCode()

        RestUtils.checkResponse(responseCode, response)

        var handler = CompleteMultipartUploadHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())

        var versionId = response.getHeader("x-obs-version-id") ?? ""
        var ret = CompleteMultipartUploadResult(
            handler.getBucketName(),
            handler.getObjectKey(),
            handler.getEtag(),
            handler.getLocation(),
            versionId,
            ""
        )
        setHeadersAndStatus(ret, response, false)

        return ret
    }

    //取消分段上传任务
    public func abortMultipartUploadImpl(request: AbortMultipartUploadRequest): HeaderResponse {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put("uploadId", request.getUploadId())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "delete", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "DELETE", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        return build(response)
    }

    //列举已上传段
    public func listPartsImpl(request: ListPartsRequest): ListPartsResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        var requestParameters: Map<String, String> = HashMap<String, String>()
        if (0 != request.getMaxParts()) {
            requestParameters.put(ObsRequestParams.MAX_PARTS, request.getMaxParts().toString())
        }
        if (0 != request.getPartNumberMarker()) {
            requestParameters.put(ObsRequestParams.PART_NUMBER_MARKER, request.getPartNumberMarker().toString())
        }
        if (!request.getEncodingType().isEmpty()) {
            requestParameters.put(ObsRequestParams.ENCODING_TYPE, request.getEncodingType())
        }

        requestParameters.put("uploadId", request.getUploadId())

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = ListPartsHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())

        var result = ListPartsResult()

        result.setBucket(request.getBucketName())
        result.setKey(request.getObjectKey())
        result.setUploadId(request.getUploadId())
        result.setInitiator(handler.getInitiator().getOrThrow())
        result.setStorageClass(StorageClassEnum.getCode(handler.getStorageClass()).getOrThrow())
        result.setOwner(handler.getOwner().getOrThrow())
        result.setMultipartList(handler.getMultiPartList())
        result.setMaxParts(handler.getMaxParts())
        result.setIsTruncated(handler.getIsTruncated())
        result.setPartNumberMarker(handler.getPartNumberMarker())
        result.setNextPartNumberMarker(handler.getNextPartNumberMarker())

        setHeadersAndStatus(result, response, false)

        return result
    }

    //列举分段上传任务
    public func listMultipartUploadsImpl(request: ListMultipartUploadsRequest): MultipartUploadListing {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/")

        var requestParameters: Map<String, String> = HashMap<String, String>()
        if (!request.getPrefix().isEmpty()) {
            requestParameters.put(ObsRequestParams.PREFIX, request.getPrefix())
        }
        if (!request.getDelimiter().isEmpty()) {
            requestParameters.put(ObsRequestParams.DELIMITER, request.getDelimiter())
        }
        if (request.getMaxUploads() != 0) {
            requestParameters.put(ObsRequestParams.MAX_UPLOADS, request.getMaxUploads().toString())
        }
        if (!request.getKeyMarker().isEmpty()) {
            requestParameters.put(ObsRequestParams.KEY_MARKER, request.getKeyMarker())
        }
        if (!request.getUploadIdMarker().isEmpty()) {
            requestParameters.put(ObsRequestParams.UPLOAD_ID_MARKER, request.getUploadIdMarker())
        }
        if (!request.getEncodingType().isEmpty()) {
            requestParameters.put(ObsRequestParams.ENCODING_TYPE, request.getEncodingType())
        }

        requestParameters.put("uploads", "")

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "get", requestbuilder)

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())

        
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/"
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "GET", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = ListMultipartUploadsHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())

        var result = MultipartUploadListing()


        setHeadersAndStatus(result, response, false)

        return result
    }

    public func createPostSignatureResponse(request: PostSignatureRequest) {
        var requestDateFormat = DateTime.nowUTC()
        if (request.getRequestDate().isSome()) {
            requestDateFormat = request.getRequestDate().getOrThrow()
        }
        var expiryDate = Option<DateTime>.None
        if (request.getExpiryDate().isNone()) {
            if (request.getExpires() <= 0) {
                expiryDate = requestDateFormat.addSeconds(300)
            } else {
                expiryDate = requestDateFormat.addSeconds(request.getExpires())
            }
        } else {
            expiryDate = request.getExpiryDate()
        }

        var expiration = expiryDate.getOrThrow().toString("yyyy-MM-ddTHH:mm:ss.SOO")

        var originPolicy = StringBuilder()
        originPolicy.append("{\"expiration\":")
        originPolicy.append("\"")
        originPolicy.append(expiration)
        originPolicy.append("\",")
        originPolicy.append("\"conditions\":[")
        var requestDate = DateTime.now()
        if (request.getRequestDate().isSome()) {
            requestDate = request.getRequestDate().getOrThrow()
        }

        var shortDate: String = requestDate.toString("yyyyMMdd")
        var longDate: String = requestDate.toString("yyyyMMdd'T'HHmmss'Z'")
        var credential: String = getCredential(shortDate, ak.getOrThrow())
        if (request.getConditions().isSome() && !request.getConditions().getOrThrow().isEmpty()) {
            originPolicy.append(ServiceUtils.join(request.getConditions().getOrThrow(), ",", false))
            originPolicy.append(",")
        } else {
            appendOriginPolicy(request, false, sk.getOrThrow(), originPolicy, longDate, credential)
        }

        var char = originPolicy.toString().tryGet(originPolicy.size - 1).getOrThrow()

        if (originPolicy.size > 0 && char.toString() == ",") {
            var originPolicyStr = originPolicy.toString()[Range(0, originPolicy.size - 1, 1, true, false, false)]
            originPolicy = StringBuilder(originPolicyStr)
        }

        originPolicy.append("]}")
        var policy: String = toBase64String(originPolicy.toString().toArray())

        var signature: String = AbstractAuthentication.calculateSignature(policy, sk.getOrThrow())
        return PostSignatureResponse(policy, originPolicy.toString(), signature, expiration, ak.getOrThrow())
    }

    protected func getCredential(shortDate: String, accessKey: String): String {
        var credential = StringBuilder(accessKey)
        credential.append("/")
        credential.append(shortDate)
        credential.append("/")
        credential.append("region")
        credential.append("/")
        credential.append(Constants.SERVICE)
        credential.append("/")
        credential.append(Constants.REQUEST_TAG)

        return credential.toString()
    }

    private func appendOriginPolicy(request: PostSignatureRequest, isV4: Bool, securityKey: String,
        originPolicy: StringBuilder, longDate: String, credential: String) {
        var params: HashMap<String, Any> = prepareSignatureParameters(request, isV4, securityToken.getOrThrow(),
            longDate, credential)
        LOGGER.info(securityKey)
        var matchAnyBucket = true
        var matchAnyKey = true

        for ((k, v) in params) {
            if (!k.isEmpty()) {
                var key = k.toAsciiLower().trimAscii()

                if (key == "bucket") {
                    matchAnyBucket = false
                } else if (key == "key") {
                    matchAnyKey = false
                }
                var NON_CONTINUE_STRING_LIST = HashSet<String>()

                NON_CONTINUE_STRING_LIST.put("acl")
                NON_CONTINUE_STRING_LIST.put("bucket")
                NON_CONTINUE_STRING_LIST.put("key")
                NON_CONTINUE_STRING_LIST.put("success_action_redirect")
                NON_CONTINUE_STRING_LIST.put("redirect")
                NON_CONTINUE_STRING_LIST.put("success_action_status")

                if (!Constants.ALLOWED_REQUEST_HTTP_HEADER_METADATA_NAMES.contains(key) && !key.startsWith("x-obs-") &&
                    !key.startsWith(Constants.OBS_HEADER_PREFIX) && !NON_CONTINUE_STRING_LIST.contains(key)) {
                    continue
                }
                var value = (v as String).getOrThrow()
                originPolicy.append("{\"")
                originPolicy.append(key)
                originPolicy.append("\":")
                originPolicy.append("\"")
                originPolicy.append(value)
                originPolicy.append("\"},")
            }
        }

        if (matchAnyBucket) {
            originPolicy.append("[\"starts-with\", \"$bucket\", \"\"],")
        }

        if (matchAnyKey) {
            originPolicy.append("[\"starts-with\", \"$key\", \"\"],")
        }
    }

    private func prepareSignatureParameters(request: PostSignatureRequest, isV4: Bool, securityToken: String,
        longDate: String, credential: String): HashMap<String, Any> {
        var params: HashMap<String, Any> = HashMap<String, Any>()
        if (isV4) {
            params.put(Constants.V2_HEADER_PREFIX_CAMEL + "Algorithm", Constants.V4_ALGORITHM)
            params.put(Constants.V2_HEADER_PREFIX_CAMEL + "Date", longDate)
            params.put(Constants.V2_HEADER_PREFIX_CAMEL + "Credential", credential)
        }

        params.putAll(request.getFormParams().getOrThrow())

        if (!params.contains("x-obs-security-token")) {
            if (!securityToken.isEmpty()) {
                params.put("x-obs-security-token", securityToken)
            }
        }

        if (!request.getBucketName().isEmpty()) {
            params.put("bucket", request.getBucketName())
        }

        if (!request.getObjectKey().isEmpty()) {
            params.put("key", request.getObjectKey())
        }
        return params
    }

    public func copyPartImpl(request: CopyPartRequest): CopyPartResult {
        let requestbuilder: RequestBuilder = Request.builder()
        var hostName = ObsUtil.getHostName(
            request.getBucketName(),
            false,
            ObsUtil.changeFromObsConfiguration(endPoint.getOrThrow())
        )
        var url = ObsUtil.addProtocol(hostName, true, "/" + request.getObjectKey())

        var requestParameters: Map<String, String> = HashMap<String, String>()

        requestParameters.put(ObsRequestParams.PART_NUMBER, request.getPartNumber().getOrThrow().toString())
        requestParameters.put(ObsRequestParams.UPLOAD_ID, request.getUploadId())

        var headers: HashMap<String, String> = HashMap<String, String>()

        var sourceKey: String = RestUtils.encodeUrlString(request.getSourceBucketName().getOrThrow()) + "/" +
            RestUtils.encodeUrlString(request.getSourceObjectKey().getOrThrow())
        if (request.getVersionId().isSome() && !request.getVersionId().getOrThrow().isEmpty()) {
            sourceKey += "?versionId=" + request.getVersionId().getOrThrow().trimAscii()
        }
        putHeader(headers, "x-obs-copy-source", sourceKey)

        if (request.getByteRangeStart().isSome()) {
            var rangeEnd: String = ""
            if (request.getByteRangeEnd().isSome()) {
                rangeEnd = request.getByteRangeEnd().getOrThrow().toString()
            }
            var range: String = "bytes=" + request.getByteRangeStart().getOrThrow().toString() + "-" + rangeEnd
            putHeader(headers, "x-obs-copy-source-range", range)
        }

        RequestConvertor().transSseCHeaders(request.getSseCHeaderDestination(), headers)
        RequestConvertor().transSseCSourceHeaders(request.getSseCHeaderSource(), headers)

        url = ObsUtil.addRequestParametersToUrlPath(url, requestParameters, false)

        var body = RealRequestBody.create(Option<MediaType>.None, "")
        //请求设置url和body
        ObsUtil.createRequestBuilder(body, url, "put", requestbuilder)

        for ((k, v) in headers) {
            requestbuilder.header(k, v)
        }

        requestbuilder.header(CommonHeaders.HOST, hostName)
        requestbuilder.header("Date", ObsUtil.getNowTime())
        var urlArray = url.split("?")
        var queryString = urlArray[1]
        var fullUrl = "/" + request.getObjectKey()
        var signUrl = ObsUtil.getfullUrl(fullUrl, hostName, request.getBucketName(), queryString)

        //签名
        var shaStr = AbstractAuthentication.makeServiceCanonicalString(requestbuilder, "PUT", signUrl)
        requestbuilder.header(
            CommonHeaders.AUTHORIZATION,
            "OBS " + ak.getOrThrow() + ":" + ObsUtil.getCryptoString(shaStr, sk.getOrThrow())
        )

        requestbuilder.header(CommonHeaders.USER_AGENT, Constants.USER_AGENT_VALUE)

        let newrequest = requestbuilder.build()
        let call = httpClient.newCall(newrequest)
        let response = call.execute()
        var responseCode = response.getCode()
        RestUtils.checkResponse(responseCode, response)

        var handler = CopyPartResultHandler()

        let xmlres = XmlParser(handler)
        xmlres.parse(response.getBody().getOrThrow().getString())
        var result = handler.getCopyPartResult(request.getPartNumber().getOrThrow())

        setHeadersAndStatus(result, response, false)

        return result
    }
}
