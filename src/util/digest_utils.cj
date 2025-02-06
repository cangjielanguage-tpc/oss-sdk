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
package  obs4cj.util

/*
 *
 * @author: wangwb
 * @date: 2023-11-17
 */
public class DigestUtils {
    public static func digestAsHex(algorithm: DigestAlgorithm, data: Array<Byte>): String {
        return toHexString(digest(algorithm, data))
    }

    public static func digestAsBase64(algorithm: DigestAlgorithm, data: Array<Byte>): String {
        return toBase64String(digest(algorithm, data))
    }

    public static func digest(algorithm: DigestAlgorithm, data: Array<Byte>): Array<Byte> {
        let digest = getDigest(algorithm)
        digest.write(data)
        return digest.finish()
    }

    private static func getDigest(algorithm: DigestAlgorithm): Digest {
        match (algorithm) {
            case ALGO_HMAC_MD5(key) => HMac(key, {=> MD5()})
            case ALGO_HMAC_SHA256(key) => HMac(key, {=> SHA256()})
            case ALGO_HMAC_SHA1(key) => HMac(key, {=> SHA1()})
            case ALGO_MD5 => MD5()
            case ALGO_SHA256 => SHA256()
            case ALGO_SHA1 => SHA1()
        }
    }
}

public enum DigestAlgorithm <: ToString {
    | ALGO_HMAC_MD5(Array<Byte>)
    | ALGO_HMAC_SHA256(Array<Byte>)
    | ALGO_HMAC_SHA1(Array<Byte>)
    | ALGO_MD5
    | ALGO_SHA256
    | ALGO_SHA1

    public prop name: String {
        get() {
            let name = match (this) {
                case ALGO_HMAC_MD5(_) => "HMAC_MD5"
                case ALGO_HMAC_SHA256(_) => "HMAC_SHA256"
                case ALGO_HMAC_SHA1(_) => "HMAC_SHA1"
                case ALGO_MD5 => "MD5"
                case ALGO_SHA256 => "SHA256"
                case ALGO_SHA1 => "SHA1"
            }
            return name
        }
    }

    public func toString(): String {
        return name
    }
}

// TODO [复制] crypto纯仓颉版, 开发项目的时候标准类库里还没有HMac, 以后标准类库里提供了再修改
class HMac <: Digest {
    var ipadDigest: Digest
    var opadDigest: Digest
    var ipad: Array<Byte>
    var opad: Array<Byte>
    init(key: Array<Byte>, h: () -> Digest) {
        ipadDigest = h()
        opadDigest = h()
        let blocksize = ipadDigest.blockSize
        ipad = Array<Byte>(blocksize, item: 0)
        opad = Array<Byte>(blocksize, item: 0)
        var tempKey = key
        if (key.size > blockSize) {
            opadDigest.write(key)
            tempKey = opadDigest.finish()
        }
        tempKey.copyTo(ipad, 0, 0, tempKey.size)
        tempKey.copyTo(opad, 0, 0, tempKey.size)
        for (i in 0..ipad.size) {
            ipad[i] ^= 0x36
        }
        for (i in 0..opad.size) {
            opad[i] ^= 0x5c
        }
        ipadDigest.write(ipad)
    }

    public prop size: Int64 {
        get() {
            return opadDigest.size
        }
    }
    public prop blockSize: Int64 {
        get() {
            return ipadDigest.blockSize
        }
    }

    public func reset(): Unit {
        ipadDigest.reset()
        ipadDigest.write(ipad)
    }

    public func write(buffer: Array<Byte>): Unit {
        ipadDigest.write(buffer)
    }

    public func finish(): Array<Byte> {
        let inn = ipadDigest.finish()
        opadDigest.reset()
        opadDigest.write(opad)
        opadDigest.write(inn)
        return opadDigest.finish()
    }
}
