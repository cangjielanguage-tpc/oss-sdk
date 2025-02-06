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

 internal  import serialization.serialization.*

public class PartEtag <: Serializable<PartEtag> {
    private var etag = Option<String>.None

    private var partNumber = Option<Int64>.None

    public func serialize(): DataModel {
        return DataModelStruct().add(field<String>("etag", etag.getOrThrow())).add(
            field<Int64>("partNumber", partNumber.getOrThrow()))
    }

    public static func deserialize(dm: DataModel): PartEtag {
        let dms = match (dm) {
            case data: DataModelStruct => data
            case _ => throw Exception("this data is not DataModelStruct")
        }
        let result = PartEtag()
        result.etag = String.deserialize(dms.get("etag"))
        result.partNumber = Int64.deserialize(dms.get("partNumber"))

        return result
    }

    public func hashCode() {
        let prime = 31
        var result = 1
        if (etag.isSome()) {
            result = prime * result + etag.hashCode()
        } else {
            result = prime * result + 0
        }

        result = prime * result + partNumber.getOrThrow()
        return result
    }

    public init() {
    }

    /**
     * Constructor
     *
     * @param etag
     *            Part ETag
     * @param partNumber
     *            Part number
     */
    public init(etag: String, partNumber: Int64) {
        this.etag = etag
        this.partNumber = partNumber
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
     * Set the ETag of the part.
     *
     * @param etag
     *            Part ETag
     */
    public func setEtag(etag: String) {
        this.etag = etag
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
     * Set the part number.
     *
     * @param partNumber
     *            Part number
     */
    public func setPartNumber(partNumber: Int64) {
        this.partNumber = partNumber
    }
}
