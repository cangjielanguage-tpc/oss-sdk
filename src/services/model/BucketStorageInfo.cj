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

public class BucketStorageInfo <: HeaderResponse{
    private var size: Int64 = 0

    private var objectNum: Int64 = 0

    private var standardSize: Int64 = 0

    private var standardObjectNumber: Int64 = 0

    private var warmSize: Int64 = 0

    private var warmObjectNumber: Int64 = 0

    private var coldSize: Int64 = 0

    private var coldObjectNumber: Int64 = 0

    private var deepArchiveSize: Int64 = 0

    private var deepArchiveObjectNumber: Int64 = 0

    private var highPerformanceSize: Int64 = 0

    private var highPerformanceObjectNumber: Int64 = 0

    private var standard_IASize: Int64 = 0

    private var standard_IAObjectNumber: Int64 = 0

    private var glacierSize: Int64 = 0

    private var glacierObjectNumber: Int64 = 0

    /**
     * Obtain the bucket quota (in bytes).
     *
     * @return Bucket size
     */
    public func getSize(): Int64 {
        return size
    }

    /**
     * Set the bucket size (in bytes).
     *
     * @param storageSize
     *            Bucket size
     */
    public func setSize(storageSize: Int64) {
        this.size = storageSize
    }

    /**
     * Obtain the number of objects in the bucket.
     *
     * @return Number of objects in the bucket
     */
    public func getObjectNumber(): Int64 {
        return objectNum
    }

    /**
     * Set the number of objects in the bucket.
     *
     * @param objectNumber
     *            Number of objects in the bucket
     */
    public func setObjectNumber(objectNumber: Int64) {
        this.objectNum = objectNumber
    }

    public func getStandardSize(): Int64 {
        return standardSize
    }

    public func setStandardSize(standardSize: Int64) {
        this.standardSize = standardSize
    }

    public func getStandardObjectNumber(): Int64 {
        return standardObjectNumber
    }

    public func setStandardObjectNumber(standardObjectNumber: Int64) {
        this.standardObjectNumber = standardObjectNumber
    }

    public func getWarmSize(): Int64 {
        return warmSize
    }

    public func setWarmSize(warmSize: Int64) {
        this.warmSize = warmSize
    }

    public func getWarmObjectNumber(): Int64 {
        return warmObjectNumber
    }

    public func setWarmObjectNumber(warmObjectNumber: Int64) {
        this.warmObjectNumber = warmObjectNumber
    }

    public func getColdSize(): Int64 {
        return coldSize
    }

    public func setColdSize(coldSize: Int64) {
        this.coldSize = coldSize
    }

    public func getColdObjectNumber(): Int64 {
        return coldObjectNumber
    }

    public func setColdObjectNumber(coldObjectNumber: Int64) {
        this.coldObjectNumber = coldObjectNumber
    }

    public func getDeepArchiveSize(): Int64 {
        return deepArchiveSize
    }

    public func setDeepArchiveSize(deepArchiveSize: Int64) {
        this.deepArchiveSize = deepArchiveSize
    }

    public func getDeepArchiveObjectNumber(): Int64 {
        return deepArchiveObjectNumber
    }

    public func setDeepArchiveObjectNumber(deepArchiveObjectNumber: Int64) {
        this.deepArchiveObjectNumber = deepArchiveObjectNumber
    }

    public func getHighPerformanceSize(): Int64 {
        return highPerformanceSize
    }

    public func setHighPerformanceSize(highPerformanceSize: Int64) {
        this.highPerformanceSize = highPerformanceSize
    }

    public func getHighPerformanceObjectNumber(): Int64 {
        return highPerformanceObjectNumber
    }

    public func setHighPerformanceObjectNumber(highPerformanceObjectNumber: Int64) {
        this.highPerformanceObjectNumber = highPerformanceObjectNumber
    }

    public func getStandard_IASize(): Int64 {
        return standard_IASize
    }

    public func setStandard_IASize(standard_IASize: Int64) {
        this.standard_IASize = standard_IASize
    }

    public func getStandard_IAObjectNumber(): Int64 {
        return standard_IAObjectNumber
    }

    public func setStandard_IAObjectNumber(standard_IAObjectNumber: Int64) {
        this.standard_IAObjectNumber = standard_IAObjectNumber
    }

    public func getGlacierSize(): Int64 {
        return glacierSize
    }

    public func setGlacierSize(glacierSize: Int64) {
        this.glacierSize = glacierSize
    }

    public func getGlacierObjectNumber(): Int64 {
        return glacierObjectNumber
    }

    public func setGlacierObjectNumber(glacierObjectNumber: Int64) {
        this.glacierObjectNumber = glacierObjectNumber
    }
}
