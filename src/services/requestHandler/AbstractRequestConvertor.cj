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
package obs4cj. services.requestHandler

internal import obs4cj.services.*
internal import obs4cj.services.progress.*
internal import obs4cj.services.model.*
internal import httpclient4cj.*
internal import std. collection.*
internal import std. convert.*
  internal import encoding.url.*
internal import obs4cj.util.*

public open class AbstractRequestConvertor <: RestStorageService {

 static var log =   SdkLoggerFactory.getLogger("AbstractRequestConvertor")
    protected func getOptionInfoResult(bucketName: String, response: Response): GetBucketFSStatusResult {
        log.info(bucketName)
        var headers = response.getHeaders()

        AbstractAuthentication.convertHeadersToMap(headers)

        var map: Map<String, ArrayList<String>> = toMultimap(headers)
        var maxAge: String = ""
        if (map.get(CommonHeaders.ACCESS_CONTROL_MAX_AGE).isSome()) {
            maxAge = map.get(CommonHeaders.ACCESS_CONTROL_MAX_AGE).getOrThrow().toString()
        }

        var fsFileInterfaceHeader = "x-obs-fs-file-interface"
        var fss = headers.get(fsFileInterfaceHeader)
        var status: Option<FSStatusEnum> = Option<FSStatusEnum>.None
        if (fss.isSome()) {
            status = FSStatusEnum.getCode(fss.getOrThrow().get(0).getOrThrow())
        }

        var bucketType: BucketTypeEnum = BucketTypeEnum.OBJECT
        if (status.isSome() && FSStatusEnum.getName(status.getOrThrow()) == FSStatusEnum.getName(FSStatusEnum.ENABLED)) {
            bucketType = BucketTypeEnum.PFS
        }

        var getBucketFSStatusResult = GetBucketFSStatusResult()

        getBucketFSStatusResult.setStatus(status)

        var storageClass = Option<StorageClassEnum>.None
        var location = ""
        var obsVersion = ""
        var availableZone = Option<AvailableZoneEnum>.None
        var epid = ""

        if (headers.get(ObsHeaders.defaultStorageClassHeader()).isSome()) {
            storageClass = StorageClassEnum.getCode(
                headers.get(ObsHeaders.defaultStorageClassHeader()).getOrThrow().get(0).getOrThrow())
        }
        if (headers.get(ObsHeaders.bucketRegionHeader()).isSome()) {
            location = headers.get(ObsHeaders.bucketRegionHeader()).getOrThrow().get(0).getOrThrow()
        }

        if (headers.get(ObsHeaders.bucketRegionHeader()).isSome()) {
            obsVersion = headers.get(ObsHeaders.serverVersionHeader()).getOrThrow().get(0).getOrThrow()
        }
      
        if (headers.get(ObsHeaders.azRedundancyHeader()).isSome()) {
            availableZone = AvailableZoneEnum.getCode(
                headers.get(ObsHeaders.azRedundancyHeader()).getOrThrow().get(0).getOrThrow())
        }

        if (headers.get(ObsHeaders.epidHeader()).isSome()) {
            epid = headers.get(ObsHeaders.epidHeader()).getOrThrow().get(0).getOrThrow()
        }

        getBucketFSStatusResult.setBucketMetadataInfo(
            storageClass,
            location,
            obsVersion,
            availableZone,
            epid
        )

        var maxAgeInt: Int64 = 0
        if (!maxAge.isEmpty()) {
            maxAgeInt = Int64.parse(maxAge)
        }

        var allowOrigin = ""
        var allowHeaders = Option<ArrayList<String>>.None

        var allowMethods = Option<ArrayList<String>>.None
        var exposeHeaders = Option<ArrayList<String>>.None

        if (headers.get(CommonHeaders.ACCESS_CONTROL_ALLOW_ORIGIN).isSome()) {
            allowOrigin = headers.get(CommonHeaders.ACCESS_CONTROL_ALLOW_ORIGIN).getOrThrow().get(0).getOrThrow()
        }
        if (map.get(CommonHeaders.ACCESS_CONTROL_ALLOW_HEADERS).isSome()) {
            allowHeaders = map.get(CommonHeaders.ACCESS_CONTROL_ALLOW_HEADERS).getOrThrow()
        }
        if (map.get(CommonHeaders.ACCESS_CONTROL_ALLOW_METHODS).isSome()) {
            allowMethods = map.get(CommonHeaders.ACCESS_CONTROL_ALLOW_METHODS).getOrThrow()
        }
        if (map.get(CommonHeaders.ACCESS_CONTROL_EXPOSE_HEADERS).isSome()) {
            exposeHeaders = map.get(CommonHeaders.ACCESS_CONTROL_EXPOSE_HEADERS).getOrThrow()
        }
        getBucketFSStatusResult.setOptionsInfoResult(
            allowOrigin,
            allowHeaders,
            maxAgeInt,
            allowMethods,
            exposeHeaders
        )

        getBucketFSStatusResult.setbucketType(bucketType)

        // getBucketFSStatusResult.

        //将返回值带回response
        this.setHeadersAndStatus(getBucketFSStatusResult, response, false)
        return getBucketFSStatusResult
    }

    public static func toMultimap(headers: Header): Map<String, ArrayList<String>> {
        var headersMap: Map<String, ArrayList<String>> = HashMap<String, ArrayList<String>>()

        for ((k, v) in headers) {
            headersMap.put(k, v)
        }

        return headersMap
    }

    protected func putHeader(headers: Map<String, String>, key: String, value: String) {
        if (key != "") {
            headers.put(key, value)
        }
    }

    public func setHeadersAndStatus(response: HeaderResponse, res: Response, needDecode: Bool) {
        response.setStatusCode(res.getCode())
        var headerMap: Map<String, ArrayList<String>> = toMultimap(res.getHeaders())
        var originalHeaders: HashMap<String, Any> = HashMap<String, Any>()
        var responseHeaders: HashMap<String, Any> = HashMap<String, Any>()
        for ((k, v) in headerMap) {
            var key: String = k
            var values: ArrayList<String> = v
            if (!key.isEmpty() && !values.isEmpty()) {
                if (values.size == 1) {
                    originalHeaders.put(key, values.get(0).getOrThrow())
                } else {
                    originalHeaders.put(key, values)
                }
                putCleanedKeyAndValues(responseHeaders, key, values, needDecode)
            }
        }

        response.setOriginalHeaders(originalHeaders)
        response.setResponseHeaders(responseHeaders)
    }

    protected func putCleanedKeyAndValues(
        responseHeaders: HashMap<String, Any>,
        key: String,
        values: ArrayList<String>,
        needDecode: Bool
    ) {
        var cleanedKey: String = key.toAsciiLower()
        var cleanedValues: ArrayList<String> = ArrayList<String>()
        var finalValues = Option<Any>.None

        if ((CommonHeaders.DATE == key) || CommonHeaders.LAST_MODIFIED == key) {
            finalValues = values.get(0).getOrThrow()

            log.info(
                "Parsing date string '" + (finalValues.getOrThrow() as String).getOrThrow() +
                "' into Date object for key: " + key)

            try {
                finalValues = ServiceUtils.parseRfc822Date((finalValues.getOrThrow() as String).getOrThrow())
            } catch (pe: Exception) {
                // Try ISO-8601
                try {
                    finalValues = ServiceUtils.parseIso8601Date((finalValues.getOrThrow() as String).getOrThrow())
                } catch (pe2: Exception) {
                    log.error("Date string is not RFC 822 or ISO-8601 compliant for metadata field " + key)
                }
            }
        } else {
            for (prefix in Constants.NOT_NEED_HEADER_PREFIXES) {
                if (key.toAsciiLower().startsWith(prefix)) {
                    cleanedKey = cleanedKey.replace(prefix, "")
                    break
                }
            }
            for (value in values) {
                if (needDecode) {
                    try {
                        cleanedValues.append(String.fromUtf8(value.toArray()))
                    } catch (e: IllegalArgumentException) {
                        log.error("Error to decode value of key:" + key)
                    }
                } else {
                    cleanedValues.append(value)
                }
            }
            if (needDecode) {
                try {
                    cleanedKey = URL.parse(cleanedKey).toString()
                } catch (e: IllegalArgumentException) {
                    log.error("Error to decode key:" + key)
                }
            }

            if (cleanedValues.size == 1) {
                finalValues = cleanedValues.get(0).getOrThrow()
            } else {
                finalValues = cleanedValues
            }
        }
        responseHeaders.put(cleanedKey, finalValues)
    }

    public func build(res: Response) {
        var response: HeaderResponse = HeaderResponse()
        setHeadersAndStatus(response, res, false)
        return response
    }
}
