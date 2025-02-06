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

public class ListMultipartUploadsHandler <: SaxHandler {
    private var curTag: String = ""

    private var elementText: String = ""

    private let uploads: ArrayList<MultipartUpload> = ArrayList<MultipartUpload>()

    private let commonPrefixes: ArrayList<String> = ArrayList<String>()

    private let finalCommonPrefixes: ArrayList<String> = ArrayList<String>()

    private var insideCommonPrefixes = false

    private var bucketName = ""

    private var keyMarker = ""

    private var uploadIdMarker = ""

    private var nextKeyMarker = ""

    private var nextUploadIdMarker = ""

    private var delimiter = ""

    private var maxUploads = 0

    private var prefix = ""

    private var isTruncated = false

    private var encodingType = ""

    private var needDecode = false

    private var multipartUpload = Option<MultipartUpload>.None

    private var initiator = Option<Owner>.None

    private var owner = Option<Owner>.None

    public func getMultipartUploadList() {
        for (upload in uploads) {
            upload.setBucketName(bucketName)
            upload.setObjectKey(upload.getObjectKey())
        }
        return uploads
    }

    public func getBucketName() {
        return this.bucketName
    }

    public func getIsTruncated() {
        return isTruncated
    }

    public func getKeyMarker() {
        return keyMarker
    }

    public func getUploadIdMarker() {
        return uploadIdMarker
    }

    public func getNextKeyMarker() {
        return nextKeyMarker
    }

    public func getNextUploadIdMarker() {
        return nextUploadIdMarker
    }

    public func getMaxUploads() {
        return maxUploads
    }

    public func getCommonPrefixes() {
        for (commonPrefix in commonPrefixes) {
            finalCommonPrefixes.append(commonPrefix)
        }
        return finalCommonPrefixes
    }

    public func getDelimiter() {
        return this.delimiter
    }

    public func getPrefix() {
        return this.prefix
    }

    public func getEncodingType() {
        return encodingType
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    private var isInInitiator = false

    public func startElement(name: String, attrs: ArrayList<XmlAttr>): Unit {
          println(attrs)
  

        curTag = name
        if (name == "Upload") {
            this.multipartUpload = MultipartUpload()
        } else if (name == "CommonPrefixes") {
            this.insideCommonPrefixes = true
        } else if ("Initiator" == name) {
            isInInitiator = true
            initiator = Owner()
        } else if ("Owner" == name) {
            isInInitiator = false
            owner = Owner()
        }
    }

    public func endElement(name: String) {
        if (name == "UploadId") {
            multipartUpload.getOrThrow().setUploadId(elementText)
        } else if (name == "Key") {
            multipartUpload.getOrThrow().setObjectKey(elementText)
        } else if (name == "StorageClass") {
            multipartUpload.getOrThrow().setObjectStorageClass(StorageClassEnum.getCode(elementText).getOrThrow())
        } else if (name == "Initiated") {
            multipartUpload.getOrThrow().setInitiatedDate(ServiceUtils.parseIso8601Date(elementText))
        } else if (name == "Upload") {
            uploads.append(multipartUpload.getOrThrow())
        } else if ("ID" == name) {
            if (isInInitiator) {
                initiator.getOrThrow().setId(elementText)
            } else {
                owner.getOrThrow().setId(elementText)
            }
        } else if ("DisplayName" == name) {
            owner.getOrThrow().setDisplayName(elementText)
            initiator.getOrThrow().setDisplayName(elementText)
        } else if ("Owner" == name) {
            multipartUpload.getOrThrow().setOwner(owner.getOrThrow())
        } else if ("Initiator" == name) {
            multipartUpload.getOrThrow().setInitiator(initiator.getOrThrow())
        }

        if (name == "Delimiter") {
            this.delimiter = elementText
        } else if (name == "Bucket") {
            this.bucketName = elementText
        } else if (name == "KeyMarker") {
            this.keyMarker = elementText
        } else if (name == "UploadIdMarker") {
            this.uploadIdMarker = elementText
        } else if (name == "NextKeyMarker") {
            this.nextKeyMarker = elementText
        } else if (name == "NextUploadIdMarker") {
            this.nextUploadIdMarker = elementText
        } else if (name == "MaxUploads") {
            this.maxUploads = Int64.parse(elementText)
        } else if (name == "IsTruncated") {
            this.isTruncated = Bool.parse(elementText)
        } else if (name == "Prefix") {
            if (insideCommonPrefixes) {
                commonPrefixes.append(elementText)
            } else {
                this.prefix = elementText
            }
        } else if (name == "CommonPrefixes") {
            this.insideCommonPrefixes = false
        } else if (name == "EncodingType") {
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
