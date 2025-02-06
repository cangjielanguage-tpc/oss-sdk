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

internal import std. core.*

public class CreateBucketRequest <: GenericRequest {
    public var location = ""

    public var acl = Option<AccessControlList>.None
    public var storageClass = Option<StorageClassEnum>.None

    private var epid = ""

    private var extensionPermissionMap = Option<HashMap<String, HashSet<String>>>.None

    private var availableZone = Option<AvailableZoneEnum>.None

    private var extensionHeaderMap = Option<Map<String, String>>.None

    private var bucketType = BucketTypeEnum.OBJECT

    private var bucketRedundancy = RedundancyTypeEnum.CLASSIC

    private var fusionAllowUpgrade = ActionEnum.DEFAULT

    private var fusionAllowAlternative = ActionEnum.DEFAULT

    public func setAcl(acl: AccessControlList) {
        this.acl = acl
    }

    public func setStorageClass(storageClass: StorageClassEnum) {
        this.storageClass = storageClass
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     */
    public init(bucketName: String) {
        this.bucketName = bucketName
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param location
     *            Bucket location
     */
    public init( location: String,bucketName: String) {
        this.bucketName = bucketName
        this.location = location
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
        extensionPermissionEnum: Option<ExtensionBucketPermissionEnum>
    ): Unit {
        if (extensionPermissionEnum.isNone() || domainId.isEmpty()) {
            return
        }
        var users = HashSet<String>()

        if (getExtensionPermissionMap().getOrThrow().contains(
            ExtensionBucketPermissionEnum.getName(extensionPermissionEnum.getOrThrow()))) {
            users = getExtensionPermissionMap().getOrThrow().get(
                ExtensionBucketPermissionEnum.getName(extensionPermissionEnum.getOrThrow())).getOrThrow()
        }

        users.put(domainId.trimAscii())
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
        extensionPermissionEnum: Option<ExtensionBucketPermissionEnum>
    ) {
        if (extensionPermissionEnum.isNone() || domainId.isEmpty()) {
            return
        }
        domainId.trimAscii()
        var domainIds = getExtensionPermissionMap().getOrThrow().get(
            ExtensionBucketPermissionEnum.getName(extensionPermissionEnum.getOrThrow()))
        if (domainIds.isSome()) {
            domainIds.getOrThrow().remove(domainId)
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
            domainId.trimAscii()
            for ((k, v) in this.getExtensionPermissionMap().getOrThrow()) {
                v.remove(domainId)
            }
        }
    }

    public func getAllGrantPermissions() {
        var keys = HashSet<String>()
        for ((k, v) in this.getExtensionPermissionMap().getOrThrow()) {
            keys.put(k)
        }
        return keys
    }

    public func getDomainIdsByGrantPermission(extensionPermissionEnum: ExtensionBucketPermissionEnum) {
        var domainIds = getExtensionPermissionMap().getOrThrow().get(
            ExtensionBucketPermissionEnum.getName(extensionPermissionEnum))
        if (domainIds.isNone()) {
            domainIds = HashSet<String>()
        }
        return domainIds
    }

    public func getGrantPermissionsByDomainId(domainId: String) {
        var grantPermissions: Set<String> = HashSet<String>()
        if (!domainId.isEmpty()) {
            for ((k, v) in this.getExtensionPermissionMap().getOrThrow()) {
                if (domainId.contains(domainId.trimAscii())) {
                    grantPermissions.put(k)
                }
            }
        }
        return grantPermissions
    }

    /**
     * Obtain the bucket location.
     *
     * @return Bucket location
     */
    public func getLocation() {
        return location
    }

    /**
     * Set the bucket location.
     *
     * @param location
     *            Bucket location. This parameter is mandatory unless the
     *            endpoint belongs to the default region.
     */
    public func setLocation(location: String) {
        this.location = location
    }

    /**
     * Obtain the enterprise ID of a bucket.
     *
     * @return Enterprise ID of the bucket
     */
    public func getEpid() {
        return epid
    }

    /**
     * Set the enterprise ID of a bucket.
     *
     * @param epid
     *            Enterprise ID
     */
    public func setEpid(epid: String) {
        this.epid = epid
    }

    public func getAcl() {
        return acl
    }

    /**
     * Obtain the bucket storage class.
     *
     * @return Bucket storage class
     */
    public func getBucketStorageClass() {
        return storageClass
    }

    /**
     * Set the bucket storage class.
     *
     * @param storageClass
     *            Bucket storage class
     */
    public func setBucketStorageClass(storageClass: StorageClassEnum) {
        this.storageClass = storageClass
    }

    /**
     * Obtain the bucket cluster type.
     *
     * @return Bucket cluster type
     */
    public func getAvailableZone() {
        return availableZone
    }

    /**
     * Set bucket cluster type.
     *
     * @param availableZone
     *            Bucket cluster type
     */
    public func setAvailableZone(availableZone: AvailableZoneEnum) {
        this.availableZone = availableZone
    }

    public func getExtensionPermissionMap(): Option<HashMap<String, HashSet<String>>> {
        if (extensionPermissionMap.isNone()) {
            extensionPermissionMap = HashMap<String, HashSet<String>>()
        }
        return extensionPermissionMap
    }

    public func getExtensionHeaderMap() {
        if (extensionHeaderMap.isNone()) {
            extensionHeaderMap = HashMap<String, String>()
        }
        return extensionHeaderMap
    }

    public func getBucketType() {
        return bucketType
    }

    public func setBucketType(bucketType: BucketTypeEnum) {
        this.bucketType = bucketType
    }

    public func getBucketRedundancy() {
        return bucketRedundancy
    }

    public func setBucketRedundancy(bucketRedundancy: RedundancyTypeEnum) {
        this.bucketRedundancy = bucketRedundancy
    }

    public func getFusionAllowUpgrade() {
        return fusionAllowUpgrade
    }

    public func setFusionAllowUpgrade(fusionAllowUpgrade: ActionEnum) {
        this.fusionAllowUpgrade = fusionAllowUpgrade
    }

    public func getFusionAllowAlternative() {
        return fusionAllowAlternative
    }

    public func setFusionAllowAlternative(fusionAllowAlternative: ActionEnum) {
        this.fusionAllowAlternative = fusionAllowAlternative
    }
}
