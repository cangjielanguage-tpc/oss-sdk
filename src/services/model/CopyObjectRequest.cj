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

 internal import obs4cj. util.*



public class CopyObjectRequest <: PutObjectBasicRequest {
    private var sourceBucketName = ""

    private var sourceObjectKey = ""

    private var newObjectMetadata = Option<ObjectMetadata>.None

    private var replaceMetadata = false

    private var ifModifiedSince = Option<DateTime>.None

    private var ifUnmodifiedSince = Option<DateTime>.None

    private var ifMatchTag = ""

    private var ifNoneMatchTag = ""

    private var versionId = ""

    private var sseCHeaderSource = Option<SseCHeader>.None

    /**
     * Constructor
     *
     * @param sourceBucketName
     *            Source bucket name
     * @param sourceObjectKey
     *            Source object name
     * @param destinationBucketName
     *            Destination bucket name
     * @param destinationObjectKey
     *            Destination object name
     */
    public init() {
    }
    
    public init(
        sourceBucketName: String,
        sourceObjectKey: String,
        destinationBucketName: String,
        destinationObjectKey: String
    ) {
        this.sourceBucketName = sourceBucketName
        this.sourceObjectKey = sourceObjectKey
        this.bucketName = destinationBucketName
        this.objectKey = destinationObjectKey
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
     * Obtain the time condition for copying the object: Only when the source
     * object is modified after the point in time specified by this parameter,
     * it can be copied otherwise, "412 Precondition Failed" will be returned.
     *
     * @return Time condition set for copying the object
     */
    public func getIfModifiedSince() {
        return ServiceUtils.cloneDateIgnoreNull(this.ifModifiedSince)
    }

    /**
     * Set the time condition for copying the object: Only when the source
     * object is modified after the point in time specified by this parameter,
     * it can be copied otherwise, "412 Precondition Failed" will be returned.
     *
     * @param ifModifiedSince
     *            Time condition set for copying the object
     *
     */
    public func setIfModifiedSince(ifModifiedSince: DateTime) {
        this.ifModifiedSince = ServiceUtils.cloneDateIgnoreNull(ifModifiedSince)
    }

    /**
     * Obtain the time condition for copying the object: Only when the source
     * object remains unchanged after the point in time specified by this
     * parameter, it can be copied otherwise, "412 Precondition Failed" will be
     * returned.
     *
     * @return Time condition set for copying the object
     */
    public func getIfUnmodifiedSince() {
        return ServiceUtils.cloneDateIgnoreNull(this.ifUnmodifiedSince)
    }

    /**
     * Set the time condition for copying the object: Only when the source
     * object remains unchanged after the point in time specified by this
     * parameter, it can be copied otherwise, "412 Precondition Failed" will be
     * returned.
     *
     * @param ifUnmodifiedSince
     *            Time condition set for copying the object
     */
    public func setIfUnmodifiedSince(ifUnmodifiedSince: DateTime) {
        this.ifUnmodifiedSince = ServiceUtils.cloneDateIgnoreNull(ifUnmodifiedSince)
    }

    /**
     * Obtain the ETag verification condition for copying the object: Only when
     * the ETag of the source object is the same as that specified by this
     * parameter, the object can be copied. Otherwise, "412 Precondition Failed"
     * will be returned.
     *
     * @return ETag verification condition set for copying the object
     */
    public func getIfMatchTag() {
        return ifMatchTag
    }

    /**
     * Set the ETag verification condition for copying the object: Only when the
     * ETag of the source object is the same as that specified by this
     * parameter, the object can be copied. Otherwise, "412 Precondition Failed"
     * will be returned.
     *
     * @param ifMatchTag
     *            ETag verification condition set for copying the object
     */
    public func setIfMatchTag(ifMatchTag: String) {
        this.ifMatchTag = ifMatchTag
    }

    /**
     * Obtain the ETag verification condition for copying the object: Only when
     * the ETag of the source object is different from that specified by this
     * parameter, the object will be copied. Otherwise,
     * "412 Precondition Failed" will be returned.
     *
     * @return ETag verification condition set for copying the object
     */
    public func getIfNoneMatchTag() {
        return ifNoneMatchTag
    }

    /**
     * Set the ETag verification condition for copying the object: Only when the
     * ETag of the source object is different from that specified by this
     * parameter, the object will be copied. Otherwise,
     * "412 Precondition Failed" will be returned.
     *
     * @param ifNoneMatchTag
     *            ETag verification condition set for copying the object
     *
     */
    public func setIfNoneMatchTag(ifNoneMatchTag: String) {
        this.ifNoneMatchTag = ifNoneMatchTag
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
     * @param sourceBucketName
     *            Source bucket name
     */
    public func setSourceBucketName(sourceBucketName: String) {
        this.sourceBucketName = sourceBucketName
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
     * @param sourceObjectKey
     *            Source object name
     */
    public func setSourceObjectKey(sourceObjectKey: String) {
        this.sourceObjectKey = sourceObjectKey
    }

    /**
     * Obtain the destination bucket name.
     *
     * @return Destination bucket name
     */
    public func getDestinationBucketName() {
        return this.bucketName
    }

    /**
     * Set the destination bucket name.
     *
     * @param destinationBucketName
     *            Destination bucket name
     */
    public func setDestinationBucketName(destinationBucketName: String) {
        this.bucketName = destinationBucketName
    }

    /**
     * Obtain the destination object name.
     *
     * @return Destination object name
     */
    public func getDestinationObjectKey() {
        return this.objectKey
    }

    /**
     * Set the destination object name.
     *
     * @param destinationObjectKey
     *            Destination object name
     */
    public func setDestinationObjectKey(destinationObjectKey: String) {
        this.objectKey = destinationObjectKey
    }

    /**
     * Obtain the properties, including customized metadata, of the destination
     * object.
     *
     * @return ObjectMetadata Properties of the destination object
     */
    public func getNewObjectMetadata() {
        return newObjectMetadata
    }

    /**
     * Set the properties, including customized metadata, of the destination
     * object.
     *
     * @param newObjectMetadata
     *            Properties of the destination object
     */
    public func setNewObjectMetadata(newObjectMetadata: ObjectMetadata) {
        this.newObjectMetadata = newObjectMetadata
    }

    /**
     * Obtain the identifier specifying whether to replace properties of the
     * destination object. "true" indicates that properties will be replaced
     * (used together with "setNewObjectMetadata") and "false" indicates that
     * the destination object inherits properties from the source object.
     *
     * @return Identifier specifying whether to replace the properties of the
     *         destination object
     */
    public func isReplaceMetadata() {
        return replaceMetadata
    }

    /**
     * Set the identifier specifying whether to replace properties of the
     * destination object. "true" indicates that properties will be replaced
     * (used together with "setNewObjectMetadata") and "false" indicates that
     * the destination object inherits properties from the source object.
     *
     * @param replaceMetadata
     *            Identifier specifying whether to replace the properties of the
     *            destination object
     *
     */
    public func setReplaceMetadata(replaceMetadata: Bool) {
        this.replaceMetadata = replaceMetadata
    }
}
