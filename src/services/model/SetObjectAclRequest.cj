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

public class SetObjectAclRequest <: BaseObjectRequest {
    private var acl: Option<AccessControlList> = Option<AccessControlList>.None

    private var cannedACL = ""

    private var versionId = ""

    public init(bucketName: String, objectKey: String, acl: AccessControlList) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.acl = acl
    }

    public init(bucketName: String, objectKey: String, acl: AccessControlList, versionId: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.versionId = versionId
        this.acl = acl
    }

    public func getAcl() {
        return acl
    }

    public func setAcl(acl: AccessControlList) {
        this.acl = acl
    }

    public func getCannedACL() {
        return cannedACL
    }

    public func setCannedACL(cannedACL: String) {
        this.cannedACL = cannedACL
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
     * Set the version ID of the object.
     *
     * @param versionId
     *            Version ID of the object
     */
    public func setVersionId(versionId: String) {
        this.versionId = versionId
    }
}
