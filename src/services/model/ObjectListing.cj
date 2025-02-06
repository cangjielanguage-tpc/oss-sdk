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

public class ObjectListing <: HeaderResponse {
    private var objectSummaries = Option<ArrayList<ObsObject>>.None

    private var commonPrefixes = Option<ArrayList<String>>.None

    private var extendCommonPrefixes = Option<ArrayList<ObsObject>>.None

    private var bucketName = ""

    private var truncated = false

    private var prefix = ""

    private var marker = ""

    private var maxKeys = 0

    private var delimiter = ""

    private var nextMarker = ""

    private var location = ""

    public func getNextMarker() {
        return nextMarker
    }

    /**
     * Obtain the list of objects in the bucket.
     *
     * @return List of objects in the bucket
     */
    public func getObjects() {
        if (this.objectSummaries.isNone()) {
            this.objectSummaries = ArrayList<ObsObject>()
        }
        return objectSummaries
    }

    /**
     * Obtain the list of prefixes to the names of grouped objects.
     *
     * @return List of prefixes to the names of grouped objects
     */
    public func getCommonPrefixes() {
        if (this.commonPrefixes.isNone()) {
            this.commonPrefixes = ArrayList<String>()
        }
        return commonPrefixes
    }

    /**
     * Obtain the list of prefixes to the names of grouped objects.
     *
     * @return List of prefixes to the names of grouped objects
     */
    public func getExtendCommonPrefixes() {
        if (this.extendCommonPrefixes.isNone()) {
            this.extendCommonPrefixes = ArrayList<ObsObject>()
        }
        return extendCommonPrefixes
    }

    /**
     * Obtain the bucket name.
     *
     * @return Bucket name
     */
    public func getBucketName() {
        return bucketName
    }

    /**
     * Check whether the query result list is truncated. Value "true" indicates
     * that the results are incomplete while value "false" indicates that the
     * results are complete.
     *
     * @return Truncation identifier
     */
    public func isTruncated() {
        return truncated
    }

    /**
     * Obtain the object name prefix used for filtering objects to be listed.
     *
     * @return Object name prefix used for listing versioning objects
     */
    public func getPrefix() {
        return prefix
    }

    /**
     * Obtain the start position for listing objects.
     *
     * @return Start position for listing objects
     */
    public func getMarker() {
        return marker
    }

    /**
     * Obtain the maximum number of objects to be listed.
     *
     * @return Maximum number of objects to be listed
     */
    public func getMaxKeys() {
        return maxKeys
    }

    /**
     * Obtain the character for grouping object names.
     *
     * @return Character for grouping object names
     */
    public func getDelimiter() {
        return delimiter
    }

    /**
     * Obtain the bucket location.
     *
     * @return Bucket location
     */
    public func getLocation() {
        return location
    }

    public func setObjectSummaries(objectSummaries: ArrayList<ObsObject>) {
        this.objectSummaries = objectSummaries
    }

    public func setCommonPrefixes(commonPrefixes: ArrayList<String>) {
        this.commonPrefixes = commonPrefixes
    }

    public func setExtendCommonPrefixes(extendCommonPrefixes: ArrayList<ObsObject>) {
        this.extendCommonPrefixes = extendCommonPrefixes
    }

    public func setBucketName(bucketName: String) {
        this.bucketName = bucketName
    }

    public func setTruncated(truncated: Bool) {
        this.truncated = truncated
    }

    public func setPrefix(prefix: String) {
        this.prefix = prefix
    }

    public func setMarker(marker: String) {
        this.marker = marker
    }

    public func setMaxKeys(maxKeys: Int64) {
        this.maxKeys = maxKeys
    }

    public func setDelimiter(delimiter: String) {
        this.delimiter = delimiter
    }

    public func setNextMarker(nextMarker: String) {
        this.nextMarker = nextMarker
    }

    public func setLocation(location: String) {
        this.location = location
    }
}
