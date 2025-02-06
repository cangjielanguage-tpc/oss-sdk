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

public class DeleteObjectsHandler <: SaxHandler {
    private var elementText: String = ""

    private var result = Option<DeleteObjectsResult>.None

    private let deletedObjectResults = ArrayList<DeleteObjectResult>()

    private let errorResults = ArrayList<ErrorResult>()

    private var key = ""

    private var version = ""

    private var deleteMarkerVersion = ""

    private var errorCode = ""

    private var message = ""

    private var withDeleteMarker = false

    private var encodingType = ""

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

    public func getMultipleDeleteResult() {
        for (deleteObjectResult in result.getOrThrow().getDeletedObjectResults().getOrThrow()) {
            deleteObjectResult.setObjectKey(getDecodedString(deleteObjectResult.getObjectKey(), needDecode))
        }
        for (errorResult in result.getOrThrow().getErrorResults().getOrThrow()) {
            errorResult.setObjectKey(getDecodedString(errorResult.getObjectKey(), needDecode))
        }
        return result
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>) {
          println(attrs)
        if (name == "DeleteResult") {
            result = DeleteObjectsResult()
        }
    }

    public func endElement(name: String) {
  
        if ("Key" == name) {
            key = elementText
        } else if ("VersionId" == name) {
            version = elementText
        } else if ("DeleteMarker" == name) {
            withDeleteMarker = Bool.parse(elementText)
        } else if ("DeleteMarkerVersionId" == name) {
            deleteMarkerVersion = elementText
        } else if ("Code" == name) {
            errorCode = elementText
        } else if ("Message" == name) {
            message = elementText
        } else if ("Deleted" == name) {
            var r = DeleteObjectResult(
                key,
                version,
                withDeleteMarker,
                deleteMarkerVersion
            )
            
            deletedObjectResults.append(r)

            key = ""
            version = ""
            deleteMarkerVersion = ""
            withDeleteMarker = false
        } else if ("Error" == name) {
            errorResults.append(ErrorResult(key, version, errorCode, message))
            key = ""
            version = ""
            errorCode = ""
            message = ""
        } else if (name == "DeleteResult") {
            var deleteResult = result.getOrThrow().getDeletedObjectResults().getOrThrow()
         var  ab =    deletedObjectResults
            deleteResult.appendAll(ab)
            var errorResult = result.getOrThrow().getErrorResults().getOrThrow()

            errorResult.appendAll(errorResults)
        } else if (name == "EncodingType") {
            encodingType = elementText
            if (encodingType == "url") {
                needDecode = true
            }
        }
    }

    public func getEncodingType() {
        return encodingType
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
