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

internal import obs4cj.services.client.*
internal import obs4cj.*
internal import obs4cj.services.model.*
internal import obs4cj.logger.*
internal import std. core.*
internal import std. fs.*
internal import std. io.*
  internal import encoding.base64.*
internal import obs4cj.util.*

public class CryptoObsClient <: ObsClient {
    private static let LOGGER = SdkLoggerFactory.getLogger("CryptoObsClient")

    private var ctrCipherGenerator = Option<CTRCipherGenerator>.None

    public init(
        accessKey: String,
        secretKey: String,
        securityToken: String,
        endPoint: String,
        ctrCipherGenerator: CTRCipherGenerator
    ) {
        super.creatObsClientSecurityToken(accessKey, secretKey, securityToken, endPoint)
        this.ctrCipherGenerator = ctrCipherGenerator
    }

    public init(
        accessKey: String,
        secretKey: String,
        endPoint: String,
        ctrCipherGenerator: CTRCipherGenerator
    ) {
        super.creatObsClient(accessKey, secretKey, endPoint)
        this.ctrCipherGenerator = ctrCipherGenerator
    }

    protected func getOrGenerateCryptoIvBytes() {
        if (ctrCipherGenerator.getOrThrow().getCryptoIvBytes().isSome()) {
            LOGGER.info("get user-set AES iv")
            return ctrCipherGenerator.getOrThrow().getCryptoIvBytes()
        } else {
            LOGGER.info("get random AES iv")
            return ctrCipherGenerator.getOrThrow().getRandomCryptoIvBytes()
        }
    }

    protected func getOrGenerateCryptoKeyBytes() {
        if (ctrCipherGenerator.getOrThrow().getCryptoKeyBytes().isSome()) {
            LOGGER.info("get user-set AES key")
            return ctrCipherGenerator.getOrThrow().getCryptoKeyBytes()
        } else {
            LOGGER.info("get random AES key")
            return ctrCipherGenerator.getOrThrow().getRandomCryptoKeyBytes()
        }
    }

    //上传加密
    public func putObjectImplCtr(request: PutObjectRequest): ObsFSFile {
        if (request.getMetadata().isNone()) {
            request.setMetadata(ObjectMetadata())
        }

        if (this.ctrCipherGenerator.isSome()) {
            // 获取AES密钥和初始值
            var object_CryptoIvBytes = getOrGenerateCryptoIvBytes()
            var object_CryptoKeyBytes = getOrGenerateCryptoKeyBytes()
            var buffer: Array<Byte> = Array<Byte>()
            buffer = request.getFile().getOrThrow().readToEnd()
            // 设置加密数据流
            var byteAES = ctrCipherGenerator.getOrThrow().aesEncodePadding(buffer, object_CryptoKeyBytes.getOrThrow(),
                object_CryptoIvBytes.getOrThrow())

            var byteStream = ByteArrayStream()
            byteStream.write(byteAES)
            request.setInput(byteStream)
            var objectMetadata = request.getMetadata()
            // 设置加密信息的自定义头域
            objectMetadata.getOrThrow().addUserMetadata(CTRCipherGenerator.ENCRYPTED_START_META_NAME,
                toBase64String(object_CryptoIvBytes.getOrThrow()))
            if (ctrCipherGenerator.getOrThrow().getMasterKeyInfo().isSome()) {
                objectMetadata.getOrThrow().addUserMetadata(CTRCipherGenerator.MASTER_KEY_INFO_META_NAME,
                    ctrCipherGenerator.getOrThrow().getMasterKeyInfo().getOrThrow())
            }
            // 附件加密算法元数据信息
            objectMetadata.getOrThrow().addUserMetadata(CTRCipherGenerator.ENCRYPTED_ALGORITHM_META_NAME,
                CTRCipherGenerator.ENCRYPTED_ALGORITHM)
        }
        // 后面和普通上传一致
        //将文件设置为空,走input传输
        request.setFile(Option<File>.None)
        var ret = putObjectImpl(request)
        return ret
    }

    public func getObjectImplCry(request: GetObjectRequest) {


        var obsObject = getObjectImpl(request)

        var objMetadata = obsObject.getMetadata().getOrThrow() as ObsFSAttribute

        // 该接口是下载对象，需要将流返回给客户（调用方），我们不能关闭这个流

        if (ctrCipherGenerator.isSome()) {
            var encryptedAlgorithm = objMetadata.getOrThrow().getOriginalHeaders().getOrThrow().get(
                Constants.OBS_HEADER_META_PREFIX + CTRCipherGenerator.ENCRYPTED_ALGORITHM_META_NAME).getOrThrow() as String
            var encryptedStart = objMetadata.getOrThrow().getOriginalHeaders().getOrThrow().get(
                Constants.OBS_HEADER_META_PREFIX + CTRCipherGenerator.ENCRYPTED_START_META_NAME).getOrThrow() as String

            if (isValidEncryptedAlgorithm(encryptedAlgorithm.getOrThrow())) {
                var cryptoKeyBytes = ctrCipherGenerator.getOrThrow().getCryptoKeyBytes()

                try {
                    var iv = fromBase64String(encryptedStart.getOrThrow())

                    var input = obsObject.getInputStream().getOrThrow()
                    var buffer = IOUtils.copyToBytes(input)

                    var cryptoByte = ctrCipherGenerator.getOrThrow().aesDecodePadding(buffer,
                        cryptoKeyBytes.getOrThrow(), iv.getOrThrow())
                    var byteStream = ByteArrayStream()
                    byteStream.write(cryptoByte)

                    // 设置解密流
                    obsObject.setObjectContent(byteStream)
                } catch (e: Exception) {
                    throw e
                }
            } else {
                LOGGER.warn("no encrypted-algorithm metadata received")
            }
        } else {
            LOGGER.warn("CipherGenerator is null")
        }
        return obsObject
    }

    public func isValidEncryptedAlgorithm(encryptedAlgorithm: String) {
        return encryptedAlgorithm == "AES256-Ctr/RSA-Object-Key/NoPadding" || encryptedAlgorithm == CTRCipherGenerator.
            ENCRYPTED_ALGORITHM
    }
}
