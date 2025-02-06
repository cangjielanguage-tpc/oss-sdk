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

public class CopyPartRequest <: AbstractMultipartRequest {
    private var sourceBucketName = Option<String>.None

    private var sourceObjectKey = Option<String>.None

    private var destinationBucketName = Option<String>.None

    private var destinationObjectKey = Option<String>.None

    private var byteRangeStart = Option<Int64>.None

    private var byteRangeEnd = Option<Int64>.None

    private var sseCHeaderSource = Option<SseCHeader>.None

    private var sseCHeaderDestination = Option<SseCHeader>.None

    private var versionId = Option<String>.None

    private var partNumber = Option<Int64>.None

    public init() {
    }

    /**
     * Constructor
     *
     * @param uploadId
     *            Multipart upload ID
     * @param sourceBucketName
     *            Source bucket name
     * @param sourceObjectKey
     *            Source object name
     * @param destinationBucketName
     *            Destination bucket name
     * @param destinationObjectKey
     *            Destination object name
     * @param partNumber
     *            Part number
     */
    public init(uploadId: String, sourceBucketName: String, sourceObjectKey: String, destinationBucketName: String,
        destinationObjectKey: String, partNumber: Int64) {
        this.uploadId = uploadId
        this.sourceBucketName = sourceBucketName
        this.sourceObjectKey = sourceObjectKey
        this.destinationBucketName = destinationBucketName
        this.destinationObjectKey = destinationObjectKey
        this.partNumber = partNumber
    }

    /**
     * Obtain SSE-C decryption headers of the source object.
     *
     * @return SSE-C decryption headers of the source object
     */
    public func getSseCHeaderSource() {
        return sseCHeaderSource
    }

    /**
     * Set SSE-C decryption headers of the source object.
     *
     * @param sseCHeaderSource
     *            SSE-C decryption headers of the source object
     */
    public func setSseCHeaderSource(sseCHeaderSource: SseCHeader) {
        this.sseCHeaderSource = sseCHeaderSource
    }

    /**
     * Obtain SSE-C encryption headers of the destination object.
     *
     * @return SSE-C encryption headers of the destination object
     */
    public func getSseCHeaderDestination() {
        return sseCHeaderDestination
    }

    /**
     * Set SSE-C encryption headers for the destination object.
     *
     * @param sseCHeaderDestination
     *            SSE-C encryption headers of the destination object
     */
    public func setSseCHeaderDestination(sseCHeaderDestination: SseCHeader) {
        this.sseCHeaderDestination = sseCHeaderDestination
    }

    /**
     * Obtain the start position for copying.
     *
     * @return Start position for copying
     */
    public func getByteRangeStart() {
        return byteRangeStart
    }

    /**
     * Set the start position for copying.
     *
     * @param byteRangeStart
     *            Start position for copying
     *
     */
    public func setByteRangeStart(byteRangeStart: Int64) {
        this.byteRangeStart = byteRangeStart
    }

    /**
     * Obtain the end position for copying.
     *
     * @return End position for copying
     */
    public func getByteRangeEnd() {
        return byteRangeEnd
    }

    /**
     * Set the end position for copying.
     *
     * @param byteRangeEnd
     *            End position for copying
     *
     */
    public func setByteRangeEnd(byteRangeEnd: Int64) {
        this.byteRangeEnd = byteRangeEnd
    }

    /**
     * Obtain the part number of the to-be-copied part.
     *
     * @return Part number
     */
    public func getPartNumber() {
        return partNumber
    }

    /**
     * Set the part number of the to-be-copied part.
     *
     * @param partNumber
     *            Part number
     *
     */
    public func setPartNumber(partNumber: Int64) {
        this.partNumber = partNumber
    }

    /**
     * Obtain the source bucket name.
     *
     * @return Source bucket name
     */
    public func getSourceBucketName() {
        return sourceBucketName
    }

    /**
     * Set the source bucket name.
     *
     * @param bucketName
     *            Source bucket name
     *
     */
    public func setSourceBucketName(bucketName: String) {
        this.sourceBucketName = bucketName
    }

    /**
     * Obtain the source object name.
     *
     * @return Source object name
     */
    public func getSourceObjectKey() {
        return sourceObjectKey
    }

    /**
     * Set the source object name.
     *
     * @param objectKey
     *            Source object name
     *
     */
    public func setSourceObjectKey(objectKey: String) {
        this.sourceObjectKey = objectKey
    }

    /**
     * Obtain the name of the bucket (destination bucket) to which the multipart
     * upload belongs.
     *
     * @return Name of the bucket to which the multipart upload belongs
     */
    public func getDestinationBucketName() {
        return destinationBucketName
    }

    /**
     * Set the name of the bucket (destination bucket) to which the multipart
     * upload belongs.
     *
     * @param destBucketName
     *            Name of the bucket to which the multipart upload belongs
     *
     */
    public func setDestinationBucketName(destBucketName: String) {
        this.destinationBucketName = destBucketName
    }

    /**
     * Obtain the name of the object (destination object) involved in the
     * multipart upload.
     *
     * @return Name of the object involved in the multipart upload
     *
     */
    public func getDestinationObjectKey() {
        return destinationObjectKey
    }

    /**
     * Set the name of the object (destination object) involved in the multipart
     * upload.
     *
     * @param destObjectKey
     *            Name of the object involved in the multipart upload
     *
     */
    public func setDestinationObjectKey(destObjectKey: String) {
        this.destinationObjectKey = destObjectKey
    }

    /**
     * Obtain the version ID of the source object.
     *
     * @return Version ID of the source object
     *
     */
    public func getVersionId() {
        return versionId
    }

    /**
     * Set the version ID for the source object.
     *
     * @param versionId
     *            Version ID of the source object
     *
     */
    public func setVersionId(versionId: String) {
        this.versionId = versionId
    }

    /**
     * Obtain the name of the bucket (destination bucket) to which the multipart
     * upload belongs.
     *
     * @return Name of the bucket to which the multipart upload belongs
     */
    public func getBucketName() {
        return this.destinationBucketName.getOrThrow()
    }

    /**
     * Set the name of the bucket (destination bucket) to which the multipart
     * upload belongs.
     *
     * @param destBucketName
     *            Name of the bucket to which the multipart upload belongs
     *
     */
    public func setBucketName(bucketName: String) {
        this.destinationBucketName = bucketName
    }

    /**
     * Obtain the name of the object (destination object) involved in the
     * multipart upload.
     *
     * @return Name of the object involved in the multipart upload
     *
     */
    public func setObjectKey(objectKey: String) {
        this.destinationObjectKey = objectKey
    }

    /**
     * Obtain the name of the object (destination object) involved in the
     * multipart upload.
     *
     * @return Name of the object involved in the multipart upload
     *
     */
    public func getObjectKey() {
        return this.destinationObjectKey.getOrThrow()
    }
}
