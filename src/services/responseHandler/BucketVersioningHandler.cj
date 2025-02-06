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

public class BucketVersioningHandler <: SaxHandler {
    private var versioningStatus = Option<BucketVersioningConfiguration>.None

    private var status = ""

    private var curTag: String = ""

    private var elementText: String = ""

    public func getVersioningStatus() {
        return this.versioningStatus
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>): Unit {
          println(attrs)
        curTag = name
    }

    public func endElement(name: String) {
        if (name == "Status") {
            this.status = elementText
        } else if (name == "VersioningConfiguration") {
            this.versioningStatus = BucketVersioningConfiguration(
                VersioningStatusEnum.getCode(this.status).getOrThrow())
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
