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

internal import std. collection.*
internal import std. core.*

public class ListBucketsResult <: HeaderResponse{
    public var buckets: Option<ArrayList<ObsBucket>>

    public var owner: Option<Owner>

    public var truncated: Bool

    public var marker: String

    public var maxKeys: Int16

    public var nextMarker: String

    public init() {
        buckets = Option<ArrayList<ObsBucket>>.None
        owner = Option<Owner>.None
        truncated = false
        marker = ""
        maxKeys = 0
        nextMarker = ""
    }

      public func getBuckets() {
        if (buckets.isNone()) {
            buckets =  ArrayList<ObsBucket>()
        }
        return buckets
    }

    public func getOwner() {
        return owner
    }

    public func isTruncated() {
        return truncated
    }

    public func getMarker() {
        return marker
    }

    public func getMaxKeys() {
        return maxKeys
    }

    public func getNextMarker() {
        return nextMarker
    }
}
