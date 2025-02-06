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
package obs4cj. services


internal import std. core.*
internal import std. collection.*
internal import obs4cj.logger.*
internal import obs4cj.util.*
internal import obs4cj.services.model.*
import httpclient4cj.*

public open class RestStorageService <: RestConnectionService {
    private static let LOGGER = SdkLoggerFactory.getLogger("RestStorageService")

    //private static var userHeaders: ThreadLocal<HashMap<String, String>> = ThreadLocal<HashMap<String, String>>()

    protected static let CAN_USE_STANDARD_HTTP_HEADERS: ThreadLocal<Bool> = ThreadLocal<Bool>()

   

    protected func renameMetadataKeys(
        bucketName: String,
        requestbuilder: RequestBuilder,
        metadata: Map<String, String>,
        needEncode: Bool
    ) {
        var convertedMetadata: Map<String, String> = formatMetadataAndHeader(bucketName, metadata, needEncode)
        for ((k, v) in convertedMetadata) {
            requestbuilder.header(k, v)
        }
    }

    private func formatMetadataAndHeader(
        bucketName: String,
        metadataAndHeader: Map<String, String>,
        needEncode: Bool
    ): Map<String, String> {
        LOGGER.info(bucketName)
        println(CAN_USE_STANDARD_HTTP_HEADERS.get())
        var format: Map<String, String> = HashMap<String, String>()

        for ((k, v) in metadataAndHeader) {
            var key: String = k
            var value: String = v
            if (k == "") {
                continue
            }
            key = key.trimAscii()
            if (!key.startsWith(Constants.OBS_HEADER_PREFIX) && !key.startsWith(Constants.OBS_HEADER_PREFIX) &&
                !Constants.ALLOWED_REQUEST_HTTP_HEADER_METADATA_NAMES.contains(key.toAsciiLower())) {
                key = Constants.OBS_HEADER_META_PREFIX + key
            }
            try {
                if (key.startsWith(Constants.OBS_HEADER_META_PREFIX)) {
                    if (needEncode) {
                        key = RestUtils.uriEncode(key, true)
                    }
                }
                if (needEncode) {
                    format.put(key, value)
                } else {
                    format.put(key, value)
                }
            } catch (e: Exception) {
            }
        }

        return format
    }
  
}
