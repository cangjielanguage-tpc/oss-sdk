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

public class BucketLoggingConfiguration <: HeaderResponse {
    private var targetBucketName = ""

    private var logfilePrefix = ""

    private var agency = ""

    private let targetGrantsList: ArrayList<GrantAndPermission> = ArrayList<GrantAndPermission>()

    public BucketLoggingConfiguration() {
    }

    /**
     * Constructor
     *
     * @param targetBucketName
     *            Name of the bucket in which logs are saved
     * @param logfilePrefix
     *            Name prefix of the logged objects
     */
    public init(targetBucketName: String, logfilePrefix: String) {
        this.targetBucketName = targetBucketName
        this.logfilePrefix = logfilePrefix
    }

    /**
     * Obtain the bucket in which logs are saved.
     *
     * @return Bucket in which logs are saved
     */
    public func getTargetBucketName() {
        return targetBucketName
    }

    /**
     * Set the bucket to write logs.
     *
     * @param targetBucketName
     *            Name of the bucket in which logs are saved
     */
    public func setTargetBucketName(targetBucketName: String) {
        this.targetBucketName = targetBucketName
    }

    /**
     * Obtain the name prefix of the logged objects.
     *
     * @return Name prefix of the logged objects
     */
    public func getLogfilePrefix() {
        return logfilePrefix
    }

    /**
     * Set the name prefix of the logged objects.
     *
     * @param logfilePrefix
     *            Name prefix of the logged objects
     */
    public func setLogfilePrefix(logfilePrefix: String) {
        this.logfilePrefix = logfilePrefix
    }

    /**
     * Obtain the log delivery group.
     *
     * @return Log delivery group {@link GrantAndPermission}
     */
    public func getTargetGrants() {
        return targetGrantsList
    }

    /**
     * Set the log delivery group.
     *
     * @param targetGrants
     *            Log delivery group {@link GrantAndPermission}
     */
    public func setTargetGrants(targetGrants: Array<GrantAndPermission>) {
        targetGrantsList.clear()
        targetGrantsList.appendAll(targetGrants)
    }

    /**
     * Add permissions for logged objects
     *
     * @param targetGrant
     *            Permissions of the logged object
     */
    public func addTargetGrant(targetGrant: GrantAndPermission) {
        targetGrantsList.append(targetGrant)
    }

    /**
     * Check whether bucket logging is enabled.
     *
     * @return Identifier specifying whether bucket logging is enabled
     */
    public func isLoggingEnabled() {
        return !targetBucketName.isEmpty() || !logfilePrefix.isEmpty() || targetGrantsList.size > 0
    }

    /**
     * Set the agent name.
     *
     * @return Agent name
     */
    public func getAgency() {
        return agency
    }

    /**
     * Obtain the agent name.
     *
     * @param agency
     *            Agent name
     */
    public func setAgency(agency: String) {
        this.agency = agency
    }
}
