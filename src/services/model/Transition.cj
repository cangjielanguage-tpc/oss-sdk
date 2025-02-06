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

public class Transition <: TimeEvent {
    public init() {
        super()
    }

    /**
         * Constructor
         *
         * @param date
         *            Date when the object is transited
         * @param storageClass
         *            Storage class of the object after it is transited.
         *            Possible values are "WARM" and "COLD".
         */
    public init(date: DateTime, storageClass: StorageClassEnum) {
        super(date)
        this.storageClass = storageClass
    }

    /**
         * Constructor
         *
         * @param days
         *            Object transition time, which indicates the number of days
         *            when the object is automatically transited after being
         *            created.
         * @param storageClass
         *            Storage class of the object after it is transited.
         *            Possible values are "WARM" and "COLD".
         */
    public Transition(days: Int64, storageClass: StorageClassEnum) {
        super(days)
        this.storageClass = storageClass
    }

    /**
         * Obtain the storage class of the object after transition.
         *
         * @return Storage class of the object after transition
         */
    public func getObjectStorageClass() {
        return storageClass
    }

    /**
         * Set the storage class of the object after transition.
         *
         * @param storageClass
         *            Storage class of the object after transition
         */
    public func setObjectStorageClass(storageClass: StorageClassEnum) {
        this.storageClass = storageClass
    }

    /**
         * Obtain the object transition time.
         *
         * @return Object transition time, which indicates the number of days
         *         when the object is automatically transited after being
         *         created.
         */
    public func getDays() {
        return days
    }

    /**
         * Set the object transition time.
         *
         * @param days
         *            Object transition time, which indicates the number of days
         *            when the object is automatically transited after being
         *            created.
         */
    public func setDays(days: Int64) {
        this.days = days
        this.date = Option<DateTime>.None
    }

    /**
         * Obtain the object transition date.
         *
         * @return Date when the object is transited
         */
    public func getDate() {
        return ServiceUtils.cloneDateIgnoreNull(this.date)
    }

    /**
         * Set the object transition date.
         *
         * @param date
         *            Date when the object is transited
         */
    public func setDate(date: DateTime) {
        this.date = ServiceUtils.cloneDateIgnoreNull(date)
        this.days = 0
    }
}
