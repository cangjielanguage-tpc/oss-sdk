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

public enum GroupGranteeEnum {
    ALL_USERS | AUTHENTICATED_USERS | LOG_DELIVERY

     public static func  getValueFromCode(code:String ):Option<GroupGranteeEnum> {
        if ("Everyone" == code || Constants.ALL_USERS_URI == code) {
            return ALL_USERS
        } else if (Constants.AUTHENTICATED_USERS_URI == code) {
            return AUTHENTICATED_USERS
        } else if (Constants.LOG_DELIVERY_URI == code) {
            return LOG_DELIVERY
        }
        return Option<GroupGranteeEnum>.None
    }

     public static func  getGroupGranteeEnumName(groupGranteeEnum:GroupGranteeEnum ):String {
      match (groupGranteeEnum) {
        case  ALL_USERS  => return "ALL_USERS"
        case  AUTHENTICATED_USERS  => return "AUTHENTICATED_USERS"
        case  LOG_DELIVERY  => return "LOG_DELIVERY"
      }
    }
}
