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

public class CompleteMultipartUploadResult <: HeaderResponse {
    private var bucketName = ""

    private var objectKey = ""

    private var etag = ""

    private var location = ""

    private var versionId = ""

    private var objectUrl = ""

    private var encodingType = ""

    private var callbackResponseBody = Option<InputStream>.None

    public init() {
      
    }

    public init(
        bucketName: String,
        objectKey: String,
        etag: String,
        location: String,
        versionId: String,
        objectUrl: String
    ) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.etag = etag
        this.location = location
        this.versionId = versionId
        this.objectUrl = objectUrl
    }

    /**
     * Obtain the name of the bucket to which the multipart upload belongs.
     *
     * @return Name of the bucket to which the multipart upload belongs
     */
    public func getBucketName() {
        return bucketName
    }

    /**
     * Obtain the name of the object involved in the multipart upload.
     *
     * @return Name of the object involved in the multipart upload
     */
    public func getObjectKey() {
        return objectKey
    }

    /**
     * Obtain the ETag of the object involved in the multipart upload.
     *
     * @return ETag of the object involved in the multipart upload
     */
    public func getEtag() {
        return etag
    }

    /**
     * Obtain the URI of the object after part combination.
     *
     * @return URI of the object obtained after part combination
     */
    public func getLocation() {
        return location
    }

    /**
     * Obtain the version ID of the object after part combination.
     *
     * @return Version ID of the object after part combination
     */
    public func getVersionId() {
        return versionId
    }

    /**
     * Obtain the full path to the object after part combination.
     *
     * @return Full path to the object
     */
    public func getObjectUrl() {
        return objectUrl
    }

    public func setObjectKey(objectKey: String) {
        this.objectKey = objectKey
    }

    /**
     *  Set encoding type for objectKey in xml
     * @param encodingType encoding type for objectKey
     */
    public func setEncodingType(encodingType: String) {
        this.encodingType = encodingType
    }

    /**
     *  Get encoding type for objectKey in xml
     * @return encodingType
     */
    public func getEncodingType() {
        return encodingType
    }

    public func getCallbackResponseBody() {
        return callbackResponseBody
    }

    public func setCallbackResponseBody(callbackResponseBody: InputStream) {
        this.callbackResponseBody = callbackResponseBody
    }
}
