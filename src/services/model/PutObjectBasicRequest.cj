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

public open class PutObjectBasicRequest <: BaseObjectRequest {

    //   map的key不能是枚举  ExtensionObjectPermissionEnum  
    protected var extensionPermissionMap = Option<HashMap<String, Set<String>>>.None

    protected var acl = Option<AccessControlList>.None

    protected var successRedirectLocation = ""

    protected var sseKmsHeader = Option<SseKmsHeader>.None

    protected var sseCHeader = Option<SseCHeader>.None

   

    /**
     * Obtain SSE-KMS encryption headers of the object.
     *
     * @return SSE-KMS encryption headers
     */
    public func getSseKmsHeader() {
        return sseKmsHeader
    }

    /**
     * Set SSE-KMS encryption headers of the object.
     *
     * @param sseKmsHeader
     *            SSE-KMS encryption headers
     */
    public func setSseKmsHeader(sseKmsHeader: SseKmsHeader) {
        this.sseKmsHeader = sseKmsHeader
    }

    /**
     * Obtain SSE-C encryption headers of the object.
     *
     * @return SSE-C encryption headers
     */
    public func getSseCHeader() {
        return sseCHeader
    }

    /**
     * Set SSE-C encryption headers of the object.
     *
     * @param sseCHeader
     *            SSE-C encryption headers
     */
    public func setSseCHeader(sseCHeader: SseCHeader) {
        this.sseCHeader = sseCHeader
    }

    /**
     * Obtain the ACL of the object.
     *
     * @return Object ACL
     */
    public func getAcl() {
        return acl
    }

    /**
     * Set the object ACL.
     *
     * @param acl
     *            Bucket ACL
     */
    public func setAcl(acl: AccessControlList) {
        this.acl = acl
    }

    /**
     * Obtain the redirection address after a successfully responded request.
     *
     * @return Redirection address
     */
    public func getSuccessRedirectLocation() {
        return successRedirectLocation
    }

    /**
     * Set the redirection address after a successfully responded request.
     *
     * @param successRedirectLocation
     *            Redirection address
     */
    public func setSuccessRedirectLocation(successRedirectLocation: String) {
        this.successRedirectLocation = successRedirectLocation
    }

    /**
     * Grant the OBS extension permission to users.
     *
     * @param domainId
     *            ID of the domain to which the user belongs
     * @param extensionPermissionEnum
     *            OBS extension permission
     */
    public func grantExtensionPermission(
        domainId: String,
        extensionPermissionEnum: Option<ExtensionObjectPermissionEnum>
    ): Unit {
        if (extensionPermissionEnum.isNone() || domainId.isEmpty()) {
            return
        }
        var users: Set<String> = HashSet<String>()
        if (getExtensionPermissionMap().getOrThrow().contains(
            ExtensionObjectPermissionEnum.getName(extensionPermissionEnum.getOrThrow()))) {
            users = getExtensionPermissionMap().getOrThrow().get(
                ExtensionObjectPermissionEnum.getName(extensionPermissionEnum.getOrThrow())).getOrThrow()
        }
        var str = domainId.trimAscii()
        users.put(str)
    }

    /**
     * Withdraw the OBS extension permission.
     *
     * @param domainId
     *            ID of the domain to which the user belongs
     * @param extensionPermissionEnum
     *            OBS extension permission
     */
    public func withdrawExtensionPermission(
        domainId: String,
        extensionPermissionEnum: Option<ExtensionObjectPermissionEnum>
    ): Unit {
        if (extensionPermissionEnum.isNone() || domainId.isEmpty()) {
            return
        }
        var str = domainId.trimAscii()
        var domainIds: Set<String> = getExtensionPermissionMap().getOrThrow().get(
            ExtensionObjectPermissionEnum.getName(extensionPermissionEnum.getOrThrow())).getOrThrow()
        if (!domainIds.isEmpty()) {
            domainIds.remove(str)
        }
    }

    /**
     * Withdraw all OBS extension permissions.
     *
     * @param domainId
     *            ID of the domain to which the user belongs
     */
    public func withdrawExtensionPermissions(domainId: String) {
        if (!domainId.isEmpty()) {
            for ((k, v) in this.getExtensionPermissionMap().getOrThrow()) {
                if (v.contains(domainId.trimAscii())) {
                    v.remove(domainId)
                }
            }
        }
    }

    public func getAllGrantPermissions() {
        var setList = HashSet<String>()
        for (v in this.getExtensionPermissionMap().getOrThrow().keys()) {
            setList.put(v)
        }
        return setList
    }

    public func getDomainIdsByGrantPermission(extensionPermissionEnum: ExtensionObjectPermissionEnum) {
        var domainIds: Option<Set<String>> = getExtensionPermissionMap().getOrThrow().get(
            ExtensionObjectPermissionEnum.getName(extensionPermissionEnum))
        if (domainIds.isNone()) {
            domainIds = HashSet<String>()
        }
        return domainIds.getOrThrow()
    }

    public func getGrantPermissionsByDomainId(domainId: String) {
        var grantPermissions: Set<String> = HashSet<String>()
        if (!domainId.isEmpty()) {
            for ((k, v) in this.getExtensionPermissionMap().getOrThrow()) {
                if (v.contains(domainId.trimAscii())) {
                    grantPermissions.put(k)
                }
            }
        }
        return grantPermissions
    }

    public func getExtensionPermissionMap() {
        if (extensionPermissionMap.isNone()) {
            //   map的key不能是枚举  ExtensionObjectPermissionEnum  
            extensionPermissionMap = HashMap<String, Set<String>>()
        }
        return extensionPermissionMap
    }

    public func setExtensionPermissionMap(extensionPermissionMap: Option<HashMap<String, Set<String>>>) {
        if (extensionPermissionMap.isNone()) {
            return
        }
        this.extensionPermissionMap = extensionPermissionMap
    }
}
