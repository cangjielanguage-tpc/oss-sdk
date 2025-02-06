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
package obs4cj. util

internal import std. time.*
  internal import crypto.digest.*
  internal import encoding.hex.*
internal import std. crypto.digest.*
  internal import encoding.base64.*
internal import std. collection.*
internal import std. convert.*
  internal import httpclient4cj.*
internal import std. core.*

public class ObsUtil {
    public static func getNowTime(): String {
        var now = DateTime.now()
        var utc = TimeZone.load("UTC")
        now.inTimeZone(utc)
        var customPtn = "www, dd MMM yyyy HH:mm:ss z"
        return now.toString(customPtn)
    }

    public static func getCryptoString(shaStr: String, sk: String): String {
        var md = DigestUtils.digest(DigestAlgorithm.ALGO_HMAC_SHA1(sk.toArray()), shaStr.toArray())

        var base64str: String = toBase64String(md)

        return base64str
    }

    //确认hostname
    public static func getHostName(bucketName: String, pathStyle: Bool, endpoint: String): String {

        try {
           if (pathStyle) {
            return endpoint
        }
        if (bucketName.isEmpty()) {
            return endpoint
        }
        return bucketName + "." + endpoint
        }catch (e:Exception) {
          throw e
        }

    }

    //根据hostname生成url
    public static func addProtocol(hostName: String, HttpsOnly: Bool, resourceString: String): String {
        var url: String = ""

        if (HttpsOnly) {
            var securePortStr = ""
            url = "https://" + hostName + securePortStr + resourceString
        } else {
            var insecurePort = ""
            url = "http://" + hostName + insecurePort + resourceString
        }

        return url
    }

    public static func changeFromObsConfiguration(endPoint: String): String {
        var endPointStr = ""
        if (endPoint.startsWith("http://")) {
          
            var start = "http://".size
            var end = endPoint.size
            endPointStr = endPoint[Range(start, end - 1, 1, true, true, true)]
        } else if (endPoint.startsWith("https://")) {
          
            var start = "https://".size
            var end = endPoint.size
            endPointStr = endPoint[Range(start, end - 1, 1, true, true, true)]
        }

        return endPointStr
    }

    //给url添加参数
    public static func addRequestParametersToUrlPath(url: String, requestParameters: Map<String, String>, isOEF: Bool): String {
        var urlPathBuilder: StringBuilder = StringBuilder(url)
        for ((k, v) in requestParameters) {
            if (isOEF) {
            //todo  待扩展
            } else {
                var count = urlPathBuilder.toString().indexOf("?")
                if (count.isNone()) {
                    urlPathBuilder.append("?")
                    urlPathBuilder.append(k)
                } else {
                    urlPathBuilder.append("&")
                    urlPathBuilder.append(k)
                }
            }
            if (!v.isEmpty()) {
                urlPathBuilder.append("=")
                urlPathBuilder.append(v)
            }
        }

        return urlPathBuilder.toString()
    }

    public static func getfullUrl(fullUrl: String, hostname: String, bucketName: String, queryString: String): String {
        var endpoint = "obs.cn-east-3.myhuaweicloud.com"

        var signUrl = ""
        //todo  缺少income  
        // if (false) {
        //     signUrl = "/" + hostname + fullUrl
        // } else 
        if (!bucketName.isEmpty() && endpoint != hostname && hostname.contains(bucketName)) {
            signUrl = "/" + bucketName + fullUrl
        }

        if (!queryString.isEmpty() && queryString.size > 0) {
            signUrl += "?" + queryString
        }

        return signUrl
    }

    public static func createRequestBuilder(
        body: RequestBody,
        url: String,
        method: String,
        requestbuilder: RequestBuilder
    ) {
        requestbuilder.url(url)

        match (method) {
            case "put" => requestbuilder.put(body)
            case "post" => requestbuilder.post(body)
            case "head" => requestbuilder.head()
            case "get" => requestbuilder.get()
            case "delete" => requestbuilder.delete(body)
            case "options" => requestbuilder.method("OPTIONS")
            case _ => print("无法匹配")
        }
    }

    public static func repeat(str: String, count: Int64): String {
        if (count <= 0) {
            return ""
        }
        if (count == 1) {
            return str
        }
        let capacity = str.size * count
        let sb = StringBuilder(capacity)
        for (_ in 0..count) {
            sb.append(str)
        }
        return sb.toString()
    }
}
