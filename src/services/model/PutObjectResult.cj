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

public open class PutObjectResult <: HeaderResponse {
    private var bucketName = ""

    private var objectKey = ""

    private var etag = ""

    private var versionId = ""

    private var storageClass = Option<StorageClassEnum>.None

    private var objectUrl = ""

    private var callbackResponseBody = Option<InputStream>.None

    public init(
        bucketName: String,
        objectKey: String,
        etag: String,
        versionId: String,
        storageClass: Option<StorageClassEnum>,
        objectUrl: String
    ) {
        super()
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.etag = etag
        this.versionId = versionId
        this.storageClass = storageClass
        this.objectUrl = objectUrl
    }

    public init(
        bucketName: String,
        objectKey: String,
        etag: String,
        versionId: String,
        objectUrl: String,
        responseHeaders: HashMap<String, Any>,
        statusCode: Int64
    ) {
        super()
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.etag = etag
        this.versionId = versionId
        this.objectUrl = objectUrl
        this.responseHeaders = responseHeaders
        this.statusCode = statusCode
    }

    /**
     * Obtain the ETag of the object.
     *
     * @return ETag of the object
     */
    public func getEtag() {
        return etag
    }

    /**
     * Obtain the name of the bucket to which the object belongs.
     *
     * @return Name of the bucket to which the object belongs
     */
    public func getBucketName() {
        return bucketName
    }

    /**
     * Obtain the object name.
     *
     * @return Object name
     */
    public func getObjectKey() {
        return objectKey
    }

    /**
     * Obtain the object version ID.
     *
     * @return Version ID of the object
     */
    public func getVersionId() {
        return versionId
    }

    /**
     * Obtain the object storage class.
     *
     * @return Object storage class
     */
    public func getObjectStorageClass() {
        return storageClass
    }

    /**
     * Obtain the full path to the object.
     *
     * @return Full path to the object
     */
    public func getObjectUrl() {
        return objectUrl
    }

    public func getCallbackResponseBody() {
        return callbackResponseBody
    }

    public func setCallbackResponseBody(callbackResponseBody: InputStream) {
        this.callbackResponseBody = callbackResponseBody
    }
}
