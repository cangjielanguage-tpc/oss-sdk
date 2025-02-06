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

public class RouteRule {
    private var condition = Option<RouteRuleCondition>.None

    private var redirect = Option<Redirect>.None

    /**
     * Obtain the redirection condition.
     *
     * @return Redirection condition
     */
    public func getCondition() {
        return condition
    }

    /**
     * Set the redirection condition
     *
     * @param condition
     *            Redirection condition
     */
    public func setCondition(condition: RouteRuleCondition) {
        this.condition = condition
    }

    /**
     * Obtain the redirection configuration.
     *
     * @return Redirection configuration
     */
    public func getRedirect() {
        return redirect
    }

    /**
     * Configure the redirection.
     *
     * @param redirect
     *            Redirection configuration
     */
    public func setRedirect(redirect: Redirect) {
        this.redirect = redirect
    }

    public func toString() {
        return "RouteRule [condition=" + condition.getOrThrow().toString() + ", redirect=" +
            redirect.getOrThrow().toString() + "]";
    }
}
