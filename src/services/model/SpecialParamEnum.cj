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

public enum SpecialParamEnum {
    LOCATION
    | STORAGEINFO
    | QUOTA
    | ACL
    | LOGGING
    | POLICY
    | LIFECYCLE
    | WEBSITE
    | VERSIONING
    | REQUEST_PAYMENT
    | STORAGEPOLICY
    | STORAGECLASS
    | CORS
    | UPLOADS
    | VERSIONS
    | DELETE
    | RESTORE
    | TAGGING
    | NOTIFICATION
    | REPLICATION
    | REPLICATION_PROGRESS
    | RULE_ID
    | APPEND
    | RENAME
    | TRUNCATE
    | MODIFY
    | FILEINTERFACE
    | METADATA
    | ENCRYPTION
    | LISTCONTENTSUMMARY
    | LISTCONTENTSUMMARYFS
    | GETCONTENTSUMMARY
    | ACCESSLABEL
    | DIRECTCOLDACCESS
    | OBSBUCKETALIAS
    | OBSALIAS
    | CUSTOMDOMAIN
    | ID
    | INVENTORY

    public static func getName(specialParamEnum: SpecialParamEnum): String {
        match (specialParamEnum) {
            case LOCATION => return "location"
            case STORAGEINFO => return "storageinfo"
            case QUOTA => return "quota"
            case ACL => return "acl"
            case LOGGING => return "logging"
            case POLICY => return "policy"
            case LIFECYCLE => return "lifecycle"
            case WEBSITE => return "website"
            case VERSIONING => return "versioning"
            case REQUEST_PAYMENT => return "requestPayment"
            case STORAGEPOLICY => return "storagePolicy"
            case STORAGECLASS => return "storageClass"
            case CORS => return "cors"
            case UPLOADS => return "uploads"
            case VERSIONS => return "versions"
            case DELETE => return "delete"
            case RESTORE => return "restore"
            case TAGGING => return "tagging"
            case NOTIFICATION => return "notification"
            case REPLICATION => return "replication"
            case REPLICATION_PROGRESS => return "replication_progress"
            case RULE_ID => return "ruleId"
            case APPEND => return "append"
            case RENAME => return "rename"
            case TRUNCATE => return "truncate"
            case MODIFY => return "modify"
            case FILEINTERFACE => return "fileinterface"
            case METADATA => return "metadata"
            case ENCRYPTION => return "encryption"
            case LISTCONTENTSUMMARY => return "listcontentsummary"
            case LISTCONTENTSUMMARYFS => return "multilistcontentsummary"
            case GETCONTENTSUMMARY => return "getcontentsummary"
            case ACCESSLABEL => return "accesslabel"
            case DIRECTCOLDACCESS => return "directcoldaccess"
            case OBSBUCKETALIAS => return "obsbucketalias"
            case OBSALIAS => return "obsalias"
            case CUSTOMDOMAIN => return "customdomain"
            case ID => return "id"
            case INVENTORY => return "inventory"
        }
    }

    public static func getCode(name: String): Option<SpecialParamEnum> {
        match (name) {
            case "location" => return SpecialParamEnum.LOCATION
            case "storageinfo" => return SpecialParamEnum.STORAGEINFO
            case "quota" => return SpecialParamEnum.QUOTA
            case "acl" => return SpecialParamEnum.ACL
            case "logging" => return SpecialParamEnum.LOGGING
            case "policy" => return SpecialParamEnum.POLICY
            case "lifecycle" => return SpecialParamEnum.LIFECYCLE
            case "website" => return SpecialParamEnum.WEBSITE
            case "versioning" => return SpecialParamEnum.VERSIONING
            case "requestPayment" => return SpecialParamEnum.REQUEST_PAYMENT
            case "storagePolicy" => return SpecialParamEnum.STORAGEPOLICY
            case "storageClass" => return SpecialParamEnum.STORAGECLASS
            case "cors" => return SpecialParamEnum.CORS
            case "uploads" => return SpecialParamEnum.UPLOADS
            case "versions" => return SpecialParamEnum.VERSIONS
            case "delete" => return SpecialParamEnum.DELETE
            case "restore" => return SpecialParamEnum.RESTORE
            case "tagging" => return SpecialParamEnum.TAGGING
            case "notification" => return SpecialParamEnum.NOTIFICATION
            case "replication" => return SpecialParamEnum.REPLICATION
            case "replication_progress" => return SpecialParamEnum.REPLICATION_PROGRESS
            case "ruleId" => return SpecialParamEnum.RULE_ID
            case "append" => return SpecialParamEnum.APPEND
            case "rename" => return SpecialParamEnum.RENAME
            case "truncate" => return SpecialParamEnum.TRUNCATE
            case "modify" => return SpecialParamEnum.MODIFY
            case "fileinterface" => return SpecialParamEnum.FILEINTERFACE
            case "metadata" => return SpecialParamEnum.METADATA
            case "encryption" => return SpecialParamEnum.ENCRYPTION
            case "listcontentsummary" => return SpecialParamEnum.LISTCONTENTSUMMARY
            case "multilistcontentsummary" => return SpecialParamEnum.LISTCONTENTSUMMARYFS
            case "getcontentsummary" => return SpecialParamEnum.GETCONTENTSUMMARY
            case "accesslabel" => return SpecialParamEnum.ACCESSLABEL
            case "directcoldaccess" => return SpecialParamEnum.DIRECTCOLDACCESS
            case "obsbucketalias" => return SpecialParamEnum.OBSBUCKETALIAS
            case "obsalias" => return SpecialParamEnum.OBSALIAS
            case "customdomain" => return SpecialParamEnum.CUSTOMDOMAIN
            case "id" => return SpecialParamEnum.ID
            case "inventory" => return SpecialParamEnum.INVENTORY
            case _ => return Option<SpecialParamEnum>.None
        }
    }

}
