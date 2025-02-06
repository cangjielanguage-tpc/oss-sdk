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

internal import obs4cj. services.model.*
internal import std. fs.*
internal import std. core.*
  internal import crypto.digest.*
  internal import encoding.hex.*
internal import std. crypto.digest.*

public class AbstractAuthentication {
    static var LOGGER = SdkLoggerFactory.getLogger("AbstractAuthentication")

    public static func makeServiceCanonicalString(requestbuilder: RequestBuilder, method: String, resource: String): String {
        var heards: Header = requestbuilder.build().getHeaders()

        var headerPrefix = "x-obs-"
        var headersMap = convertHeadersToMap(heards)
        var interestingHeaders = transHeaders(headersMap, headerPrefix, 0)
        var canonicalStringBuf = transCanonicalString(method, headerPrefix, interestingHeaders)

        var queryIndex = resource.indexOf("?")
        if (queryIndex.isNone()) {
            canonicalStringBuf.append(resource)
        } else {
            canonicalStringBuf.append(resource[Range(0, queryIndex.getOrThrow() - 1, 1, true, true, true)])

            var sortedResourceParams = TreeMap<String, String>()

            var query = resource[Range(queryIndex.getOrThrow() + 1, resource.size - 1, 1, true, true, true)]
            var stringList = query.split("&")
            for (str in stringList) {
                var paramNameValue = str.split("=")
                //todo    编码需要从urlcode变成utf-8
                var name = paramNameValue[0]
                var value = ""

                if (paramNameValue.size > 1) {
                    value = paramNameValue[1]
                }

                if (Constants.ALLOWED_RESOURCE_PARAMTER_NAMES.contains(name.toAsciiLower()) ||
                    name.toAsciiLower().startsWith(headerPrefix)) {
                    sortedResourceParams.put(name, value)
                }
            }

            if (sortedResourceParams.size > 0) {
                canonicalStringBuf.append("?")
            }

            var addedParam: Bool = false
            for ((k, v) in sortedResourceParams) {
                if (addedParam) {
                    canonicalStringBuf.append("&")
                }
                canonicalStringBuf.append(k)
                if (!(v.isEmpty())) {
                    canonicalStringBuf.append("=")
                    canonicalStringBuf.append(v)
                }
                addedParam = true
            }
        }
        return canonicalStringBuf.toString()
    }

    public static func makeServiceCanonicalStringBysignture(headersMap: HashMap<String, String>, method: String,
        resource: String, expires: Int64): String {
        var headerPrefix = "x-obs-"

        var interestingHeaders = transHeaders(headersMap, headerPrefix, expires)
        var canonicalStringBuf = transCanonicalString(method, headerPrefix, interestingHeaders)

        var queryIndex = resource.indexOf("?")
        if (queryIndex.isNone()) {
            canonicalStringBuf.append(resource)
        } else {
            canonicalStringBuf.append(resource[Range(0, queryIndex.getOrThrow() - 1, 1, true, true, true)])

            var sortedResourceParams = TreeMap<String, String>()

            var query = resource[Range(queryIndex.getOrThrow() + 1, resource.size - 1, 1, true, true, true)]
            var stringList = query.split("&")
            for (str in stringList) {
                var paramNameValue = str.split("=")
                //todo    编码需要从urlcode变成utf-8
                var name = paramNameValue[0]
                var value = ""

                if (paramNameValue.size > 1) {
                    value = paramNameValue[1]
                }

                if (Constants.ALLOWED_RESOURCE_PARAMTER_NAMES.contains(name.toAsciiLower()) ||
                    name.toAsciiLower().startsWith(headerPrefix)) {
                    sortedResourceParams.put(name, value)
                }
            }

            if (sortedResourceParams.size > 0) {
                canonicalStringBuf.append("?")
            }

            var addedParam: Bool = false
            for ((k, v) in sortedResourceParams) {
                if (addedParam) {
                    canonicalStringBuf.append("&")
                }
                canonicalStringBuf.append(k)
                if (!(v.isEmpty())) {
                    canonicalStringBuf.append("=")
                    canonicalStringBuf.append(v)
                }
                addedParam = true
            }
        }
        return canonicalStringBuf.toString()
    }

    public static func transHeaders(headersMap: HashMap<String, String>, headerPrefix: String, expires: Int64): TreeMap<String,
        Any> {
        var dateHeader = "date"
        var contentTypeHeader = "content-type"
        var contentMd5Header = "content-md5"

        var interestingHeaders = TreeMap<String, Any>()

        for ((k, v) in headersMap) {
            var lk = k.toAsciiLower()
            if (lk == dateHeader || lk == contentTypeHeader || lk == contentMd5Header) {
                interestingHeaders.put(lk, v)
            } else if (lk.startsWith(headerPrefix)) {
                var stringList = Option<ArrayList<String>>.None
                if (interestingHeaders.contains(lk)) {
                    stringList = ((interestingHeaders.get(lk)) as ArrayList<String>).getOrThrow()
                } else {
                    stringList = ArrayList<String>()
                }
                stringList.getOrThrow().append(v)
                interestingHeaders.put(lk, stringList.getOrThrow())
            }
        }

        if (interestingHeaders.contains("x-obs-date")) {
            interestingHeaders.put(dateHeader, "")
        }

        if (expires != 0) {
            interestingHeaders.put(dateHeader, expires.toString())
        }
        if (!interestingHeaders.contains(contentTypeHeader)) {
            interestingHeaders.put(contentTypeHeader, "")
        }
        if (!interestingHeaders.contains(contentMd5Header)) {
            interestingHeaders.put(contentMd5Header, "")
        }
        return interestingHeaders
    }

    public static func convertHeadersToMap(headers: Header): HashMap<String, String> {
        var map = HashMap<String, String>()
        for ((k, v) in headers) {
            for (str in v) {
                map.put(k, str)
            }
        }
        return map
    }

    public static func transCanonicalString(
        method: String,
        headerPrefix: String,
        interestingHeaders: TreeMap<String, Any>
    ): StringBuilder {
        var canonicalStringBuf = StringBuilder()
        canonicalStringBuf.append(method)
        canonicalStringBuf.append("\n")

        var headerMetaPrefix = "x-obs-meta-"

        for ((k, v) in interestingHeaders) {
            var valueStr = ""
            if (v is ArrayList<String>) {
                var valueList = (v as ArrayList<String>).getOrThrow()
                valueStr = join(valueList, ",", true)
            }

            if (k.startsWith(headerMetaPrefix)) {
                canonicalStringBuf.append(k)
                canonicalStringBuf.append(":")
                canonicalStringBuf.append(valueStr)
            } else if (k.startsWith(headerPrefix)) {
                canonicalStringBuf.append(k)
                canonicalStringBuf.append(":")
                canonicalStringBuf.append(valueStr)
            } else {
                canonicalStringBuf.append((v as String).getOrThrow())
            }
            canonicalStringBuf.append("\n")
        }
        return canonicalStringBuf
    }

    public static func join(items: ArrayList<String>, delimiter: String, needTrim: Bool): String {
        var sb = StringBuilder()

        for (i in 0..items.size) {
            var value = items.get(i).getOrThrow()
            if (needTrim) {
                sb.append(value.trimAscii())
            } else {
                sb.append(value)
            }

            if (i < items.size - 1) {
                sb.append(delimiter)
            }
        }

        return sb.toString()
    }

    public static func transStorageClass(storageClass: StorageClassEnum): String {
        var storageClassStr = ""
        match (storageClass) {
            case STANDARD => storageClassStr = "STANDARD"

            case WARM => storageClassStr = "WARM"
            case COLD => storageClassStr = "COLD"
            case DEEP_ARCHIVE => storageClassStr = "DEEP_ARCHIVE"
        }

        return storageClassStr
    }

    public static func prepareRESTHeaderAclForOBS(acl: AccessControlList): String {
        var restHeaderAclValue = ""
        if (refEq(acl, AccessControlList.REST_CANNED_PRIVATE)) {
            restHeaderAclValue = Constants.ACL_PRIVATE
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_WRITE)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ_WRITE
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ_DELIVERED
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ_WRITE_DELIVERED
        } else if (refEq(acl, AccessControlList.REST_CANNED_AUTHENTICATED_READ)) {
            restHeaderAclValue = Constants.ACL_AUTHENTICATED_READ
        } else if (refEq(acl, AccessControlList.REST_CANNED_BUCKET_OWNER_READ)) {
            restHeaderAclValue = Constants.ACL_BUCKET_OWNER_READ
        } else if (refEq(acl, AccessControlList.REST_CANNED_BUCKET_OWNER_FULL_CONTROL)) {
            restHeaderAclValue = Constants.ACL_BUCKET_OWNER_FULL_CONTROL
        } else if (refEq(acl, AccessControlList.REST_CANNED_LOG_DELIVERY_WRITE)) {
            restHeaderAclValue = Constants.ACL_LOG_DELIVERY_WRITE
        }

        return restHeaderAclValue
    }

    public static func prepareRESTHeaderAclForOBSObject(bucketName: String, metadata: Map<String, String>,
        acl: AccessControlList): Bool {
            LOGGER.info(bucketName)
        var restHeaderAclValue = ""
        var invalid = false
        if (refEq(acl, AccessControlList.REST_CANNED_PRIVATE)) {
            restHeaderAclValue = Constants.ACL_PRIVATE
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_WRITE)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ_WRITE
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ_WRITE
        } else if (refEq(acl, AccessControlList.REST_CANNED_AUTHENTICATED_READ)) {
            restHeaderAclValue = Constants.ACL_AUTHENTICATED_READ
            invalid = true
        } else if (refEq(acl, AccessControlList.REST_CANNED_BUCKET_OWNER_READ)) {
            restHeaderAclValue = Constants.ACL_BUCKET_OWNER_READ
            invalid = true
        } else if (refEq(acl, AccessControlList.REST_CANNED_BUCKET_OWNER_FULL_CONTROL)) {
            restHeaderAclValue = Constants.ACL_BUCKET_OWNER_FULL_CONTROL
            invalid = true
        } else if (refEq(acl, AccessControlList.REST_CANNED_LOG_DELIVERY_WRITE)) {
            restHeaderAclValue = Constants.ACL_LOG_DELIVERY_WRITE
            invalid = true
        }
        if (invalid) {
            LOGGER.info("Invalid Canned ACL:" + restHeaderAclValue)
        }

        var aclHeader = "x-obs-acl"
        if (!restHeaderAclValue.isEmpty()) {
            metadata.put(aclHeader, restHeaderAclValue)
        }
        return metadata.contains(aclHeader)
    }

    public static func calculateSignature(sk: String, canonicalString: String): String {
        var md = DigestUtils.digest(DigestAlgorithm.ALGO_HMAC_SHA1(sk.toArray()), canonicalString.toArray())
        return toBase64String(md)
    }
}
