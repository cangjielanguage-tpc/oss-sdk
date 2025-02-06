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

 internal import std. fs.*
 internal import std. io.*

public class ObsObject {
  
    private var bucketName: String = ""

    private var objectKey: String = ""

    protected var metadata: Option<ObjectMetadata> = Option<ObjectMetadata>.None

    protected var owner: Option<Owner> = Option<Owner>.None

    private var inputStream = Option<InputStream>.None

      protected var objectContent = Option<InputStream>.None

       public func getObjectContent() {
        return objectContent
    }

    public func setObjectContent( objectContent:InputStream) {
        this.objectContent = objectContent
    }


    public func getBucketName(): String {
        return this.bucketName
    }

    public func getObjectKey(): String {
        return this.objectKey
    }

    public func getInputStream(): Option<InputStream> {
        return this.inputStream
    }

    public func setBucketName(bucketName: String) {
        this.bucketName = bucketName
    }

    public func setObjectKey(objectKey: String) {
        this.objectKey = objectKey
    }

    public func setInputStream(inputStream: InputStream) {
        this.inputStream = inputStream
    }

    public func getMetadata() {
        if (metadata.isNone()) {
            this.metadata = ObjectMetadata()
        }
        return metadata
    }

     public func setMetadata( metadata:ObjectMetadata) {
        this.metadata = metadata
    }

     public func getOwner() {
        return owner
    }

    public func setOwner(owner: Owner) {
        this.owner = owner
    }
}
