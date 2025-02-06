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

public class KeyAndVersion {
    private var key = ""
    private var version = ""

    /**
     * Constructor
     *
     * @param key
     *            Object name
     * @param version
     *            Version ID of the object
     */
    public init(key: String, version: String) {
        this.key = key
        this.version = version
    }

    /**
     * Constructor
     *
     * @param key
     *            Object name
     */
    public func KeyAndVersion(key: String) {
        this.key = key
        this.version = ""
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
     * Obtain the object version ID.
     *
     * @return Version ID of the object
     */
    public func getVersion() {
        return version
    }

    /**
     * Set the object name.
     *
     * @param key
     *            Object name
     */
    public func setKey(key: String) {
        this.key = key
    }

    /**
     * Set the version ID of the object.
     *
     * @param version
     *            Version ID of the object
     */
    public func setVersion(version: String) {
        this.version = version
    }
}
