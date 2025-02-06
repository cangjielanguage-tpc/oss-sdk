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

public class  PostSignatureRequest {



       private var  requestDate = Option<DateTime>.None

    private var  expiryDate = Option<DateTime>.None

    private var bucketName =  ""

    private var  objectKey  =""

    private var  expires = 300

    private var  formParams = Option<Map<String, Any>>.None

    private var  conditions  = Option<ArrayList<String>>.None

    public init() {

    }

    /**
     * Constructor
     * 
     * @param expires
     *            Expiration time (in seconds)
     * @param bucketName
     *            Bucket name
     * @param objectKey
     *            Object name
     */
    public init( expires:Int64,  bucketName:String,  objectKey:String) {
        this.expires = expires
        this.bucketName = bucketName
        this.objectKey = objectKey
    }



    /**
     * Set the request time.
     * 
     * @return Request time
     */
    public func getRequestDate() {
        return ServiceUtils.cloneDateIgnoreNull(this.requestDate)
    }

    /**
     * Set the request time.
     * 
     * @param requestDate
     *            Request time
     */
    public func setRequestDate( requestDate:DateTime) {
        this.requestDate = ServiceUtils.cloneDateIgnoreNull(requestDate)
    }

    /**
     * Set the expiration date.
     * 
     * @return Expiration date
     */
    public func getExpiryDate() {
        return ServiceUtils.cloneDateIgnoreNull(this.expiryDate)
    }

    /**
     * Obtain the expiration date.
     * 
     * @param expiryDate
     *            Expiration date
     */
    public func setExpiryDate( expiryDate:DateTime) {
        this.expiryDate = ServiceUtils.cloneDateIgnoreNull(expiryDate)
    }

    /**
     * Obtain the validity period. The default value is 5 minutes (value "300").
     * 
     * @return Validity period
     */
    public func getExpires() {
        return expires
    }

    /**
     * Set the validity period (in seconds).
     * 
     * @param expires
     *            Validity period
     */
    public func setExpires( expires:Int64) {
        this.expires = expires
    }

    /**
     * Obtain the form parameters of the request.
     * 
     * @return Form parameters of the request
     */
    public func getFormParams() {
        if (formParams.isNone()) {
            formParams =  HashMap<String, Any>()
        }
        return formParams
    }

    /**
     * Set the form parameters of the request.
     * 
     * @param formParams
     *            Form parameters of the request
     */
    public func setFormParams( formParams:HashMap<String, Any>) {
        this.formParams = formParams
    }

    /**
     * Obtain the bucket name.
     * 
     * @return Bucket name
     */
    public func getBucketName() {
        return bucketName
    }

    /**
     * Set the bucket name.
     * 
     * @param bucketName
     *            Bucket name
     */
    public func setBucketName( bucketName:String) {
        this.bucketName = bucketName
    }

    /**
     * Obtain the object name.
     * 
     * @return Object name
     */
    public func getObjectKey() {
        return objectKey
    }

    /**
     * Set the object name.
     * 
     * @param objectKey
     *            Object name
     */
    public func setObjectKey( objectKey:String) {
        this.objectKey = objectKey
    }

    /**
     * Obtain the restrictions of the form. If the value is set, it will be used
     * to calculate "policy", while the form parameter configuration of the
     * request will be ignored.
     * 
     * @return Restrictions of the form
     */
    public func getConditions() {
        if (this.conditions.isNone()) {
            this.conditions =  ArrayList<String>()
        }
        return conditions
    }

    /**
     * Set the restrictions of the form. If the value is set, it will be used to
     * calculate "policy", while the form parameter configuration of the request
     * will be ignored.
     * 
     * @param conditions
     *            Restrictions of the form
     */
    public func setConditions( conditions:ArrayList<String>) {
        this.conditions = conditions
    }

}