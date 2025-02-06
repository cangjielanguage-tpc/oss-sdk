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
package obs4cj. services.responseHandler

internal import obs4cj. util.*

public class BucketLifecycleConfigurationHandler <: SaxHandler {
    private var curTag: String = ""

    private var elementText: String = ""

    private var config = LifecycleConfiguration()

    private var latestRule = Option<Rule>.None

    private var latestTimeEvent = Option<TimeEvent>.None

    public func getLifecycleConfig() {
        return config
    }

    public func startExpiration() {
        latestTimeEvent = Expiration()
        latestRule.getOrThrow().setExpiration((latestTimeEvent.getOrThrow() as Expiration).getOrThrow())
    }

    public func startNoncurrentVersionExpiration() {
        latestTimeEvent = NoncurrentVersionExpiration()
        latestRule.getOrThrow().setNoncurrentVersionExpiration(
            (latestTimeEvent.getOrThrow() as NoncurrentVersionExpiration).getOrThrow())
    }

    public func startTransition() {
        latestTimeEvent = Transition()
        latestRule.getOrThrow().getTransitions().getOrThrow().append(
            ((latestTimeEvent.getOrThrow() as Transition).getOrThrow()))
    }

    public func startNoncurrentVersionTransition() {
        latestTimeEvent = NoncurrentVersionTransition()
        latestRule.getOrThrow().getNoncurrentVersionTransitions().getOrThrow().append(
            ((latestTimeEvent.getOrThrow() as NoncurrentVersionTransition).getOrThrow()))
    }
    public func startAbortIncompleteMultipartUpload() {
        latestRule.getOrThrow().setAbortIncompleteMultipartUpload(AbortIncompleteMultipartUpload())
    }
    public func endDaysAfterInitiation(content: String) {
        latestRule.getOrThrow().getAbortIncompleteMultipartUpload().getOrThrow().setDaysAfterInitiation(
            Int64.parse(content))
    }
    public func endStorageClass(content: String) {
        LifecycleConfiguration.setStorageClass(latestTimeEvent, StorageClassEnum.getCode(content).getOrThrow())
    }

    public func endDate(content: String) {
        LifecycleConfiguration.setDate(latestTimeEvent, ServiceUtils.parseIso8601Date(content))
    }

    public func endNoncurrentDays(content: String) {
        LifecycleConfiguration.setDays(latestTimeEvent, Int64.parse(content))
    }

    public func endDays(content: String) {
        LifecycleConfiguration.setDays(latestTimeEvent, Int64.parse(content))
    }

    public func startRule() {
        latestRule = Rule()
    }

    public func endID(content: String) {
        latestRule.getOrThrow().setId(content)
    }

    public func endPrefix(content: String) {
        latestRule.getOrThrow().setPrefix(content)
    }

    public func endStatus(content: String) {
        latestRule.getOrThrow().setEnabled("Enabled" == content)
    }

    public func endRule(content: String) {
         println(content)
        config.addRule(latestRule.getOrThrow())
    }

    public func endKey(content: String) {
        if (latestRule.getOrThrow().getTagSet().isNone()) {
            latestRule.getOrThrow().setTagSet(TagSet())
        }
        latestRule.getOrThrow().getTagSet().getOrThrow().addTag(content, "")
    }

    public func endValue(content: String) {
        if (latestRule.getOrThrow().getTagSet().isSome() &&
            !latestRule.getOrThrow().getTagSet().getOrThrow().getTags().getOrThrow().isEmpty()) {
            var tagSetSize = latestRule.getOrThrow().getTagSet().getOrThrow().getTags().getOrThrow().size
            latestRule.getOrThrow().getTagSet().getOrThrow().getTags().getOrThrow().get(tagSetSize - 1).getOrThrow().
                setValue(content)
        }
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>): Unit {
        curTag = name
         println(attrs)

        match (name) {
            case "Expiration" => startExpiration()
            case "NoncurrentVersionExpiration" => startNoncurrentVersionExpiration()
            case "Transition" => startTransition()
            case "NoncurrentVersionTransition" => startNoncurrentVersionTransition()
            case "AbortIncompleteMultipartUpload" => startAbortIncompleteMultipartUpload()
            case "Rule" => startRule()
            case _ => print("no match")
        }
    }

    public func endElement(name: String): Unit {
        match (name) {
            case "DaysAfterInitiation" => endDaysAfterInitiation(elementText)
            case "StorageClass" => endStorageClass(elementText)
            case "Date" => endDate(elementText)
            case "NoncurrentDays" => endNoncurrentDays(elementText)
            case "Days" => endDays(elementText)
            case "ID" => endID(elementText)
            case "Prefix" => endPrefix(elementText)
            case "Status" => endStatus(elementText)
            case "Rule" => endRule(elementText)
            case "Key" => endKey(elementText)
            case "Value" => endValue(elementText)
            case _ => print("no match")
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
