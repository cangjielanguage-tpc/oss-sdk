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

internal import std. time.*
internal import std. core.*

public open class ObjectMetadata<: HeaderResponse {
    private var lastModified: Option<DateTime> = Option<DateTime>.None

    private var contentLength: Int64 = 0

    private var contentType: String = ""

    private var contentEncoding: String = ""

    private var contentDisposition: String = ""

    private var cacheControl: String = ""

    private var contentLanguage: String = ""

    private var expires: String = ""

    private var etag = Option<String>.None

    private var contentMd5: String = ""

    private var crc64: String = ""

    private var storageClass: Option<StorageClassEnum> = Option<StorageClassEnum>.None

    private var webSiteRedirectLocation: String = ""

    private var nextPosition: Int64 = -1

    private var appendable: Bool = false

    private var userMetadata: Option<Map<String, Any>> = Option<Map<String, Any>>.None

    public func setResponseHeaders(responseHeaders: HashMap<String, Any>) {
        this.responseHeaders = responseHeaders
    }

    public func setOriginalHeaders(originalHeaders: (HashMap<String, Any>)) {
        this.originalHeaders = originalHeaders
    }

    public func setStatusCode(statusCode: Int64) {
        this.statusCode = statusCode
    }

    /**
     * Identify whether an object is appendable.
     *
     * @return Identifier specifying whether the object is appendable
     */
    public func isAppendable(): Bool {
        return appendable
    }

    public func setAppendable(appendable: Bool) {
        this.appendable = appendable
    }

    /**
     * Obtain the start position for next appending. This setting is valid only
     * when "isAppendable" is set to "true" and this parameter value is larger
     * than "0".
     *
     * @return Position from which the next appending starts
     */
    public func getNextPosition(): Int64 {
        return nextPosition
    }

    public func setNextPosition(nextPosition: Int64) {
        this.nextPosition = nextPosition
    }

    /**
     * Obtain object properties.
     *
     * @return Object properties
     */
    public func getAllMetadata(): Map<String, Any> {
        if (userMetadata.isNone()) {
            userMetadata = TreeMap<String, Any>()
        }
        return this.userMetadata.getOrThrow()
    }

    /**
     * Add customized metadata for an object.
     *
     * @param key
     *            Keyword of the customized metadata
     * @param value
     *            Value of the customized metadata
     */
    public func addUserMetadata(key: String, value: String) {
        getAllMetadata().put(key, value)
    }

    /**
     * Obtain the customized metadata of an object.
     *
     * @param key
     *            Keyword of the customized metadata
     * @return Value of the customized metadata
     */
    public func getUserMetadata(key: String) {
        return getAllMetadata().get(key)
    }

    /**
     * Obtain the ETag of the object.
     *
     * @return ETag of the object
     */
    public func getEtag() {
        return etag
    }

    public func setEtag(objEtag: Option<String>) {
        this.etag = objEtag
    }

    /**
     * Set object properties.
     *
     * @param metadata
     *            Object properties
     */
    public func setMetadata(metadata: HashMap<String, Any>) {
        this.responseHeaders = metadata
    }

    /**
     * Obtain the last modification time of the object.
     *
     * @return Last modification time of the object
     */
    public func getLastModified() {
        return cloneDateIgnoreNull(this.lastModified)
    }

    public func setLastModified(lastModified: Option<DateTime>) {
        this.lastModified = cloneDateIgnoreNull(lastModified)
    }

    public func cloneDateIgnoreNull(date: Option<DateTime>) {
        if (date.isNone()) {
            return Option<DateTime>.None
        }
        return DateTime.ofEpoch(second: date.getOrThrow().toUnixTimeStamp().toSeconds(), nanosecond: 0)
    }

    /**
     * Obtain the content encoding of the object.
     *
     * @return Content encoding
     */
    public func getContentEncoding() {
        return contentEncoding
    }

    /**
     * Set the content encoding of the object.
     *
     * @param contentEncoding
     *            Content encoding
     */
    public func setContentEncoding(contentEncoding: String) {
        this.contentEncoding = contentEncoding
    }

    /**
     *
     * @return
     *
     * @since 3.20.7
     */
    public func getContentDisposition() {
        return contentDisposition
    }

    /**
     * 设置对象的Content-Disposition
     *
     * @param contentDisposition
     *
     * @since 3.20.7
     */
    public func setContentDisposition(contentDisposition: String) {
        this.contentDisposition = contentDisposition
    }

    /**
     *
     * @return
     *
     * @since 3.20.7
     */
    public func getCacheControl() {
        return cacheControl
    }

    /**
     *
     * @param cacheControl
     *
     * @since 3.20.7
     */
    public func setCacheControl(cacheControl: String) {
        this.cacheControl = cacheControl
    }

    /**
     *
     * @return
     *
     * @since 3.20.7
     */
    public func getContentLanguage() {
        return contentLanguage
    }

    /**
     *
     * @param contentLanguage
     *
     * @since 3.20.7
     */
    public func setContentLanguage(contentLanguage: String) {
        this.contentLanguage = contentLanguage
    }

    /**
     *
     * @return
     *
     * @since 3.20.7
     */
    public func getExpires() {
        return expires
    }

    /**
     *
     * @param expires
     *
     * @since 3.20.7
     */
    public func setExpires(expires: String) {
        this.expires = expires
    }

    /**
     * Obtain the content length of an object.
     *
     * @return Content length of the object
     */
    public func getContentLength() {
        return contentLength
    }

    /**
     * Set the content length of an object.
     *
     * @param contentLength
     *            Content length of the object
     */
    public func setContentLength(contentLength: Int64) {
        this.contentLength = contentLength
    }

    /**
     * Obtain the MIME type of an object.
     *
     * @return MIME type of the object
     */
    public func getContentType() {
        return contentType
    }

    /**
     * Set the MIME type for an object.
     *
     * @param contentType
     *            MIME type of the object
     */
    public func setContentType(contentType: String) {
        this.contentType = contentType
    }

    /**
     * Obtain the object storage class.
     *
     * @return Object storage class
     */
    public func getObjectStorageClass() {
        return storageClass
    }

    /**
     * Set the object storage class.
     *
     * @param storageClass
     *            Object storage class
     */
    public func setObjectStorageClass(storageClass: StorageClassEnum) {
        this.storageClass = storageClass
    }

    public func getValue(name: String) {
        for ((k, v) in this.getAllMetadata()) {
            if (isEqualsIgnoreCase(k, name)) {
                return v
            }
        }
        return Option<String>.None
    }

    private func isEqualsIgnoreCase(key1: String, key2: String) {
        if (key1.isEmpty() && key2.isEmpty()) {
            return true
        }
        if (key1.isEmpty() || key2.isEmpty()) {
            return false
        }

        return key1 == key2
    }

    /**
     * Obtain Base64-encoded MD5 value of an object.
     *
     * @return Base64-encoded MD5 value of the object
     */
    public func getContentMd5() {
        return contentMd5
    }

    /**
     * Set the Base64-encoded MD5 value for an object.
     *
     * @param contentMd5
     *            Base64-encoded MD5 value of the object
     */
    public func setContentMd5(contentMd5: String) {
        this.contentMd5 = contentMd5
    }

    public func getCrc64() {
        return crc64
    }

    public func setCrc64(crc64: String) {
        this.crc64 = crc64
    }

    /**
     * Set the redirection link which can redirect the request to another object
     * in the bucket or to an external URL.
     *
     * @return Redirection link
     */
    public func getWebSiteRedirectLocation() {
        return webSiteRedirectLocation
    }

    /**
     * Obtain the redirection link which can redirect the request to another
     * object in the bucket or to an external URL.
     *
     * @param webSiteRedirectLocation
     *            Redirection link
     */
    public func setWebSiteRedirectLocation(webSiteRedirectLocation: String) {
        this.webSiteRedirectLocation = webSiteRedirectLocation
    }

    /**
     * Set user custom metadata
     *
     * @param userMetadata
     *         user custom metadata
     */
    public func setUserMetadata(userMetadata: Map<String, Any>) {
        this.userMetadata = userMetadata
    }
}
