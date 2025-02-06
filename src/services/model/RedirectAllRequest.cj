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

public class RedirectAllRequest{
   private  var protocol = Option<ProtocolEnum>.None

    private var hostName = ""

   

    /**
     * Obtain the protocol used for redirecting requests.
     * 
     * @return Protocol used for redirecting requests
     */
    public func getRedirectProtocol() {
        return protocol
    }

    /**
     * Set the protocol used for redirecting requests.
     * 
     * @param protocol
     *            Protocol used for redirecting requests
     */
    public func setRedirectProtocol( protocol:ProtocolEnum) {
        this.protocol = protocol
    }

    /**
     * Obtain the host name used for redirecting requests.
     * 
     * @return Host name used for redirecting requests
     */
    public func getHostName() {
        return hostName
    }

    /**
     * Set the host name used for redirecting requests.
     * 
     * @param hostName
     *            Host name used for redirecting requests
     */
    public func setHostName( hostName:String) {
        this.hostName = hostName
    }
}