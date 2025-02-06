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

public class DeleteObjectsRequest <: GenericRequest {
    private var quiet = false

    private var keyAndVersions: Option<ArrayList<KeyAndVersion>> = Option<ArrayList<KeyAndVersion>>.None

    private var encodingType = ""

    public init() {
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     */
    public  init(bucketName: String) {
        this.bucketName = bucketName
    }

    /**
     * Obtain the response mode of the batch deletion. "false" indicates that
     * the "verbose" mode is used and "true" indicates that the "quiet" mode is
     * used.
     *
     * @return Response mode of the object batch deletion request
     */
    public func isQuiet() {
        return quiet
    }

    /**
     * Set the response mode for the batch deletion. "false" indicates that the
     * "verbose" mode is used and "true" indicates that the "quiet" mode is
     * used.
     *
     * @param quiet
     *            Response mode of the object batch deletion request
     */
    public func setQuiet(quiet: Bool) {
        this.quiet = quiet
    }

    /**
     * Set the encoding type that used for encode objectkey
     *
     * @param encodingType
     *            could chose url.
     */
    public func setEncodingType(encodingType: String) {
        this.encodingType = encodingType
    }

    /**
     * Get the encoding type that used for encode objectkey
     * @return encodingType
     */
    public func getEncodingType() {
        return encodingType
    }

    /**
     * Obtain the list of to-be-deleted objects.
     *
     * @return List of to-be-deleted objects
     */
    public func getKeyAndVersionsList() {
        if (this.keyAndVersions.isNone()) {
            this.keyAndVersions = ArrayList<KeyAndVersion>()
        }
        return this.keyAndVersions
    }

    /**
     * Add an object to be deleted.
     *
     * @param objectKey
     *            Object name
     * @param versionId
     *            Version ID of the object
     * @return Object newly added to the deletion list
     */
    public func addKeyAndVersion(objectKey: String, versionId: String) {
        var kv: KeyAndVersion = KeyAndVersion(objectKey, versionId)
        this.getKeyAndVersionsList().getOrThrow().append(kv)
        return kv
    }

    /**
     * Add an object to be deleted.
     *
     * @param objectKey
     *            Object name
     * @return Object newly added to the deletion list
     */
    public func addKeyAndVersion(objectKey: String) {
        return this.addKeyAndVersion(objectKey, "")
    }

    /**
     * Obtain the to-be-deleted object array.
     *
     * @return To-be-deleted object array
     */
    public func getKeyAndVersions(): ArrayList<KeyAndVersion> {
        return this.getKeyAndVersionsList().getOrThrow()
    }

    /**
     * Specify the to-be-deleted object array.
     *
     * @param keyAndVersions
     *            To-be-deleted object array
     */
    public func setKeyAndVersions(keyAndVersions: Option<ArrayList<KeyAndVersion>>) {
        if (keyAndVersions.isSome() && keyAndVersions.getOrThrow().size > 0) {
            this.keyAndVersions = ArrayList<KeyAndVersion>(keyAndVersions.getOrThrow())
        }
    }
}
