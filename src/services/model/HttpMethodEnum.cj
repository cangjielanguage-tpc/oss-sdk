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

public enum HttpMethodEnum{

    GET|PUT|POST|DELETE|HEAD|OPTIONS

        public static func getName(httpMethodEnum: HttpMethodEnum): String {
        match (httpMethodEnum) {
            case GET => return "Get"
            case PUT => return "Put"
            case POST => return "Post"
            case DELETE => return "Delete"
            case HEAD => return "Head"
            case OPTIONS => return "Options"
        }
    }

    public static func getCode(name: String): Option<HttpMethodEnum> {
        match (name) {
            case "Get" => return GET
            case "Put" => return PUT
            case "Post" => return POST
            case "Delete" => return DELETE
            case "Head" => return HEAD
            case "Options" => return OPTIONS
            case _ => return Option<HttpMethodEnum>.None
        }
    }

}