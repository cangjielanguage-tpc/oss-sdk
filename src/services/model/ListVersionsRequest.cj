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

public class ListVersionsRequest<:GenericRequest {
    private var prefix = ""

    private var keyMarker = ""

    private var versionIdMarker = ""

    private var maxKeys = 0

    private var delimiter = ""

    private var listTimeout = 0

    private var encodingType = ""

    /**
     * Set encodingType used for encoding keys, the value can be url
     *
     * @param encodingType used for encoding keys, the value can be url
     */
    public func setEncodingType(encodingType: String) {
        this.encodingType = encodingType
    }

    /**
     * Get encodingType
     *
     * @return encodingType
     */
    public func getEncodingType() {
        return encodingType
    }

    /**
     * Obtain the object name prefix used for listing versioning objects.
     *
     * @return Object name prefix
     */
    public func getPrefix() {
        return prefix
    }

    /**
     * Set the object name prefix used for listing versioning objects.
     *
     * @param prefix
     *            Object name prefix
     */
    public func setPrefix(prefix: String) {
        this.prefix = prefix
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
     * Set the maximum number of versioning objects to be listed.
     *
     * @param maxKeys
     *            Maximum number of versioning objects to be listed
     */
    public func setMaxKeys(maxKeys: Int64) {
        this.maxKeys = maxKeys
    }

    /**
     * Character used for grouping versioning object names.
     *
     * @return Character for grouping object names
     */
    public func getDelimiter() {
        return delimiter
    }

    /**
     * Set the character used for grouping versioning object names.
     *
     * @param delimiter
     *            Character for grouping objet names
     */
    public func setDelimiter(delimiter: String) {
        this.delimiter = delimiter
    }

    /**
     * Obtain the start position (versionId) for listing versioning objects.
     *
     * @return Start position for listing versioning objects
     */
    public func getVersionIdMarker() {
        return versionIdMarker
    }

    /**
     * Set the start position (versionId) for listing versioning objects.
     *
     * @param versionIdMarker
     *            Start position for listing versioning objects
     */
    public func setVersionIdMarker(versionIdMarker: String) {
        this.versionIdMarker = versionIdMarker
    }

    /**
     * Obtain the start position for listing versioning objects.
     *
     * @return Start position for listing versioning objects
     */
    public func getKeyMarker() {
        return keyMarker
    }

    /**
     * Set the start position for listing versioning objects.
     *
     * @param keyMarker
     *            Start position for listing versioning objects
     */
    public func setKeyMarker(keyMarker: String) {
        this.keyMarker = keyMarker
    }

    public func getListTimeout() {
        return listTimeout
    }

    public func setListTimeout(listTimeout: Int64) {
        this.listTimeout = listTimeout
    }
}
