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

public class ListMultipartUploadsRequest <: GenericRequest {
    private var prefix = ""

    private var delimiter = ""

    private var maxUploads = 0

    private var keyMarker = ""

    private var uploadIdMarker = ""

    private var encodingType = ""

    public init() {
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     */
    public init(bucketName: String) {
        this.bucketName = bucketName
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param maxUploads
     *            Maximum number of listed multipart uploads
     */
    public ListMultipartUploadsRequest(bucketName: String, maxUploads: Int64) {
        this.bucketName = bucketName
        this.maxUploads = maxUploads
    }

    /**
     * Obtain the prefix of names of the returned objects involved in the
     * multipart uploads.
     *
     * @return Object name prefix
     */
    public func getPrefix() {
        return prefix
    }

    /**
     * Set the prefix of names of the returned objects involved in the multipart
     * uploads.
     *
     * @param prefix
     *            Object name prefix
     */
    public func setPrefix(prefix: String) {
        this.prefix = prefix
    }

    /**
     * Obtain the character used for sorting objects involved in the multipart
     * uploads into different groups.
     *
     * @return Character for grouping object names
     */
    public func getDelimiter() {
        return delimiter
    }

    /**
     * Set the character used for sorting objects involved in the multipart
     * uploads into different groups
     *
     * @param delimiter
     *            Character for grouping object names
     */
    public func setDelimiter(delimiter: String) {
        this.delimiter = delimiter
    }

    /**
     * Obtain the start position for query (sorted by object name).
     *
     * @return Start position for query
     */
    public func getKeyMarker() {
        return keyMarker
    }

    /**
     * Set the start position for query (sorted by object name).
     *
     * @param keyMarker
     *            Start position for query
     */
    public func setKeyMarker(keyMarker: String) {
        this.keyMarker = keyMarker
    }

    /**
     * Obtain the start position for query (sorted by multipart upload ID). This
     * parameter is valid when used together with "keyMarker" and it specifies
     * the start position of the returned result.
     *
     * @return Start position for query
     */
    public func getUploadIdMarker() {
        return uploadIdMarker
    }

    /**
     * Set the start position for query (sorted by multipart upload ID). This
     * parameter is valid when used together with "keyMarker" and it specifies
     * the start position of the returned result.
     *
     * @param uploadIdMarker
     *            Start position for query
     */
    public func setUploadIdMarker(uploadIdMarker: String) {
        this.uploadIdMarker = uploadIdMarker
    }

    /**
     * Obtain the maximum number of listed multipart uploads.
     *
     * @return Maximum number of listed multipart uploads
     */
    public func getMaxUploads() {
        return maxUploads
    }

    /**
     * Set the maximum number of listed multipart uploads.
     *
     * @param maxUploads
     *            Maximum number of listed multipart uploads
     */
    public func setMaxUploads(maxUploads: Int64) {
        this.maxUploads = maxUploads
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
}
