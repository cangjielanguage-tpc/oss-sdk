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
package obs4cj. services.responseHandler

internal import std. collection.*
internal import std. core.*
internal import obs4cj.services.model.*
internal import std. convert.*

public class ListBucketsHandler <: SaxHandler {

 var  log =    SdkLoggerFactory.getLogger("")

    private var curTag: String

    private var elementText: String

    private let buckets: ArrayList<ObsBucket> = ArrayList<ObsBucket>()

    private var bucketsOwner: Option<Owner>

    private var currentBucket: Option<ObsBucket>

    private var marker: String

    private var maxKeys: Int16

    private var nextMarker: String

    private var truncated: Bool

    public func getBuckets(): ArrayList<ObsBucket> {
        return this.buckets
    }

    public func getOwnner(): Owner {
        return this.bucketsOwner.getOrThrow()
    }

    public func getMarker(): String {
        return this.marker
    }

    public func getMaxKeys(): Int16 {
        return this.maxKeys
    }

    public func getNextMarker(): String {
        return this.nextMarker
    }

    public func isTruncated(): Bool {
        return this.truncated
    }

    public init() {
        truncated = false
        marker = ""
        maxKeys = 0
        nextMarker = ""
        curTag = ""
        elementText = ""
        bucketsOwner = Option<Owner>.None
        currentBucket = Option<ObsBucket>.None
    }
    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>): Unit {
          println(attrs)
        curTag = name
        if (name == "Bucket") {
            currentBucket = ObsBucket()
        }
        if (name == "Owner") {
            bucketsOwner = Owner()
        }
    }
    public func endElement(name: String): Unit {
        if (name == "Marker") {
            marker = elementText
        } else if (name == "MaxKeys") {
            maxKeys = Int16.parse(elementText)
        } else if (name == "IsTruncated") {
            truncated = Bool.parse(elementText)
        } else if (name == "NextMarker") {
            nextMarker = elementText
        }

        if (bucketsOwner.isSome()) {
            if (name == "ID") {
                bucketsOwner.getOrThrow().id = elementText
            } else if (name == "DisplayName") {
                bucketsOwner.getOrThrow().displayName = elementText
            }
        }

        if (currentBucket.isSome()) {
            match (name) {
                case "Bucket" =>
                    buckets.append(currentBucket.getOrThrow())
                    currentBucket.getOrThrow().setOwner(bucketsOwner.getOrThrow())
                case "Name" => currentBucket.getOrThrow().setBucketName(elementText)

                case "Location" => currentBucket.getOrThrow().setLocation(elementText)

                case "ClusterType" => currentBucket.getOrThrow().setClustertype(elementText)

                case "CreationDate" =>
                   
                    var date = ServiceUtils.parseIso8601Date(elementText)
                    currentBucket.getOrThrow().setCreationDate(date)

                case "BucketType" =>
                        //todo设置 枚举  BucketTypeEnum.PFS  BucketTypeEnum.OBJECT   Constants.POSIX
                        if ("POSIX" == elementText) {
                    currentBucket.getOrThrow().setBucketType(BucketTypeEnum.PFS)
                } else {
                    currentBucket.getOrThrow().setBucketType(BucketTypeEnum.OBJECT)
                }

                case _ => log.info("no match")
            }
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
