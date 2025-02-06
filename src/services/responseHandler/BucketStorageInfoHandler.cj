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

public class BucketStorageInfoHandler <: SaxHandler {
    private var curTag: String

    private var elementText: String

    private var storageInfo: Option<BucketStorageInfo>

    public init() {
        curTag = ""
        elementText = ""
        storageInfo = Option<BucketStorageInfo>.None
    }

    public func getStorageInfo(): BucketStorageInfo {
        return storageInfo.getOrThrow()
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>): Unit {
      
  println(attrs)
        curTag = name
        if (name == "GetBucketStorageInfoResult") {
            storageInfo = BucketStorageInfo()
        }
    }
    public func endElement(name: String): Unit {
        var storageInfo1 = BucketStorageInfo()
        storageInfo1.getColdObjectNumber()
        storageInfo1.getColdSize()
        storageInfo1.getDeepArchiveObjectNumber()
        storageInfo1.getDeepArchiveSize()
        storageInfo1.getGlacierObjectNumber()
        storageInfo1.getGlacierSize()
        storageInfo1.getWarmSize()
        storageInfo1.getWarmObjectNumber()
        storageInfo1.getStatusCode()
        storageInfo1.getStandardSize()
        if (name == "Size") {
            storageInfo.getOrThrow().setSize(Int64.parse(elementText));
        } else if (name == "ObjectNumber") {
            storageInfo.getOrThrow().setObjectNumber(Int64.parse(elementText));
        } else if (name == "StandardSize") {
            storageInfo.getOrThrow().setStandardSize(Int64.parse(elementText));
        } else if (name == "StandardObjectNumber") {
            storageInfo.getOrThrow().setStandardObjectNumber(Int64.parse(elementText));
        } else if (name == "WarmSize") {
            storageInfo.getOrThrow().setWarmSize(Int64.parse(elementText));
        } else if (name == "WarmObjectNumber") {
            storageInfo.getOrThrow().setWarmObjectNumber(Int64.parse(elementText));
        } else if (name == "ColdSize") {
            storageInfo.getOrThrow().setColdSize(Int64.parse(elementText));
        } else if (name == "ColdObjectNumber") {
            storageInfo.getOrThrow().setColdObjectNumber(Int64.parse(elementText));
        } else if (name == "DeepArchiveSize") {
            storageInfo.getOrThrow().setDeepArchiveSize(Int64.parse(elementText));
        } else if (name == "DeepArchiveObjectNumber") {
            storageInfo.getOrThrow().setDeepArchiveObjectNumber(Int64.parse(elementText));
        } else if (name == "HighPerformanceSize") {
            storageInfo.getOrThrow().setHighPerformanceSize(Int64.parse(elementText));
        } else if (name == "HighPerformanceObjectNumber") {
            storageInfo.getOrThrow().setHighPerformanceObjectNumber(Int64.parse(elementText));
        } else if (name == "Standard_IASize") {
            storageInfo.getOrThrow().setStandard_IASize(Int64.parse(elementText));
        } else if (name == "Standard_IAObjectNumber") {
            storageInfo.getOrThrow().setStandard_IAObjectNumber(Int64.parse(elementText));
        } else if (name == "GlacierSize") {
            storageInfo.getOrThrow().setGlacierSize(Int64.parse(elementText));
        } else if (name == "GlacierObjectNumber") {
            storageInfo.getOrThrow().setGlacierObjectNumber(Int64.parse(elementText));
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
