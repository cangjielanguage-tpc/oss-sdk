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

public class CopyObjectResult <: HeaderResponse {
    private var etag = ""

    private var lastModified = Option<DateTime>.None

    private var versionId = ""

    private var copySourceVersionId = ""

    private var storageClass = Option<StorageClassEnum>.None

    public init(){
      
    }

    public init(
        etag: String,
        lastModified: DateTime,
        versionId: String,
        copySourceVersionId: String,
        storageClass: Option<StorageClassEnum>
    ) {
        this.etag = etag
        this.lastModified = ServiceUtils.cloneDateIgnoreNull(lastModified)
        this.versionId = versionId
        this.copySourceVersionId = copySourceVersionId
        this.storageClass = storageClass
    }

    /**
     * Obtain the ETag of the destination object.
     *
     * @return ETag value of the destination object
     */
    public func getEtag() {
        return etag
    }

    /**
     * Last modification time of the destination object
     *
     * @return Last modification time of the destination object
     */
    public func getLastModified() {
        return ServiceUtils.cloneDateIgnoreNull(this.lastModified)
    }

    /**
     * Obtain the version ID of the destination object.
     *
     * @return Version ID of the object
     */
    public func getVersionId() {
        return versionId
    }

    /**
     * Obtain the version ID of the source object.
     *
     * @return Version ID of the object
     */
    public func getCopySourceVersionId() {
        return copySourceVersionId
    }

    /**
     * Obtain the storage class of the destination object.
     *
     * @return Object storage class
     */
    public func getObjectStorageClass() {
        return storageClass
    }
}
