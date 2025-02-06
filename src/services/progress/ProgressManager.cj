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

import std. time.*

public abstract class ProgressManager {
    protected let totalBytes: Int64
    protected var startCheckpoint: Int64
    protected var lastCheckpoint: Int64
    protected let intervalBytes: Int64
    protected let progressListener: Option<ProgressListener>

    public ProgressManager(totalBytes: Int64, progressListener: ProgressListener, intervalBytes: Int64) {
        this.totalBytes = totalBytes
        this.progressListener = progressListener
        var now = DateTime.now().toUnixTimeStamp()

        this.startCheckpoint = now.toMilliseconds()
        this.lastCheckpoint = now.toMilliseconds()
        this.intervalBytes = intervalBytes
    }

    public func progressStart() {
        var now = DateTime.now().toUnixTimeStamp()
        this.startCheckpoint = now.toMilliseconds()
        this.lastCheckpoint = now.toMilliseconds()
    }

    public func progressChanged(bytes: Int64) {
        if (this.progressListener.isNone() || bytes <= 0) {
            return
        }
        this.doProgressChanged(bytes)
    }

    public func progressEnd(): Unit

    protected func doProgressChanged(bytes: Int64): Unit
}
