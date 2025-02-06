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

public class ListBucketsRequest {
    private var queryLocation = true

    private var bucketType = Option<BucketTypeEnum>.None

    private var maxKeys = 0

    private var marker = ""

    public func isQueryLocation() {
        return queryLocation
    }

    /**
     * Specify whether to list the region information of all buckets.
     *
     * @param queryLocation
     *            Whether to list the region information of all buckets
     */
    public func setQueryLocation(queryLocation: Bool) {
        this.queryLocation = queryLocation
    }

    public func getBucketType() {
        return bucketType
    }

    public func setBucketType(bucketType: BucketTypeEnum) {
        this.bucketType = bucketType
    }

    public func getMaxKeys() {
        return maxKeys
    }

    public func setMaxKeys(maxKeys: Int64) {
        this.maxKeys = maxKeys
    }

    public func getMarker() {
        return marker
    }

    public func setMarker(marker: String) {
        this.marker = marker
    }
}
