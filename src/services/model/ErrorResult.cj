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

public class ErrorResult {
    private var objectKey = ""

    private var version = ""

    private var errorCode = ""

    private var message = ""

    /**
         * Constructor
         *
         * @param objectKey
         *            Name of the object that fails to be deleted
         * @param version
         *            Version ID of the object that fails to be deleted
         * @param errorCode
         *            Error code returned after a deletion failure
         * @param message
         *            Error information returned after a deletion failure
         */
    public ErrorResult(objectKey: String, version: String, errorCode: String, message: String) {
        this.objectKey = objectKey
        this.version = version
        this.errorCode = errorCode
        this.message = message
    }

    /**
         * Obtain the name of the object that fails to be deleted.
         *
         * @return Name of the object that fails to be deleted
         */
    public func getObjectKey() {
        return objectKey
    }

    /**
         * Obtain the version ID of the object that fails to be deleted.
         *
         * @return Version ID of the object that fails to be deleted
         */
    public func getVersion() {
        return version
    }

    /**
         * Error code returned after a deletion failure
         *
         * @return Error code returned after a deletion failure
         */
    public func getErrorCode() {
        return errorCode
    }

    /**
         * Obtain the error description returned after a deletion failure.
         *
         * @return Error information returned after a deletion failure
         */
    public func getMessage() {
        return message
    }

    public func setObjectKey(objectKey: String) {
        this.objectKey = objectKey
    }
}
