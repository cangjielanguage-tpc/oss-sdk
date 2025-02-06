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

public open class DeleteObjectResult <: HeaderResponse {
    private var objectKey = ""

    private var version = ""

    private var versionId = ""

    private var deleteMarker = false

    private var deleteMarkerVersion = ""

    public init(objectKey: String, version: String, deleteMarker: Bool, deleteMarkerVersion: String) {
        super()
        this.objectKey = objectKey
        this.version = version
        this.deleteMarker = deleteMarker
        this.deleteMarkerVersion = deleteMarkerVersion
    }

    public init(deleteMarker: Bool, versionId: String) {
        this.deleteMarker = deleteMarker
        this.versionId = versionId
    }

    public init(deleteMarker: Bool, objectKey: String, versionId: String) {
        this.deleteMarker = deleteMarker
        this.objectKey = objectKey
        this.versionId = versionId
    }

    /**
         * Obtain the object name.
         *
         * @return Object name
         */
    public func getObjectKey() {
        return objectKey
    }

    /**
         * Obtain the object version ID.
         *
         * @return Version ID of the object
         */
    public func getVersion() {
        return version
    }

    /**
         * Check whether the deleted object is a delete marker
         *
         * @return Identifier specifying whether the object is a delete marker
         */
    public func isDeleteMarker() {
        return deleteMarker
    }

    /**
         * Obtain the version ID of the delete marker.
         *
         * @return Version ID of the delete marker
         */
    public func getDeleteMarkerVersion() {
        return deleteMarkerVersion
    }

    public func setObjectKey(objectKey: String) {
        this.objectKey = objectKey
    }

    public func gettoString() {
        return "DeleteObjectResult [objectKey=" + objectKey + ", version=" + version + ", deleteMarker=" +
            deleteMarker.toString() + ", deleteMarkerVersion=" + deleteMarkerVersion + "]";
    }
}
