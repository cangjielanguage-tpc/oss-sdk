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

public class Owner {
    public var displayName: String = ""

    public var id: String = ""

    public func getDisplayName() {
        return displayName;
    }

    /**
     * Set the owner name.
     *
     * @param displayName
     *            Owner name
     */
    public func setDisplayName(displayName: String) {
        this.displayName = displayName
    }

    /**
     * Obtain the ID of the domain to which the owner belongs.
     *
     * @return ID of the domain to which the owner belongs
     */
    public func getId() {
        return id;
    }

    /**
     * Set the ID of the domain to which the owner belongs.
     *
     * @param id
     *            ID of the domain to which the owner belongs
     */
    public func setId(id: String) {
        this.id = id
    }

    public func toString() {
        return "Owner [displayName=" + displayName + ", id=" + id + "]";
    }
}
