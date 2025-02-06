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
package obs4cj. services.responseHandler

internal import std. collection.*
internal import std. core.*
internal import obs4cj.services.model.*

internal import encoding.xml.*

public class AccessControlListHandler <: SaxHandler {
    private var curTag: String

    private var elementText: String

    public var accessControlList: Option<AccessControlList>

    public var owner: Option<Owner>
    public var currentGrantee: Option<GranteeInterface>
    public var currentPermission: Option<Permission>
    public var currentDelivered: Bool

    public var insideACL: Bool = false

    public init() {
        curTag = ""
        elementText = ""
        accessControlList = Option<AccessControlList>.None
        owner = Option<Owner>.None
        currentGrantee = Option<GranteeInterface>.None
        currentPermission = Option<Permission>.None
        currentDelivered = false
    }

    public func getAccessControlList(): Option<AccessControlList> {
        return accessControlList
    }

    public func startDocument(): Unit {
    }

    public func endDocument(): Unit {
    }

    public func startElement(name: String, attrs: ArrayList<XmlAttr>): Unit {
        curTag = name

        println(attrs)

        match (name) {
            case "AccessControlPolicy" => accessControlList = AccessControlList()
            case "Owner" =>
                owner = Owner()
                accessControlList.getOrThrow().setOwner(owner.getOrThrow())
            case "AccessControlList" => insideACL = true
            case _ => print("no match")
        }
    }
    public func endElement(name: String): Unit {
        if (name == "ID" && !insideACL) {
            owner.getOrThrow().id = elementText
        } else if (name == "DisplayName" && !insideACL) {
            owner.getOrThrow().displayName = elementText
        } else if (name == "ID") {
            currentGrantee = CanonicalGrantee()
            currentGrantee.getOrThrow().setIdentifier(elementText)
        } else if (name == "URI" || name == "Canned") {
            currentGrantee = GroupGrantee()
            currentGrantee.getOrThrow().setIdentifier(elementText)
        } else if (name == "DisplayName") {
            if (currentGrantee.isSome() && currentGrantee.getOrThrow() is CanonicalGrantee) {
                var canonicalGrantee = currentGrantee as CanonicalGrantee
                canonicalGrantee.getOrThrow().setDisplayName(elementText)
            }
        } else if (name == "Permission") {
            currentPermission = Permission.parsePermission(elementText)
        } else if (name == "Delivered") {
            if (insideACL) {
                currentDelivered = Bool.parse(elementText)
            } else {
                accessControlList.getOrThrow().setDelivered(Bool.parse(elementText))
            }
        } else if (name == "Grant") {
            var obj: GrantAndPermission = accessControlList.getOrThrow().grantPermission(
                currentGrantee.getOrThrow(),
                currentPermission.getOrThrow()
            )
            obj.setDelivered(currentDelivered)
        } else if (name == "AccessControlList") {
            insideACL = false
        }
    }

    public func characters(content: String): Unit {
        elementText = content
    }
}
