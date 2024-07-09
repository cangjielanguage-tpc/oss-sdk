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
package services.exception

from std import regex.*
from std import collection.*

public class ServiceException <: Exception {
    private var xmlMessage = Option<String>.None

    private var errorCode = Option<String>.None
    private var errorMessage = Option<String>.None
    private var errorRequestId = Option<String>.None
    private var errorHostId = Option<String>.None

    private var responseHeaders = Option<HashMap<String, String>>.None

    private var responseCode = -1
    private var responseStatus = Option<String>.None
    private var responseDate = Option<String>.None
    private var requestVerb = Option<String>.None
    private var requestPath = Option<String>.None
    private var requestHost = Option<String>.None
    private var errorIndicator = Option<String>.None

    public init(message: String, xmlMessage: String) {
        super(message)
        if (!xmlMessage.isEmpty()) {
            parseXmlMessage(xmlMessage)
        }
    }

    public init() {
        super()
    }

    public func toString() {
        var myString = StringBuilder(super.toString())

        if (this.requestVerb.isSome()) {
            myString.append(" ")
            myString.append(this.requestVerb)
            myString.append(" '")
            myString.append(this.requestPath)
            myString.append("'")
            if (this.requestHost.isSome()) {
                myString.append(" on Host '" + this.requestHost.getOrThrow() + "'")
            } else {
                myString.append("")
            }
            if (this.responseDate.isSome()) {
                myString.append(" @ '" + this.responseDate.getOrThrow() + "'")
            } else {
                myString.append("")
            }
        }

        if (this.responseCode != -1) {
            myString.append(" -- ResponseCode: ")
            myString.append(this.responseCode)
            myString.append(", ResponseStatus: ")
            myString.append(this.responseStatus)
        }
        if (isParsedFromXmlMessage()) {
            myString.append(", XML Error Message: ")
            myString.append(this.xmlMessage)
        } else {
            if (this.errorRequestId.isSome()) {
                myString.append(", RequestId: ")
                myString.append(this.errorRequestId)
                myString.append(", HostId: ")
                myString.append(this.errorHostId)
            }
        }
        return myString.toString()
    }

    private func findXmlElementText(xmlMessage: String, elementName: String) {
        var regex = Regex(".*<" + elementName + ">(.*)</" + elementName + ">.*")
        var matcher = regex.matcher(xmlMessage)
        var fullmatch = matcher.fullMatch()
        if (fullmatch.isSome() && fullmatch.getOrThrow().groupNumber() == 1) {
            return fullmatch.getOrThrow().matchStr(1)
        } else {
            return ""
        }
    }

    private func parseXmlMessage(xmlMessagecontent: String) {
        var xmlMessage = xmlMessagecontent.replace("\n", "")
        this.xmlMessage = xmlMessage

        this.errorCode = findXmlElementText(xmlMessage, "Code")
        this.errorMessage = findXmlElementText(xmlMessage, "Message")
        this.errorRequestId = findXmlElementText(xmlMessage, "RequestId")
        this.errorHostId = findXmlElementText(xmlMessage, "HostId")

        var errorDetails: String = findXmlElementText(xmlMessage, "Details")
        if (!errorDetails.isEmpty() && errorDetails.size > 0) {
            this.errorMessage = this.errorMessage.getOrThrow() + " " + errorDetails
        }
    }

    public func getErrorCode() {
        return this.errorCode
    }

    public func setErrorCode(code: String) {
        this.errorCode = code
    }

    public func getErrorMessage() {
        return this.errorMessage
    }

    public func setErrorMessage(message: String) {
        this.errorMessage = message
    }

    public func getErrorHostId() {
        return errorHostId
    }

    public func setErrorHostId(hostId: String) {
        this.errorHostId = hostId
    }

    public func getErrorRequestId() {
        return errorRequestId
    }

    public func setErrorRequestId(requestId: String) {
        this.errorRequestId = requestId
    }

    public func getXmlMessage() {
        return xmlMessage
    }

    public func isParsedFromXmlMessage() {
        return (xmlMessage.isSome())
    }

    public func getResponseCode() {
        return responseCode
    }

    public func setResponseCode(responseCode: Int64) {
        this.responseCode = responseCode
    }

    public func getResponseStatus() {
        return responseStatus
    }

    public func setResponseStatus(responseStatus: String) {
        this.responseStatus = responseStatus
    }

    public func getResponseDate() {
        return responseDate
    }

    public func setResponseDate(responseDate: String) {
        this.responseDate = responseDate
    }

    public func getRequestVerb() {
        return requestVerb
    }

    public func setRequestVerb(requestVerb: String) {
        this.requestVerb = requestVerb
    }

    public func getRequestPath() {
        return requestPath
    }

    public func setRequestPath(requestPath: String) {
        this.requestPath = requestPath
    }

    public func getRequestHost() {
        return requestHost
    }

    public func setRequestHost(requestHost: String) {
        this.requestHost = requestHost
    }

    public func setRequestAndHostIds(errorRequestId: String, errorHostId: String) {
        this.errorRequestId = errorRequestId
        this.errorHostId = errorHostId
    }

    public func getResponseHeaders() {
        return responseHeaders
    }

    public func setResponseHeaders(responseHeaders: HashMap<String, String>) {
        this.responseHeaders = responseHeaders
    }

    public func getErrorIndicator() {
        return errorIndicator
    }

    public func setErrorIndicator(errorIndicator: String) {
        this.errorIndicator = errorIndicator
    }
}
