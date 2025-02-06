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

public class Multipart <: HeaderResponse {
    private var partNumber = 0

    private var lastModified = Option<DateTime>.None

    private var etag = ""

    private var size = 0

    public init() {
    }

    /**
     * Constructor
     *
     * @param partNumber
     *            Part number
     * @param lastModified
     *            Last modification time of the part
     * @param etag
     *            Part ETag
     * @param size
     *            Part size, in bytes
     */
    public init(partNumber: Int64, lastModified: DateTime, etag: String, size: Int64) {
        this.partNumber = partNumber
        this.lastModified = lastModified
        this.etag = etag
        this.size = size
    }

    /**
     * Obtain the part number.
     *
     * @return Part number
     */
    public func getPartNumber() {
        return partNumber
    }

    /**
     * Obtain the last modification time of the part.
     *
     * @return Last modification time of the part
     */
    public func getLastModified() {
        return ServiceUtils.cloneDateIgnoreNull(this.lastModified)
    }

    /**
     * Obtain the ETag of the part.
     *
     * @return Part ETag
     */
    public func getEtag() {
        return etag
    }

    /**
     * Obtain the part size, in bytes.
     *
     * @return Part size
     */
    public func getSize() {
        return size
    }
}
