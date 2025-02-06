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

public class TemporarySignatureRequest <: AbstractTemporarySignatureRequest {
    private var expires = 300

    private var requestDate = Option<DateTime>.None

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
     * @param specialParam
     *            Special operator
     * @param expires
     *            Expiration time (in seconds)
     * @param requestDate
     *            Request date
     */
    public init(
        method: HttpMethodEnum,
        bucketName: String,
        objectKey: String,
        specialParam: SpecialParamEnum,
        expires: Int64,
        requestDate: DateTime
    ) {
        this.method = method
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.specialParam = specialParam
        this.expires = expires
        this.requestDate = ServiceUtils.cloneDateIgnoreNull(requestDate)
    }

    /**
     * Obtain the validity period of the temporary authorization (in seconds).
     * The devalue value is 5 minutes (value "300") and the maximum value is 7
     * days ("604800").
     *
     * @return Validity period
     */
    public func getExpires() {
        return expires
    }

    /**
     * Obtain the validity period of the temporary authorization (in seconds).
     * The devalue value is 5 minutes (value "300") and the maximum value is 7
     * days ("604800").
     *
     * @param expires
     *            Validity period
     */
    public func setExpires(expires: Int64) {
        this.expires = expires
    }

    /**
     * Set the request time.
     *
     * @return Request time
     */
    public func getRequestDate() {
        return ServiceUtils.cloneDateIgnoreNull(requestDate)
    }

    /**
     * Set the request time.
     *
     * @param requestDate
     *            Request date
     */
    public func setRequestDate(requestDate: Option<DateTime>) {
        if (requestDate.isSome()) {
            this.requestDate = requestDate
        }
    }
}
