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

public class SetObjectMetadataRequest <: BaseObjectRequest {
    private var versionId: String = ""

    private var storageClass: Option<StorageClassEnum> = Option<StorageClassEnum>.None

    private var webSiteRedirectLocation: String = ""

    private var removeUnset: Bool = false

    private var userMetadata: Map<String, String> = HashMap<String, String>()

    private let replaceMetadata: ObjectRepleaceMetadata = ObjectRepleaceMetadata()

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
     */
    public func setVersionId(versionId: String) {
        this.versionId = versionId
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

    /**
     * Specify whether to delete not specified properties. The default value is "false."
     * true: Use properties set in the request parameters to overwrite
     * the existing property values. Properties not specified in the request
     * will be deleted.
     * false: Use properties set in the request parameters to
     * overwrite the existing property values. For properties not specified in
     * the request, their existing values are retained.
     *
     * @return Identifier specifying whether to delete not specified properties
     */
    public func isRemoveUnset() {
        return removeUnset
    }

    /**
     * Specify whether to delete not specified properties.
     *
     * @param removeUnset
     *            Identifier specifying whether to delete not specified
     *            properties
     */
    public func setRemoveUnset(removeUnset: Bool) {
        this.removeUnset = removeUnset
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
        getAllUserMetadata().put(key, value)
    }

    /**
     * Add customized metadata for a group of objects.
     *
     * @param userMetadata
     *            Customized metadata for a group of objects
     */
    public func addAllUserMetadata(userMetadata: Map<String, String>) {
        getAllUserMetadata().putAll(userMetadata)
    }

    /**
     * Obtain the customized metadata of an object.
     *
     * @param key
     *            Keyword of the customized metadata
     * @return Value of the customized metadata
     */
    public func getUserMetadata(key: String) {
        return getAllUserMetadata().get(key)
    }

    /**
     * Obtain the rewritten "Content-Type" header in the response.
     *
     * @return "Content-Type" header in the response
     */
    public func getContentType() {
        return replaceMetadata.getContentType()
    }

    /**
     * Rewrite the "Content-Type" header in the response.
     *
     * @param contentType
     *            "Content-Type" header in the response
     */
    public func setContentType(contentType: String) {
        replaceMetadata.setContentType(contentType)
    }

    /**
     * Obtain the rewritten "Content-Language" header in the response.
     *
     * @return "Content-Language" header in the response
     */
    public func getContentLanguage() {
        return replaceMetadata.getContentLanguage()
    }

    /**
     * Rewrite the "Content-Language" header in the response.
     *
     * @param contentLanguage
     *            "Content-Language" header in the response
     */
    public func setContentLanguage(contentLanguage: String) {
        replaceMetadata.setContentLanguage(contentLanguage)
    }

    /**
     * Obtain the rewritten "Expires" header in the response.
     *
     * @return "Expires" header in the response
     */
    public func getExpires() {
        return replaceMetadata.getExpires()
    }

    /**
     * Rewrite the "Expires" header in the response.
     *
     * @param expires
     *            Rewritten "Expires" header in the response
     */
    public func setExpires(expires: String) {
        replaceMetadata.setExpires(expires)
    }

    /**
     * Obtain the rewritten "Cache-Control" header in the response.
     *
     * @return "Cache-Control" header in the response
     */
    public func getCacheControl() {
        return replaceMetadata.getCacheControl()
    }

    /**
     * Rewrite the "Cache-Control" header in the response.
     *
     * @param cacheControl
     *            "Cache-Control" header in the response
     */
    public func setCacheControl(cacheControl: String) {
        replaceMetadata.setCacheControl(cacheControl)
    }

    /**
     * Obtain the rewritten "Content-Disposition" header in the response.
     *
     * @return "Content-Disposition" header in the response
     */
    public func getContentDisposition() {
        return replaceMetadata.getContentDisposition()
    }

    /**
     * Rewrite the "Content-Disposition" header in the response.
     *
     * @param contentDisposition
     *            "Content-Disposition" header in the response
     */
    public func setContentDisposition(contentDisposition: String) {
        replaceMetadata.setContentDisposition(contentDisposition)
    }

    /**
     * Obtain the rewritten "Content-Encoding" header in the response.
     *
     * @return "Content-Encoding" header in the response
     */
    public func getContentEncoding() {
        return replaceMetadata.getContentEncoding()
    }

    /**
     * Rewrite the "Content-Encoding" header in the response.
     *
     * @param contentEncoding
     *            "Content-Encoding" header in the response
     */
    public func setContentEncoding(contentEncoding: String) {
        replaceMetadata.setContentEncoding(contentEncoding)
    }

    public func getAllUserMetadata() {
        return this.userMetadata
    }
}
