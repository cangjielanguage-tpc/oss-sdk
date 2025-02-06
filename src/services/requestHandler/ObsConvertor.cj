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
package obs4cj. services.requestHandler

 
  internal import encoding.url.*
  internal import encoding.xml.*
internal import std.core.*



public class ObsConvertor {

  static var  LOGGER =   SdkLoggerFactory.getLogger("ObsConvertor")

    //acl设置xml
    public static func transAccessControlList(acl: AccessControlList, isBucket: Bool): String {
  
        var owner = acl.getOwner()
        var grants = acl.getGrantAndPermissions()
        try {
            var builderStr: StringBuilder = StringBuilder()
            if (owner.isSome()) {
                var chirdElement = XmlElement("ID", owner.getOrThrow().getId()).toString()
                builderStr.append(XmlElement("Owner", chirdElement).toString())
            }
            if (!isBucket) {
                builderStr.append(XmlElement("Delivered", acl.isDelivered().toString()).toString())
            }

            var grantBuilder = ""
            if (grants.size > 0) {
                var StringBuilderChind = StringBuilder()

                for (gap in grants) {
                    LOGGER.info("zhi" + gap.getPermission().getOrThrow().getPermissionString())
                    var grantee: GranteeInterface = gap.getGrantee().getOrThrow()
                    var permission = gap.getPermission()

                    var subBuilder = StringBuilder()
                    if (grantee is CanonicalGrantee) {
                        subBuilder.append(XmlElement("Grantee", XmlElement("ID", grantee.getIdentifier()).toString()))
                    } else if (grantee is GroupGrantee) {
                        match ((grantee as GroupGrantee).getOrThrow().getGroupGranteeType().getOrThrow()) {
                            case GroupGranteeEnum.ALL_USERS =>
                                var CannedStr = transGroupGrantee(
                                    (grantee as GroupGrantee).getOrThrow().getGroupGranteeType().getOrThrow())
                                subBuilder.append(XmlElement("Grantee", XmlElement("Canned", CannedStr).toString()))
                            case _ => continue
                        }
                    } else {
                        subBuilder.append(XmlElement("Grantee", XmlElement("ID", grantee.getIdentifier()).toString()))
                    }

                    if (subBuilder.size > 0) {
                        if (permission.isSome()) {
                            subBuilder.append(XmlElement("Permission", permission.getOrThrow().getPermissionString()))
                        }
                        if (isBucket) {
                            subBuilder.append(XmlElement("Delivered", gap.isDelivered().toString()))
                        }
                    }
                    StringBuilderChind.append(subBuilder)
                }
                grantBuilder = XmlElement(
                    "AccessControlList",
                    XmlElement("Grant", StringBuilderChind.toString()).toString()
                ).toString()
            }

            builderStr.append(grantBuilder)
            //todo  顶层元素
            var builder = XmlElement("AccessControlPolicy", builderStr.toString())
            return builder.toString()
        } catch (e: Exception) {
            throw Exception("Failed to build XML document for ACL")
        }
    }

    public static func transGroupGrantee(groupGrantee: GroupGranteeEnum) {
        var groupGranteeStr = ""

        match (groupGrantee) {
            case GroupGranteeEnum.ALL_USERS => groupGranteeStr = "Everyone"
            case _ => LOGGER.info("no match")
        }

        return groupGranteeStr
    }

    public static func getEncodedString(value: String, encodingType: String) {
        if (!encodingType.isEmpty() && encodingType == "url") {
            try {
                return URL.parse(value).toString()
            } catch (exception: Exception) {
                throw Exception(" encodeurl pasrse Failed")
            }
        }
        return value
    }

    //删除设置xml
    public static func transKeyAndVersion(
        objectNameAndVersions: ArrayList<KeyAndVersion>,
        isQuiet: Bool,
        encodingType: String
    ): String {
        try {
            var builder = StringBuilder("")
            builder.append(XmlElement("Quiet", isQuiet.toString()).toString())

            if (!encodingType.isEmpty()) {
                builder.append(XmlElement("EncodingType", encodingType).toString())
            }
            var contentStr = StringBuilder("")
            for (nav in objectNameAndVersions) {
                var encodedString = getEncodedString(nav.getKey(), encodingType)

                var chirdElement = StringBuilder("")
                chirdElement.append(XmlElement("Key", encodedString).toString())

                if (!nav.getVersion().isEmpty()) {
                    chirdElement.append(XmlElement("VersionId", nav.getVersion()))
                }
                contentStr.append(XmlElement("Object", chirdElement.toString()).toString())
            }
            builder.append(contentStr)

            return XmlElement("Delete", builder.toString()).toString()
        } catch (e: Exception) {
            throw Exception("Failed to build XML document")
        }
    }

    public func transBucketInventoryConfiguration(inventoryConfiguration: InventoryConfiguration) {
        var builder = StringBuilder()

        builder.append(XmlElement("Id", inventoryConfiguration.getConfigurationId()))
        builder.append(XmlElement("IsEnabled", inventoryConfiguration.getEnabled().toString()))

        if (!inventoryConfiguration.getObjectPrefix().isEmpty()) {
            builder.append(
                XmlElement("Filter", XmlElement("Prefix", inventoryConfiguration.getObjectPrefix()).toString()))
        }

        var content = StringBuilder()

        content.append(XmlElement("Format", inventoryConfiguration.getInventoryFormat()))
        content.append(XmlElement("Bucket", inventoryConfiguration.getDestinationBucket()))

        if (!inventoryConfiguration.getInventoryPrefix().isEmpty()) {
            content.append(XmlElement("Prefix", inventoryConfiguration.getInventoryPrefix()))
        }
        builder.append(XmlElement("Destination", content.toString()))

        var content1 = StringBuilder()

        content1.append(XmlElement("Frequency", inventoryConfiguration.getFrequency()))
        builder.append(XmlElement("Schedule", content1.toString()))

        builder.append(XmlElement("IncludedObjectVersions", inventoryConfiguration.getIncludedObjectVersions()))

        if (inventoryConfiguration.getOptionalFields().isSome()) {
            var content2 = StringBuilder()
            for (optionalField in inventoryConfiguration.getOptionalFields().getOrThrow()) {
                content2.append(XmlElement("Field", optionalField).toString())
            }
            builder.append(XmlElement("OptionalFields", content2.toString()))
        }
        return XmlElement("InventoryConfiguration", builder.toString()).toString()
    }

    public func transLifecycleConfiguration(config: LifecycleConfiguration): String {
        var builder = StringBuilder()
        for (rule in config.getRules().getOrThrow()) {
            var content = StringBuilder()
            if (!rule.getId().isEmpty()) {
                content.append(XmlElement("ID", rule.getId()))
            }
            if (rule.getTagSet().isSome()) {
                var filterBuilder = StringBuilder()
                var andBuilder = StringBuilder()
                if (!rule.getPrefix().isEmpty()) {
                    andBuilder.append(XmlElement("Prefix", rule.getPrefix()))
                }
                if (rule.getTagSet().isSome()) {
                    transTagSet(rule, andBuilder)
                }

                filterBuilder.append(XmlElement("And", andBuilder.toString()))
                content.append(XmlElement("Filter", filterBuilder.toString()))
            } else if (!rule.getPrefix().isEmpty()) {
                content.append(XmlElement("Prefix", rule.getPrefix()))
            }
            if (rule.getEnabled()) {
                content.append(XmlElement("Status", "Enabled"))
            } else {
                content.append(XmlElement("Status", "Disabled"))
            }

            if (rule.getTransitions().isSome()) {
                transTransitions(rule, content)
            }

            if (rule.getExpiration().isSome()) {
                transExpiration(rule, content)
            }

            if (rule.getNoncurrentVersionTransitions().isSome()) {
                transNoncurrentVersionTransition(rule, content)
            }

            if (rule.getNoncurrentVersionExpiration().isSome() &&
                rule.getNoncurrentVersionExpiration().getOrThrow().getDays() != 0) {
                var noncurrentVersionBuilder = StringBuilder()

                noncurrentVersionBuilder.append(
                    XmlElement("NoncurrentDays", rule.getNoncurrentVersionExpiration().getOrThrow().getDays().toString()
                ))

                content.append(XmlElement("NoncurrentVersionExpiration", noncurrentVersionBuilder.toString()))
            }
            if (rule.getAbortIncompleteMultipartUpload().getOrThrow().getDaysAfterInitiation() > 0) {
                var abortIncompleteMultipartUpload = StringBuilder()

                abortIncompleteMultipartUpload.append(
                    XmlElement(
                        "DaysAfterInitiation",
                        rule.getAbortIncompleteMultipartUpload().getOrThrow().getDaysAfterInitiation().toString()
                    )
                )

                content.append(XmlElement("AbortIncompleteMultipartUpload", abortIncompleteMultipartUpload.toString()))
            }

            builder.append(XmlElement("Rule", content.toString()))
        }
        return XmlElement("LifecycleConfiguration", builder.toString()).toString()
    }

    private func transTagSet(rule: Rule, b: StringBuilder) {
        if (rule.getTagSet().isNone()) {
            return
        }
        var tags = rule.getTagSet().getOrThrow().getTags().getOrThrow()

        for (tag in tags) {
            var content = StringBuilder()
            content.append(XmlElement("Key", tag.getKey()))

            if (!tag.getValue().isEmpty()) {
                content.append(XmlElement("Value", tag.getValue()))
            } else {
                content.append(XmlElement("Value", ""))
            }
            b.append(XmlElement("Tag", content.toString()))
        }
    }

    private func transTransitions(rule: Rule, b: StringBuilder) {
        for (transition in rule.getTransitions().getOrThrow()) {
            var content = StringBuilder()
            if (transition.getObjectStorageClass().isSome()) {
                if (transition.getDate().isSome()) {
                    content.append(
                        XmlElement("Date", ServiceUtils.formatIso8601MidnightDate(transition.getDate().getOrThrow())))
                } else if (transition.getDays() != 0) {
                    content.append(XmlElement("Days", transition.getDays().toString()))
                }
                content.append(
                    XmlElement("StorageClass", StorageClassEnum.getName(transition.getObjectStorageClass().getOrThrow())
                ))
            }
            b.append(XmlElement("Transition", content.toString()))
        }
    }

    private func transExpiration(rule: Rule, b: StringBuilder) {
        var content = StringBuilder()

        if (rule.getExpiration().getOrThrow().getDate().isSome()) {
            content.append(
                XmlElement(
                    "Date",
                    ServiceUtils.formatIso8601MidnightDate(rule.getExpiration().getOrThrow().getDate().getOrThrow())
                )
            )
        } else if (rule.getExpiration().getOrThrow().getDays() != 0) {
            content.append(XmlElement("Days", rule.getExpiration().getOrThrow().getDays().toString()))
        }

        b.append(XmlElement("Expiration", content.toString()))
    }

    private func transNoncurrentVersionTransition(rule: Rule, b: StringBuilder) {
        for (noncurrentVersionTransition in rule.getNoncurrentVersionTransitions().getOrThrow()) {
            var content = StringBuilder()
            if (noncurrentVersionTransition.getObjectStorageClass().isSome() && noncurrentVersionTransition.getDays() !=
                0) {
                content.append(XmlElement("NoncurrentDays", noncurrentVersionTransition.getDays().toString()))
                content.append(
                    XmlElement(
                        "StorageClass",
                        StorageClassEnum.getName(noncurrentVersionTransition.getObjectStorageClass().getOrThrow())
                    )
                )
            }
            b.append(XmlElement("NoncurrentVersionTransition", content.toString()))
        }
    }

    public func transVersioningConfiguration(bucketName: String, status: String): String {
        try {
            LOGGER.info(bucketName)
            return XmlElement("VersioningConfiguration", XmlElement("Status", status).toString()).toString()
        } catch (e: Exception) {
            throw Exception("Failed to build XML document for versioning")
        }
    }

    public func transRestoreObjectRequest(req: RestoreObjectRequest): String {
        try {
            var builder = StringBuilder()
            builder.append(XmlElement("Days", req.getDays().toString()).toString())
            if (req.getRestoreTier().isSome() && RestoreTierEnum.getName(req.getRestoreTier().getOrThrow()) !=
                RestoreTierEnum.getName(RestoreTierEnum.BULK)) {
                builder.append(
                    XmlElement(
                        "RestoreJob",
                        XmlElement("Tier", RestoreTierEnum.getName(req.getRestoreTier().getOrThrow())).toString()
                    )
                )
            }

            return XmlElement("RestoreRequest", builder.toString()).toString()
        } catch (e: Exception) {
            throw Exception("Failed to build XML document for versioning")
        }
    }

    public func transBucketCors(cors: BucketCors): String {
        
        try {
            var builder = StringBuilder()

            for (rule in cors.getRules().getOrThrow()) {
                var content = StringBuilder()

                if (!rule.getId().isEmpty()) {
                    content.append(XmlElement("ID", rule.getId()))
                }
                if (rule.getAllowedMethod().isSome()) {
                    for (method in rule.getAllowedMethod().getOrThrow()) {
                        content.append(XmlElement("AllowedMethod", method))
                    }
                }

                if (rule.getAllowedOrigin().isSome()) {
                    for (origin in rule.getAllowedOrigin().getOrThrow()) {
                        content.append(XmlElement("AllowedOrigin", origin))
                    }
                }

                if (rule.getAllowedHeader().isSome()) {
                    for (header in rule.getAllowedHeader().getOrThrow()) {
                        content.append(XmlElement("AllowedHeader", header))
                    }
                }
                content.append(XmlElement("MaxAgeSeconds", rule.getMaxAgeSecond().toString()))

                if (rule.getExposeHeader().isSome()) {
                    for (exposeHeader in rule.getExposeHeader().getOrThrow()) {
                        content.append(XmlElement("ExposeHeader", exposeHeader))
                    }
                }

                builder.append(XmlElement("CORSRule", content.toString()))
            }
            return XmlElement("CORSConfiguration", builder.toString()).toString()
        } catch (e: Exception) {
            throw Exception("Failed to build XML document for cors")
        }
    }

    public func transBucketLoggingConfiguration(c: BucketLoggingConfiguration): String {
        try {
            var builder = StringBuilder()
            if (!c.getAgency().isEmpty()) {
                builder.append(XmlElement("Agency", String.fromUtf8(c.getAgency().toArray())))
            }
            if (c.isLoggingEnabled()) {
                var content = StringBuilder()

                if (!c.getTargetBucketName().isEmpty()) {
                    content.append(XmlElement("TargetBucket", c.getTargetBucketName()))
                }
                if (!c.getLogfilePrefix().isEmpty()) {
                    content.append(XmlElement("TargetPrefix", c.getLogfilePrefix()))
                }
                var grants = c.getTargetGrants()
                if (grants.size > 0) {
                    var grantsBuilder = StringBuilder()

                    transGrantsBuilder(grants, grantsBuilder)

                    content.append(XmlElement("TargetGrants", grantsBuilder.toString()))
                }

                builder.append(XmlElement("LoggingEnabled", content.toString()))
            }

            return XmlElement("BucketLoggingStatus", builder.toString()).toString()
        } catch (e: Exception) {
            throw Exception("Failed to build XML document for BucketLoggingConfiguration")
        }
    }

    private func transGrantsBuilder(grants: ArrayList<GrantAndPermission>, grantsBuilder: StringBuilder) {
        for (gap in grants) {
            var grantee: GranteeInterface = gap.getGrantee().getOrThrow()
            var permission = gap.getPermission()
            if (permission.isSome()) {
                var subBuilder = StringBuilder()
                if (grantee is CanonicalGrantee) {
                    subBuilder.append(XmlElement("Grantee", XmlElement("ID", grantee.getIdentifier()).toString()))
                } else if (grantee is GroupGrantee) {
                    var groupGranteeStr = transGroupGrantee(
                        (grantee as GroupGrantee).getOrThrow().getGroupGranteeType().getOrThrow())
                    subBuilder.append(XmlElement("Grantee", XmlElement("Canned", groupGranteeStr).toString()))
                }
                subBuilder.append(XmlElement("Permission", permission.getOrThrow().getPermissionString()).toString())

                grantsBuilder.append(XmlElement("Grant", subBuilder.toString()))
            }
        }
    }

    public func transBucketTagInfo(bucketTagInfo: BucketTagInfo): String {
        try {
            var builder = StringBuilder()

            for (tag in bucketTagInfo.getTagSet().getOrThrow().getTags().getOrThrow()) {
                var content = StringBuilder()
                content.append(XmlElement("Key", tag.getKey()).toString())
                content.append(XmlElement("Value", tag.getValue()).toString())

                builder.append(XmlElement("Tag", content.toString()).toString())
            }

            return XmlElement("Tagging", XmlElement("TagSet", builder.toString()).toString()).toString()
        } catch (e: Exception) {
            throw Exception("Failed to build XML document for Tagging")
        }
    }

    public func transWebsiteConfiguration(config: WebsiteConfiguration): String {
        try {
            var builder = StringBuilder()

            if (config.getRedirectAllRequestsTo().isSome()) {
                if (!config.getRedirectAllRequestsTo().getOrThrow().getHostName().isEmpty()) {
                    builder.append(
                        XmlElement("HostName", config.getRedirectAllRequestsTo().getOrThrow().getHostName()).toString())
                }
                if (config.getRedirectAllRequestsTo().getOrThrow().getRedirectProtocol().isSome()) {
                    builder.append(
                        XmlElement(
                            "Protocol",
                            ProtocolEnum.getName(
                                config.getRedirectAllRequestsTo().getOrThrow().getRedirectProtocol().getOrThrow())
                        )
                    )
                }

                return XmlElement(
                    "WebsiteConfiguration",
                    XmlElement("RedirectAllRequestsTo", builder.toString()).toString()
                ).toString()
            }
            if (!config.getSuffix().isEmpty()) {
                builder.append(XmlElement("IndexDocument", XmlElement("Suffix", config.getSuffix()).toString()))
            }
            if (!config.getKey().isEmpty()) {
                builder.append(XmlElement("ErrorDocument", XmlElement("Key", config.getKey()).toString()))
            }

            if (config.getRouteRules().getOrThrow().size > 0 && config.getRouteRules().isSome()) {
                var content = StringBuilder()
                for (routingRule in config.getRouteRules().getOrThrow()) {
                    content = transWebsiteRoutingRule(content, routingRule)
                }

                builder.append(XmlElement("RoutingRules", content.toString()))
            }
            return XmlElement("WebsiteConfiguration", builder.toString()).toString()
        } catch (e: Exception) {
            throw Exception("Failed to build XML document for website")
        }
    }

    private func transWebsiteRoutingRule(builder: StringBuilder, routingRule: RouteRule): StringBuilder {
        var topBuilder = StringBuilder()

        var condition = routingRule.getCondition()
        if (condition.isSome()) {
            var content = StringBuilder()

            var keyPrefixEquals = condition.getOrThrow().getKeyPrefixEquals()
            var hecre = condition.getOrThrow().getHttpErrorCodeReturnedEquals()
            if (!keyPrefixEquals.isEmpty()) {
                content.append(XmlElement("KeyPrefixEquals", keyPrefixEquals))
            }
            if (!hecre.isEmpty()) {
                content.append(XmlElement("HttpErrorCodeReturnedEquals", hecre))
            }
            topBuilder.append(XmlElement("Condition", content.toString()))
        }

        var redirect = routingRule.getRedirect()
        if (redirect.isSome()) {
            var redirectBuilder = StringBuilder()

            var hostName = redirect.getOrThrow().getHostName()
            var repalceKeyWith = redirect.getOrThrow().getReplaceKeyWith()
            var replaceKeyPrefixWith = redirect.getOrThrow().getReplaceKeyPrefixWith()
            var redirectCode = redirect.getOrThrow().getHttpRedirectCode()
            if (!hostName.isEmpty()) {
                redirectBuilder.append(XmlElement("HostName", hostName))
            }
            if (!redirectCode.isEmpty()) {
                redirectBuilder.append(XmlElement("HttpRedirectCode", redirectCode))
            }
            if (!repalceKeyWith.isEmpty()) {
                redirectBuilder.append(XmlElement("ReplaceKeyWith", repalceKeyWith))
            }
            if (!replaceKeyPrefixWith.isEmpty()) {
                redirectBuilder.append(XmlElement("ReplaceKeyPrefixWith", replaceKeyPrefixWith))
            }
            if (redirect.getOrThrow().getRedirectProtocol().isSome()) {
                redirectBuilder.append(
                    XmlElement(
                        "Protocol",
                        ProtocolEnum.getName(redirect.getOrThrow().getRedirectProtocol().getOrThrow())
                    )
                )
            }
            topBuilder.append(XmlElement("Redirect", redirectBuilder.toString()))
        }
        builder.append(XmlElement("RoutingRule", topBuilder.toString()))

        return builder
    }

    public func transCompleteMultipartUpload(parts: ArrayList<PartEtag>) {
        var builder = StringBuilder()

        //排序
        parts.sortBy(stable: true) {
            rht: PartEtag, lht: PartEtag =>
            if (rht.getPartNumber().getOrThrow() < lht.getPartNumber().getOrThrow()) {
                return Ordering.LT
            }
            if (rht.getPartNumber().getOrThrow() > lht.getPartNumber().getOrThrow()) {
                return Ordering.GT
            }
            return Ordering.EQ
        }

        for (part in parts) {
            var content = StringBuilder()

            if (part.getPartNumber() == 0) {
                content.append(XmlElement("PartNumber", ""))
            } else {
                content.append(XmlElement("PartNumber", part.getPartNumber().getOrThrow().toString()))
            }
            content.append(XmlElement("ETag", part.getEtag().getOrThrow().toString()))
            builder.append(XmlElement("Part", content.toString()))
        }

        return XmlElement("CompleteMultipartUpload", builder.toString()).toString()
    }
}
