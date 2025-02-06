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

import std.fs.*
import std.io.*



public class UploadPartRequest<: AbstractMultipartRequest{



    private var partNumber = 0

    private var partSize = 0 

    private var offset = 0

    private var sseCHeader = Option<SseCHeader>.None

    private var contentMd5 = ""

    private var attachMd5 = false

    private var file =  Option<File>.None

    private var  input = Option<InputStream>.None

    private var  autoClose = true

    private var  progressListener = Option<ProgressListener>.None

    private var  progressInterval = 100 * 1024

    public init() {
    }

    /**
     * Constructor
     *
     * @param bucketName
     *            Name of the bucket to which the multipart upload belongs
     * @param objectKey
     *            Name of the object involved in the multipart upload
     */
    public init( bucketName:String,  objectKey:String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
    }

    /**
     * Obtain SSE-C encryption headers.
     *
     * @return SSE-C encryption headers
     */
    public func getSseCHeader() {
        return sseCHeader
    }

    /**
     * Set SSE-C encryption headers.
     *
     * @param sseCHeader
     *            SSE-C encryption headers
     */
    public func setSseCHeader( sseCHeader:SseCHeader) {
        this.sseCHeader = sseCHeader
    }

    /**
     * Obtain the offset of the part in the file. The default value is 0 (in
     * bytes).
     *
     * @return Offset of the part in the file
     */
    public func getOffset() {
        return offset
    }

    /**
     * Set the start position of the to-be-uploaded content in the file. This
     * parameter is effective only when the path where the file is to be
     * uploaded is configured. The unit is byte and the default value is 0.
     *
     * @param offset
     *            Offset of the part in the file
     */
    public func setOffset( offset:Int64) {
        this.offset = offset
    }

    /**
     * Obtain the part number.
     *
     * @return Part number
     */
    public func getPartNumber() {
        return partNumber
    }

    /**
     * Set the part number.
     *
     * @param partNumber
     *            Part number
     */
    public func setPartNumber( partNumber:Int64) {
        this.partNumber = partNumber
    }

    /**
     * Set the part size (in bytes).
     *
     * @param partSize
     *            Part size
     */
    public func setPartSize( partSize:Int64) {
        this.partSize = partSize
    }

    /**
     * Obtain the part size, in bytes.
     *
     * @return Part size
     */
    public func getPartSize() {
        return partSize
    }

    /**
     * Obtain the file to be uploaded, which cannot be used with the data
     * stream.
     *
     * @return File to be uploaded
     */
    public func getFile() {
        return file
    }

    /**
     * Set the file to be uploaded, which cannot be used with the data stream.
     *
     * @param file
     *            File to be uploaded
     */
    public func setFile( file:File) {
        this.file = file
        this.input = Option<InputStream>.None
    }

    /**
     * Obtain the data stream to be uploaded, which cannot be used with the file
     * to be uploaded.
     *
     * @return Data stream to be uploaded
     */
    public func getInput() {
        return input
    }

    /**
     * Set the data stream to be uploaded, which cannot be used with the file to
     * be uploaded.
     *
     * @param input
     *            Data stream to be uploaded
     */
    public func setInput( input:InputStream) {
        this.input = input
        this.file = Option<File>.None
    }

    /**
     * Check whether the MD5 value of the data to be uploaded will be
     * automatically calculated. If the MD5 value is set, this parameter can be
     * ignored.
     *
     * @return Identifier specifying whether to automatically calculate the MD5
     *         value of the data to be uploaded
     */
    public func isAttachMd5() {
        return attachMd5
    }

    /**
     * Specify whether to automatically calculate the MD5 value of the data to
     * be uploaded. If the MD5 value is set, this parameter can be ignored.
     *
     * @param attachMd5
     *            Identifier specifying whether to automatically calculate the
     *            MD5 value of the data to be uploaded
     */
    public func setAttachMd5( attachMd5:Bool) {
        this.attachMd5 = attachMd5
    }

    /**
     * Set the MD5 value of the data to be uploaded.
     *
     * @return MD5 value of the data to be uploaded
     */
    public func getContentMd5() {
        return contentMd5
    }

    /**
     * Obtain the MD5 value of the data to be uploaded.
     *
     * @param contentMd5
     *            MD5 value of the data to be uploaded
     */
    public func setContentMd5( contentMd5:String) {
        this.contentMd5 = contentMd5
    }

    /**
     * Check whether the input stream will be automatically closed. The default
     * value is "true".
     *
     * @return Identifier specifying whether the input stream will be
     *         automatically closed
     */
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
    public func setAutoClose( autoClose:Bool) {
        this.autoClose = autoClose
    }

    /**
     * Obtain the data transfer listener.
     *
     * @return Data transfer listener
     */
    public func getProgressListener() {
        return progressListener
    }

    /**
     * Set the data transfer listener.
     *
     * @param progressListener
     *            Data transfer listener
     */
    public func setProgressListener( progressListener:ProgressListener) {
        this.progressListener = progressListener
    }

    /**
     * Obtain the callback threshold of the data transfer listener. The default
     * value is 100 KB.
     *
     * @return Callback threshold of the data transfer listener
     */
    public func getProgressInterval() {
        return progressInterval
    }

    /**
     * Set the callback threshold of the data transfer listener. The default
     * value is 100 KB.
     *
     * @param progressInterval
     *            Callback threshold of the data transfer listener
     */
    public func setProgressInterval( progressInterval:Int64) {
        this.progressInterval = progressInterval
    }

}