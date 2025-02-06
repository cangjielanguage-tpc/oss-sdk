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

public class ListPartsResult <: HeaderResponse {
    private var bucket = ""

    private var key = ""

    private var uploadId = ""

    private var initiator = Option<Owner>.None

    private var owner = Option<Owner>.None

    private var storageClass = Option<StorageClassEnum>.None

    private var multipartList = Option<ArrayList<Multipart>>.None

    private var maxParts = 0

    private var isTruncated = false

    private var partNumberMarker = ""

    private var nextPartNumberMarker = ""

    public init() {
    }

    public func setBucket(bucket: String) {
        this.bucket = bucket
    }

    public func setKey(key: String) {
        this.key = key
    }

    public func setUploadId(uploadId: String) {
        this.uploadId = uploadId
    }

    public func setInitiator(initiator: Owner) {
        this.initiator = initiator
    }

    public func setOwner(owner: Owner) {
        this.owner = owner
    }

    public func setStorageClass(storageClass: StorageClassEnum) {
        this.storageClass = storageClass
    }

    public func setMultipartList(multipartList: ArrayList<Multipart>) {
        this.multipartList = multipartList
    }

    public func setMaxParts(maxParts: Int64) {
        this.maxParts = maxParts
    }

    public func setIsTruncated(isTruncated: Bool) {
        this.isTruncated = isTruncated
    }

    public func setPartNumberMarker(partNumberMarker: String) {
        this.partNumberMarker = partNumberMarker
    }

    public func setNextPartNumberMarker(nextPartNumberMarker: String) {
        this.nextPartNumberMarker = nextPartNumberMarker
    }

    public func getBucket() {
        return bucket
    }

    /**
     * Obtain the name of the object involved in the multipart upload.
     *
     * @return Name of the object involved in the multipart upload
     */
    public func getKey() {
        return key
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
     * Creator of the multipart upload
     *
     * @return Creator of the multipart upload
     */
    public func getInitiator() {
        return initiator
    }

    /**
     * Query the creator of the multipart upload.
     *
     * @return Owner of the multipart upload
     */
    public func getOwner() {
        return owner
    }

    /**
     * Obtain the storage class of the object involved in the multipart upload.
     *
     * @return Storage class of the object involved in the multipart upload
     */
    public func getObjectStorageClass() {
        return storageClass
    }

    /**
     * Obtain the maximum number of uploaded parts to be listed.
     *
     * @return Maximum number of uploaded parts to be listed
     */
    public func getMaxParts() {
        return maxParts
    }

    /**
     * Obtain the list of uploaded parts.
     *
     * @return List of uploaded parts
     */
    public func getMultipartList() {
        if (this.multipartList.isNone()) {
            this.multipartList = ArrayList<Multipart>()
        }
        return multipartList
    }

    /**
     * Check whether the query result list is truncated. Value "true" indicates
     * that the results are incomplete while value "false" indicates that the
     * results are complete.
     *
     * @return Truncation identifier
     */
    public func GetIsTruncated() {
        return isTruncated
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
     * Obtain the start position for next listing.
     *
     * @return Start position for next listing
     */
    public func getNextPartNumberMarker() {
        return nextPartNumberMarker
    }
}
