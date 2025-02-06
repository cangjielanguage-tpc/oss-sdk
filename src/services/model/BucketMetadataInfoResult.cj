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

public open class BucketMetadataInfoResult <: OptionsInfoResult {
    protected var storageClass: Option<StorageClassEnum>

    protected var location: String

    protected var obsVersion: String

    protected var availableZone: Option<AvailableZoneEnum>

    protected var epid: String

    protected var bucketType: BucketTypeEnum = BucketTypeEnum.OBJECT

    public init() {
        storageClass = Option<StorageClassEnum>.None
        availableZone = Option<AvailableZoneEnum>.None

        location = ""

        obsVersion = ""

        epid = ""
    }

    public func setbucketType(bucketTypeEnum: BucketTypeEnum) {
        this.bucketType = bucketTypeEnum
    }

    public func setBucketMetadataInfo(
        storageClass: Option<StorageClassEnum>,
        location: String,
        obsVersion: String,
        availableZone: Option<AvailableZoneEnum>,
        epid: String
    ) {
        this.storageClass = storageClass
        this.location = location
        this.obsVersion = obsVersion
        this.availableZone = availableZone
        this.epid = epid
    }

    public func getStorageClass(): Option<StorageClassEnum> {
        return storageClass
    }

    public func getLocation(): String {
        return location
    }

    public func getObsVersion(): String {
        return obsVersion
    }

    public func getAvailableZoneEnum(): Option<AvailableZoneEnum> {
        return availableZone
    }

    public func getEpid(): String {
        return epid
    }
}
