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

public class ListPartsHandler <: SaxHandler {
    private var curTag: String = ""

    private var elementText: String = ""

    private var parts: ArrayList<Multipart> = ArrayList<Multipart>()

    private var bucketName = ""

    private var objectKey = ""

    private var uploadId = ""

    private var initiator = Option<Owner>.None

    private var owner = Option<Owner>.None

    private var storageClass = ""

    private var partNumberMarker = ""

    private var nextPartNumberMarker = ""

    private var encodingType = ""

    private var needDecode = false

    private var maxParts = 0

    private var isTruncated = false

    private var isInInitiator = false

    public func getMultiPartList() {
        return parts
    }

    public func getIsTruncated() {
        return isTruncated
    }

    public func getBucketName() {
        return bucketName
    }

    public func getObjectKey() {
        return objectKey
    }

    public func getUploadId() {
        return uploadId
    }

    public func getInitiator() {
        return initiator
    }

    public func getOwner() {
        return owner
    }

    public func getStorageClass() {
        return storageClass
    }

    public func getPartNumberMarker() {
        return partNumberMarker
    }

    public func getNextPartNumberMarker() {
        return nextPartNumberMarker
    }

    public func getEncodingType() {
        return encodingType
    }

    public func getMaxParts() {
        return maxParts
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    //part
    private var partNumber = 0

    private var lastModified = Option<DateTime>.None

    private var etag = ""

    private var size = 0

    private var multipart = Option<Multipart>.None

    //owner
    private var id = ""

    private var displayName = ""

    public func startElement(name: String, attrs: ArrayList<XmlAttr>): Unit {
          println(attrs)
        curTag = name
        if ("Part" == name) {
            multipart = Multipart()
        } else if ("Initiator" == name) {
            isInInitiator = true
            initiator = Owner()
        } else if ("Owner" == name) {
            isInInitiator = false
            owner = Owner()
        }
    }

    public func endElement(name: String) {
        if ("PartNumber" == name) {
            partNumber = Int64.parse(elementText)
        } else if ("LastModified" == name) {
        lastModified =  ServiceUtils.parseIso8601Date(elementText)
        } else if ("ETag" == name) {
            etag = elementText
        } else if ("Size" == name) {
            size = Int64.parse(elementText)
        } else if ("Part" == name) {
            parts.append(Multipart(partNumber, lastModified.getOrThrow(), etag, size))
        } else if ("ID" == name) {
            if (isInInitiator) {
                initiator.getOrThrow().setId(elementText)
            } else {
                owner.getOrThrow().setId(elementText)
            }
            id = elementText
        } else if ("DisplayName" == name) {
            owner.getOrThrow().setDisplayName(elementText)
            initiator.getOrThrow().setDisplayName(elementText)
            displayName = elementText
        } else if ("Bucket" == name) {
            bucketName = elementText
        } else if ("Key" == name) {
            objectKey = elementText
        } else if ("StorageClass" == name) {
            storageClass = elementText
        } else if ("UploadId" == name) {
            uploadId = elementText
        } else if ("PartNumberMarker" == name) {
            partNumberMarker = elementText
        } else if ("NextPartNumberMarker" == name) {
            nextPartNumberMarker = elementText
        } else if ("MaxParts" == name) {
            maxParts = Int64.parse(elementText)
        } else if ("IsTruncated" == name) {
            isTruncated = Bool.parse(elementText)
        } else if ("EncodingType" == name) {
            encodingType = elementText
            if (encodingType == "url") {
                needDecode = true
            }
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
