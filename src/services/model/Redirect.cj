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

public class Redirect {
    private var protocol = Option<ProtocolEnum>.None

    private var hostName = ""

    private var replaceKeyPrefixWith = ""

    private var replaceKeyWith = ""

    private var httpRedirectCode = ""

    /**
     * Obtain the protocol used for redirecting the request.
     *
     * @return Protocol used for redirecting the request
     */
    public func getRedirectProtocol() {
        return protocol
    }

    /**
     * Set the protocol used for redirecting the request.
     *
     * @param protocol
     *            Protocol used for redirecting the request
     */
    public func setRedirectProtocol(protocol: ProtocolEnum) {
        this.protocol = protocol
    }

    /**
     * Obtain the host name used for redirecting the request.
     *
     * @return Host name used for redirecting the request
     */
    public func getHostName() {
        return hostName
    }

    /**
     * Set the host name used for redirecting the request.
     *
     * @param hostName
     *            Host name used for redirecting the request
     */
    public func setHostName(hostName: String) {
        this.hostName = hostName
    }

    /**
     * Obtain the object name prefix used for redirecting the request.
     *
     * @return Object name prefix used for redirecting the request
     */
    public func getReplaceKeyPrefixWith() {
        return replaceKeyPrefixWith
    }

    /**
     * Set the object name prefix used for redirecting the request.
     *
     * @param replaceKeyPrefixWith
     *            Object name prefix used for redirecting the request
     */
    public func setReplaceKeyPrefixWith(replaceKeyPrefixWith: String) {
        this.replaceKeyPrefixWith = replaceKeyPrefixWith
    }

    /**
     * Obtain the object name used for redirecting the request.
     *
     * @return Object name used for redirecting the request
     */
    public func getReplaceKeyWith() {
        return replaceKeyWith
    }

    /**
     * Set the object name used for redirecting the request.
     *
     * @param replaceKeyWith
     *            Object name used for redirecting the request
     */
    public func setReplaceKeyWith(replaceKeyWith: String) {
        this.replaceKeyWith = replaceKeyWith
    }

    /**
     * Obtain the configuration of the HTTP status code in the response.
     *
     * @return Configuration of the HTTP status code
     */
    public func getHttpRedirectCode() {
        return httpRedirectCode
    }

    /**
     * Configure the HTTP status code in the response.
     *
     * @param httpRedirectCode
     *            Configuration of the HTTP status code
     */
    public func setHttpRedirectCode(httpRedirectCode: String) {
        this.httpRedirectCode = httpRedirectCode
    }

    public func toString() {
        return "RedirectRule [protocol=" + ProtocolEnum.getName(protocol.getOrThrow()) + ", hostName=" + hostName +
            ", replaceKeyPrefixWith=" + replaceKeyPrefixWith + ", replaceKeyWith=" + replaceKeyWith +
            ", httpRedirectCode=" + httpRedirectCode + "]";
    }
}
