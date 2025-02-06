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

public class BucketWebsiteConfigurationHandler <: SaxHandler {
    private var curTag: String = ""

    private var elementText: String = ""

    private var config = WebsiteConfiguration()

    private var currentRedirectRule = Option<Redirect>.None

    private var currentRedirectAllRule = Option<RedirectAllRequest>.None

    private var currentRoutingRule = Option<RouteRule>.None

    private var currentCondition = Option<RouteRuleCondition>.None

    public func getWebsiteConfig() {
        return config
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>): Unit {
          println(attrs)
        curTag = name
        match (name) {
            case "RedirectAllRequestsTo" =>
                currentRedirectAllRule = RedirectAllRequest()
                this.config.setRedirectAllRequestsTo(currentRedirectAllRule.getOrThrow())

            case "RoutingRule" =>
                currentRoutingRule = RouteRule()
                this.config.getRouteRules().getOrThrow().append(currentRoutingRule.getOrThrow())

            case "Condition" =>
                currentCondition = RouteRuleCondition()
                currentRoutingRule.getOrThrow().setCondition(currentCondition.getOrThrow())

            case "Redirect" =>
                currentRedirectRule = Redirect()
                currentRoutingRule.getOrThrow().setRedirect(currentRedirectRule.getOrThrow())

            case _ => print("no match")
        }
    }

    public func endElement(name: String) {
        if (name == "Suffix") {
            config.setSuffix(elementText)
        } else if (name == "Key") {
            config.setKey(elementText)
        }

        if (currentCondition.isSome()) {
            if (name == "KeyPrefixEquals") {
                currentCondition.getOrThrow().setKeyPrefixEquals(elementText)
            } else if (name == "HttpErrorCodeReturnedEquals") {
                currentCondition.getOrThrow().setHttpErrorCodeReturnedEquals(elementText)
            }
        }

        if (name == "Protocol") {
            if (currentRedirectAllRule.isSome()) {
                currentRedirectAllRule.getOrThrow().setRedirectProtocol(ProtocolEnum.getCode(elementText).getOrThrow())
            } else if (currentRedirectRule.isSome()) {
                currentRedirectRule.getOrThrow().setRedirectProtocol(ProtocolEnum.getCode(elementText).getOrThrow())
            }
        } else if (name == "HostName") {
            if (currentRedirectAllRule.isSome()) {
                currentRedirectAllRule.getOrThrow().setHostName(elementText)
            } else if (currentRedirectRule.isSome()) {
                currentRedirectRule.getOrThrow().setHostName(elementText)
            }
        }

        if (currentRedirectRule.isSome()) {
            match (name) {
                case "ReplaceKeyPrefixWith" => currentRedirectRule.getOrThrow().setReplaceKeyPrefixWith(elementText)

                case "ReplaceKeyWith" => currentRedirectRule.getOrThrow().setReplaceKeyWith(elementText)

                case "HttpRedirectCode" => currentRedirectRule.getOrThrow().setHttpRedirectCode(elementText)

                case _ => print("no match")
            }
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
