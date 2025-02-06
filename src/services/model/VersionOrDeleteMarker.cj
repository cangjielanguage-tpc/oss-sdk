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

internal import std.time.*

public class VersionOrDeleteMarker {

    public var bucketName: String

    public var key: String

    public var versionId: String

    public var isLatest: Bool

    public var lastModified: Option<DateTime>

    public var owner: Owner

    public var etag: String

    public var size: Int64

    public var storageClass: Option<StorageClassEnum>

    public var isDeleteMarker: Bool

    public var appendable: Bool

    /**
     *
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param key
     *            Object name
     * @param versionId
     *            Version ID
     * @param isLatest
     *            Identifier indicating whether the object is of the current
     *            version
     * @param lastModified
     *            Last modification date
     * @param owner
     *            Owner
     * @param etag
     *            ETag of the object
     * @param size
     *            Object size (in bytes)
     * @param storageClass
     *            Storage class of the object
     * @param isDeleteMarker
     *            Whether the versioning object has been deleted
     * @param appendable
     *            Whether object is appendable
     */
    public init(builder: Builder) {
        this.bucketName = builder.bucketName
        this.key = builder.key
        this.versionId = builder.versionId
        this.isLatest = builder.isLatest
        if (builder.lastModified.isSome()) {
            this.lastModified = DateTime.ofEpoch(second: builder.lastModified.getOrThrow().toUnixTimeStamp().toSeconds(),
                nanosecond: 0)
        } else {
            this.lastModified = Option<DateTime>.None
        }
        this.owner = builder.owner.getOrThrow()
        this.etag = builder.etag
        this.size = builder.size
        this.storageClass = builder.storageClass.getOrThrow()
        this.isDeleteMarker = builder.isDeleteMarker
        this.appendable = builder.appendable
    }

    /**
     * Obtain the object name.
     *
     * @return Object name
     */
    public func getKey() {
        return key
    }

    /**
     * Obtain the object name.
     *
     * @return Object name
     */
    public func getObjectKey() {
        return key
    }

    /**
     * Obtain the object version ID.
     *
     * @return Version ID of the object
     */
    public func getVersionId() {
        return versionId
    }

    /**
     * Check whether the object is of the current version.
     *
     * @return Identifier indicating whether the object is of the current
     *         version
     */
    public func getIsLatest() {
        return isLatest
    }

    /**
     * Obtain the last modification date of the object.
     *
     * @return Last modification date of the object
     */
    public func getLastModified() {
        if (this.lastModified.isSome()) {
            return DateTime.ofEpoch(second: this.lastModified.getOrThrow().toUnixTimeStamp().toSeconds(),
                nanosecond: 0)
        } else {
            return Option<DateTime>.None
        }
    }

    /**
     * Obtain the owner of the object.
     *
     * @return Owner of the object
     */
    public func getOwner() {
        return owner
    }

    /**
     * Obtain the storage class of the object.
     *
     * @return Storage class of the object
     */
    public func getStorageClass() {
        if (this.storageClass.isSome()) {
            return this.storageClass.getOrThrow()
        }
        return Option<StorageClassEnum>.None
    }

    /**
     * Obtain the storage class of the object.
     *
     * @return Storage class of the object
     */
    public func getObjectStorageClass() {
        return storageClass
    }

    /**
     * Obtain ETag of the object.
     *
     * @return Object ETag
     */
    public func getEtag() {
        return etag
    }

    /**
     * Obtain the object size (in bytes).
     *
     * @return Object size
     */
    public func getSize() {
        return size
    }

    /**
     * Check whether the versioning object has been deleted.
     *
     * @return Identifier indicating whether the versioning object has been
     *         deleted
     */
    public func getIsDeleteMarker() {
        return isDeleteMarker
    }

    /**
     * Identify whether an object is appendable.
     *
     * @return Identifier specifying whether the object is an appendable object
     */
    public func isAppendable() {
        return appendable
    }

    /**
     * Obtain the name of the bucket to which the versioning object belongs.
     *
     * @return Name of the versioning object-residing bucket
     */
    public func getBucketName() {
        return bucketName
    }

    public func setKey(key: String) {
        this.key = key
    }
}
