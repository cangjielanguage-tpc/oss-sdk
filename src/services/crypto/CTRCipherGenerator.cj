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
package obs4cj. services.crypto

internal import crypto4cj.aescj.*
  internal import crypto4cj.utils.*
  internal import crypto4cj.symmetrycj.*
  internal import encoding.hex.*
internal import std. collection.*
internal import std. unicode.*
  internal import crypto.crypto.*

public class CTRCipherGenerator {
    public static let ENCRYPTED_ALGORITHM = "AES256-Ctr/iv_base64/NoPadding"
    public static let ENCRYPTED_ALGORITHM_META_NAME = "encrypted-algorithm"
    public static let ENCRYPTED_START_META_NAME = "encrypted-start"
    public static let MASTER_KEY_INFO_META_NAME = "master-key-info"
    public static let PLAINTEXT_SHA_256_META_NAME = "plaintext-sha256"
    public static let PLAINTEXT_CONTENT_LENGTH_META_NAME = "plaintext-content-length"
    public static let ENCRYPTED_SHA_256_META_NAME = "encrypted-sha256"

    public static let CRYPTO_KEY_BYTES_LEN: Int32 = 32

    public static let CRYPTO_IV_BYTES_LEN: Int32 = 16

    private var cryptoIvBytes = Option<Array<UInt8>>.None

    private var cryptoKeyBytes = Option<Array<UInt8>>.None

    private var secureRandom = Option<SecureRandom>.None

    private var masterKeyInfo = Option<String>.None

    public init(masterKeyInfo: String, cryptoKeyBytes: Option<Array<UInt8>>, secureRandom: SecureRandom) {
        this.cryptoKeyBytes = cryptoKeyBytes
        this.masterKeyInfo = masterKeyInfo
        this.secureRandom = secureRandom
    }

    public func getMasterKeyInfo() {
        return masterKeyInfo
    }

    public func setMasterKeyInfo(masterKeyInfo: String) {
        this.masterKeyInfo = masterKeyInfo
    }

    public func getSecureRandom() {
        return secureRandom
    }

    public func setSecureRandom(secureRandom: SecureRandom) {
        this.secureRandom = secureRandom
    }

    public func getCryptoIvBytes() {
        return cryptoIvBytes
    }

    public func getCryptoKeyBytes() {
        return cryptoKeyBytes
    }

    public func setCryptoKeyBytes(cryptoKeyBytes: Array<UInt8>) {
        this.cryptoKeyBytes = cryptoKeyBytes
    }

    public func setCryptoIvBytes(cryptoIvBytes: Array<UInt8>) {
        this.cryptoIvBytes = cryptoIvBytes
    }

    public func getRandomCryptoIvBytes() {
        return getRandomBytes(CRYPTO_IV_BYTES_LEN)
    }

    public func getRandomCryptoKeyBytes() {
        return getRandomBytes(CRYPTO_KEY_BYTES_LEN)
    }

    public func getRandomBytes(randomBytesLen: Int32) {
        var randomBytes = secureRandom.getOrThrow().nextBytes(randomBytesLen)
        return randomBytes
    }

    public func aesDecode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
        var key = AESKEY()
        var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
        aesSetDecryptKey(keys, 256, key)
        var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
        var res: ArrayList<UInt8> = ArrayList<UInt8>()
        for (i in 0..data.size) {
            aesCbcEncrypt(data[i], outside, key, ivec, 0)
            res.appendAll(outside)
        }
        return res.toArray()
    }

    public func aesDecodePadding(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
        AES.decrypt(AES.aes256Cbc, inside, keys, iv: ivec)
    }

    public func aesEncodePadding(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
        AES.encrypt(AES.aes256Cbc, inside, keys, iv: ivec)
    }

    public func aesEncode(inside: Array<UInt8>, keys: Array<UInt8>, ivec: Array<UInt8>): Array<UInt8> {
        var key = AESKEY()
        var outside: Array<UInt8> = Array<UInt8>(Int64(AES_BLOCK_SIZE), item: 0)
        aesSetEncryptKey(keys, 256, key)
        var data: ArrayList<Array<UInt8>> = arrayTo2Array(inside, Int64(AES_BLOCK_SIZE))
        var res: ArrayList<UInt8> = ArrayList<UInt8>()
        for (i in 0..data.size) {
            aesCbcEncrypt(data[i], outside, key, ivec, 1)
            res.appendAll(outside)
        }
        return res.toArray()
    }
}
