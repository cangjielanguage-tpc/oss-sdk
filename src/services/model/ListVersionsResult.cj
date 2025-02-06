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

public class ListVersionsResult <: HeaderResponse {
    private var bucketName = ""

    private var prefix = ""

    public var keyMarker = ""

    private var nextKeyMarker = ""

    private var versionIdMarker = ""

    private var nextVersionIdMarker = ""

    private var maxKeys = ""

    private var isTruncated = false

    private var versions = Option<ArrayList<VersionOrDeleteMarker>>.None

    private var commonPrefixes = Option<ArrayList<String>>.None

    private var location = ""

    private var delimiter = ""

    public func getBucketName() {
        return bucketName
    }

    /**
     * Obtain the object name prefix used for listing versioning objects.
     *
     * @return Object name prefix used for listing versioning objects
     */
    public func getPrefix() {
        return prefix
    }

    /**
     * Obtain the start position for listing versioning objects (sorted by
     * object name).
     *
     * @return Start position for listing objects
     */
    public func getKeyMarker() {
        return keyMarker
    }

    /**
     * Obtain the start position for listing versioning objects (sorted by
     * version ID).
     *
     * @return Start position for listing objects
     */
    public func getVersionIdMarker() {
        return versionIdMarker
    }

    /**
     * Obtain the maximum number of versioning objects to be listed.
     *
     * @return Maximum number of versioning objects to be listed
     */
    public func getMaxKeys() {
        return maxKeys
    }

    /**
     * Check whether the query result list is truncated. Value "true" indicates
     * that the results are incomplete while value "false" indicates that the
     * results are complete.
     *
     * @return Truncation identifier
     */
    public func getLsTruncated() {
        return isTruncated
    }

    /**
     * Obtain the versioning object array in the bucket.
     *
     * @return Versioning object array in the bucket. For details, see
     *         {@link VersionOrDeleteMarker}.
     */
    public func getVersions() {
        if (versions.isSome()) {
            return versions.getOrThrow()
        }
        return ArrayList<VersionOrDeleteMarker>()
    }

    /**
     * Start position for next listing (sorted by object name)
     *
     * @return Start position for next listing
     */
    public func getNextKeyMarker() {
        return nextKeyMarker
    }

    /**
     * Obtain the start position for next listing (sorted by version ID).
     *
     * @return Start position for next listing
     */
    public func getNextVersionIdMarker() {
        return nextVersionIdMarker
    }

    /**
     * Obtain the list of prefixes to the names of grouped objects.
     *
     * @return List of prefixes to the names of grouped objects
     */
    public func getCommonPrefixes() {
        if (commonPrefixes.isNone()) {
            commonPrefixes = ArrayList<String>()
        }
        return commonPrefixes
    }

    /**
     * Obtain the bucket location.
     *
     * @return Bucket location
     */
    public func getLocation() {
        return location
    }

    /**
     * Obtain the character for grouping object names.
     *
     * @return Character for grouping object names
     */
    public func getDelimiter() {
        return delimiter
    }

    public func setBucketName(bucketName: String) {
        this.bucketName = bucketName
    }

    public func setPrefix(prefix: String) {
        this.prefix = prefix
    }

    public func setKeyMarker(keyMarker: String) {
        this.keyMarker = keyMarker
    }

    public func setNextKeyMarker(nextKeyMarker: String) {
        this.nextKeyMarker = nextKeyMarker
    }

    public func setVersionIdMarker(versionIdMarker: String) {
        this.versionIdMarker = versionIdMarker
    }

    public func setNextVersionIdMarker(nextVersionIdMarker: String) {
        this.nextVersionIdMarker = nextVersionIdMarker
    }

    public func setMaxKeys(maxKeys: String) {
        this.maxKeys = maxKeys
    }

    public func setIsTruncated(isTruncated: Bool) {
        this.isTruncated = isTruncated
    }

    public func setVersions(versions: Option<ArrayList<VersionOrDeleteMarker>>) {
        if (versions.isSome()) {
            this.versions = versions.getOrThrow().clone()
        } else {
            this.versions = Option<ArrayList<VersionOrDeleteMarker>>.None
        }
    }

    public func setCommonPrefixes(commonPrefixes: ArrayList<String>) {
        this.commonPrefixes = commonPrefixes
    }

    public func setLocation(location: String) {
        this.location = location
    }

    public func setDelimiter(delimiter: String) {
        this.delimiter = delimiter
    }
}
