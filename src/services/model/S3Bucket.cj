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

public open class S3Bucket <: HeaderResponse {
    protected var bucketName = ""

    protected var owner = Option<Owner>.None

    protected var creationDate = Option<DateTime>.None

    protected var location = ""

    protected var clustertype = ""

    protected var storageClass = Option<StorageClassEnum>.None

    protected var metadata = HashMap<String, Any>()

    protected var acl = Option<AccessControlList>.None

    protected var bucketTypeEnum = Option<BucketTypeEnum>.None

    public init() {
    }

    public init(bucketName: String, location: String) {
        this.bucketName = bucketName
        this.location = location
    }

    public func getBucketName() {
        return bucketName
    }

    public func setBucketName(bucketName: String) {
        this.bucketName = bucketName
    }

    public func getOwner() {
        return owner
    }

    public func setOwner(bucketOwner: Owner) {
        this.owner = bucketOwner
    }

    public func getCreationDate() {
        return ServiceUtils.cloneDateIgnoreNull(this.creationDate)
    }

    public func setCreationDate(bucketCreationDate: DateTime) {
        this.creationDate = ServiceUtils.cloneDateIgnoreNull(bucketCreationDate)
    }

    public func getMetadata() {
        return metadata
    }

    public func setMetadata(metadata: HashMap<String, Any>) {
        this.metadata.putAll(metadata)
    }

    public func getLocation() {
        return location
    }

    public func setLocation(location: String) {
        this.location = location
    }

    public func getAcl() {
        return acl
    }

    public func setAcl(acl: AccessControlList) {
        this.acl = acl
    }

    public func getBucketStorageClass() {
        return storageClass
    }

    public func setBucketStorageClass(storageClass: StorageClassEnum) {
        this.storageClass = storageClass
    }

    public func getClustertype() {
        return clustertype
    }

    public func setClustertype(clustertype: String) {
        this.clustertype = clustertype
    }
}
