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

public class MultipartUploadListing <: HeaderResponse {
    private var bucketName = ""

    private var keyMarker = ""

    private var uploadIdMarker = ""

    private var nextKeyMarker = ""

    private var nextUploadIdMarker = ""

    private var prefix = ""

    private var maxUploads = 0

    private var truncated = false

    private var multipartTaskList = Option<ArrayList<MultipartUpload>>.None

    private var delimiter = ""

    private var commonPrefixes = Option<Array<String>>.None

    public init() {
    }

    public func getIsTruncated() {
        return truncated
    }

    public func setIsTruncated(truncated: Bool) {
        this.truncated = truncated
    }

    /**
     * Obtain the list of prefixes to the names of grouped objects.
     *
     * @return List of prefixes to the names of grouped objects
     */
    public func getCommonPrefixes() {
        if (commonPrefixes.isSome()) {
            return commonPrefixes.getOrThrow().clone()
        }
        return Array<String>()
    }

    public func setCommonPrefixes(commonPrefixes: Array<String>) {
        this.commonPrefixes = commonPrefixes
    }

    /**
     * Obtain the start position for listing multipart uploads in the request
     * (sorted by multipart upload ID).
     *
     * @return Start position for listing multipart uploads in the request
     */
    public func getUploadIdMarker() {
        return uploadIdMarker
    }

    public func setUploadIdMarker(uploadIdMarker: String) {
        this.uploadIdMarker = uploadIdMarker
    }

    /**
     * Start position for next listing (sorted by object name)
     *
     * @return Start position for next listing
     */
    public func getNextKeyMarker() {
        return nextKeyMarker
    }

    public func setNextKeyMarker(nextKeyMarker: String) {
        this.nextKeyMarker = nextKeyMarker
    }

    /**
     * Obtain the start position for next listing (sorted by multipart upload
     * ID).
     *
     * @return Start position for next listing
     */
    public func getNextUploadIdMarker() {
        return nextUploadIdMarker
    }

    public func setNextUploadIdMarker(nextUploadIdMarker: String) {
        this.nextUploadIdMarker = nextUploadIdMarker
    }

    /**
     * Obtain the list of multipart uploads unfinished in the bucket.
     *
     * @return List of multipart uploads unfinished in the bucket
     */
    public func getMultipartTaskList() {
        if (this.multipartTaskList.isNone()) {
            this.multipartTaskList = ArrayList<MultipartUpload>()
        }
        return multipartTaskList
    }

    public func setMultipartTaskList(multipartTaskList: ArrayList<MultipartUpload>) {
        this.multipartTaskList = multipartTaskList
    }

    /**
     * Obtain the name of the bucket to which the multipart uploads belong.
     *
     * @return Name of the bucket to which the multipart uploads belong
     */
    public func getBucketName() {
        return bucketName
    }

    public func setBucketName(bucketName: String) {
        this.bucketName = bucketName
    }

    /**
     * Obtain the delimiter in the request for listing multipart uploads.
     *
     * @return Delimiter in the request for listing multipart uploads
     */
    public func getDelimiter() {
        return delimiter
    }

    public func setDelimiter(delimiter: String) {
        this.delimiter = delimiter
    }

    /**
     * Obtain the start position for listing multipart uploads (sorted by object
     * name)
     *
     * @return Start position for listing multipart uploads
     */
    public func getKeyMarker() {
        return keyMarker 
    }
    public func setKeyMarker(keyMarker: String) {
        this.keyMarker = keyMarker
    }

    /**
     * Obtain the maximum number of multipart uploads to be listed.
     *
     * @return Maximum number of multipart uploads to be listed
     */
    public func getMaxUploads() {
        return maxUploads
    }

    public func setMaxUploads(maxUploads: Int64) {
        this.maxUploads = maxUploads
    }

    /**
     * Obtain the prefix for listing multipart uploads.
     *
     * @return Prefix for listing multipart uploads
     */
    public func getPrefix() {
        return prefix
    }

    public func setPrefix(prefix: String) {
        this.prefix = prefix
    }
}
