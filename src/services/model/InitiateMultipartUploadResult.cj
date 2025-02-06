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

public class InitiateMultipartUploadResult <: HeaderResponse {
    private var uploadId = ""

    private var bucketName = ""

    private var objectKey = ""

    public InitiateMultipartUploadResult(bucketName: String, objectKey: String, uploadId: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.uploadId = uploadId
    }

    /**
     * Obtain the multipart upload ID.
     *
     * @return Multipart upload ID
     */
    public func getUploadId() {
        return uploadId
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
}
