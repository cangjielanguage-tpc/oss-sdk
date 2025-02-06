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

public class RestoreObjectRequest <: BaseObjectRequest {
    private var versionId = ""

    /**
     * Obtain the object version ID.
     *
     * @return Version ID of the object
     */
    public func getVersionId() {
        return versionId
    }

    /**
     * Set the version ID of the object.
     *
     * @param versionId
     *            Version ID of the object
     */
    public func setVersionId(versionId: String) {
        this.versionId = versionId
    }

    private var days = 0

    private var tier = Option<RestoreTierEnum>.None

    public init() {
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     * @param days
     *            Retention period of the restored object
     */
    public init(bucketName: String, objectKey: String, days: Int64) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.days = days
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     * @param versionId
     *            Version ID of the object
     * @param days
     *            Retention period of the restored object
     */
    public init(bucketName: String, objectKey: String, versionId: String, days: Int64) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.versionId = versionId
        this.days = days
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     * @param versionId
     *            Version ID of the object
     * @param days
     *            Retention period of the restored object
     * @param tier
     *            Restore option
     */
    public RestoreObjectRequest(bucketName: String, objectKey: String, versionId: String, days: Int64,
        tier: RestoreTierEnum) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.versionId = versionId
        this.days = days
        this.tier = tier
    }

    /**
     * Obtain the retention period of the restored object. The value ranges from
     * 1 to 30 (in days).
     *
     * @return Retention period of the restored object
     */
    public func getDays() {
        return days
    }

    /**
     * Set the retention period of the restored object. The value ranges from 1
     * to 30 (in days).
     *
     * @param days
     *            Retention period of the restored object
     */
    public func setDays(days: Int64) {
        this.days = days
    }

    /**
     * Obtain the restore option.
     *
     * @return Restore option
     */
    public func getRestoreTier() {
        return tier
    }

    /**
     * Set the restore option.
     *
     * @param tier
     *            Restore option
     */
    public func setRestoreTier(tier: RestoreTierEnum) {
        this.tier = tier
    }
}
