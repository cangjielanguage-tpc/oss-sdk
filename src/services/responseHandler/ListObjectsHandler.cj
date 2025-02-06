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



  internal import encoding.url.*
internal import std. time.*

public class ListObjectsHandler <: SaxHandler {
    var log = SdkLoggerFactory.getLogger("ListObjectsHandler")

    private var curTag: String = ""

    private var elementText: String = ""

    private var currentObject: Option<ObsObject> = Option<ObsObject>.None

    private var currentOwner: Option<Owner> = Option<Owner>.None

    private var insideCommonPrefixes = false

    private let objects: ArrayList<ObsObject> = ArrayList<ObsObject>()

    private let commonPrefixes: ArrayList<String> = ArrayList<String>()

    private let letCommonPrefixes: ArrayList<String> = ArrayList<String>()

    private var currentExtendCommonPrefix: Option<ObsObject> = Option<ObsObject>.None

    private let extendCommonPrefixes: ArrayList<ObsObject> = ArrayList<ObsObject>()

    private var bucketName: String = ""

    private var requestPrefix: String = ""

    private var requestMarker: String = ""

    private var requestDelimiter: String = ""

    private var requestMaxKeys = 0

    private var listingTruncated = false

    private var lastKey: String = ""

    private var nextMarker: String = ""

    private var encodingType: String = ""

    private var needDecode = false

    public func getDecodedString(value: String, needDecode: Bool) {
        if (needDecode && !value.isEmpty()) {
            try {
                return URL.parse(value).toString()
            } catch (exception: Exception) {
                throw Exception("encoding fail")
            }
        }
        return value;
    }

    public func getMarkerForNextListing() {
        var valueStr = ""
        if (listingTruncated) {
            if (nextMarker.isEmpty()) {
                valueStr = lastKey
            } else {
                valueStr = nextMarker
            }
        } else {
            valueStr = ""
        }

        return getDecodedString(valueStr, needDecode)
    }

    public func getBucketName() {
        return bucketName
    }

    public func isListingTruncated() {
        return listingTruncated
    }

    public func getObjects(): ArrayList<ObsObject> {
        for (object in this.objects) {
            object.setObjectKey(getDecodedString(object.getObjectKey(), needDecode))
        }
        return this.objects
    }

    public func getCommonPrefixes(): ArrayList<String> {
        for (commonPrefix in commonPrefixes) {
            letCommonPrefixes.append(getDecodedString(commonPrefix, needDecode))
        }
        return letCommonPrefixes
    }

    public func getExtendCommonPrefixes(): ArrayList<ObsObject> {
        for (object in extendCommonPrefixes) {
            object.setObjectKey(getDecodedString(object.getObjectKey(), needDecode))
        }
        return extendCommonPrefixes
    }

    public func getRequestPrefix() {
        return getDecodedString(requestPrefix, needDecode)
    }

    public func getRequestMarker() {
        return getDecodedString(requestMarker, needDecode)
    }

    public func getNextMarker() {
        return getDecodedString(nextMarker, needDecode)
    }

    public func getRequestMaxKeys() {
        return requestMaxKeys
    }

    public func getRequestDelimiter() {
        return getDecodedString(requestDelimiter, needDecode)
    }

    public func getEncodingType() {
        return encodingType
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>) {
          println(attrs)
        curTag = name
        match (name) {
            case "Contents" =>
                currentObject = ObsObject()
                currentObject.getOrThrow().setBucketName(bucketName)

            case "Owner" => currentOwner = Owner()

            case "CommonPrefixes" =>
                insideCommonPrefixes = true
                currentExtendCommonPrefix = ObsObject()

            case _ => log.info("no match")
        }
    }

    public override func endElement(name: String): Unit {
        if (name == "Name") {
            bucketName = elementText
        } else if (!insideCommonPrefixes && name == "Prefix") {
            requestPrefix = elementText
        } else if (name == "Marker") {
            requestMarker = elementText
        } else if (name == "NextMarker") {
            nextMarker = elementText
        } else if (name == "MaxKeys") {
            requestMaxKeys = Int64.parse(elementText)
        } else if (name == "Delimiter") {
            requestDelimiter = elementText
        } else if (name == "IsTruncated") {
            listingTruncated = Bool.parse(elementText)
        } else if (name == "Contents") {
            objects.append(currentObject.getOrThrow())
        } else if (name == "DisplayName") {
            if (currentOwner.isSome()) {
                currentOwner.getOrThrow().setDisplayName(elementText)
            }
        } else if (name == "EncodingType") {
            encodingType = elementText
            if (encodingType == "url") {
                needDecode = true
            }
        }

        setCurrentObjectProperties(name, elementText)

        if (currentExtendCommonPrefix.isSome()) {
            if (insideCommonPrefixes && name == "Prefix") {
                commonPrefixes.append(elementText)
                currentExtendCommonPrefix.getOrThrow().setObjectKey(elementText)
            } else if (insideCommonPrefixes && name == "  ") {
                currentExtendCommonPrefix.getOrThrow().getMetadata().getOrThrow().setLastModified(
                    DateTime.ofEpoch(second: Int64.parse(elementText), nanosecond: 0))
            }
        }

        if (name == "CommonPrefixes") {
            extendCommonPrefixes.append(currentExtendCommonPrefix.getOrThrow())
            insideCommonPrefixes = false
        }
    }

    private func setCurrentObjectProperties(name: String, elementText: String) {
        if (name == "Key") {
            currentObject.getOrThrow().setObjectKey(elementText)
            lastKey = elementText
        } else if (name == "LastModified") {
            if (!insideCommonPrefixes) {
                try {
                    //源码进行了 ISO 8601 格式的日期解析
                    currentObject.getOrThrow().getMetadata().getOrThrow().setLastModified(
                        ServiceUtils.parseIso8601Date(elementText))
                } catch (e: Exception) {
                    log.error("Non-ISO8601 date for LastModified in bucket's object listing output: " + elementText)
                }
            }
        } else if (name == "ETag") {
            currentObject.getOrThrow().getMetadata().getOrThrow().setEtag(elementText)
        } else if (name == "Size") {
            currentObject.getOrThrow().getMetadata().getOrThrow().setContentLength(Int64.parse(elementText))
        } else if (name == "StorageClass") {
            currentObject.getOrThrow().getMetadata().getOrThrow().setObjectStorageClass(
                StorageClassEnum.getCode(elementText).getOrThrow())
        } else if (name == "ID") {
            if (currentOwner.isNone()) {
                currentOwner = Owner()
            }
            currentObject.getOrThrow().setOwner(currentOwner.getOrThrow())
            currentOwner.getOrThrow().setId(elementText)
        } else if (name == "Type") {
            currentObject.getOrThrow().getMetadata().getOrThrow().setAppendable("Appendable" == elementText)
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
