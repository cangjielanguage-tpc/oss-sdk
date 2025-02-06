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
package obs4cj. util

internal import std. time.*
internal import std. core.*
internal import std. io.*
  internal import crypto.digest.*
  internal import encoding.base64.*
  internal import encoding.hex.*
internal import std. fs.*
internal import obs4cj.logger.*

public class ServiceUtils {
    private static let LOGGER = SdkLoggerFactory.getLogger("ServiceUtils")
    public static func parseIso8601Date(dateString: String): DateTime {
        var value = dateString.replace("Z", "")
        var exception = Option<Exception>.None
        var iso8601TimeParser = "yyyy-MM-ddTHH:mm:ss.S"

        try {
            var dateTime = DateTime.parse(value, iso8601TimeParser)
            return dateTime
        } catch (e: Exception) {
            exception = e
            throw e
        }
    }

    public static func parseRfc822Date(dateString: String): DateTime {
        var exception = Option<Exception>.None

        var iso8601TimeParser = "EEE, dd MMM yyyy HH:mm:ss z"

        try {
            return DateTime.parse(dateString, iso8601TimeParser)
        } catch (e: TimeParseException) {
            exception = e
        }
        return DateTime.now()
    }

    public static func cloneDateIgnoreNull(date: Option<DateTime>) {
        if (date.isNone()) {
            return Option<DateTime>.None
        } else {
            return DateTime.ofEpoch(second: date.getOrThrow().toUnixTimeStamp().toSeconds(), nanosecond: 0)
        }
    }

    public static func strJoin(items: ArrayList<String>, delimiter: String): String {
        var sb = StringBuilder()
        var i = 0
        for (str in items) {
            sb.append(str)
            if (i < items.size - 1) {
                sb.append(delimiter)
            }
            i++
        }
        return sb.toString()
    }

    public static func formatRfc822Date(date: DateTime): String {
        var customPtn = "EEE, dd MMM yyyy HH:mm:ss z"

        return date.toString(customPtn)
    }

    public static func formatIso8601MidnightDate(date: DateTime): String {
        var customPtn = "yyyy-MM-ddT00:00:00.S"

        return date.toString(customPtn)
    }

    public static func cleanUserMetadata(originalHeaders: HashMap<String, Any>, decodeHeaders: Bool) {
        var userMetadata = HashMap<String, Any>()
        for ((k, v) in originalHeaders) {
            var key: String = k
            if (key.toAsciiLower().startsWith("x-obs-meta-") || key.toAsciiLower().startsWith("x-amz-meta-")) {
                var originalValue = v
                try {
                    if (originalValue is ArrayList<String>) {
                        cleanListMetadata(originalHeaders, decodeHeaders, userMetadata, key)
                    } else {
                        if (decodeHeaders) {
                            var str = (originalValue as String).getOrThrow()
                            userMetadata.put(
                                key[Range(11, key.size - 1, 1, true, false, false)],
                                str
                            )
                        } else {
                            userMetadata.put(
                                key[Range(11, key.size - 1, 1, true, false, false)],
                                originalHeaders.get(key)
                            )
                        }
                    }
                } catch (e: IllegalArgumentException) {
                    LOGGER.error("Error to decode value of key:" + key)
                }
            }
        }
        return userMetadata
    }

    public static func cleanListMetadata(
        originalHeaders: HashMap<String, Any>,
        decodeHeaders: Bool,
        userMetadata: HashMap<String, Any>,
        key: String
    ) {
        var cleanedValue: ArrayList<String> = ArrayList<String>()
        for (v in (originalHeaders.get(key).getOrThrow() as Array<String>).getOrThrow()) {
            if (decodeHeaders) {
                cleanedValue.append(String.fromUtf8(v.toArray()))
            } else {
                cleanedValue.append(v)
            }
        }
        userMetadata.put(key[Range(11, key.size - 1, 1, true, false, false)], cleanedValue)
    }

    public static func computeMD5Hash(bety: Array<Byte>, length: Int64, offset: Int64) {
        var arr = ByteArrayStream()
        try {
            arr.write(bety)
            if (offset > 0) {
                arr.seek(SeekPosition.Begin(offset))
            }
            var md5Instance = MD5()
            var buffer = Array<Byte>(16384, item: 0)
            var bytesRead = -1
            var readLen = 0
            var bufLen = 16384
            if (16384 > length) {
                bufLen = length
            }
            var continueRead = true
            while (readLen < length && continueRead) {
                bytesRead = arr.read(buffer)
                if (bytesRead == -1) {
                    continueRead = false
                } else {
                    md5Instance.write(buffer)
                    readLen += bytesRead
                    bufLen = (length - readLen)
                    if ((length - readLen) > 16384) {
                        bufLen = 16384
                    }
                }
            }
            var md: Array<Byte> = md5Instance.finish()
            var result: String = toHexString(md)
            LOGGER.info(result)
            return md
        } catch (e:Exception) {
            throw e
        }
    }

    public static func join(items: ArrayList<String>, delimiter: String, needTrim: Bool): String {
        var sb = StringBuilder()

        for (i in 0..items.size) {
            var value = items.get(i).getOrThrow()
            if (needTrim) {
                sb.append(value.trimAscii())
            } else {
                sb.append(value)
            }

            if (i < items.size - 1) {
                sb.append(delimiter)
            }
        }

        return sb.toString()
    }

    public static func deleteFileIgnoreException(path: ?String) {
        if (path.isNone()) {
            return
        }
        var file = Option<File>.None
        try {
            //打开文件,如果不存在,就不用删除了
            file = File(path.getOrThrow(), OpenOption.Open(true, true))
        } catch (e: Exception) {
            LOGGER.info(" The file does not exist ")
            return
        }

        if (!deleteFileIgnoreExceptionFile(file)) {
            LOGGER.info("delete file '" + path.getOrThrow() + "' failed")
        }
    }

    public static func deleteFileIgnoreExceptionFile(file: ?File): Bool {
        if (file.isNone()) {
            return true
        }

        if (file.getOrThrow().info.isFile() && File.exists(file.getOrThrow().info.path)) {
            File.delete(file.getOrThrow().info.path)
            return true
        }

        return true
    }
}
