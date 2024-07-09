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
package util

from std import core.{Iterable, Iterator, CharExtension}
from std import collection.{ArrayList, Map, HashMap, EquatableCollection, map, collectString, collectArrayList}
from std import collection.concurrent.{ConcurrentHashMap}
from std import sync.{AtomicUInt64}
from std import time.{DateTime, FormatStyle, Duration, DurationExtension, TimeZone}
from std import convert.*
from std import io.{InputStream, OutputStream, ByteArrayStream, StringWriter, StringReader}
from std import os.{getEnv}
from std import unicode.UnicodeExtension
from std import format.Formatter
from std import crypto.digest.{Digest}
from encoding import hex.{toHexString, fromHexString}
from crypto import crypto.SecureRandom
from crypto import digest.{MD5, SHA1, SHA256}

/*
 *
 * @author: wangwb
 * @date: 2023-10-31
 */
public class IOUtils {
    private static let BUFFER_SIZE = 4096
    public static let LINE_SEPARATOR = {
        =>
        let bas = ByteArrayStream(2)
        let sw = StringWriter(bas)
        sw.writeln()
        sw.flush()
        return String.fromUtf8(bas.bytes())
    }()

    public static func copyToBytes(input: InputStream): Array<Byte> {
        let output = ByteArrayStream()
        copyToStream(input, output)
        return output.bytes()
    }

    public static func copyToString(input: InputStream): String {
        match (input as ByteArrayStream) {
            case None => ()
            case Some(bas) => return String.fromUtf8(bas.bytes())
        }
        let output = ByteArrayStream()
        copyToStream(input, output)
        return String.fromUtf8(output.bytes())
    }

    public static func copyToStream(input: InputStream, output: OutputStream): Int64 {
        let size = readAndDo(input, {bytes => output.write(bytes)})
        output.flush()
        return size
    }

    public static func readAndDo(input: InputStream, handle: (Array<Byte>) -> Unit): Int64 {
        var size = 0
        let buffer = Array<Byte>(BUFFER_SIZE, item: 0)
        var read = 0
        do {
            read = input.read(buffer)
            handle(buffer.slice(0, read))
            size += read
        } while (read != 0)
        return size
    }

    public static func readLines(input: InputStream): ArrayList<String> {
        let lines = ArrayList<String>()
        let reader = StringReader(input)
        while (true) {
            let line = reader.readln()
            match (line) {
                case None => break
                case Some(v) => lines.append(v)
            }
        }
        return lines
    }
}
