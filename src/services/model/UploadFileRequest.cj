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

public class UploadFileRequest <: PutObjectBasicRequest {
    private var partSize = 1024 * 1024 * 9
    // Number of threads for uploading parts. The default value is 1.
    private var taskNum = 1

    private var uploadFile = ""

    private var enableCheckpoint = false

    private var checkpointFile = ""

    private var objectMetadata = Option<ObjectMetadata>.None

    private var enableCheckSum = false

    private var encodingType = ""

    private var progressInterval = 100 * 1024

    /**
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     */
    public init(bucketName: String, objectKey: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
    }

    /**
     * Obtain the part size set for uploading the object.
     *
     * @return Part size
     */
    public func getPartSize() {
        return partSize
    }

    /**
     * Set the part size for uploading the object.
     *
     * @param partSize
     *            Part size
     */
    public func setPartSize(partSize: Int64) {
        if (partSize < 100 * 1024) {
            this.partSize = 100 * 1024
        } else {
            if (partSize < 5 * 1024 * 1024 * 1024) {
                this.partSize = partSize
            } else {
                this.partSize = 5 * 1024 * 1024 * 1024
            }
        }
    }

    /**
     * Obtain the maximum number of threads used for processing upload tasks
     * concurrently.
     *
     * @return Maximum number of threads used for processing upload tasks
     *         concurrently
     */
    public func getTaskNum() {
        return taskNum
    }

    /**
     * Set the maximum number of threads used for executing upload tasks
     * concurrently.
     *
     * @param taskNum
     *            Maximum number of threads used for processing upload tasks
     *            concurrently
     */
    public func setTaskNum(taskNum: Int64) {
        if (taskNum < 1) {
            this.taskNum = 1
        } else {
            if (taskNum < 1000) {
                this.taskNum = taskNum
            } else {
                this.taskNum = 1000
            }
        }
    }

    /**
     * Obtain the to-be-uploaded local file.
     *
     * @return To-be-uploaded local file
     */
    public func getUploadFile() {
        return uploadFile
    }

    /**
     * Specify the local file to be uploaded.
     *
     * @param uploadFile
     *            To-be-uploaded local file
     */
    public func setUploadFile(uploadFile: String) {
        this.uploadFile = uploadFile
    }

    /**
     * Identify whether the resumable mode is enabled.
     *
     * @return Identifier specifying whether the resumable mode is enabled
     */
    public func isEnableCheckpoint() {
        return enableCheckpoint
    }

    /**
     * Specify whether to enable the resumable mode.
     *
     * @param enableCheckpoint
     *            Identifier specifying whether the resumable mode is enabled
     */
    public func setEnableCheckpoint(enableCheckpoint: Bool) {
        this.enableCheckpoint = enableCheckpoint
    }

    /**
     * Obtain the file used to record resumable upload progresses.
     *
     * @return File used to record upload progresses
     */
    public func getCheckpointFile() {
        return checkpointFile
    }

    /**
     * Specify a file used to record resumable upload progresses.
     *
     * @param checkpointFile
     *            File used to record upload progresses
     */
    public func setCheckpointFile(checkpointFile: String) {
        this.checkpointFile = checkpointFile
    }

    /**
     * Obtain object properties.
     *
     * @return Object properties
     */
    public func getObjectMetadata() {
        return objectMetadata
    }

    /**
     * Set object properties.
     *
     * @param objectMetadata
     *            Object properties
     */
    public func setObjectMetadata(objectMetadata: ObjectMetadata) {
        this.objectMetadata = objectMetadata
    }

    /**
     * Identify whether the file to be uploaded in resumable mode will be
     * verified.
     *
     * @return Identifier specifying whether to verify the to-be-uploaded file
     */
    public func isEnableCheckSum() {
        return enableCheckSum
    }

    /**
     * Specify whether to verify the file to be uploaded in resumable mode.
     *
     * @param enableCheckSum
     *            Identifier specifying whether to verify the to-be-uploaded
     *            file
     */
    public func setEnableCheckSum(enableCheckSum: Bool) {
        this.enableCheckSum = enableCheckSum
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
    public func setProgressInterval(progressInterval: Int64) {
        this.progressInterval = progressInterval
    }

    /**
     * Set encoding type for encoding objectKey, could choose "url"
     * @param encodingType
     *            encoding type for encoding objectKey
     */
    public func setEncodingType(encodingType: String) {
        this.encodingType = encodingType
    }

    /**
     * Get encoding type for encoding objectKey
     * @return encodingType
     */
    public func getEncodingType() {
        return encodingType
    }
}
