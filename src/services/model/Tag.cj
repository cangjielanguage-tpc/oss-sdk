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

public class Tag {
    private var key = ""

    private var value = ""

    public init() {
    }

    /**
             * Constructor
             *
             * @param key
             *            Tag key
             * @param value
             *            Tag value
             */
    public init(key: String, value: String) {
        this.key = key
        this.value = value
    }

    /**
             * Obtain the tag key.
             *
             * @return Tag key
             */
    public func getKey() {
        return key
    }

    /**
             * Set the tag key.
             *
             * @param key
             *            Tag key
             */
    public func setKey(key: String) {
        this.key = key
    }

    /**
             * Obtain the tag value.
             *
             * @return Tag value
             */
    public func getValue() {
        return value
    }

    /**
             * Set the tag value.
             *
             * @param value
             *            Tag value
             */
    public func setValue(value: String) {
        this.value = value
    }
}
