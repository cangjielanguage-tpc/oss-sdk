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

public class ListVersionsHandler <: SaxHandler {

   var log =  SdkLoggerFactory.getLogger("ListVersionsHandler")
    private var curTag: String = ""

    private var elementText: String = ""

    private let items = ArrayList<VersionOrDeleteMarker>()

    private let commonPrefixes = ArrayList<String>()

    private let letCommonPrefixes = ArrayList<String>()

    private var key = ""

    private var versionId = ""

    private var isLatest = false

    private var lastModified = Option<DateTime>.None

    private var owner = Option<Owner>.None

    private var etag = ""

    private var size = 0

    private var storageClass = ""

    private var isAppendable = false

    private var insideCommonPrefixes = false

    // Listing properties.
    private var bucketName = ""

    private var requestPrefix = ""

    private var keyMarker = ""

    private var versionIdMarker = ""

    private var requestMaxKeys = 0

    private var listingTruncated = false

    private var nextMarker = ""

    private var nextVersionIdMarker = ""

    private var delimiter = ""

    private var encodingType = ""

    private var needDecode = false

    public func getDecodedString(value: String, needDecode: Bool) {
        if (needDecode && !value.isEmpty()) {
            try {
                return URL.parse(value).toString()
            } catch (exception: Exception) {
                log.error("encoding fail")
            }
        }
        return value;
    }

    public func getDelimiter() {
        return getDecodedString(this.delimiter, needDecode)
    }

    public func getBucketName() {
        return this.bucketName
    }

    public func isListingTruncated() {
        return listingTruncated
    }

    public func getItems() {
        for (marker in this.items) {
            marker.setKey(getDecodedString(marker.getKey(), needDecode))
        }
        return this.items
    }

    public func getCommonPrefixes() {
        for (commonPrefix in commonPrefixes) {
            letCommonPrefixes.append(getDecodedString(commonPrefix, needDecode))
        }
        return letCommonPrefixes
    }

    public func getRequestPrefix() {
        return getDecodedString(requestPrefix, needDecode)
    }

    public func getKeyMarker() {
        return getDecodedString(keyMarker, needDecode)
    }

    public func getVersionIdMarker() {
        return versionIdMarker
    }

    public func getNextKeyMarker() {
        return getDecodedString(nextMarker, needDecode)
    }

    public func getNextVersionIdMarker() {
        return nextVersionIdMarker
    }

    public func getEncodingType() {
        return encodingType
    }

    public func getRequestMaxKeys() {
        return requestMaxKeys
    }

    private func reset() {
        this.key = ""
        this.versionId = ""
        this.isLatest = false
        this.lastModified = Option<DateTime>.None
        this.etag = ""
        this.isAppendable = false
        this.size = 0
        this.storageClass = ""
        this.owner = Option<Owner>.None
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>) {
     
       println(attrs)

          CacheOptionEnum .getCode("cache-with-performance")
          CacheOptionEnum .getName(CacheOptionEnum .PERFORMANCE)
          
        if (name == "Owner") {
            owner = Owner()
        } else if (name == "CommonPrefixes") {
            insideCommonPrefixes = true
        }
    }

    public override func endElement(name: String) {
        setBaseInfo(name, elementText)

        if (name == "Key") {
            key = elementText
        } else if (name == "VersionId") {
            versionId = elementText
        } else if (name == "IsLatest") {
            isLatest = Bool.parse(elementText)
        } else if (name == "LastModified") {
            try {
                lastModified = ServiceUtils.parseIso8601Date(elementText)
            } catch (e: Exception) {
                log.error("Non-ISO8601 date for LastModified in bucket's versions listing output: " + elementText)
            }
        } else if (name == "ETag") {
            etag = elementText
        } else if (name == "Size") {
            size = Int64.parse(elementText)
        } else if (name == "StorageClass") {
            storageClass = elementText
        } else if (name == "Type") {
            isAppendable = "Appendable" == elementText
        } else if (name == "ID") {
            if (owner.isNone()) {
                owner = Owner()
            }
            owner.getOrThrow().setId(elementText)
        } else if (name == "DisplayName") {
            if (owner.isSome()) {
                owner.getOrThrow().setDisplayName(elementText)
            }
        } else if (insideCommonPrefixes && name == "Prefix") {
            commonPrefixes.append(elementText)
        } else if (name == "CommonPrefixes") {
            insideCommonPrefixes = false
        } else if (name == "EncodingType") {
            encodingType = elementText
            if (encodingType == "url") {
                needDecode = true
            }
        }

        addVersionOrDeleteMarker(name)
    }

    private func setBaseInfo(name: String, content: String) {
        if (name == "Name") {
            bucketName = content
        } else if (!insideCommonPrefixes && name == "Prefix") {
            requestPrefix = content
        } else if (name == "KeyMarker") {
            keyMarker = content
        } else if (name == "NextKeyMarker") {
            nextMarker = content
        } else if (name == "VersionIdMarker") {
            versionIdMarker = content
        } else if (name == "NextVersionIdMarker") {
            nextVersionIdMarker = content
        } else if (name == "MaxKeys") {
            requestMaxKeys = Int64.parse(content)
        } else if (name == "IsTruncated") {
            listingTruncated = Bool.parse(content)
        } else if (name == "Delimiter") {
            delimiter = content
        }
    }

    private func addVersionOrDeleteMarker(name: String) {
        var builder = Builder()
        builder.bucketName = bucketName
        builder.key = key
        builder.versionId = versionId
        builder.isLatest = isLatest
        builder.lastModified = lastModified
        builder.owner = owner
  

        if (name == "Version") {
            builder.etag = etag
            builder.size = size

            builder.storageClass = StorageClassEnum.getCode(storageClass).getOrThrow()

            builder.isDeleteMarker = false
            builder.appendable = isAppendable
            var item = builder.builder()

            items.append(item)
            this.reset()
        } else if (name == "DeleteMarker") {
            builder.etag = ""
            builder.size = 0
            builder.storageClass = Option<StorageClassEnum>.None
            builder.isDeleteMarker = true
            builder.appendable = false
            var item = builder.builder()
            items.append(item)
            this.reset()
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
