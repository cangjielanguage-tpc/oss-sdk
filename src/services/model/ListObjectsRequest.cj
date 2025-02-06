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

public class ListObjectsRequest <: GenericRequest {
    private var prefix = ""

    private var marker = ""

    private var maxKeys = 0

    private var delimiter = ""

    private var listTimeout = 0

    private var encodingType = ""

    public init() {
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     */
    public  init(bucketName: String) {
        this.bucketName = bucketName
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param maxKeys
     *            Maximum number of objects to be listed
     */
    public  init(bucketName: String, maxKeys: Int64) {
        this.bucketName = bucketName
        this.maxKeys = maxKeys
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param prefix
     *            Object name prefix, used for filtering objects to be listed
     * @param marker
     *            Start position for listing objects
     * @param delimiter
     *            Character used for grouping object names
     * @param maxKeys
     *            Maximum number of objects to be listed
     */
    public  init(bucketName: String, prefix: String, marker: String, delimiter: String, maxKeys: Int64) {
        this.bucketName = bucketName
        this.maxKeys = maxKeys
        this.marker = marker
        this.prefix = prefix
        this.delimiter = delimiter
    }

    /**
       Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param prefix
     *            Object name prefix, used for filtering objects to be listed
     * @param marker
     *            Start position for listing objects
     * @param delimiter
     *            Character used for grouping object names
     * @param maxKeys
     *            Maximum number of objects to be listed
     * @param encodingType
     *            Use this encoding type to encode keys that contains invalid characters, the value could be "url"
     */
    public  init(
        bucketName: String,
        prefix: String,
        marker: String,
        delimiter: String,
        maxKeys: Int64,
        encodingType: String
    ) {
        this.bucketName = bucketName
        this.maxKeys = maxKeys
        this.marker = marker
        this.delimiter = delimiter
        this.prefix = prefix
        this.encodingType = encodingType
    }

    /**
     * Obtain the object name prefix used for filtering objects to be listed.
     *
     * @return Object name prefix
     */
    public func getPrefix() {
        return prefix
    }

    /**
     * Set the object name prefix used for filtering objects to be listed.
     *
     * @param prefix
     *            Object name prefix
     */
    public func setPrefix(prefix: String) {
        this.prefix = prefix
    }

    /**
     * Obtain the start position for listing objects.
     *
     * @return Start position marker
     */
    public func getMarker() {
        return marker
    }

    /**
     * Set the start position for listing objects.
     *
     * @param marker
     *            Start position marker
     */
    public func setMarker(marker: String) {
        this.marker = marker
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
     * Set the maximum number of objects to be listed.
     *
     * @param maxKeys
     *            Maximum number of objects to be listed
     */
    public func setMaxKeys(maxKeys: Int64) {
        this.maxKeys = maxKeys
    }

    /**
     * Set encoding type to encode objectkeys, the value could be url
     * @param encodingType
     *             encoding type for encoding
     */
    public func setEncodingType(encodingType: String) {
        this.encodingType = encodingType
    }

    /**
     * Obtain the character used for grouping object names.
     *
     * @return Character for grouping object names
     */
    public func getDelimiter() {
        return delimiter
    }

    /**
     * Get encoding type to encode objectkeys
     *
     * @return encoding type for encoding
     */
    public func getEncodingType() {
        return encodingType
    }

    /**
     * Set the character used for grouping object names.
     *
     * @param delimiter
     *            Character for grouping object names
     */
    public func setDelimiter(delimiter: String) {
        this.delimiter = delimiter
    }

    public func getListTimeout() {
        return listTimeout
    }

    public func setListTimeout(listTimeout: Int64) {
        this.listTimeout = listTimeout
    }
}
