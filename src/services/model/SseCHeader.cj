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

public class SseCHeader {
    private var algorithm = Option<ServerAlgorithm>.None

    private var sseAlgorithm = SSEAlgorithmEnum.AES256

    private var sseCKey = Option<Array<UInt8>>.None

    private var sseCKeyBase64 = ""

    /**
     * Obtain the encryption algorithm type. Only AES256 is supported. This
     * parameter must be used together with "sseCKey".
     *
     * @return Encryption algorithm type
     */
    public func getSSEAlgorithm() {
        return sseAlgorithm
    }

    /**
     * Obtain the key used in the SSE-C mode. The key is used to encrypt and
     * decrypt an object. The value is not encoded using Base64.
     *
     * @return Key used in the SSE-C mode
     */
    public func getSseCKey() {
        if (this.sseCKey.isSome()) {
            return this.sseCKey.getOrThrow().clone()
        }
        return Array<UInt8>()
    }

    /**
     * Set the key used in the SSE-C mode. The key is used to encrypt and
     * decrypt an object. The value is not encoded using Base64.
     *
     * @param sseCKey
     *            Key used in the SSE-C mode. The key is used to encrypt and
     *            decrypt an object.
     */
    public func setSseCKey(sseCKey: Option<Array<UInt8>>) {
        if (sseCKey.isSome()) {
            this.sseCKey = sseCKey.getOrThrow().clone()
        } else {
            this.sseCKey = Option<Array<UInt8>>.None
        }
    }

    /**
     * Obtain the key used in the SSE-C mode. The key is used to encrypt and
     * decrypt an object. The value is a Base64-encoded value.
     *
     * @return Key used in the SSE-C mode
     */
    public func getSseCKeyBase64() {
        return sseCKeyBase64
    }

    /**
     * Set the key used in the SSE-C mode. The key is used to encrypt and
     * decrypt an object. The value is a Base64-encoded value.
     *
     * @param sseCKeyBase64
     *            Key used in the SSE-C mode. The key is used to encrypt and
     *            decrypt an object.
     */
    public func setSseCKeyBase64(sseCKeyBase64: String) {
        this.sseCKeyBase64 = sseCKeyBase64
    }
}
