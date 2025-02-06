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

public class NoncurrentVersionTransition <: TimeEvent {
    public init() {
    }

    /**
         * Constructor
         *
         * @param days
         *            Transition time of the noncurrent object version, which
         *            indicates the number of days after which the object will
         *            be transit since it becomes a noncurrent version
         * @param storageClass
         *            Storage class of the noncurrent object version after
         *            transition
         */
    public init(days: Int64, storageClass: StorageClassEnum) {
        this.days = days
        this.storageClass = storageClass
    }

    /**
         * Obtain the transition time of a noncurrent object version.
         *
         * @return Transition time of the noncurrent object version, which
         *         indicates the number of days after which the object will be
         *         transit since it becomes a noncurrent version
         */
    public func getDays() {
        return days
    }

    /**
         * Set the transition time of a noncurrent object version.
         *
         * @param days
         *            Transition time of the noncurrent object version, which
         *            indicates the number of days after which the object will
         *            be transit since it becomes a noncurrent version
         */
    public func setDays(days: Int64) {
        this.days = days
    }

    /**
         * Obtain the storage class of the noncurrent object version after
         * transition.
         *
         * @return Storage class of the noncurrent object version after
         *         transition
         */
    public func getObjectStorageClass() {
        return storageClass
    }

    /**
         * Set the storage class of the noncurrent object version after
         * transition.
         *
         * @param storageClass
         *            Storage class of the noncurrent object version after
         *            transition
         */
    public func setObjectStorageClass(storageClass: StorageClassEnum) {
        this.storageClass = storageClass
    }
}
