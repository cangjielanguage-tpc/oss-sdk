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

public open class BaseObjectRequest <: GenericRequest {
    protected var isIgnorePort: Bool = false
    protected var objectKey: String = ""
    protected var encodeHeaders: Bool = false

    public init(){
      
    }

    public func BaseObjectRequest(bucketName: String) {
        this.bucketName = bucketName
    }

    public func BaseObjectRequest(bucketName: String, objectKey: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
    }

    /**
     * Specifies whether to encode and decode the returned header fields.
     *
     * @param encodeHeaders
     *        Specifies whether to encode and decode header fields.
     */
    public open func setIsEncodeHeaders(encodeHeaders: Bool) {
        this.encodeHeaders = encodeHeaders
    }

    /**
     * Specifies whether to encode and decode the returned header fields.
     *
     * @return Specifies whether to encode and decode header fields.
     */
    public open func isEncodeHeaders() {
        return encodeHeaders
    }

    /**
     * Obtain the object name.
     *
     * @return Object name
     */
    public open func getObjectKey() {
        return objectKey
    }

    /**
     * Set the object name.
     *
     * @param objectKey
     *            Object name
     */
    public open func setObjectKey(objectKey: String) {
        this.objectKey = objectKey
    }

    public func getIsIgnorePort() {
        return isIgnorePort
    }

    public func setIsIgnorePort(ignorePort: Bool) {
        isIgnorePort = ignorePort
    }
}
