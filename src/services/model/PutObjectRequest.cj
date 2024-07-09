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
package services.model

from std import fs.*
from std import io.*

public open class PutObjectRequest <: PutObjectBasicRequest {
    protected var file: Option<File> = Option<File>.None

    protected var fileName: String = ""

    protected var metadata = Option<ObjectMetadata>.None

    protected var expires = -1

    protected var offset = 0

    private var autoClose = true

    protected var input: Option<InputStream> = Option<InputStream>.None

    protected var progressListener: Option<ProgressListener> = Option<ProgressListener>.None

    private var progressInterval: Int64 = 100 * 1024

    public func getOffset() {
        return offset
    }

    public init() {
    }

    public init(bucketName: String, objectKey: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
    }

    /**
     * Set the start position of the to-be-uploaded content in the file. This
     * parameter is effective only when the path where the file is to be
     * uploaded is configured. The unit is byte and the default value is 0.
     *
     * @param offset
     *            Start position of the content to be uploaded in the local file
     */
    public func setOffset(offset: Int64) {
        this.offset = offset
    }

    public func getMetadata() {
        return metadata
    }

    public func getExpires() {
        return expires
    }

    public func isAutoClose() {
        return autoClose
    }

    /**
     * Specify whether to automatically close the input stream. The default
     * value is "true".
     *
     * @param autoClose
     *            Identifier specifying whether the input stream will be
     *            automatically closed
     */
    public func setAutoClose(autoClose: Bool) {
        this.autoClose = autoClose
    }

    /**
     * Set the expiration time of the object. The value must be a positive
     * integer.
     *
     * @param expires
     *            Expiration time of the object
     */
    public func setExpires(expires: Int64) {
        this.expires = expires
    }

    /**
     * Set the object properties, including "content-type", "content-length",
     * and customized metadata.
     *
     * @param metadata
     *            Object properties
     */
    public func setMetadata(metadata: ObjectMetadata) {
        this.metadata = metadata
    }

    public func setProgressInterval(progressInterval: Int64) {
        this.progressInterval = progressInterval
    }

    public func getProgressInterval(): Int64 {
        return progressInterval
    }

    public func getProgressListener(): Option<ProgressListener> {
        return this.progressListener
    }

    public func setProgressListener(progressListener: ProgressListener) {
        this.progressListener = progressListener
    }

    public func setFile(file: Option<File>) {
        this.file = file
    }

    public func setInput(inputStream: InputStream) {
        this.input = inputStream
    }

    public func getFile(): Option<File> {
        return this.file
    }

    public func getInput(): Option<InputStream> {
        return this.input
    }

    public func setFileName(fileName: String) {
        this.fileName = fileName
    }

    public func getFileName(): String {
        return this.fileName
    }
}
