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

public interface ProgressStatus {

    /**
     * Obtain the instantaneous speed.
     * 
     * @return Instantaneous speed
     */
      func getInstantaneousSpeed() :Int64

    /**
     * Obtain the average speed.
     * 
     * @return Average speed
     */
     func getAverageSpeed():Int64

    /**
     * Obtain the transfer progress
     * 
     * @return Transfer progress
     */
    func  getTransferPercentage():Int64

    /**
     * Obtain the number of new bytes.
     * 
     * @return Number of bytes transferred since last progress refresh
     */
    func  getNewlyTransferredBytes():Int64

    /**
     * Obtain the number of transferred bytes.
     * 
     * @return Number of bytes that have been transferred
     */
    func  getTransferredBytes():Int64

    /**
     * Obtain the number of bytes to be transferred.
     * 
     * @return Number of the total bytes to be transferred
     */
    func  getTotalBytes():Int64
}