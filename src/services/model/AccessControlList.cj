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

internal import std. collection.*

public class AccessControlList <: HeaderResponse {
    public static let REST_CANNED_PRIVATE = AccessControlList()

    /**
     * Pre-defined access control policy: public-read
     */
    public static let REST_CANNED_PUBLIC_READ = AccessControlList()

    /**
     * Pre-defined access control policy: public-read-write
     */
    public static let REST_CANNED_PUBLIC_READ_WRITE = AccessControlList()

    /**
     * Pre-defined access control policy: public-read-delivered
     */
    public static let REST_CANNED_PUBLIC_READ_DELIVERED = AccessControlList()

    /**
     * Pre-defined access control policy: public-read-write-delivered
     */
    public static let REST_CANNED_PUBLIC_READ_WRITE_DELIVERED = AccessControlList()

    /**
     * Pre-defined access control policy: authenticated-read
     */
    public static let REST_CANNED_AUTHENTICATED_READ = AccessControlList()

    /**
     * Pre-defined access control policy: bucket-owner-read
     */
    public static let REST_CANNED_BUCKET_OWNER_READ = AccessControlList()

    /**
     * Pre-defined access control policy: bucket-owner-full-control
     */
    public static let REST_CANNED_BUCKET_OWNER_FULL_CONTROL = AccessControlList()

    /**
     * Pre-defined access control policy: log-delivery-write
     */
    public static let REST_CANNED_LOG_DELIVERY_WRITE = AccessControlList()

    public var grants: Option<HashSet<GrantAndPermission>>

    private var owner: Option<Owner>

    private var delivered: Bool

    public init() {
        grants = Option<HashSet<GrantAndPermission>>.None
        owner = Option<Owner>.None
        delivered = false
    }

    public func setOwner(owner: Owner) {
        this.owner = owner
    }

    public func getOwner() {
        return owner
    }

    public func setDelivered(delivered: Bool) {
        this.delivered = delivered
    }

    public func isDelivered() {
        return delivered
    }

    public func grantPermission(grantee: GranteeInterface, permission: Permission): GrantAndPermission {
        return grantPermission(grantee, permission, false)
    }

    public func grantPermission(grantee: GranteeInterface, permission: Permission, delivered: Bool): GrantAndPermission {
        var obj: GrantAndPermission = GrantAndPermission(grantee, permission)
        obj.setDelivered(delivered)
        getGrants().getOrThrow().put(obj)
        return obj
    }

    public func getGrants(): Option<HashSet<GrantAndPermission>> {
        if (grants.isNone()) {
            grants = HashSet<GrantAndPermission>()
        }
        return grants
    }

    public func getGrantAndPermissions() {
        return getGrants().getOrThrow().toArray()
    }

    public func toString() {
        var sb = StringBuilder("[")
        for (item in getGrantAndPermissions()) {
            sb.append(item.toString())
            sb.append(",")
        }
        sb.append("]")
        return "AccessControlList [owner=" + owner.getOrThrow().toString() + ", grants=" + sb.toString() + "]";
    }
}
