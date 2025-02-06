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

public open class OptionsInfoResult <:  HeaderResponse{
    protected var allowOrigin: String

    protected var allowHeaders: Option<ArrayList<String>>

    protected var maxAge: Int64

    protected var allowMethods: Option<ArrayList<String>>

    protected var exposeHeaders: Option<ArrayList<String>>

    public init() {
        allowOrigin = ""
        allowHeaders = Option<ArrayList<String>>.None
        maxAge = 0
        allowMethods = Option<ArrayList<String>>.None
        exposeHeaders = Option<ArrayList<String>>.None
    }

    public func setOptionsInfoResult(
        allowOrigin: String,
        allowHeaders: Option<ArrayList<String>>,
        maxAge: Int64,
        allowMethods: Option<ArrayList<String>>,
        exposeHeaders: Option<ArrayList<String>>
    ) {
        this.allowOrigin = allowOrigin
        this.allowHeaders = allowHeaders
        this.maxAge = maxAge
        this.allowMethods = allowMethods
        this.exposeHeaders = exposeHeaders
    }

    public func getAllowOrigin(): String {
        return allowOrigin
    }

    public func getAllowHeaders(): Option<ArrayList<String>> {
        return allowHeaders
    }

    public func getMaxAge(): Int64 {
        return maxAge
    }

    public func getAllowMethods(): Option<ArrayList<String>> {
        return allowMethods
    }

    public func getExposeHeaders(): Option<ArrayList<String>> {
        return exposeHeaders
    }
}
