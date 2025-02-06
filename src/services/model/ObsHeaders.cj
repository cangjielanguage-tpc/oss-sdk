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

public class ObsHeaders {
    public static func defaultStorageClassHeader(): String {
        return headerPrefix() + "storage-class";
    }

    public static func sseKmsKeyHeader(): String {
        return headerPrefix() + "server-side-encryption-kms-key-id";
    }

    public static func expiresHeader(): String {
        return headerPrefix() + "expires";
    }
    public static func headerPrefix(): String {
        return Constants.OBS_HEADER_PREFIX;
    }

    public static func headerMetaPrefix(): String {
        return Constants.OBS_HEADER_META_PREFIX;
    }

    public static func grantReadDeliveredHeader(): String {
        return headerPrefix() + "grant-read-delivered";
    }

    public static func grantFullControlDeliveredHeader(): String {
        return headerPrefix() + "grant-full-control-delivered";
    }

    public static func serverVersionHeader(): String {
        return headerPrefix() + "version";
    }

    public static func bucketRegionHeader(): String {
        return headerPrefix() + "bucket-location";
    }

    public static func locationHeader(): String {
        return "";
    }

    public static func successRedirectLocationHeader(): String {
        return "success-action-redirect";
    }

    public static func contentSha256Header(): String {
        return "";
    }

    public static func objectTypeHeader(): String {
        return headerPrefix() + "object-type";
    }

    public static func nextPositionHeader(): String {
        return headerPrefix() + "next-append-position";
    }

    public static func fsFileInterfaceHeader(): String {
        return headerPrefix() + "fs-file-interface";
    }

    public static func azRedundancyHeader(): String {
        return headerPrefix() + "az-redundancy";
    }

    public static func bucketTypeHeader(): String {
        return headerPrefix() + "bucket-type";
    }

    public static func epidHeader(): String {
        return headerPrefix() + "epid";
    }
}
