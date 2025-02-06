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


public
 class SetBucketLoggingRequest <: BaseBucketRequest{


  private var  loggingConfiguration = Option<BucketLoggingConfiguration>.None
    private var  updateTargetACLifRequired = false
    
    public init( bucketName:String,  loggingConfiguration:BucketLoggingConfiguration) {
        this.bucketName = bucketName
        this.loggingConfiguration = loggingConfiguration
    }
    
    public init( bucketName:String, 
             loggingConfiguration:BucketLoggingConfiguration,  updateTargetACLifRequired:Bool) {
        this.bucketName = bucketName
        this.loggingConfiguration = loggingConfiguration
        this.updateTargetACLifRequired = updateTargetACLifRequired
    }

    public func getLoggingConfiguration() {
        return loggingConfiguration
    }

    public func setLoggingConfiguration( loggingConfiguration:BucketLoggingConfiguration) {
        this.loggingConfiguration = loggingConfiguration
    }

    public func isUpdateTargetACLifRequired() {
        return updateTargetACLifRequired
    }

    public func setUpdateTargetACLifRequired( updateTargetACLifRequired:Bool) {
        this.updateTargetACLifRequired = updateTargetACLifRequired
    }
    
 }