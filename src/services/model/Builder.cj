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

public class Builder {
    public var bucketName = ""

    public var key = ""

    public var versionId = ""

    public var isLatest = false

    public var lastModified = Option<DateTime>.None

    public var owner = Option<Owner>.None

    public var etag = ""

    public var size = 0

    public var storageClass = Option<StorageClassEnum>.None

    public var isDeleteMarker = false

    public var appendable = false

    public func setBucketName(bucketName: String) {
        this.bucketName = bucketName
        return this
    }

    public func setKey(key: String) {
        this.key = key
        return this
    }

    public func setVersionId(versionId: String) {
        this.versionId = versionId
        return this
    }

    public func setIsLatest(isLatest: Bool) {
        this.isLatest = isLatest
        return this
    }

    public func setLastModified(lastModified: Option<DateTime>) {
        if (lastModified.isSome()) {
            this.lastModified = DateTime.ofEpoch(
                second: lastModified.getOrThrow().toUnixTimeStamp().toSeconds(),
                nanosecond: 0
            )
        } else {
            this.lastModified = Option<DateTime>.None
        }
        return this
    }

    public func setOwner(owner: Owner) {
        this.owner = owner
        return this
    }

    public func setEtag(etag: String) {
        this.etag = etag
        return this
    }

    public func setSize(size: Int64) {
        this.size = size
        return this
    }

    public func setStorageClass(storageClass: Option<StorageClassEnum>) {
        this.storageClass = storageClass
        return this
    }

    public func setIsDeleteMarker(isDeleteMarker: Bool) {
        this.isDeleteMarker = isDeleteMarker
        return this
    }

    public func setAppendable(appendable: Bool) {
        this.appendable = appendable
        return this
    }

    public func builder(): VersionOrDeleteMarker {
        return VersionOrDeleteMarker(this)
    }
}
