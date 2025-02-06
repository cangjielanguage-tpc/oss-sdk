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

public class InventoryConfigurationsHandler <: SaxHandler {
    private var curTag: String = ""

    private var elementText: String = ""

    private var inventoryConfigurations: ArrayList<InventoryConfiguration> = ArrayList<InventoryConfiguration>()

    private var inventoryConfiguration: InventoryConfiguration = InventoryConfiguration()

    private var prefix = ""

    public func getInventoryConfigurations() {
        return inventoryConfigurations
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func characters(content: String): Unit {
        elementText = content
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>) {
          println(attrs)
        curTag = name
    }

    public func endElement(name: String) {
        if ("Id" == name) {
            inventoryConfiguration.setConfigurationId(elementText)
        }
        if ("IsEnabled" == name) {
            inventoryConfiguration.setEnabled(Bool.parse(elementText))
        }
        if ("Prefix" == name) {
            prefix = elementText
        }
        if ("Filter" == name) {
            inventoryConfiguration.setObjectPrefix(prefix)
        }
        if ("Format" == name) {
            inventoryConfiguration.setInventoryFormat(elementText)
        }
        if ("Bucket" == name) {
            inventoryConfiguration.setDestinationBucket(elementText)
        }
        if ("Destination" == name) {
            inventoryConfiguration.setInventoryPrefix(prefix)
        }
        if ("Frequency" == name) {
            inventoryConfiguration.setFrequency(elementText)
        }
        if ("IncludedObjectVersions" == name) {
            inventoryConfiguration.setIncludedObjectVersions(elementText)
        }
        if ("Field" == name) {
            inventoryConfiguration.getOptionalFields().getOrThrow().append(elementText)
        }
        if ("InventoryConfiguration" == name) {
            inventoryConfigurations.append(inventoryConfiguration)
            inventoryConfiguration = InventoryConfiguration()
        }
    }
}
