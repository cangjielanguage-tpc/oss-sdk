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

public open class AbstractTemporarySignatureRequest {
    protected var method = Option<HttpMethodEnum>.None

    protected var bucketName = ""

    protected var objectKey = ""

    protected var specialParam = Option<SpecialParamEnum>.None

    protected var headers = Option<HashMap<String, String>>.None

    protected var queryParams = Option<HashMap<String, String>>.None

    private var expires: Int64 = 300

    public init() {
    }

    /**
     * Constructor
     *
     * @param method
     *            HTTP/HTTPS request method
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     */
    public init(method: HttpMethodEnum, bucketName: String, objectKey: String) {
        this.method = method
        this.bucketName = bucketName
        this.objectKey = objectKey
    }

    /**
     * Obtain the HTTP/HTTPS request method.
     *
     * @return HTTP/HTTPS request method
     */
    public func getMethod() {
        return method
    }

    public open func getExpires() {
        return expires
    }

    public open func setExpires(expires: Int64) {
        this.expires = expires
    }

    /**
     * Set the HTTP/HTTP request method.
     *
     * @param method
     *            HTTP/HTTPS request method
     */
    public func setMethod(method: HttpMethodEnum) {
        this.method = method
    }

    /**
     * Obtain the bucket name.
     *
     * @return Bucket name
     */
    public func getBucketName() {
        return bucketName
    }

    /**
     * Set the bucket name.
     *
     * @param bucketName
     *            Bucket name
     */
    public func setBucketName(bucketName: String) {
        this.bucketName = bucketName
    }

    /**
     * Obtain the object name.
     *
     * @return Object name
     */
    public func getObjectKey() {
        return objectKey
    }

    /**
     * Set the object name.
     *
     * @param objectKey
     *            Object name
     */
    public func setObjectKey(objectKey: String) {
        this.objectKey = objectKey
    }

    /**
     * Obtain the request header information.
     *
     * @return Request header information
     */
    public func getHeaders() {
        if (headers.isNone()) {
            headers = HashMap<String, String>()
        }
        return headers
    }

    /**
     * Obtain the query parameters of the request.
     *
     * @return Query parameter information
     */
    public func getQueryParams() {
        if (queryParams.isNone()) {
            queryParams = HashMap<String, String>()
        }
        return queryParams
    }

    /**
     * Obtain the special operator.
     *
     * @return Special operator
     */
    public func getSpecialParam() {
        return specialParam
    }

    /**
     * Set the special operator.
     *
     * @param specialParam
     *            Special operator
     */
    public func setSpecialParam(specialParam: SpecialParamEnum) {
        this.specialParam = specialParam
    }

    /**
     * Set request header information.
     *
     * @param headers
     *            Request header information
     */
    public func setHeaders(headers: HashMap<String, String>) {
        this.headers = headers
    }

    /**
     * Set request query parameters.
     *
     * @param queryParams
     *            Request query parameter
     */
    public func setQueryParams(queryParams: HashMap<String, String>) {
        this.queryParams = queryParams
    }
}
