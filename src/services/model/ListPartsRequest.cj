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

public class ListPartsRequest <: BaseObjectRequest {
    private var uploadId = ""

    private var maxParts = 0

    private var partNumberMarker = 0

    private var encodingType = ""

    public init() {
    }

    /**
     * Constructor
     *
     * @param bucketName Name of the bucket to which the multipart upload belongs
     * @param objectKey        Name of the object involved in the multipart upload
     */
    public ListPartsRequest(bucketName: String, objectKey: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
    }

    /**
     * Constructor
     *
     * @param bucketName Name of the bucket to which the multipart upload belongs
     * @param objectKey        Name of the object involved in the multipart upload
     * @param uploadId   Multipart upload ID
     */
    public init(bucketName: String, objectKey: String, uploadId: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.uploadId = uploadId
    }

    /**
     * Constructor
     *
     * @param bucketName Name of the bucket to which the multipart upload belongs
     * @param objectKey        Name of the object involved in the multipart upload
     * @param uploadId   Multipart upload ID
     * @param maxParts   Maximum number of uploaded parts that can be listed
     */
    public init(bucketName: String, objectKey: String, uploadId: String, maxParts: Int64) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.uploadId = uploadId
        this.maxParts = maxParts
    }

    /**
     * Obtain the multipart upload ID.
     *
     * @return Multipart upload ID
     */
    public func getUploadId() {
        return uploadId
    }

    /**
     * Set the multipart upload ID.
     *
     * @param uploadId Multipart upload ID
     */
    public func setUploadId(uploadId: String) {
        this.uploadId = uploadId
    }

    /**
     * Obtain the maximum number of uploaded parts that can be listed.
     *
     * @return Maximum number of uploaded parts that can be listed
     */
    public func getMaxParts() {
        return maxParts
    }

    /**
     * Set the maximum number of uploaded parts that can be listed.
     *
     * @param maxParts Maximum number of uploaded parts that can be listed
     */
    public func setMaxParts(maxParts: Int64) {
        this.maxParts = maxParts
    }

    /**
     * Obtain the start position for listing parts.
     *
     * @return Start position for listing parts
     */
    public func getPartNumberMarker() {
        return partNumberMarker
    }

    /**
     * Set the start position for listing parts.
     *
     * @param partNumberMarker Start position for listing parts
     */
    public func setPartNumberMarker(partNumberMarker: Int64) {
        this.partNumberMarker = partNumberMarker
    }

    /**
     * Set encoding type to encode objectkeys, the value could be url
     *
     * @param encodingType encoding type for encoding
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
}
