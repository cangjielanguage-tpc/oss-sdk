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
package obs4cj. services.model

public open class HeaderResponse {
    protected var responseHeaders = Option<HashMap<String, Any>>.None

    protected var originalHeaders = Option<HashMap<String, Any>>.None

    protected var statusCode = 0

    public open func setResponseHeaders(responseHeaders: HashMap<String, Any>) {
        this.responseHeaders = responseHeaders
    }

    public open func setOriginalHeaders(originalHeaders: HashMap<String, Any>) {
        this.originalHeaders = originalHeaders
    }

    public open func setStatusCode(statusCode: Int64) {
        this.statusCode = statusCode
    }

    public func getResponseHeaders() {
        if (responseHeaders.isNone()) {
            responseHeaders = HashMap<String, Any>()
        }
        return responseHeaders
    }

    /**
     * Obtain original response headers.
     *
     * @return original response headers
     */
    public func getOriginalHeaders() {
        if (originalHeaders.isNone()) {
            originalHeaders = HashMap<String, Any>()
        }
        return originalHeaders
    }

    /**
     * Obtain the request ID returned by the server.
     *
     * @return Request ID returned by the server
     */
    public func getRequestId() {
        var id = this.getResponseHeaders().getOrThrow().get(Constants.REQUEST_ID_HEADER)
        if (id.isNone()) {
            return ""
        } else {
            return id.getOrThrow() as String
        }
    }

    /**
     * Obtain the HTTP status code returned by the server.
     *
     * @return HTTP status code returned by the server
     */
    public func getStatusCode() {
        return statusCode
    }
}
