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

internal import std. time.*

public class SimpleProgressManager <: ProgressManager {
    protected var transferredBytes: Int64
    protected var newlyTransferredBytes: Int64 = 0
    protected var lastSecondBytes = -1
    protected var currentSecondBytes: Int64 = 0
    protected var lastSwapTimeStamp = DateTime.now().nanosecond / 1000000

   public init(
        totalBytes: Int64,
        transferredBytes: Int64,
        progressListener: ProgressListener,
        intervalBytes: Int64
    ) {
        super(totalBytes, progressListener, intervalBytes)
        if (transferredBytes < 0) {
            this.transferredBytes = 0
        } else {
            this.transferredBytes = transferredBytes
        }
    }

    protected override func doProgressChanged(bytes: Int64) {
        this.transferredBytes += bytes
        this.newlyTransferredBytes += bytes
        var now = DateTime.now().nanosecond / 1000000
        var swapIntervalTime = now - lastSwapTimeStamp
        currentSecondBytes += bytes
        if (swapIntervalTime > 1000) {
            lastSecondBytes = (currentSecondBytes / (swapIntervalTime / 1000))
            currentSecondBytes = 0
            lastSwapTimeStamp = now
        }
        if (this.newlyTransferredBytes >= this.intervalBytes && (this.transferredBytes < this.totalBytes ||
            this.totalBytes == -1)) {
            var status: DefaultProgressStatus = DefaultProgressStatus(
                this.newlyTransferredBytes,
                this.transferredBytes,
                this.totalBytes,
                now - this.lastCheckpoint,
                now - this.startCheckpoint
            )
            status.setInstantaneousSpeed(lastSecondBytes)
            this.progressListener.getOrThrow().progressChanged(status)
            this.newlyTransferredBytes = 0
            this.lastCheckpoint = now
        }
    }

    public override func progressEnd() {
        if (this.progressListener.isNone()) {
            return
        }
        var now = DateTime.now().nanosecond / 1000000
        var status: ProgressStatus = DefaultProgressStatus(
            this.newlyTransferredBytes,
            this.transferredBytes,
            this.totalBytes,
            now - this.lastCheckpoint,
            now - this.startCheckpoint
        )
        //testcode
        status.getInstantaneousSpeed()
        status.getNewlyTransferredBytes()
        status.getTransferredBytes()
        status.getTotalBytes()

        this.progressListener.getOrThrow().progressChanged(status)
    }
}
