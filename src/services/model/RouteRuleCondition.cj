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

public class RouteRuleCondition {
    private var keyPrefixEquals = ""

    private var httpErrorCodeReturnedEquals = ""

    /**
     * Obtain the object name prefix when the redirection takes effect.
     *
     * @return Object name prefix when the redirection takes effect
     */
    public func getKeyPrefixEquals() {
        return keyPrefixEquals
    }

    /**
     * Set the object name prefix when the redirection takes effect.
     *
     * @param keyPrefixEquals
     *            Object name prefix when the redirection takes effect
     */
    public func setKeyPrefixEquals(keyPrefixEquals: String) {
        this.keyPrefixEquals = keyPrefixEquals
    }

    /**
     * Obtain the HTTP error code configuration when the redirection takes
     * effect.
     *
     * @return HTTP error code configuration when the redirection takes effect
     */
    public func getHttpErrorCodeReturnedEquals() {
        return httpErrorCodeReturnedEquals
    }

    /**
     * Configure the HTTP error code when the redirection takes effect.
     *
     * @param httpErrorCodeReturnedEquals
     *            HTTP error code configuration when the redirection takes
     *            effect.
     */
    public func setHttpErrorCodeReturnedEquals(httpErrorCodeReturnedEquals: String) {
        this.httpErrorCodeReturnedEquals = httpErrorCodeReturnedEquals
    }

    public func toString() {
        return "RouteRuleCondition [keyPrefixEquals=" + keyPrefixEquals + ", httpErrorCodeReturnedEquals=" +
            httpErrorCodeReturnedEquals + "]";
    }
}
