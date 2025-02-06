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

public open class OptionsInfoRequest <: GenericRequest {
    private var origin = ""

    private var requestMethod = Option<ArrayList<String>>.None

    private var requestHeaders = Option<ArrayList<String>>.None

    public init() {
    }

    public init(bucketName: String) {
        this.bucketName = bucketName
    }

    /**
     * Obtain the origin of the preflight request.
     *
     * @return Origin of the preflight request
     */
    public func getOrigin() {
        return origin
    }

    /**
     * Set the origin of the preflight request.
     *
     * @param origin
     *            Origin of the preflight request
     */
    public func setOrigin(origin: String) {
        this.origin = origin
    }

    /**
     * Obtain the list of allowed cross-origin request methods.
     *
     * @return List of allowed cross-origin request methods
     */
    public func getRequestMethod() {
        if (this.requestMethod.isNone()) {
            this.requestMethod = ArrayList<String>()
        }
        return requestMethod
    }

    /**
     * Set the list of allowed cross-origin request methods.
     *
     * @param requestMethod
     *            List of allowed cross-origin request methods
     */
    public func setRequestMethod(requestMethod: ArrayList<String>) {
        this.requestMethod = requestMethod
    }

    /**
     * Obtain the list of allowed request headers.
     *
     * @return List of allowed request headers
     */
    public func getRequestHeaders() {
        if (this.requestHeaders.isNone()) {
            this.requestHeaders = ArrayList<String>()
        }
        return requestHeaders
    }

    /**
     * Set the list of allowed request headers.
     *
     * @param requestHeaders
     *            List of allowed request headers
     */
    public func setRequestHeaders(requestHeaders: ArrayList<String>) {
        this.requestHeaders = requestHeaders
    }
}
