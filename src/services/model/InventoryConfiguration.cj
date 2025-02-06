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

public class InventoryConfiguration {
    protected var configurationId = ""
    protected var isEnabled = false
    protected var objectPrefix = ""
    protected var frequency = ""
    protected var inventoryFormat = ""
    protected var destinationBucket = ""
    protected var inventoryPrefix = ""
    protected var includedObjectVersions = ""
    protected var optionalFields = Option<ArrayList<String>>.None

    public func getConfigurationId() {
        if (configurationId.isEmpty()) {
            configurationId = ""
        }
        return configurationId
    }

    public func setConfigurationId(configurationId: String) {
        this.configurationId = configurationId
    }

    public func getEnabled() {
        if (isEnabled) {
            isEnabled = true
        }
        return isEnabled
    }

    public func setEnabled(enabled: Bool) {
        isEnabled = enabled
    }

    public func getObjectPrefix() {
        if (objectPrefix.isEmpty()) {
            objectPrefix = ""
        }
        return objectPrefix
    }

    public func setObjectPrefix(objectPrefix: String) {
        this.objectPrefix = objectPrefix
    }

    public func getFrequency() {
        if (frequency.isEmpty()) {
            frequency = ""
        }
        return frequency
    }

    public func setFrequency(frequency: String) {
        this.frequency = frequency
    }

    public func getInventoryFormat() {
        if (inventoryFormat.isEmpty()) {
            inventoryFormat = ""
        }
        return inventoryFormat
    }

    public func setInventoryFormat(inventoryFormat: String) {
        this.inventoryFormat = inventoryFormat
    }

    public func getDestinationBucket() {
        if (destinationBucket.isEmpty()) {
            destinationBucket = ""
        }
        return destinationBucket
    }

    public func setDestinationBucket(destinationBucket: String) {
        this.destinationBucket = destinationBucket
    }

    public func getInventoryPrefix() {
        if (inventoryPrefix.isEmpty()) {
            inventoryPrefix = ""
        }
        return inventoryPrefix
    }

    public func setInventoryPrefix(inventoryPrefix: String) {
        this.inventoryPrefix = inventoryPrefix
    }

    public func getIncludedObjectVersions() {
        if (includedObjectVersions.isEmpty()) {
            includedObjectVersions = ""
        }
        return includedObjectVersions
    }

    public func setIncludedObjectVersions(includedObjectVersions: String) {
        this.includedObjectVersions = includedObjectVersions
    }

    public func getOptionalFields() {
        if (optionalFields.isNone()) {
            optionalFields = ArrayList<String>()
        }
        return optionalFields
    }

    public func setOptionalFields(optionalFields: ArrayList<String>) {
        this.optionalFields = optionalFields
    }

    public init() {}

    public init(configurationId: String, isEnabled: Bool, frequency: String, inventoryFormat: String,
        destinationBucket: String, includedObjectVersions: String) {
        this.configurationId = configurationId
        this.isEnabled = isEnabled
        this.frequency = frequency
        this.inventoryFormat = inventoryFormat
        this.destinationBucket = destinationBucket
        this.includedObjectVersions = includedObjectVersions
    }
}
