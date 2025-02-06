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

public open class GenericRequest{

   protected var bucketName:String = ""
    /**
     * If the requester-pays function is enabled, the requester pays for his/her operations on the bucket.
     */
    private var isRequesterPays:Bool = false

    protected var  userHeaders:Map<String, String> =HashMap<String, String>()

    protected  var  httpMethod:HttpMethodEnum = HttpMethodEnum.GET

public init(){
  
}
  

    public  init( bucketName:String) {
        this.bucketName = bucketName
    }

    public func getHttpMethod() {
        return httpMethod
    }

    /**
     * Set the bucket name.
     *
     * @param bucketName
     *            Bucket name
     */
    public open func setBucketName( bucketName:String) {
        this.bucketName = bucketName
    }

    /**
     * Obtain the bucket name.
     *
     * @return Bucket name
     */
    public open func getBucketName() {
        return bucketName
    }

    public func addUserHeaders( key:String,  value:String) {
        userHeaders.put(key, value)
    }

    public func setUserHeaders( userHeaders:Map<String, String>) {
        this.userHeaders = userHeaders
    }

    public func getUserHeaders() {
        return userHeaders
    }

    /**
     * If the requester is allowed to pay, true is returned. Otherwise, false is returned.
     *
     * <p>
     * If the requester-pays function is enabled for a bucket, this attribute must be set to true when the bucket is
     *  requested by a requester other than the bucket owner. Otherwise, status code 403 is returned.
     *
     * <p>
     * After the requester-pays function is enabled, anonymous access to the bucket is not allowed.
     *
     * @return If the requester is allowed to pay, true is returned. Otherwise, false is returned.
     */
    public func getIsRequesterPays() {
        return isRequesterPays
    }

    /**
     * Used to configure whether to enable the requester-pays function.
     *
     * <p>
     * If the requester-pays function is enabled for a bucket, this attribute must be set to true when the bucket is
     *  requested by a requester other than the bucket owner. Otherwise, status code 403 is returned.
     *
     * <p>
     * After the requester-pays function is enabled, anonymous access to the bucket is not allowed.
     *
     * @param isRequesterPays True indicates to enable the requester-pays function. 
     * False indicates to disable the requester-pays function.
     */
    public func setRequesterPays( isRequesterPays:Bool) {
        this.isRequesterPays = isRequesterPays
    }

}