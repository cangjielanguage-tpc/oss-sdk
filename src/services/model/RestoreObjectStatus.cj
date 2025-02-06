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

public class RestoreObjectStatus <: HeaderResponse {
    private var code = 0
    /**
         * The object has been restored and can be downloaded.
         */
    public static var AVALIABLE = RestoreObjectStatus(200)
    /**
         * The object is being restored and cannot be downloaded.
         */
    public static var INPROGRESS: RestoreObjectStatus = RestoreObjectStatus(202)

    public init(code: Int64) {
        this.code = code
    }

     public init() {
        
    }

    /**
         * Obtain the status code of the object.
         *
         * @return Status code of the object
         */
    public func getCode() {
        return this.code
    }

    public func valueOf(retCode: Int64) {
        if (retCode == 200) {
            return AVALIABLE
        } else {
            if (retCode == 202) {
                return INPROGRESS
            } else {
                return RestoreObjectStatus(retCode)
            }
        }
    }
}
