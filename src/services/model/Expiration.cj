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

public class Expiration <: TimeEvent {
    public init() {
    }

    /**
         * Constructor
         *
         * @param date
         *            A specified date in which the object will expire
         */
    public init(date: DateTime) {
        super(date)
    }

    /**
         * Constructor
         *
         * @param days
         *            Object expiration time, specifying how many days after
         *            creation will the object expire
         */
    public init(days: Int64) {
        super(days)
    }

    /**
         * Obtain the expiration time of the object.
         *
         * @return Object expiration time, specifying how many days after
         *         creation will the object expire
         */
    public func getDays() {
        return days
    }

    /**
         * Set the object expiration time.
         *
         * @param days
         *            Object expiration time, specifying how many days after
         *            creation will the object expire
         */
    public func setDays(days: Int64) {
        this.days = days
        this.date = Option<DateTime>.None
    }

    /**
         * Obtain the object expiration date.
         *
         * @return A specified date in which the object will expire
         */
    public func getDate() {
        return ServiceUtils.cloneDateIgnoreNull(this.date)
    }

    /**
         * Obtain the object expiration date.
         *
         * @param date
         *            A specified date in which the object will expire
         */
    public func setDate(date: DateTime) {
        this.date = ServiceUtils.cloneDateIgnoreNull(date)
        this.days = 0
    }
}
