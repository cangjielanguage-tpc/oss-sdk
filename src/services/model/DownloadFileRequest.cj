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

internal import std. math.*
internal import obs4cj.util.*

public class DownloadFileRequest <: BaseObjectRequest {
    private var downloadFile = Option<String>.None

    private var partSize = 1024 * 1024 * 9

    private var taskNum = 1

    private var checkpointFile = Option<String>.None

    private var enableCheckpoint = Option<Bool>.None

    private var ifModifiedSince = Option<DateTime>.None

    private var ifUnmodifiedSince = Option<DateTime>.None

    private var ifMatchTag = Option<String>.None

    private var ifNoneMatchTag = Option<String>.None

    private var versionId = Option<String>.None

    private var progressInterval = 100 * 1024
    private var cacheOption = Option<CacheOptionEnum>.None

    private var ttl = Option<Int64>.None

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
        this.downloadFile = objectKey
    }

    /**
     * Obtain the path to the to-be-downloaded file.
     *
     * @return Path to the to-be-downloaded file
     */
    public func getDownloadFile() {
        return downloadFile
    }

    /**
     * Set the path to the to-be-downloaded file.
     *
     * @param downloadFile
     *            Path to the to-be-downloaded file
     */
    public func setDownloadFile(downloadFile: String) {
        this.downloadFile = downloadFile
    }

    /**
     * Obtain the part size.
     *
     * @return Part size
     */
    public func getPartSize() {
        return partSize
    }

    /**
     * Set the part size.
     *
     * @param partSize
     *            Part size
     */
    public func setPartSize(partSize: Int64) {
        this.partSize = partSize
    }

    /**
     * Obtain the maximum number of threads used for processing download tasks
     * concurrently.
     *
     * @return Maximum number of threads used for processing download tasks
     *         concurrently
     */
    public func getTaskNum() {
        return taskNum
    }

    /**
     * Set the maximum number of threads used for processing download tasks
     * concurrently.
     *
     * @param taskNum
     *            Maximum number of threads used for processing download tasks
     *            concurrently
     */
    public func setTaskNum(taskNum: Int64) {
        if (taskNum < 1) {
            this.taskNum = 1
        } else {
            this.taskNum = min(taskNum, 1000)
        }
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
     * File used to record download progresses in resumable mode
     *
     * @return File used to record the download progress
     */
    public func getCheckpointFile() {
        return checkpointFile
    }

    /**
     * Specify a file used to record resumable download progresses.
     *
     * @param checkpointFile
     *            File used to record the download progress
     */
    public func setCheckpointFile(checkpointFile: String) {
        this.checkpointFile = checkpointFile
    }

    /**
     * Obtain the temporary file generated during the download.
     *
     * @return Temporary file generated during the download
     */
    public func getTempDownloadFile() {
        return downloadFile.getOrThrow() + ".tmp"
    }

    /**
     * Obtain the time conditions set for downloading the object. Only when the
     * object is modified after the point in time specified by this parameter,
     * it will be downloaded. Otherwise, "304 Not Modified" will be returned.
     *
     * @return Time condition set for downloading the object
     */
    public func getIfModifiedSince() {
        return ServiceUtils.cloneDateIgnoreNull(this.ifModifiedSince)
    }

    /**
     * Set the time conditions set for downloading the object. Only when the
     * object is modified after the point in time specified by this parameter,
     * it will be downloaded. Otherwise, "304 Not Modified" will be returned.
     *
     * @param ifModifiedSince
     *            Time condition set for downloading the object
     */
    public func setIfModifiedSince(ifModifiedSince: DateTime) {
        this.ifModifiedSince = ServiceUtils.cloneDateIgnoreNull(ifModifiedSince)
    }

    /**
     * Obtain the time conditions for downloading the object. Only when the
     * object remains unchanged after the point in time specified by this
     * parameter, it will be downloaded otherwise, "412 Precondition Failed"
     * will be returned.
     *
     * @return Time condition set for downloading the object
     */
    public func getIfUnmodifiedSince() {
        return ServiceUtils.cloneDateIgnoreNull(this.ifUnmodifiedSince)
    }

    /**
     * Set the time conditions for downloading the object. Only when the object
     * remains unchanged after the point in time specified by this parameter, it
     * will be downloaded otherwise, "412 Precondition Failed" will be
     * returned.
     *
     * @param ifUnmodifiedSince
     *            Time condition set for downloading the object
     */
    public func setIfUnmodifiedSince(ifUnmodifiedSince: DateTime) {
        this.ifUnmodifiedSince = ServiceUtils.cloneDateIgnoreNull(ifUnmodifiedSince)
    }

    /**
     * Obtain the ETag verification conditions for downloading the object. Only
     * when the ETag of the object is the same as that specified by this
     * parameter, the object will be downloaded. Otherwise,
     * "412 Precondition Failed" will be returned.
     *
     * @return ETag verification condition set for downloading the object
     */
    public func getIfMatchTag() {
        return ifMatchTag
    }

    /**
     * Set the ETag verification conditions for downloading the object. Only
     * when the ETag of the object is the same as that specified by this
     * parameter, the object will be downloaded. Otherwise,
     * "412 Precondition Failed" will be returned.
     *
     * @param ifMatchTag
     *            ETag verification condition set for downloading the object
     */
    public func setIfMatchTag(ifMatchTag: String) {
        this.ifMatchTag = ifMatchTag
    }

    /**
     * Obtain the ETag verification conditions for downloading the object. Only
     * when the ETag of the object is different from that specified by this
     * parameter, the object will be downloaded. Otherwise, "304 Not Modified"
     * will be returned.
     *
     * @return ETag verification condition set for downloading the object
     */
    public func getIfNoneMatchTag() {
        return ifNoneMatchTag
    }

    /**
     * Set the ETag verification conditions for downloading the object. Only
     * when the ETag of the object is different from that specified by this
     * parameter, the object will be downloaded. Otherwise, "304 Not Modified"
     * will be returned.
     *
     * @param ifNoneMatchTag
     *            ETag verification condition set for downloading the object
     *
     */
    public func setIfNoneMatchTag(ifNoneMatchTag: String) {
        this.ifNoneMatchTag = ifNoneMatchTag
    }

    /**
     * Obtain the object version ID.
     *
     * @return Version ID of the object
     */
    public func getVersionId() {
        return versionId
    }

    /**
     * Set the version ID of the object.
     *
     * @param versionId
     *            Version ID of the object
     *
     */
    public func setVersionId(versionId: String) {
        this.versionId = versionId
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
     * Obtain the control option of the read-ahead cache.
     *
     * @return Control option of the read-ahead cache
     */
    public func getCacheOption() {
        return cacheOption
    }

    /**
     * Set the control option of the read-ahead cache.
     *
     * @param cacheOption
     *            Control option of the read-ahead cache
     */
    public func setCacheOption(cacheOption: CacheOptionEnum) {
        this.cacheOption = cacheOption
    }

    /**
     * Obtain the cache data expiration time.
     *
     * @return Cache data expiration time
     */
    public func getTtl() {
        return ttl
    }

    /**
     * Set the cache data expiration time.
     *
     * @param ttl
     *            Cache data expiration time
     */
    public func setTtl(ttl: Int64) {
        var ttlex = 0
        if (ttl < 0 || ttl > 259200) {
            ttlex = 60 * 60 * 24
            this.ttl = ttlex
        }

        this.ttl = ttl
    }
}
