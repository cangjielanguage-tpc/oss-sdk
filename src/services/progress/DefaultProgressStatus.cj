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
package obs4cj. services.progress

internal import obs4cj.services.model.*

public class DefaultProgressStatus <: ProgressStatus {


    private let  newlyTransferredBytes:Int64
    private let  transferredBytes:Int64
    private let  totalBytes:Int64
    private let  intervalMilliseconds:Int64
    private let  totalMilliseconds:Int64
    private var  instantaneousSpeed:Int64 = 0
   // private var instantaneousBytes:Array<Byte> 

    init( newlyTransferredBytes :Int64,  transferredBytes:Int64,  totalBytes:Int64,
                                  intervalMilliseconds:Int64,  totalMilliseconds:Int64) {
        this.newlyTransferredBytes = newlyTransferredBytes
        this.transferredBytes = transferredBytes
        this.totalBytes = totalBytes
        this.intervalMilliseconds = intervalMilliseconds
        this.totalMilliseconds = totalMilliseconds
    }

    
    public func getInstantaneousSpeed():Int64 {
        if (this.intervalMilliseconds <= 0) {
            return -1
        }
        return this.instantaneousSpeed
    }


    
    public func getAverageSpeed():Int64 {
        if (this.totalMilliseconds <= 0) {
            return -1
        }
        return this.transferredBytes * 1000 / this.totalMilliseconds
    }

    
    public func getTransferPercentage():Int64 {
        if (this.totalBytes < 0) {
            return -1
        } else if (this.totalBytes == 0) {
            return 100
        }
        return this.transferredBytes * 100 / this.totalBytes
    }

    
    public func getNewlyTransferredBytes():Int64 {
        return this.newlyTransferredBytes
    }

    
    public func getTransferredBytes():Int64 {
        return this.transferredBytes
    }

    
    public func getTotalBytes():Int64 {
        return this.totalBytes
    }


    public func setInstantaneousSpeed( instantaneousSpeed :Int64) {
        this.instantaneousSpeed = instantaneousSpeed
    }


}
