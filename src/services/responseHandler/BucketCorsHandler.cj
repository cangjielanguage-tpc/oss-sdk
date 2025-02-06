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

public class BucketCorsHandler <: SaxHandler {
    private var curTag: String = ""

    private var elementText: String = ""
    private let configuration = BucketCors()

    private var currentRule = Option<BucketCorsRule>.None

    private var allowedMethods = Option<ArrayList<String>>.None

    private var allowedOrigins = Option<ArrayList<String>>.None

    private var exposedHeaders = Option<ArrayList<String>>.None

    private var allowedHeaders = Option<ArrayList<String>>.None

    public func getConfiguration() {
        return configuration
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>) {
         println(attrs)
        if ("CORSRule" == name) {
            currentRule = BucketCorsRule()
        }
        if ("AllowedOrigin" == name) {
            if (allowedOrigins.isNone()) {
                allowedOrigins = ArrayList<String>()
            }
        } else if ("AllowedMethod" == name) {
            if (allowedMethods.isNone()) {
                allowedMethods = ArrayList<String>()
            }
        } else if ("ExposeHeader" == name) {
            if (exposedHeaders.isNone()) {
                exposedHeaders = ArrayList<String>()
            }
        } else if ("AllowedHeader" == name) {
            if (allowedHeaders.isNone()) {
                allowedHeaders = ArrayList<String>()
            }
        }
    }

    public func endElement(name: String) {
        if (name == "CORSRule") {
            currentRule.getOrThrow().setAllowedHeader(allowedHeaders.getOrThrow())
            currentRule.getOrThrow().setAllowedMethod(allowedMethods.getOrThrow())
            currentRule.getOrThrow().setAllowedOrigin(allowedOrigins.getOrThrow())
            currentRule.getOrThrow().setExposeHeader(exposedHeaders.getOrThrow())
            configuration.getRules().getOrThrow().append(currentRule.getOrThrow())
            allowedHeaders = Option<ArrayList<String>>.None
            allowedMethods = Option<ArrayList<String>>.None
            allowedOrigins = Option<ArrayList<String>>.None
            exposedHeaders = Option<ArrayList<String>>.None
            currentRule = Option<BucketCorsRule>.None
        }
        if ((name == "ID") && (currentRule.isSome())) {
            currentRule.getOrThrow().setId(elementText)
        } else if ((name == "AllowedOrigin") && (allowedOrigins.isSome())) {
            allowedOrigins.getOrThrow().append(elementText)
        } else if ((name == "AllowedMethod") && (allowedMethods.isSome())) {
            allowedMethods.getOrThrow().append(elementText)
        } else if ((name == "MaxAgeSeconds") && (currentRule.isSome())) {
            currentRule.getOrThrow().setMaxAgeSecond(Int64.parse(elementText))
        } else if ((name == "ExposeHeader") && (exposedHeaders.isSome())) {
            exposedHeaders.getOrThrow().append(elementText)
        } else if ((name == "AllowedHeader") && (allowedHeaders.isSome())) {
            allowedHeaders.getOrThrow().append(elementText)
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
