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

public class GetObjectRequest <: GetObjectMetadataRequest {
    public var rangeStart: Option<Int64> = Option<Int64>.None

    public var rangeEnd: Option<Int64> = Option<Int64>.None

    protected var progressListener: Option<ProgressListener> = Option<ProgressListener>.None

    private var progressInterval: Int64 = 100 * 1024

    private var replaceMetadata = Option<ObjectRepleaceMetadata>.None

    private var ifModifiedSince = Option<DateTime>.None

    private var ifUnmodifiedSince = Option<DateTime>.None

    private var ifMatchTag = ""

    private var ifNoneMatchTag = ""

    private var imageProcess = ""

    private var cacheOption = Option<CacheOptionEnum>.None

    private var ttl = 0

    private var requestParameters = Option<HashMap<String, String>>.None

    private var autoUnzipResponse = false

    public GetObjectRequest() {
    }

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
     * Constructor
     *
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     * @param versionId
     *            Version ID of the object
     */
    public init(bucketName: String, objectKey: String, versionId: String) {
        this.bucketName = bucketName
        this.objectKey = objectKey
        this.versionId = versionId
    }

    /**
     * Obtain the request headers that need to be rewritten during object
     * download.
     *
     * @return Rewritten response headers
     */
    public func getReplaceMetadata() {
        return replaceMetadata
    }

    /**
     * Set the request headers that need to be rewritten during object download.
     *
     * @param replaceMetadata
     *            Rewritten response headers
     */
    public func setReplaceMetadata(replaceMetadata: ObjectRepleaceMetadata) {
        this.replaceMetadata = replaceMetadata
    }

    /**
     * Obtain SSE-C decryption headers.
     *
     * @return SSE-C decryption headers
     */
    public func getSseCHeader() {
        return sseCHeader
    }

    /**
     * Set SSE-C decryption headers.
     *
     * @param sseCHeader
     *            SSE-C decryption headers
     */
    public func setSseCHeader(sseCHeader: SseCHeader) {
        this.sseCHeader = sseCHeader
    }

    /**
     * Obtain the start position for object download.
     *
     * @return Start position for object download
     */
    public func getRangeStart() {
        return rangeStart
    }

    /**
     * Set the start position for object download.
     *
     * @param rangeStart
     *            Start position for object download
     */
    public func setRangeStart(rangeStart: Int64) {
        this.rangeStart = rangeStart
    }

    /**
     * Obtain the end position for object download.
     *
     * @return End position for object download
     */
    public func getRangeEnd() {
        return rangeEnd
    }

    /**
     * Set the end position for object download.
     *
     * @param rangeEnd
     *            End position for object download
     *
     */
    public func setRangeEnd(rangeEnd: Int64) {
        this.rangeEnd = rangeEnd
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
     * Obtain the time condition set for downloading the object. Only when the
     * object is modified after the point in time specified by this parameter,
     * it will be downloaded. Otherwise, "304 Not Modified" will be returned.
     *
     * @return Time condition set for downloading the object
     */
    public func getIfModifiedSince() {
        return ServiceUtils.cloneDateIgnoreNull(this.ifModifiedSince)
    }

    /**
     * Set the time condition set for downloading the object. Only when the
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
     * Obtain the time condition for downloading the object. Only when the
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
     * Set the time condition for downloading the object. Only when the object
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
     * Obtain the ETag verification condition for downloading the object. Only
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
     * Set the ETag verification condition for downloading the object. Only when
     * the ETag of the object is the same as that specified by this parameter,
     * the object will be downloaded. Otherwise, "412 Precondition Failed" will
     * be returned.
     *
     * @param ifMatchTag
     *            ETag verification condition set for downloading the object
     */
    public func setIfMatchTag(ifMatchTag: String) {
        this.ifMatchTag = ifMatchTag
    }

    /**
     * Obtain the ETag verification condition for downloading the object. Only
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
     * Set the ETag verification condition for downloading the object. Only when
     * the ETag of the object is different from that specified by this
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
     * Obtain image processing parameters.
     *
     * @return Image processing parameters
     */
    public func getImageProcess() {
        return imageProcess
    }

    /**
     * Set image processing parameters.
     *
     * @param imageProcess
     *            Image processing parameters
     */
    public func setImageProcess(imageProcess: String) {
        this.imageProcess = imageProcess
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
    public func setProgressListener(progressListener: ProgressListener) {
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
    public func setProgressInterval(progressInterval: Int64) {
        this.progressInterval = progressInterval
    }

    public func getRequestParameters() {
        return this.requestParameters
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
        var tt = 0
        if (ttl < 0 || ttl > 259200) {
            tt = 60 * 60 * 24
        }
        this.ttl = tt
    }

    public func setRequestParameters(requestParameters: HashMap<String, String>) {
        this.requestParameters = requestParameters
    }

    /**
     * Obtain the response to whether to automatically decompress the object compressed using gzip.
     * The default response is false, indicating that the object is not automatically decompressed.<br>
     * Description: OBS SDK uses okhttp. If Accept-Encoding is not set in a request,
     * okhttp automatically adds the Accept-Encoding:gzip header and decompresses the object after
     *  receiving the request.<br>
     * If the Accept-Encoding header is manually set in a request,
     * the object will not be automatically decompressed.
     * @see okhttp3.internal.http.BridgeInterceptor
     * @return
     * @since 3.20.5
     */
    public func isAutoUnzipResponse() {
        return autoUnzipResponse
    }

    /**
     * Set the response to whether to automatically decompress the object compressed using gzip.
     * The default response is false, indicating that the object is not automatically decompressed.<br>
     * Description: OBS SDK uses okhttp. If Accept-Encoding is not set in a request,
     * okhttp automatically adds the Accept-Encoding:gzip header and decompresses the object after
     *  receiving the request.<br>
     * If the Accept-Encoding header is manually set in a request,
     * the object will not be automatically decompressed.
     * @see okhttp3.internal.http.BridgeInterceptor
     * @param autoUnzipResponse
     * @since 3.20.5
     */
    public func setAutoUnzipResponse(autoUnzipResponse: Bool) {
        this.autoUnzipResponse = autoUnzipResponse
    }

    /**
     * Specifies whether to encode and decode the returned header fields.
     *
     * @param encodeHeaders
     *        Specifies whether to encode and decode header fields.
     */
    public func setIsEncodeHeaders(encodeHeaders: Bool) {
        this.encodeHeaders = encodeHeaders
    }

    /**
     * Specifies whether to encode and decode the returned header fields.
     *
     * @return Specifies whether to encode and decode header fields.
     */
    public func isEncodeHeaders() {
        return encodeHeaders
    }
}
