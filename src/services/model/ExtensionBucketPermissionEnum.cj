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

public enum ExtensionBucketPermissionEnum{

GRANT_READ|GRANT_WRITE|GRANT_READ_ACP|GRANT_WRITE_ACP|GRANT_FULL_CONTROL|GRANT_READ_DELIVERED|GRANT_FULL_CONTROL_DELIVERED




    public static func getName(extensionBucketPermissionEnum: ExtensionBucketPermissionEnum): String {
        match (extensionBucketPermissionEnum) {
            case GRANT_READ => return "grantReadHeader"
            case GRANT_WRITE => return "grantWriteHeader"
            case GRANT_READ_ACP => return "grantReadAcpHeader"
            case GRANT_WRITE_ACP => return "grantWriteAcpHeader"
            case GRANT_FULL_CONTROL => return "grantFullControlHeader"
            case GRANT_READ_DELIVERED => return "grantReadDeliveredHeader"
            case GRANT_FULL_CONTROL_DELIVERED => return "grantFullControlDeliveredHeader"
      
        }
    }

    public static func getCode(name: String): Option<ExtensionBucketPermissionEnum> {
        match (name) {
            case "grantReadHeader" => return GRANT_READ
            case "grantWriteHeader" => return GRANT_WRITE
            case "grantReadAcpHeader" => return GRANT_READ_ACP
            case "grantWriteAcpHeader" => return GRANT_WRITE_ACP
            case "grantFullControlHeader" => return GRANT_FULL_CONTROL
            case "grantReadDeliveredHeader" => return GRANT_READ_DELIVERED
            case "grantFullControlDeliveredHeader" => return GRANT_FULL_CONTROL_DELIVERED
            case _ => return Option<ExtensionBucketPermissionEnum>.None
        }
    }



}