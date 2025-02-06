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

public class  WebsiteConfiguration<: HeaderResponse{
  private var suffix = ""

    private var  key  = ""

    private var redirectAllRequestsTo = Option<RedirectAllRequest>.None

    private var routeRules = Option<ArrayList<RouteRule>>.None

    /**
     * Obtain the hosting homepage.
     * 
     * @return Hosting homepage
     * 
     */
    public func getSuffix() {
        return suffix
    }

    /**
     * Set the hosting homepage.
     * 
     * @param suffix
     *            Hosting homepage
     * 
     */
    public func setSuffix( suffix:String) {
        this.suffix = suffix
    }

    /**
     * Obtain the error page of the hosting.
     ** 
     * @return key Error page of the hosting.
     */
    public func getKey() {
        return key
    }

    /**
     * Set the error page of the hosting.
     * 
     * @param key
     *            Error page of the hosting
     */
    public func setKey( key:String) {
        this.key = key
    }

    /**
     * Set the redirection route rules.
     * 
     * @return routeRules Redirection route rule list
     */
    public func getRouteRules() {
        if (this.routeRules.isNone()) {
            this.routeRules =  ArrayList<RouteRule>()
        }
        return routeRules
    }

    /**
     * Set the redirection route rule list.
     * 
     * @param routeRules
     *            Redirection route rule list
     */
    public func setRouteRules( routeRules :ArrayList<RouteRule>) {
        this.routeRules = routeRules
    }

    /**
     * Obtain the redirection rules of all requests.
     * 
     * @return Redirection rules of all requests
     */
    public func getRedirectAllRequestsTo() {
        return redirectAllRequestsTo
    }

    /**
     * Set redirection rules of all requests.
     * 
     * @param redirectAllRequestsTo
     *            Redirection rules of all requests
     */
    public func setRedirectAllRequestsTo( redirectAllRequestsTo:RedirectAllRequest) {
        this.redirectAllRequestsTo = redirectAllRequestsTo
    }
}