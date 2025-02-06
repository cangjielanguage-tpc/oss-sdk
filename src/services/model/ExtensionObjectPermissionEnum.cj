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

public enum ExtensionObjectPermissionEnum {
  
    GRANT_READ | GRANT_READ_ACP | GRANT_WRITE_ACP | GRANT_FULL_CONTROL

    public static func getName(extensionObjectPermissionEnum: ExtensionObjectPermissionEnum): String {
        match (extensionObjectPermissionEnum) {
            case GRANT_READ => return "grantReadHeader"
            case GRANT_READ_ACP => return "grantReadAcpHeader"
            case GRANT_WRITE_ACP => return "grantWriteAcpHeader"
            case GRANT_FULL_CONTROL => return "grantFullControlHeader"
        }
    }

    public static func getCode(name: String): Option<ExtensionObjectPermissionEnum> {
        match (name) {
            case "grantReadHeader" => return GRANT_READ
            case "grantReadAcpHeader" => return GRANT_READ_ACP
            case "grantWriteAcpHeader" => return GRANT_WRITE_ACP
            case "grantFullControlHeader" => return GRANT_FULL_CONTROL
            case _ => return Option<ExtensionObjectPermissionEnum>.None
        }
    }
}
