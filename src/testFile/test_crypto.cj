package obs4cj.testFile

import std.collection.*
import std.time.*
import std.io.*
import std.fs.*
import std.sync.*
import std.unittest.*
import crypto.crypto.*
import encoding.url.*
import obs4cj.services.crypto.*
import obs4cj.services.client.*
import obs4cj.services.model.*
import obs4cj.util.*
import std.unittest.*
import std.unittest.testmacro.*
internal import obs4cj.*

public class testCrypto {

    // endpoint填写桶所在的endpoint
    var endPoint = "xxxxxxxxxxxxxx"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxxxx"
    var sk = "xxxxxxxxxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
  
    public func testCryptoClient() {
                //创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testCryptoClient")
        obsClient.createBucket(createBucketRequest)
        //客户端加密   密码必须是32位  使用填充模式的aes
        var exampleMasterKey = Array<UInt8>(32, item: 0)
        var secureRandom = SecureRandom()
        exampleMasterKey = secureRandom.nextBytes(32)
        var ctrCipherGenerator = CTRCipherGenerator("111111", exampleMasterKey, secureRandom)
        var cryptoObsClient = CryptoObsClient(ak, sk, endPoint, ctrCipherGenerator)
        var request = PutObjectRequest("testCryptoClient", "cryptotest.txt")
        request.setFile(File(Path("src/obstest/cryptotest.txt"), OpenOption.Open(true, true)))
       cryptoObsClient.putObjectImplCtr(request)

        var getObjectRequest = GetObjectRequest("testCryptoClient", "cryptotest.txt")
        var obsObject = cryptoObsClient.getObjectImplCry(getObjectRequest)
        var input = obsObject.getObjectContent()
        if (input.isSome()) {
            println(String.fromUtf8(IOUtils.copyToBytes(input.getOrThrow())))
        }
    }
}
