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
package services

from httpclient4cj import httpclient4cj.*

public open class RestConnectionService {
  
    public let httpClient: HttpClient

    public var ak = Option<String>.None

    public var sk = Option<String>.None
    
    public var securityToken = Option<String>.None


    

    public var endPoint = Option<String>.None

    public init() {
        //创建请求分发起器
        let dispatcherClient: Dispatcher = Dispatcher()
        dispatcherClient.setMaxRequests(1000)
        dispatcherClient.setMaxRequestsPerHost(1000)
        let builderHttp = HttpClient.builder()
        let builder = builderHttp.dispatcher(dispatcherClient)

        //实例化client连接
        httpClient = builder.build()
    }

    //设置用户名和密码
    public func setAccessKeyAndsecretKey(ak: String, sk: String, endPoint: String,securityToken:String) {
        this.ak = ak
        this.sk = sk
        this.endPoint = endPoint
        this.securityToken = securityToken
    }

  
 
}
