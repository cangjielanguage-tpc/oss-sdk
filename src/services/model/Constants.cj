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

internal import std. time.*
internal import std. collection.*

public class Constants {
    public static let ACL_PRIVATE: String = "private"
    public static let ACL_PUBLIC_READ: String = "public-read"
    public static let ACL_PUBLIC_READ_WRITE: String = "public-read-write"
    public static let ACL_PUBLIC_READ_DELIVERED: String = "public-read-delivered"
    public static let ACL_PUBLIC_READ_WRITE_DELIVERED: String = "public-read-write-delivered"
    public static let ACL_AUTHENTICATED_READ: String = "authenticated-read"
    public static let ACL_BUCKET_OWNER_READ: String = "bucket-owner-read"
    public static let ACL_BUCKET_OWNER_FULL_CONTROL: String = "bucket-owner-full-control"
    public static let ACL_LOG_DELIVERY_WRITE: String = "log-delivery-write"
    public static let ALL_USERS_URI: String = "http://acs.amazonaws.com/groups/global/AllUsers"

    public static let AUTHENTICATED_USERS_URI: String = "http://acs.amazonaws.com/groups/global/AuthenticatedUsers";

    public static let LOG_DELIVERY_URI: String = "http://acs.amazonaws.com/groups/s3/LogDelivery";

    public static let PERMISSION_FULL_CONTROL: String = "FULL_CONTROL";

    public static let PERMISSION_READ: String = "READ";

    public static let PERMISSION_WRITE: String = "WRITE";

    public static let PERMISSION_READ_ACP: String = "READ_ACP";

    public static let PERMISSION_WRITE_ACP: String = "WRITE_ACP";

    public static let PERMISSION_READ_OBJECT: String = "READ_OBJECT";

    public static let PERMISSION_FULL_CONTROL_OBJECT: String = "FULL_CONTROL_OBJECT";

    public static let DERECTIVE_COPY: String = "COPY";

    public static let DERECTIVE_REPLACE: String = "REPLACE";

    public static let DERECTIVE_REPLACE_NEW: String = "REPLACE_NEW";

    public static let RESULTCODE_SUCCESS: String = "0";

    public static let SERVICE: String = "s3";

    public static let REQUEST_TAG: String = "aws4_request";

    public static let V4_ALGORITHM: String = "AWS4-HMAC-SHA256";

    public static let SHORT_DATE_FORMATTER: String = "yyyyMMdd";

    public static let LONG_DATE_FORMATTER: String = "yyyyMMdd'T'HHmmss'Z'";

    public static let HEADER_DATE_FORMATTER: String = "EEE, dd MMM yyyy HH:mm:ss z";

    public static let EXPIRATION_DATE_FORMATTER: String = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'";

    public static let GMT_TIMEZONE: TimeZone = TimeZone.UTC;

    public static let OBS_SDK_VERSION: String = "3.23.9";

    public static let USER_AGENT_VALUE: String = "obs-sdk-java/" + Constants.OBS_SDK_VERSION;

    public static let DEFAULT_ENCODING: String = "UTF-8";

    public static let ISO_8859_1_ENCOING: String = "ISO-8859-1";

    public static let HMAC_SHA1_ALGORITHM: String = "HmacSHA1";

    public static let HMAC_SHA256_ALGORITHM: String = "HmacSHA256";

    public static let OBS_HEADER_PREFIX: String = "x-obs-";

    public static let PROPERTY_NAME_OBS: String = "obs";

    public static let OBS_HEADER_META_PREFIX: String = "x-obs-meta-";

    public static let V2_HEADER_PREFIX: String = "x-amz-";

    public static let V2_HEADER_META_PREFIX: String = "x-amz-meta-";

    public static let V2_HEADER_PREFIX_CAMEL: String = "X-Amz-";

    public static let NOT_NEED_HEADER_PREFIXES: ArrayList<String> = ArrayList<String>(OBS_HEADER_META_PREFIX,
        OBS_HEADER_PREFIX, V2_HEADER_META_PREFIX, V2_HEADER_PREFIX_CAMEL, V2_HEADER_PREFIX)

    public static let REQUEST_ID_HEADER: String = "request-id";

    public static let OEF_MARKER: String = "oef-marker";

    public static let FS_SUMMARY_DIR_LIST: String = "fs-summary-dir-list";

    public static let TRUE: String = "true";

    public static let FALSE: String = "false";

    public static let ENABLED: String = "Enabled";

    public static let DISABLED: String = "Disabled";

    public static let YES: String = "yes";

    public static let OBJECT: String = "OBJECT";

    public static let PFS: String = "PFS";

    public static let POSIX: String = "POSIX";

    public static let CONTENT_SHA256: String = "content-sha256";

    public static let USER_AGENT: String = "User-Agent";

    public static let ALLOWED_RESPONSE_HTTP_HEADER_METADATA_NAMES: Array<String> = [
        "content-type",
        "content-md5",
        "content-length",
        "content-language",
        "expires",
        "origin",
        "cache-control",
        "content-disposition",
        "content-encoding",
        "x-default-storage-class",
        "location",
        "date",
        "etag",
        "host",
        "last-modified",
        "content-range",
        "x-reserved",
        "x-reserved-indicator",
        "access-control-allow-origin",
        "access-control-allow-headers",
        "access-control-max-age",
        "access-control-allow-methods",
        "access-control-expose-headers",
        "connection",
        "pragma"
    ]

    public static let ALLOWED_REQUEST_HTTP_HEADER_METADATA_NAMES: Array<String> = [
        "content-type",
        "content-md5",
        "content-length",
        "content-language",
        "expires",
        "origin",
        "cache-control",
        "content-disposition",
        "content-encoding",
        "access-control-request-method",
        "access-control-request-headers",
        "success-action-redirect",
        "x-default-storage-class",
        "location",
        "date",
        "etag",
        "range",
        "host",
        "if-modified-since",
        "if-unmodified-since",
        "if-match",
        "if-none-match",
        "last-modified",
        "content-range",
        "x-cache-control",
        "x-obs-bucket-type",
        "accept-encoding",
        "x-amz-fs-summary-dir-list",
        "x-obs-fs-summary-dir-list",
        "x-obs-callback",
        "x-amz-callback",
        "x-obs-hash-crc64ecma",
        "x-amz-hash-crc64ecma"
    ]

    public static let ALLOWED_RESOURCE_PARAMTER_NAMES: Array<String> = [
        "acl",
        "backtosource",
        "policy",
        "torrent",
        "logging",
        "location",
        "storageinfo",
        "quota",
        "storagepolicy",
        "storageclass",
        "requestpayment",
        "versions",
        "versioning",
        "versionid",
        "uploads",
        "uploadid",
        "partnumber",
        "website",
        "notification",
        "lifecycle",
        "deletebucket",
        "delete",
        "cors",
        "restore",
        "tagging",
        "replication",
        "metadata",
        "encryption",
        "directcoldaccess",
        "mirrorrefresh",
        "mirrorbacktosource",
        "obsbucketalias",
        "obsalias",
        "replication_progress",
        "inventory", /**
                     * File System API
                     */
        "append",
        "position",
        "truncate",
        "modify",
        "rename",
        "length",
        "name",
        "fileinterface",
        "readahead",
        "response-content-type",
        "response-content-language",
        "response-expires",
        "response-cache-control",
        "response-content-disposition",
        "response-content-encoding",
        "x-image-save-bucket",
        "x-image-save-object",
        "x-image-process",
        "x-obs-sse-kms-key-project-id",
        "x-oss-process",
        "ignore-sign-in-query",
        "listcontentsummary",
        "multilistcontentsummary",
        "getcontentsummary",
        "select",
        "select-type"
    ]
}
