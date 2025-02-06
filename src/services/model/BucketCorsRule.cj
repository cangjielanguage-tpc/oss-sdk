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

public class BucketCorsRule {
    private var id = ""

    private var maxAgeSecond = 0x80000000

    private var allowedMethod = Option<ArrayList<String>>.None

    private var allowedOrigin = Option<ArrayList<String>>.None

    private var allowedHeader = Option<ArrayList<String>>.None

    private var exposeHeader = Option<ArrayList<String>>.None

    /**
     * Obtain the CORS rule ID.
     *
     * @return CORS rule ID
     */
    public func getId() {
        return id
    }

    /**
     * Set the CORS rule ID.
     *
     * @param id
     *            CORS rule ID
     */
    public func setId(id: String) {
        this.id = id
    }

    /**
     * Obtain the cache duration (in seconds) of the request result in the
     * instance of ObsClient.
     *
     * @return Cache duration
     */
    public func getMaxAgeSecond() {
        if (this.maxAgeSecond == 0x80000000) {
            return 0
        }
        return maxAgeSecond
    }

    /**
     * Set the cache duration (in seconds) of the request result in the instance
     * of ObsClient.
     *
     * @param maxAgeSecond
     *            Cache duration
     */
    public func setMaxAgeSecond(maxAgeSecond: Int64) {
        this.maxAgeSecond = maxAgeSecond
    }

    /**
     * Obtain the list of methods allowed by the CORS rules.
     *
     * @return Method list
     */
    public func getAllowedMethod() {
        if (allowedMethod.isNone()) {
             allowedMethod = ArrayList<String>()
        }
        return allowedMethod
    }

    /**
     * Set the methods allowed by the CORS rules. Possible values are GET, PUT,
     * DELETE, POST, and HEAD.
     *
     * @param allowedMethod
     *            Method list
     */
    public func setAllowedMethod(allowedMethod: ArrayList<String>) {
        this.allowedMethod = allowedMethod
    }

    /**
     * Obtain the list of origins (character strings representing domain names)
     * allowed by the CORS rules.
     *
     * @return List of request origins
     */
    public func getAllowedOrigin() {
        if (allowedOrigin.isNone()) {
             allowedOrigin = ArrayList<String>()
        }
        return allowedOrigin
    }

    /**
     * Set the list of origins (character strings representing domain names)
     * allowed by the CORS rules.
     *
     * @param allowedOrigin
     *            List of request origins
     */
    public func setAllowedOrigin(allowedOrigin: ArrayList<String>) {
        this.allowedOrigin = allowedOrigin
    }

    /**
     * Obtain the list of request headers allowed by the CORS rules.
     *
     * @return List of request headers
     */
    public func getAllowedHeader() {
        if (allowedHeader.isNone()) {
             allowedHeader = ArrayList<String>()
        }
        return allowedHeader
    }

    /**
     * Set the list of request headers allowed by the CORS rules.
     *
     * @param allowedHeader
     *            List of request headers
     */
    public func setAllowedHeader(allowedHeader: ArrayList<String>) {
        this.allowedHeader = allowedHeader
    }

    /**
     * Obtain the additional response headers allowed by the CORS rules.
     *
     * @return List of additional headers
     */
    public func getExposeHeader() {
        if (exposeHeader.isNone()) {
             exposeHeader = ArrayList<String>()
        }
        return exposeHeader
    }

    /**
     * Specify the additional response headers allowed by the CORS rules.
     *
     * @param exposeHeader
     *            List of additional headers
     */
    public func setExposeHeader(exposeHeader: ArrayList<String>) {
        this.exposeHeader = exposeHeader
    }
}
