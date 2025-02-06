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

public class CompleteMultipartUploadRequest <: AbstractMultipartRequest {
    private var partEtag = Option<ArrayList<PartEtag>>.None

    private var encodingType = ""

    public init() {
    }

    public init(bucketName: String) {
        this.bucketName = bucketName
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     * @param uploadId
     *            Multipart upload ID
     * @param partEtag
     *            List of parts to be combined
     */
    public init(
        bucketName: String,
        objectKey: String,
        uploadId: String,
        partEtag: ArrayList<PartEtag>
    ) {
        super()
        this.setUploadId(uploadId)
        this.setBucketName(bucketName)
        this.setObjectKey(objectKey)
        this.partEtag = partEtag
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     * @param uploadId
     *            Multipart upload ID
     * @param partEtag
     *            List of parts to be combined
     * @param encodingType
     *            Use this encoding type to encode keys that contains invalid characters, the value could be "url"
     */
    public init(
        bucketName: String,
        objectKey: String,
        uploadId: String,
        partEtag: ArrayList<PartEtag>,
        encodingType: String
    ) {
        super()
        this.setUploadId(uploadId)
        this.setBucketName(bucketName)
        this.setObjectKey(objectKey)
        this.partEtag = partEtag
        this.encodingType = encodingType
    }

    /**
     * Obtain the to-be-combined part list.
     *
     * @return List of parts to be combined
     */
    public func getPartEtag() {
        if (this.partEtag.isNone()) {
            this.partEtag = ArrayList<PartEtag>()
        }
        return this.partEtag
    }

    /**
     * Set the to-be-combined part list.
     *
     * @param partEtags
     *            List of parts to be combined
     */
    public func setPartEtag(partEtags: ArrayList<PartEtag>) {
        this.partEtag = partEtags
    }

    /**
     * Set encoding type to encode objectkeys, the value could be url
     *
     * @param encodingType
     *            encoding type for encoding
     */
    public func setEncodingType(encodingType: String) {
        this.encodingType = encodingType
    }

    /**
     * Get encoding type to encode objectkeys
     * @return encoding type for encoding
     */
    public func getEncodingType() {
        return encodingType
    }
}
