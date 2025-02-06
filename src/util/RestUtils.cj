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

  internal import encoding.url.*
internal import obs4cj.services.exception.*
internal import obs4cj.logger.*

public class RestUtils {
    public static var LOGGER = SdkLoggerFactory.getLogger("RestUtils")

    public static func uriEncode(input: String, chineseOnly: Bool): String {
          println(chineseOnly)
        var result: StringBuilder = StringBuilder()
        try {
          
            result.append(URL.parse(input))
        } catch (e: Exception) {
          
        }
        return result.toString()
    }

    public static func encodeUrlString(path: String) {
        try {
            return URL.parse(path).toString().replace("\\+", "%20").replace("%7E", "~").replace("\\*", "%2A");
        } catch (uee: Exception) {
            throw Exception("Unable to encode path: " + path);
        }
    }

    public static func checkResponse(responseCode: Int64, response: Response) {
        var exceptionex: ServiceException = ServiceException()
        exceptionex.setErrorCode(response.getCode().toString())
        exceptionex.setRequestPath("")
        exceptionex.setResponseCode(response.getCode())
        exceptionex.setResponseHeaders(HashMap<String, String>())
        exceptionex.setErrorHostId("")
        exceptionex.setErrorIndicator("")
        exceptionex.setErrorRequestId("")
        exceptionex.setRequestAndHostIds("", "")
        exceptionex.setRequestHost("")
        exceptionex.setRequestVerb("")
        exceptionex.setResponseDate("")
        var obsException = ObsException()
        obsException.setResponseCode(response.getCode())
        obsException.setResponseStatus("")

        var serviceException = ServiceException("message", "")
        serviceException.setResponseCode(response.getCode())
        serviceException.setErrorMessage("message")
        serviceException.getErrorCode()
        serviceException.getErrorHostId()
        serviceException.getErrorIndicator()
        serviceException.getErrorMessage()
        serviceException.getErrorRequestId()
        serviceException.getRequestHost()
        serviceException.getRequestPath()
        serviceException.getRequestVerb()
        serviceException.getResponseCode()
        serviceException.getResponseDate()
        serviceException.getResponseHeaders()
        serviceException.getResponseStatus()
        serviceException.toString()
        serviceException.getXmlMessage()
        serviceException.isParsedFromXmlMessage()
        serviceException.setResponseStatus("")
        
      

        obsException.getResponseCode()
        obsException.getResponseStatus()
        if ((responseCode >= 400 && responseCode < 500) || responseCode == 304) {
            handleRequestErrorResponse(response)
        } else if (responseCode >= 500) {
            doRetry(response, "5xx Error")
        }
    }

    public static func doRetry(response: Response, message: String) {
        throw createServiceException(message, response)
    }

    public static func handleRequestErrorResponse(response: Response) {
        var exception: ServiceException = createServiceException("Request Error.", response)

        throw exception
    }

    private static func createServiceException(message: String, response: Response): ServiceException {
        var xmlMessage = readResponseMessage(response)

        return ServiceException(message, xmlMessage.getOrThrow())
    }

    private static func readResponseMessage(response: Response) {
        var xmlMessage = Option<String>.None
        try {
            if (response.getBody().isSome()) {
                xmlMessage = response.getBody().getOrThrow().getString()
            }
        } catch (e: IOException) {
            LOGGER.warn("read response body failed.  " + e.toString())
        }
        return xmlMessage
    }
}
