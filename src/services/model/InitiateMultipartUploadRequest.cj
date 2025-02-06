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

public class InitiateMultipartUploadRequest <: PutObjectBasicRequest {
    private var metadata = Option<ObjectMetadata>.None

    private var expires = 0

    private var encodingType = ""

    public init() {
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Name of the bucket to which the multipart upload belongs
     * @param objectKey
     *            Name of the object involved in the multipart upload
     */
    public init(bucketName: String, objectKey: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Name of the bucket to which the multipart upload belongs
     * @param objectKey
     *            Name of the object involved in the multipart upload
     * @param encodingType
     *            Use this encoding type to encode keys that contains invalid characters, the value could be "url"
     */
    public init(bucketName: String, objectKey: String, encodingType: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.encodingType = encodingType
    }

    /**
     * Obtain the expiration time of the object generated after the multipart
     * upload is complete.
     *
     * @return Expiration time of the object
     */
    public func getExpires() {
        return expires
    }

    /**
     * Set the expiration time of the object generated after the multipart
     * upload is complete. The value must be an integer.
     *
     * @param expires
     *            Expiration time of the object
     */
    public func setExpires(expires: Int64) {
        this.expires = expires
    }

    /**
     * Set encoding type to encode objectkeys, the value could be url
     *
     * @param encodingType
     *             encoding type for encoding
     */
    public func setEncodingType(encodingType: String) {
        this.encodingType = encodingType
    }

    /**
     * Get encoding type to encode objectkeys
     *
     * @return encoding type for encoding
     */
    public func getEncodingType() {
        return encodingType
    }


     public func getMetadata() {
        return metadata
    }

    /**
     * Obtain object properties, including customized metadata. "content-type"
     * is supported.
     *
     * @param metadata
     *            Object properties
     */
    public func setMetadata( metadata:ObjectMetadata) {
        this.metadata = metadata
    }
}
