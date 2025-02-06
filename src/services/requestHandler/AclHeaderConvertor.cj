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
package obs4cj. services.requestHandler

public class AclHeaderConvertor <:  AbstractRequestConvertor{



     public static func prepareRESTHeaderAclForOBS(bucketName: String, metadata: Map<String, String>,
        acl: AccessControlList): Bool {
            log.info(bucketName)
        var restHeaderAclValue = ""
        var invalid = false
        if (refEq(acl, AccessControlList.REST_CANNED_PRIVATE)) {
            restHeaderAclValue = Constants.ACL_PRIVATE
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_WRITE)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ_WRITE
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ
        } else if (refEq(acl, AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED)) {
            restHeaderAclValue = Constants.ACL_PUBLIC_READ_WRITE
        } else if (refEq(acl, AccessControlList.REST_CANNED_AUTHENTICATED_READ)) {
            restHeaderAclValue = Constants.ACL_AUTHENTICATED_READ
            invalid = true
        } else if (refEq(acl, AccessControlList.REST_CANNED_BUCKET_OWNER_READ)) {
            restHeaderAclValue = Constants.ACL_BUCKET_OWNER_READ
            invalid = true
        } else if (refEq(acl, AccessControlList.REST_CANNED_BUCKET_OWNER_FULL_CONTROL)) {
            restHeaderAclValue = Constants.ACL_BUCKET_OWNER_FULL_CONTROL
            invalid = true
        } else if (refEq(acl, AccessControlList.REST_CANNED_LOG_DELIVERY_WRITE)) {
            restHeaderAclValue = Constants.ACL_LOG_DELIVERY_WRITE
            invalid = true
        }
        if (invalid) {
            log.info("Invalid Canned ACL:" + restHeaderAclValue)
        }

        var aclHeader = "x-obs-acl"
        if (!restHeaderAclValue.isEmpty()) {
            metadata.put(aclHeader, restHeaderAclValue)
        }
        return metadata.contains(aclHeader)
    }

}