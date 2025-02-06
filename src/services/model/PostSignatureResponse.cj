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


public class PostSignatureResponse {
   protected var policy  =""

    protected var originPolicy =""

    protected var signature =""

    protected var expiration =""

    protected var token =""

    public init() {

    }

    public init( policy:String,  originPolicy:String,  signature:String,  expiration:String,
             accessKey:String) {
        this.policy = policy
        this.originPolicy = originPolicy
        this.signature = signature
        this.expiration = expiration
        this.token = accessKey + ":" + signature + ":" + policy
    }

    /**
     * Obtain the security policy of the request in the Base64 format.
     * 
     * @return Security policy in the Base64 format
     */
    public func getPolicy() {
        return policy
    }

    /**
     * Obtain the security policy of the request in the original format.
     * 
     * @return Security policy in the original format
     */
    public func getOriginPolicy() {
        return originPolicy
    }

    /**
     * Obtain the signature string.
     * 
     * @return Signature string
     */
    public func getSignature() {
        return signature
    }

    /**
     * Obtain the expiration date of the request.
     * 
     * @return Expiration date
     */
    public func getExpiration() {
        return expiration
    }

    /**
     * Obtain the token
     * 
     * @return token
     */
    public func getToken() {
        return token
    }

}