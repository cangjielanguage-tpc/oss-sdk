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

public class LifecycleConfiguration <: HeaderResponse {
    private var rules = Option<ArrayList<Rule>>.None

    /**
     * Constructor
     *
     * @param rules
     *            List of bucket lifecycle rules
     */
    public init(rules: ArrayList<Rule>) {
        this.rules = rules
    }

    public init() {
    }

    /**
     * Obtain the list of bucket lifecycle rules.
     *
     * @return List of bucket lifecycle rules
     */
    public func getRules() {
        if (this.rules.isNone()) {
            this.rules = ArrayList<Rule>()
        }
        return rules
    }

    /**
     * Add a lifecycle rule.
     *
     * @param rule
     *            Lifecycle rule
     */
    public func addRule(rule: Rule) {
        var isexit = false
        for (r in getRules().getOrThrow()) {
            if (refEq(r, rule)) {
                isexit = true
            }
        }
        if (!isexit) {
            getRules().getOrThrow().append(rule)
        }
    }

    /**
     * Create and add a lifecycle rule.
     *
     * @param id
     *            Rule ID
     * @param prefix
     *            Object name prefix identifying one or more objects to which
     *            the rule applies
     * @param enabled
     *            Identifier that specifies whether the rule is enabled
     * @return rule Lifecycle rule
     */
    public func newRule(id: String, prefix: String, enabled: Bool) {
        var rule: Rule = Rule(id, prefix, enabled)
        getRules().getOrThrow().append(rule)
        return rule
    }

    public static func setDays(timeEvent: Option<TimeEvent>, days: Int64) {
        if (timeEvent.isSome()) {
            timeEvent.getOrThrow().days = days
        }
    }

    public static func setDate(timeEvent: Option<TimeEvent>, date: DateTime) {
        if (timeEvent.isSome()) {
            timeEvent.getOrThrow().date = date
        }
    }

    public static func setStorageClass(timeEvent: Option<TimeEvent>, storageClass: StorageClassEnum) {
        if (timeEvent.isSome()) {
            timeEvent.getOrThrow().storageClass = storageClass
        }
    }
}
