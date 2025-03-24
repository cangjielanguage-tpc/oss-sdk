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
package obs4cj.obstest

internal import std.collection.*
internal import std.time.*
internal import std.io.*
internal import std.sync.*
internal import std.fs.*
internal import encoding.url.*
internal import crypto.crypto.*
internal import obs4cj.util.*
internal import obs4cj.services.*
internal import obs4cj.services.client.*
internal import obs4cj.services.model.*
internal import std.unittest.*
internal import xml_ffi.*
internal import std.crypto.digest.*
internal import obs4cj.util.*
internal import obs4cj.services.client.*
internal import obs4cj.*

let config = loadConfig()
public let ak = config["ak"]
public let sk = config["sk"]
public let endPoint = config["endPoint"]
public let ownerid = config["ownerid"]

public func loadConfig(): HashMap<String, String> {
    let config = HashMap<String, String>()
    let file = File("src/obstest/_config.properties", OpenOption.Open(true, false))
    for (line in IOUtils.readLines(file)) {
        if (line.isAsciiBlank()) {
            continue
        }
        let kv = line.split("=")
        config.put(kv[0].trimAscii(), kv[1].trimAscii())
    }
    return config
}

 public let obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
