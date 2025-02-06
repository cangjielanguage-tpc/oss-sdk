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


public class Permission {
    public static let PERMISSION_FULL_CONTROL = Permission("FULL_CONTROL")

    /**
     * Read permission
     */
    public static let PERMISSION_READ = Permission("READ")

    /**
     * Write permission
     */
    public static let PERMISSION_WRITE = Permission("WRITE")

    /**
     * ACL read permission
     */
    public static let PERMISSION_READ_ACP = Permission("READ_ACP")

    /**
     * ACL write permission
     */
    public static let PERMISSION_WRITE_ACP = Permission("WRITE_ACP")

    /**
     * Read permission on objects in the bucket
     */
   
    public static let PERMISSION_READ_OBJECT = Permission("READ_OBJECT")

    /**
     * Full control permission on objects in the bucket
     */

    public static let PERMISSION_FULL_CONTROL_OBJECT = Permission("FULL_CONTROL_OBJECT")

    public var permissionString: String = ""

    init(permissionString: String) {
        this.permissionString = permissionString
    }

     public func getPermissionString() {
        return permissionString
    }

      public static func  parsePermission( str :String) :Option<Permission> {
        var permission = Option<Permission>.None

        if (str  ==  PERMISSION_FULL_CONTROL.permissionString) {
            permission = PERMISSION_FULL_CONTROL
        } else if (str  ==  PERMISSION_READ.permissionString) {
            permission = PERMISSION_READ
        } else if (str  ==  PERMISSION_WRITE.permissionString) {
            permission = PERMISSION_WRITE
        } else if (str  ==  PERMISSION_READ_ACP.permissionString) {
            permission = PERMISSION_READ_ACP
        } else if (str  ==  PERMISSION_WRITE_ACP.permissionString) {
            permission = PERMISSION_WRITE_ACP
        } else if (str  ==  PERMISSION_READ_OBJECT.permissionString) {
            permission = PERMISSION_READ_OBJECT
        } else if (str  ==  PERMISSION_FULL_CONTROL_OBJECT.permissionString) {
            permission = PERMISSION_FULL_CONTROL_OBJECT
        } else {
            permission = Permission(str)
        }
        return permission
    }


 public func toString() {
        return permissionString
    }

}
