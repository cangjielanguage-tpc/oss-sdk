



# 1.创建桶(Cangjie SDK)

#### 功能说明

OBS桶是对象的容器，您上传的文件都将以对象的形式存放在桶中。本文介绍如何使用Cangjie SDK创建桶。

调用创建桶接口，将在当前账号按照用户指定的桶名创建一个新桶，接口支持根据用户诉求，在创建桶的同时配置桶的存储类别、区域及桶的访问权限等参数。

#### 接口约束

- 您必须拥有obs:bucket:CreateBucket权限，才能创建桶。建议使用IAM进行授权

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见

  地区与终端节点。

  创建桶时，如果初始化客户端使用的终端节点（endPoint）为“obs.myhuaweicloud.com”，则可以不指定桶所在区域（location），系统会自动在华北-北京一（cn-north-1）创建桶；如果初始化客户端使用的终端节点（endPoint）不是obs.myhuaweicloud.com，则必须指定桶所在区域（location），且指定的区域必须与终端节点（endPoint）区域一致，否则会返回状态码400。

  比如初始化时使用的终端节点endPoint是obs.cn-north-4.myhuaweicloud.com，那么在创建桶的时候必须指定Location：cn-north-4才会创建成功。

- 同一账号下，可以创建多个桶，数量上限是100个（包括对象桶和并行文件系统，不区分地域），存储桶中的对象数量和大小没有限制。

- 新创建桶的桶名在OBS中必须是唯一的。如果是同一个用户重复创建同一区域的同名桶时返回HTTP状态码200。除此以外的其他场景重复创建同名桶返回HTTP状态码409，表明桶已存在。

- 用户删除桶后，需要等待30分钟才能创建同名桶和并行文件系统。

- 并不是所有区域都支持创建多AZ桶，你可以在产品价格详情页面，查询指定区域是否支持多AZ。

#### 方法定义

- 方法：创建桶, 支持设置访问权限、存储类别、区域位置、集群类型、桶类型、企业ID、桶扩展权限

  createBucket(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 |                          描述                           |
| -------- | ------------------- | -------- | :-----------------------------------------------------: |
| request  | CreateBucketRequest | 是       | 参数解释**：**创建桶请求参数，详见CreateBucketRequest。 |

表2 CreateBucketRequest

| 参数名称               | 参数类型                                        | 是否必选                                                     | 描述                                                         |
| ---------------------- | ----------------------------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选                                                         | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| location               | String                                          | 如果请求的OBS服务地址所在区域为默认区域，则可为空，否则为必选。 | 参数解释**：桶所在的区域。约束限制：该参数定义了桶将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| acl                    | AccessControlList                               | 可选                                                         | 参数解释**：创桶时可指定桶的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |
| storageClass           | StorageClassEnum                                | 可选                                                         | 参数解释**：创桶时可指定的桶的存储类别。取值范围：可选择的访问策略选项参见StorageClassEnum。默认取值：**STANDARD，即标准存储类别。 |
| extensionPermissionMap | Map<ExtensionBucketPermissionEnum, Set<String>> | 可选                                                         | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionBucketPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionBucketPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?默认取值：无 |
| epid                   | String                                          | 可选                                                         | 参数解释**：创桶时可指定的企业项目ID，开通企业项目的用户可以从企业项目服务获取。约束限制：Epid格式为uuid，未开通企业项目的用户可以不带该头域。示例：9892d768-2d13-450f-aac7-ed0e44c2585f默认取值：**无 |
| availableZone          | AvailableZoneEnum                               | 可选                                                         | 参数解释：创桶时可指定的数据冗余类型，即AZ类型。约束限制：归档存储不支持多AZ。若桶所在区域如果不支持多AZ存储，则该桶的存储类别默认为单AZ。取值范围：如果将桶配置为多AZ，则取值为"MULTI_AZ"。如果将桶配置为单AZ，则无需选择此选项，系统默认赋值。默认取值：不设置该参数，则默认设置桶为单AZ。 |
| bucketType             | BucketTypeEnum                                  | 可选                                                         | 参数解释**：创建的桶类型。取值范围：详见BucketTypeEnum。默认取值：**OBJECT，即对象桶。 |

​	

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ExtensionBucketPermissionEnum

| 常量名                       | 描述                                                         |
| ---------------------------- | ------------------------------------------------------------ |
| GRANT_READ                   | 授予对应账号ID的账号READ权限。账号被授予READ权限后，针对当前正在创建的桶，允许列举桶内对象、列举桶中多段任务、列举桶中多版本对象、获取桶元数据。 |
| GRANT_WRITE                  | 授予对应账号ID的账号READ权限。账号被授予WRITE权限后，针对当前正在创建的桶，允许创建、删除、覆盖桶内所有对象，允许初始化段、上传段、拷贝段、合并段、取消多段上传任务。 |
| GRANT_READ_ACP               | 授予对应账号ID的账号READ_ACP权限。账号被授予READ_ACP权限后，针对当前正在创建的桶，允许读桶的ACL信息。 |
| GRANT_WRITE_ACP              | 授予对应账号ID的账号WRITE_ACP权限。账号被授予WRITE_ACP权限后，针对当前正在创建的桶，允许修改桶的ACL信息。 |
| GRANT_FULL_CONTROL           | 授予对应账号ID的账号FULL_CONTROL权限。账号被授予FULL_CONTROL权限后，针对当前正在创建的桶，允许进行任何操作。 |
| GRANT_READ_DELIVERED         | 授予对应账号ID的账号READ权限，并且在默认情况下，该READ权限将传递给桶内所有对象。 |
| GRANT_FULL_CONTROL_DELIVERED | 授予对应账号ID的账号FULL_CONTROL权限，并且在默认情况下，该FULL_CONTROL权限将传递给桶内所有对象。 |

表5 AccessControlList

| 参数名称  | 参数类型                | 是否必选 | 描述                                                         |
| --------- | ----------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                   | 可选     | 参数解释**：**桶所有者的信息                                 |
| delivered | boolean                 | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set<GrantAndPermission> | 可选     | 参数解释：被授权用户相关信息                                 |

表6 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表7 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组                                 |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。默认取值：无             |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表8 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                             |
| ---------------- | ---------------- | -------- | ------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，                 |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。默认取值：无 |

表9 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表10 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表11 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。若有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。若有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。若有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。若有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。若有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。若有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。若有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表12 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表13 AvailableZoneEnum

| 常量名   | 原始值 | 说明     |
| -------- | ------ | -------- |
| MULTI_AZ | 3az    | 多az类型 |

表14 BucketTypeEnum

| 常量名 | 原始值 | 说明         |
| ------ | ------ | ------------ |
| OBJECT | OBJECT | 对象桶       |
| PFS    | POSIX  | 并行文件系统 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应头的名称，Object代表响应头的值。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| owner           | Owner               | 参数解释：桶拥有者信息，详见Owner。                          |
| creationDate    | Cangjie.util.Date   | 参数解释：桶创建时间。默认取值：无                           |
| location        | String              | 参数解释**：桶所在的区域。约束限制：该参数定义了桶将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| storageClass    | StorageClassEnum    | 参数解释*：**创桶时可指定的桶的存储类别。默认取值：**STANDARD，即标准存储类别。 |
| acl             | AccessControlList   | 参数解释**：创桶时可指定桶的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |
| bucketTypeEnum  | BucketTypeEnum      | 参数解释**：创建的桶类型。默认取值：**OBJECT，即对象桶。     |

#### 代码示例

```

 	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)

    var createBucketRequest = CreateBucketRequest("cangjie4")
    //设置桶访问权限
    createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
    //设置桶存储类型
    createBucketRequest.setStorageClass(StorageClassEnum.COLD)
    //创建桶
    var obsbucket = obsClient.createBucket(createBucketRequest)
```







# 2.列举桶(Cangjie SDK)

#### 功能说明

OBS桶是对象的容器，您上传的文件都存放在桶中。调用列举桶接口，可列举当前账号所有地域下符合指定条件的桶。返回结果以桶名的字典序排序。

#### 接口约束

- 您必须拥有obs:bucket:ListAllMyBuckets权限，才能获取桶列表。建议使用IAM进行授权，配置方式详见使用IAM自定义策略。

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

- 设置ListBucketsRequest.setQueryLocation参数为true后，可在列举桶时查询桶的区域位置。

#### 方法定义

obsClient.listBuckets(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型           | 是否必选 | 描述                                                       |
| -------- | ------------------ | -------- | ---------------------------------------------------------- |
| request  | ListBucketsRequest | 必选     | 参数解释**：**获取桶列表请求参数，详见ListBucketsRequest。 |

表2 ListBucketsRequest

| 参数名称      | 参数类型       | 是否必选 | 描述                                                         |
| ------------- | -------------- | -------- | ------------------------------------------------------------ |
| queryLocation | boolean        | 可选     | 参数解释**：是否同时查询桶的区域位置。取值范围：true：同时查询桶的区域位置false：不查询桶的区域位置默认取值：**false |
| bucketType    | BucketTypeEnum | 可选     | 参数解释**：列举指定类型的桶。默认取值：**OBJECT，即对象桶。 |

表3 BucketTypeEnum

| 常量名 | 原始值 | 说明         |
| ------ | ------ | ------------ |
| OBJECT | OBJECT | 对象桶       |
| PFS    | POSIX  | 并行文件系统 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| owner           | Owner               | 参数解释：桶拥有者信息，默认取值：无                         |
| buckets         | List<ObsBucket>     | 参数解释：桶列表信息。。默认取值：无                         |

表5 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表6 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表7 AccessControlList

| 参数名称  | 参数类型                | 是否必选 | 描述                                                         |
| --------- | ----------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                   | 可选     | 参数解释**：**桶所有者的信息，                               |
| delivered | boolean                 | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set<GrantAndPermission> | 可选     | 参数解释：被授权用户相关信息                                 |

表8 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组                                 |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。默认取值：无             |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表9 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                             |
| ---------------- | ---------------- | -------- | ------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，。               |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。默认取值：无 |

表10 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表11 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表12 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。若有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。若有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。若有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。若有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。若有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。若有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。若有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表13 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表14 ObsBucket

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| owner           | Owner               | 参数解释：桶拥有者信息，详见Owner。                          |
| creationDate    | Cangjie.util.Date   | 参数解释：桶创建时间。默认取值：无                           |
| location        | String              | 参数解释**：桶所在的区域。约束限制：该参数定义了桶将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| storageClass    | StorageClassEnum    | 参数解释：创桶时可指定的桶的存储类别。取值范围：可选择的访问策略选项参见StorageClassEnum。默认取值：STANDARD，即标准存储类别。 |
| acl             | AccessControlList   | 参数解释：创桶时可指定桶的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：AccessControlList.REST_CANNED_PRIVATE |
| bucketTypeEnum  | BucketTypeEnum      | 参数解释：创建的桶类型。取值范围：详见BucketTypeEnum。默认取值：OBJECT，即对象桶。 |

#### 代码示例

```
  	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
 	//列举桶
    var request = ListBucketsRequest()
    request.setQueryLocation(true)
    var listBucketsResult = obsClient.listBuckets(request)
    println(listBucketsResult.getStatusCode())
    for (bucket in listBucketsResult.buckets.getOrThrow()) {
        println(bucket.getBucketName())
        println(bucket.getLocation())
        if (bucket.getCreationDate().isSome()) {
            println(bucket.getCreationDate().getOrThrow())
        }
    }
```



# 3.删除桶(Cangjie SDK)

#### 功能说明

桶为空时，用户可以删除桶，以免占用桶数量配额。删除桶后需要等待30分钟才能创建同名桶。

说明：

华为云无法恢复用户主动删除的OBS数据。因此调用接口删除桶后，桶相关数据无法恢复，请谨慎操作。

#### 接口约束

- 待删除的桶必须为空，桶为空包含两方面含义：
  - 桶内没有任何对象，没有对象的任何历史版本，没有对象的删除标记（删除标记也视作一个历史版本）。
  - 桶内没有任何未合并的多段上传任务，即桶内不存在碎片。
- 您必须是桶拥有者或拥有删除桶的权限，才能删除桶。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:DeleteBucket权限，如果使用桶策略则需授予DeleteBucket权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 如果桶不为空（包含对象或分段上传碎片），则该桶无法被删除。
- 删除桶不是“幂等”操作，删除不存在的桶会报错。

#### 方法定义

obsClient.deleteBucket( bucketName)

#### 请求参数说明

表1 请求参数列表

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例

```
 	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //删除桶
    var response = obsClient.deleteBucket("cangjie4")
    println(response.getStatusCode())
```

# 4.判断桶是否存在(Cangjie SDK)

#### 功能说明

判断指定桶名的桶是否存在，返回的结果中HTTP状态码为200表明桶存在，否则返回404表明桶不存在。

#### 接口约束

- 您必须是桶拥有者或拥有判断桶是否存在的权限，才能判断桶是否存在。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:HeadBucket权限，如果使用桶策略则需授予HeadBucket权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.headBucket(bucketName)

#### 请求参数说明

表1 请求参数列表

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 是       | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

| 参数类型 | 描述                                                         |
| -------- | ------------------------------------------------------------ |
| boolean  | 参数解释**：桶是否存在。取值范围：true：桶存在false：桶不存在默认取值：**无 |

#### 代码示例

```
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //桶是否存在
    var isexit = obsClient.headBucket("cangjie12")
    println(isexit)
```





# 5.获取桶元数据(Cangjie SDK)

#### 功能说明

调用获取桶元数据接口，可获取指定桶的相关信息，包括指定桶的存储类别、区域位置、跨域资源共享（CORS）规则、冗余策略等信息。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶元数据的权限，才能获取桶元数据。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:HeadBucket权限，如果使用桶策略则需授予HeadBucket权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- BucketMetadataInfoResult.getAllowMethods等方法的值参见桶的跨域资源共享（CORS）配置。

#### 方法定义

obsClient.getBucketMetadata(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                  | 是否必选 | 描述                                                         |
| -------- | ------------------------- | -------- | ------------------------------------------------------------ |
| request  | BucketMetadataInfoRequest | 必选     | 参数解释**：**获取桶元数据请求参数，详BucketMetadataInfoRequest。 |

表2 BucketMetadataInfoRequest

| 参数名称   | 参数类型 | 是否必选 |                             描述                             |
| ---------- | -------- | -------- | :----------------------------------------------------------: |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| origin     | String   | 可选     | 参数解释：预请求指定的跨域请求origin（通常为域名）。约束限制：允许多条匹配规则，以回车换行为间隔。每个匹配规则允许使用最多一个“*”通配符。默认取值：无 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| location        | String              | 参数解释**：桶所在的区域。约束限制：该参数定义了桶将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| obsVersion      | String              | 参数解释：桶所在的OBS服务版本号。取值范围：“3.0”表示最新版本的桶。“--”表示老版本的桶。默认取值：无 |
| storageClass    | StorageClassEnum    | 参数解释：创桶时可指定的桶的存储类别。取值范围：可选择的访问策略选项参见StorageClassEnum。默认取值：STANDARD，即标准存储类别。 |
| allowOrigin     | String              | 参数解释：如果请求中的Origin满足桶的CORS规则，则返回CORS规则中的AllowedOrigin。约束限制：允许多条匹配规则，以回车换行为间隔。每个匹配规则允许使用最多一个“*”通配符。默认取值：无 |
| allowHeaders    | List<String>        | 参数解释：如果请求中的RequestHeader满足桶的CORS规则，则返回CORS规则中的AllowedHeader。约束限制：允许的头域可设置多个，多个头域之间换行隔开，每行最多可填写一个*符号，不支持&、:、<、空格以及中文字符。默认取值：无 |
| allowMethods    | List<String>        | 参数解释：指定允许的跨域请求HTTP方法，即桶和对象的几种操作类型。取值范围：支持以下HTTP方法：GETPUTHEADPOSTDELETE默认取值：无 |
| exposeHeaders   | List<String>        | 参数解释：CORS规则允许响应中可返回的附加头域，给客户端提供额外的信息。默认情况下浏览器只能访问以下头域：Content-Length、Content-Type，如果需要访问其他头域，需要在附加头域中配置。约束限制：不支持*、&、:、<、空格以及中文字符。默认取值：无 |
| maxAge          | int                 | 参数解释：请求来源的客户端可以对跨域请求返回结果的缓存时间。约束限制：每个CORSRule可以包含至多一个maxAge。取值范围：大于0的整型数，单位：秒。默认取值：100 |
| epid            | String              | 参数解释**：创桶时可指定的企业项目ID，开通企业项目的用户可以从企业项目服务获取。约束限制：Epid格式为uuid，默认项目传“0”或者不带该头域，未开通企业项目的用户可以不带该头域。示例：9892d768-2d13-450f-aac7-ed0e44c2585f取值范围：获取方式参见如何获取企业项目ID 。默认取值：**无 |
| bucketType      | BucketTypeEnum      | 参数解释：创建的桶类型。取值范围：详见BucketTypeEnum。默认取值：OBJECT，即对象桶。 |
| availableZone   | AvailableZoneEnum   | 参数解释：桶的数据冗余存储策略属性，反映数据是单AZ存储还是多AZ存储。详见AvailableZoneEnum约束限制：取值为3az，表示数据冗余存储在同一区域的多个可用区。不携带此头域表示为单az存储，仅使用1个可用区存储。默认取值：无 |

表4 BucketTypeEnum

| 常量名 | 原始值 | 说明         |
| ------ | ------ | ------------ |
| OBJECT | OBJECT | 对象桶       |
| PFS    | POSIX  | 并行文件系统 |

表5 AvailableZoneEnum

| 常量名   | 原始值 | 说明     |
| -------- | ------ | -------- |
| MULTI_AZ | 3az    | 多az类型 |

表6 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

#### 代码示例

```
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //获取桶元数据
    var bucketMetadataInfoRequest = BucketMetadataInfoRequest("cangjie12")
    var getBucketFSStatusResult = obsClient.getBucketMetadata(bucketMetadataInfoRequest)
    println(getBucketFSStatusResult.getAllowHeaders())
    println(getBucketFSStatusResult.getAllowMethods())
    println(getBucketFSStatusResult.getAllowOrigin())
    println(getBucketFSStatusResult.getEpid())
```



# 6.设置桶ACL(Cangjie SDK)

#### 功能说明

OBS支持对桶操作进行权限控制，您可以为桶设置访问策略，指定某一个用户对某一个桶是否有权行使某一项指定操作。OBS权限控制的方式有IAM、桶策略和ACL三种，ACL按照粒度又分为桶ACL和对象ACL，本节将对桶ACL接口进行详细介绍，更多权限相关内容可参见《对象存储服务权限配置指南》的OBS权限控制概述章节。

桶ACL是跨账号场景的权限，设置授权的对象不是当前账号，也不是当前账号下的IAM用户，而是另一个华为云账号及其账号下的IAM用户；授权的范围是以桶为粒度的，一条ACL策略为一个桶设置策略，因此设置ACL策略时您必须明确指定桶名；桶ACL授予的权限包括桶的访问权限和桶ACL的访问权限两个方面，桶的访问权限包括对桶及桶内对象的查看和编辑权限，桶ACL的访问权限包括对桶ACL策略的查看和编辑权限，详情可参见ACL权限控制方式介绍。

OBS支持的桶或对象权限包含五类，见表Permission。

OBS预定义的访问策略包含五类，见下表ACL预定义访问策略。

#### 接口约束

- 单个桶最多支持100条ACL策略。
- 您必须是桶拥有者或拥有设置桶ACL的权限，才能设置桶ACL。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketAcl权限，如果使用桶策略则需授予PutBucketAcl权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。



#### 方法定义

- 方法 调用ObsClient.setBucketAcl直接设置访问权限：

  ```
  // 直接设置桶访问权限
  obsClient.setBucketAcl( bucketName, acl)
  ```

  

#### 请求参数说明

表1 请求参数列表

| 参数名称   | 参数类型          | 是否必选 | 描述                                                         |
| ---------- | ----------------- | -------- | ------------------------------------------------------------ |
| bucketName | String            | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| acl        | AccessControlList | 可选     | 参数解释：创桶时可指定桶的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：AccessControlList.REST_CANNED_PRIVATE |

表2 AccessControlList

| 参数名称  | 参数类型                | 是否必选 | 参数类型                                                     |
| --------- | ----------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                   | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean                 | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set<GrantAndPermission> | 可选     | 参数解释：被授权用户相关信息                                 |

表3 预定义的AccessControlList

| 常量名                                                    | 描述                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表5 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，                               |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表6 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息                               |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表7 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表8 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表9 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。若有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。若有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。若有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。若有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。若有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。若有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。若有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例

```
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //设置桶acl
    var response = obsClient.setBucketAcl("cangjie12", AccessControlList.REST_CANNED_PRIVATE)
    println(response.getStatusCode())
```

# 7.获取桶ACL(Cangjie SDK)

#### 功能介绍

OBS支持对桶操作进行权限控制，您可以为桶设置访问策略，指定某一个用户对某一个桶是否有权行使某一项指定操作。OBS权限控制的方式有IAM、桶策略和ACL三种，ACL按照粒度又分为桶ACL和对象ACL，本节将对桶ACL接口进行详细介绍，更多权限相关内容可参见《对象存储服务权限配置指南》的OBS权限控制概述章节。

桶ACL是跨账号场景的权限，设置授权的对象不是当前账号，也不是当前账号下的IAM用户，而是另一个华为云账号及其账号下的IAM用户；授权的范围是以桶为粒度的，一条ACL策略为为一个桶设置策略，因此设置ACL策略时您必须明确指定桶名；桶ACL授予的权限包括桶的访问权限和桶ACL的访问权限两个方面，桶的访问权限包括对桶及桶内对象的查看和编辑权限，桶ACL的访问权限包括对桶ACL策略的查看和编辑权限，详情可参见ACL权限控制方式介绍。

调用获取桶ACL接口，您可以获取指定桶的ACL策略。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶ACL的权限，才能获取桶ACL。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketAcl权限，如果使用桶策略则需授予GetBucketAcl权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketAcl(bucketName)

#### 获取桶访问权限请求参数说明

表1 请求参数列表

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表2 AccessControlList

| 参数名称  | 参数类型                | 是否必选 | 参数类型                                                     |
| --------- | ----------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                   | 可选     | 参数解释**：**桶所有者的信息                                 |
| delivered | boolean                 | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set<GrantAndPermission> | 可选     | 参数解释：被授权用户相关信息                                 |

表3 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?默认取值：无 |

表4 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表5 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表6 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表7 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表8 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。若有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。若有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。若有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。若有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。若有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。若有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。若有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

#### 代码示例

```
   // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //获取桶acl
    var accessControlList = obsClient.getBucketAcl("cangjie12")
    var grants = accessControlList.getGrantAndPermissions()

    for (grantAndPermissions in grants) {
        var grantee = grantAndPermissions.grantee.getOrThrow()
        println(grantee.getIdentifier())
        println(grantAndPermissions.permission.getOrThrow().getPermissionString())
        println(grantAndPermissions.isDelivered())
    }
```



# 8.设置桶策略(Cangjie SDK)

#### 功能说明

OBS支持对桶操作进行权限控制，您可以为桶设置访问策略，指定某一个用户对某一个桶是否有权行使某一项指定操作。OBS权限控制的方式有IAM、桶策略和ACL三种，本节将对桶策略接口进行详细介绍，更多权限相关内容可参见《对象存储服务权限配置指南》的OBS权限控制概述章节。

桶策略是作用于所配置的OBS桶及桶内对象的，您可以通过桶策略可为IAM用户或其他账号授权桶及桶内对象的操作权限。允许其他华为云账号访问OBS资源，可以使用桶策略的方式授权对应权限。当不同的桶对于不同的IAM用户有不同的访问控制需求时，需使用桶策略分别授权IAM用户不同的权限。





除了桶访问权限外，桶的拥有者还可以通过桶策略，提供对桶和桶内对象的集中访问控制。

您可以通过ObsClient.setBucketPolicy设置桶策略。具体格式请参考Policy格式，桶策略说明请参考OBS权限控制概述，桶策略样例请参考 桶策略样例。

更多关于桶策略的内容请参考桶策略。

#### 接口约束

- 创建桶和获取桶列表这两个服务级的操作权限，需要通过IAM权限配置。
- 由于缓存的存在，配置桶策略后，最长需要等待5分钟策略才能生效。
- 您必须是桶拥有者或拥有设置桶策略的权限，才能设置桶策略。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketPolicy权限，如果使用桶策略则需授予PutBucketPolicy权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 请注意，调用设置桶策略接口时，最新一次配置会覆盖原有配置。例如，您已设置了A，B，C 和 D 四个桶策略，现需要添加新的桶策略E，则配置桶策略 E 时，需在原有四个策略的基础上添加策略 E，然后重新上传所有策略。同理，如果您需要删除桶策略 D，则需将策略 D 从原有的 A，B，C 和 D 四个策略中移除，然后重新上传策略 A，B 和C。
- 桶策略内容的具体格式（JSON格式字符串）请参考对象存储服务API参考。
- 以下两种场景无法使用此接口获取桶策略，系统将返回“404 NoSuchBucketPolicy”的错误：
  - 指定桶的策略不存在。
  - 指定桶的标准桶策略为私有且未设置高级桶策略。

#### 方法定义

obsClient.setBucketPolicy(bucketName, policy)

#### 设置桶策略请求参数说明

表1 请求参数列表

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| policy     | String   | 必选     | 参数解释：策略信息，JSON格式的字符串。约束限制：Policy中的Resource字段包含的桶名必须和当前设置桶策略的桶名一致。Policy具体格式请参考Policy格式。默认取值：无 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    
       //设置桶策略
    var examplePolicy = """
        {\"Statement\":[{\"Principal\":\"*\",\"Effect\":\"Allow\",\"Action\":\"ListBucket\",\"Resource\":\"cangjie12\"}]}
    """
    var response = obsClient.setBucketPolicy("cangjie12", examplePolicy)
    println(response.getStatusCode())
```



# 9.获取桶策略(Cangjie SDK)

#### 功能介绍

OBS支持对桶操作进行权限控制，您可以为桶设置访问策略，指定某一个用户对某一个桶是否有权行使某一项指定操作。OBS权限控制的方式有IAM、桶策略和ACL三种，本节将对桶策略接口进行详细介绍，更多权限相关内容可参见《对象存储服务权限配置指南》的OBS权限控制概述章节。

调用获取桶策略接口，您可获取指定桶的桶策略。

#### 接口约束

- 以下两种场景无法使用此接口获取桶策略，系统将返回“404 NoSuchBucketPolicy”的错误：
  - 指定桶的策略不存在。
  - 指定桶的标准桶策略为私有且未设置高级桶策略。
- 您必须是桶拥有者或拥有获取桶策略的权限，才能获取桶策略。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketPolicy权限，如果使用桶策略则需授予GetBucketPolicy权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketPolicy(bucketName)

#### 获取桶策略请求参数说明

表1 请求参数列表

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

| 参数名称 | 参数类型 | 描述                                                         |
| -------- | -------- | ------------------------------------------------------------ |
| policy   | String   | 参数解释：策略信息，JSON格式的字符串。约束限制：Policy中的Resource字段包含的桶名必须和当前设置桶策略的桶名一致。Policy具体格式请参考Policy格式。默认取值：无 |

#### 代码示例

```
// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //获取桶策略  todo返回策略值设置
    var ret = obsClient.getBucketPolicy("cangjie12")
    println(ret.getPolicy())
```





# 10删除桶策略(Cangjie SDK)

#### 功能介绍

OBS支持对桶操作进行权限控制，您可以为桶设置访问策略，指定某一个用户对某一个桶是否有权行使某一项指定操作。OBS权限控制的方式有IAM、桶策略和ACL三种，本节将对桶策略接口进行详细介绍，更多权限相关内容可参见《对象存储服务权限配置指南》的OBS权限控制概述章节。

调用ObsClient.deleteBucketPolicy接口，您可删除指定桶的桶策略。无论桶的策略本身是否存在，删除成功后系统都直接返回“204 No Content”的结果。

#### 接口约束

- 您必须是桶拥有者或拥有删除桶策略的权限，才能删除桶策略。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:DeleteBucketPolicy权限，如果使用桶策略则需授予DeleteBucketPolicy权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.deleteBucketPolicy(bucketName)

#### 删除桶策略请求参数说明

表1 请求参数列表

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
      //删除桶策略
    var response = obsClient.deleteBucketPolicy("cangjie12")
    println(response.getStatusCode())
```





# 11.获取桶区域位置(Cangjie SDK)

#### 功能说明

您可以通过ObsClient.getBucketLocation获取桶的区域位置。





#### 接口约束

- 您必须是桶拥有者或拥有获取桶区域位置的权限，才能获取桶区域位置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketLocation权限，如果使用桶策略则需授予GetBucketLocation权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 创建桶时可以指定桶的区域位置，请参见创建桶。

#### 方法定义

obsClient.getBucketLocation(bucketName)

#### 请求参数说明

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| location        | String              | 参数解释**：桶所在的区域。约束限制：该参数定义了桶将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //获取桶位置
     var bucketLocationResponse = obsClient.getBucketLocation("cangjie12")
     println(bucketLocationResponse.getLocation())
    
```

# 12.获取桶存量信息(Cangjie SDK)

#### 功能说明

桶存量信息包括桶已使用的空间大小以及桶包含的对象个数。您可以通过ObsClient.getBucketStorageInfo获取桶的存量信息。

说明：

由于OBS桶存量是后台统计，因此存量会有一定的时延，不能实时更新，因此不建议对存量做实时校验。





#### 接口约束

- 您必须是桶拥有者或拥有获取桶存量信息的权限，才能获取桶存量信息。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketStorageInfo权限，如果使用桶策略则需授予GetBucketStorage权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketStorageInfo(bucketName)

#### 请求参数说明

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| size            | long                | 参数解释：桶中对象占用的空间大小。取值范围：值为非负整数，单位为Byte（字节）。默认取值：无 |
| objectNum       | long                | 参数解释：桶内对象个数。默认取值：无                         |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
     //获取桶存量信息
    var bucketStorageInfo = obsClient.getBucketStorageInfo("cangjie12")
    println(bucketStorageInfo.getObjectNumber())
    println(bucketStorageInfo.getSize())
    
```



# 13.设置桶配额(Cangjie SDK)

#### 功能说明

桶配额是桶容量的上限值。默认情况下，OBS系统和单个桶都没有总数据容量和对象数量的限制。您可以根据需要，为桶设置配额限制来控制桶内允许上传的对象总容量，超过设置的对象容量后，上传对象会失败。例如您为桶设置配额为100G，那么当桶内所有对象的大小总和达到100G后，再上传对象就会因为超过配额导致上传失败。

容量限制只对桶配额设置生效后的对象上传操作有影响， 如果您设置桶配额时，桶配额的数值小于桶中已上传的对象容量，并不会导致桶中已有对象被删除，但该桶后续将不能再上传任何对象。这种情况下只有删除部分已有对象，将已用空间释放到配额限制以下之后才能再次上传新对象。





#### 接口约束

- 桶配额值必须为非负整数，单位为字节。
- OBS没有提供删除桶配额的接口，您可以将桶配额设置为0来取消配额限制。
- 您必须是桶拥有者或拥有设置桶配额的权限，才能设置桶配额。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketQuota权限，如果使用桶策略则需授予PutBucketQuota权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.setBucketQuota(bucketName, bucketQuota)

#### 设置桶配额请求参数说明

| 参数名称    | 参数类型    | 是否必选 | 描述                                                         |
| ----------- | ----------- | -------- | ------------------------------------------------------------ |
| bucketName  | String      | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| bucketQuota | BucketQuota | 必选     | 参数解释：桶的配额信息约束限制：详见BucketQuota              |

表2 BucketQuota

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| bucketQuota | long     | 必选     | 参数解释：桶的配额值。取值范围：非负整数，单位：字节。默认取值：0，表示没有限制桶配额。 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //设置桶配额
    var bucketQuota = BucketQuota(1024000)
    var setBucketQuotaRequest = SetBucketQuotaRequest("cangjie12", bucketQuota)
    var res = obsClient.setBucketQuota(setBucketQuotaRequest)
    println(res.getStatusCode())
    
    
```





# 14.获取桶配额(Cangjie SDK)

#### 功能说明

桶配额是桶容量的上限值。调用获取桶配额接口，可获取指定桶的配额值。桶配额为0代表桶容量没有上限。

#### 接口约束

- 桶配额值必须为非负整数，单位为字节。
- 桶的拥有者的状态是欠费冻结状态时不可以查询桶配额信息。
- 您必须是桶拥有者或拥有获取桶配额的权限，才能获取桶配额。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketQuota权限，如果使用桶策略则需授予GetBucketQuota权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketQuota(bucketName)

#### 获取桶配额请求参数说明

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| bucketQuota | long     | 必选     | 参数解释：桶的配额值。取值范围：非负整数，单位：字节。默认取值：0，表示没有限制桶配额。 |

#### 代码示例

```
 	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
 	//获取桶配额
    var quota = obsClient.getBucketQuota("cangjie12")
    println(quota.getBucketQuota())
```



# 15.设置桶存储类别(Cangjie SDK)

#### 功能说明

OBS提供了三种四种存储类别：标准存储、低频访问存储、归档存储、深度归档存储（受限公测中），从而满足客户业务对存储性能、成本的不同诉求，详情可参见OBS存储类别存储类别存储类别。

调用设置桶存储类别接口，可设置指定桶的存储类别。设置了桶的默认存储类别之后，若上传对象、复制对象和初始化多段上传任务时未指定对象的存储类别，则该对象的存储类别默认与桶的存储类别保持一致。





桶的存储类别分为三类，见下表：

| 类型         | 说明                                                         | OBS Cangjie SDK对应值     |
| ------------ | ------------------------------------------------------------ | ------------------------- |
| 标准存储     | 标准存储拥有低访问时延和较高的吞吐量，适用于有大量热点对象（平均一个月多次）或小对象（<1MB），且需要频繁访问数据的业务场景。 | StorageClassEnum.STANDARD |
| 低频访问存储 | 低频访问存储适用于不频繁访问（平均一年少于12次）但在需要时也要求能够快速访问数据的业务场景。 | StorageClassEnum.WARM     |
| 归档存储     | 归档存储适用于很少访问（平均一年访问一次）数据的业务场景。   | StorageClassEnum.COLD     |

更多关于桶存储类别的内容请参考桶的存储类别。

#### 接口约束

- 您必须是桶拥有者或拥有设置桶存储类别的权限，才能设置桶存储类别。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:PutBucketStoragePolicy权限，如果使用桶策略则需授予PutBucketStoragePolicy权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 桶的存储类别与桶中对象的存储类别是相互独立的。若上传对象时，未设置对象的存储类别，该对象默认与桶的存储类别一致，但后续若修改桶的存储类别，已上传的桶中对象的存储类别不会随之改变；若后续修改桶中对象的存储类别时，该桶的存储类别也不会随之改变。

#### 方法定义

obsClient.setBucketStoragePolicy( bucketName, bucketStorage)

#### 请求参数说明

表1 参数列表说明

| 参数名称      | 参数类型                                               | 是否必选 | 描述                                                         |
| ------------- | ------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| bucketName    | String                                                 | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| bucketStorage | BucketStoragePolicyConfiguration（继承HeaderResponse） | 必选     | 参数解释：桶的存储类别。取值范围：存储类别取值详见BucketStoragePolicyConfiguration。默认取值：无 |

表2 BucketStoragePolicyConfiguration

| 参数名称     | 参数类型         | 描述                                                         |
| ------------ | ---------------- | ------------------------------------------------------------ |
| storageClass | StorageClassEnum | 参数解释：桶的存储类别。取值范围：存储类别取值详见桶的StorageClassEnum。默认取值：无 |

表3 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //设置桶存储类型
    var bucketStoragePolicyConfiguration = BucketStoragePolicyConfiguration(StorageClassEnum.STANDARD)
    var request = SetBucketStoragePolicyRequest("cangjie12", bucketStoragePolicyConfiguration)
    var response = obsClient.setBucketStoragePolicy(request)
    println(response.getStatusCode())
```



# 16.获取桶存储类别(Cangjie SDK)

#### 功能介绍

OBS提供了三种四种存储类别：标准存储、低频访问存储、归档存储、深度归档存储（受限公测中），从而满足客户业务对存储性能、成本的不同诉求，详情可参见OBS存储类别存储类别存储类别。

调用获取桶存储类别接口，可获取指定桶的存储类别。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶存储类别的权限，才能获取桶存储类别。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketStoragePolicy权限，如果使用桶策略则需授予GetBucketStoragePolicy权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketStoragePolicy(bucketName)

#### 请求参数说明

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

| 参数名称     | 参数类型         | 描述                   |
| ------------ | ---------------- | ---------------------- |
| storageClass | StorageClassEnum | 参数解释：桶的存储类别 |

表3 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
     //获取桶存储类型
    var bucketStoragePolicyConfiguration = obsClient.getBucketStoragePolicy("cangjie12")
    println(StorageClassEnum.getName(bucketStoragePolicyConfiguration.getBucketStorageClass().getOrThrow()))

```





# 17.设置桶清单规则(Cangjie SDK)



#### 功能说明

1. 桶清单功能可以定期生成桶内对象的相关信息，保存在CSV格式的文件中，并上传到您指定的桶中，方便您管理桶内对象。目标桶和源桶可以是同一个桶。指定的对象内容包括对象版本、大小、上次修改时间、存储类别、标签、加密状态等。

   支持对桶清单加密，加密方式为SSE-KMS方式。

#### 接口约束

- 您必须是桶拥有者或者拥有设置桶清单权限，才能设置桶清单。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketInventoryConfiguration权限，如果使用桶策略则需授予PutBucketInventoryConfiguration权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 桶版本限制：
  - 只有OBS 3.0的桶支持配置清单，目标桶无OBS版本限制。
- 清单数量限制：
  - 一个桶最多支持10条桶清单。
- 源桶和目标桶限制：
  - 桶清单配置的源桶和目标桶必须归属同一个账号。
  - 桶清单配置的源桶和目标桶必须归属同一个区域。
  - 桶清单中配置的目标桶不能开启桶默认加密。
- 功能限制：
  - 只支持生成CSV格式的清单文件。
  - 桶清单筛选条件目前仅支持设置为所有对象或指定前缀的对象。
  - 同一个桶中多条清单规则的筛选条件不能彼此包含：
    - 如果已经存在针对桶中所有对象的规则，则无法再创建按对象名前缀筛选的规则。如需创建，要先删除针对所有对象的规则。
    - 如果已经存在按对象名前缀筛选的规则，则无法再创建针对桶中所有对象的规则。如需创建，要先删除所有按对象名前缀筛选的规则。
    - 如果已经存在某个按对象名前缀筛选的规则（如前缀ab），则无法再创建与其存在包含或被包含关系的规则（如前缀a或前缀abc）。如需创建，要先删除存在包含或被包含关系的规则。
  - 桶清单加密方式目前只支持SSE-KMS。
- 权限限制：
  - 清单文件使用OBS系统用户上传到目标桶，目标桶必须给OBS系统用户写权限。
- 其他：
  - 暂不对桶清单功能收费，桶清单生成后只按照存量计费。

#### 方法定义

obsClient.setInventoryConfiguration(request:SetInventoryConfigurationRequest )

#### 请求参数说明

表1 SetInventoryConfigurationRequest

| 参数名称               | 参数类型               | 是否必选 | 描述                                                         |
| ---------------------- | ---------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                 | 是       | 参数解释：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| inventoryConfiguration | InventoryConfiguration | 是       | 参数解释：桶清单配置规则，详见InventoryConfiguration。       |

表2 InventoryConfiguration

| 参数名称               | 参数类型          | 是否必选 | 描述                                                         |
| ---------------------- | ----------------- | -------- | ------------------------------------------------------------ |
| configurationId        | String            | 必选     | 参数解释：桶清单配置规则的id。约束限制：必须由以下字符组成"a-z"、"A-Z"、"0-9"、"-"、"_"和"."。取值范围：长度最长为64的字符串。默认取值：无 |
| isEnabled              | boolean           | 必选     | 参数解释：桶清单配置规则是否启用。取值范围：true：生成清单文件。false：不生成清单文件。默认取值：true |
| objectPrefix           | String            | 可选     | 参数解释：前缀过滤条件，清单文件中只生成以此前缀开头的对象列表。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| frequency              | String            | 必选     | 参数解释：清单文件的生成周期，只支持按天和按周生成清单，第一次配置完桶清单，任务会在一个小时内启动，之后每隔一个周期启动一次。取值范围：Daily：按天生成清单Weekly：按周生成清单默认取值：无 |
| inventoryFormat        | String            | 必选     | 参数解释：生成的清单文件的格式，现只支持CSV格式。取值范围：CSV默认取值：无 |
| destinationBucket      | String            | 必选     | 参数解释**：存放清单文件的目标桶的桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| inventoryPrefix        | String            | 可选     | 参数解释：生成的清单文件对象名会以此前缀开头。取值范围：长度大于0且不超过1024的字符串。默认取值：BucketInventory，即如果不配置前缀，则生成的清单文件对象名默认以"BucketInventory"字符串为前缀开头。 |
| includedObjectVersions | String            | 必选     | 参数解释：清单文件中包含对象的多版本配置。取值范围：All：清单会包含对象所有的版本，清单中会增加版本相关的字段：VersionId、IsLatest和DeleteMarker。Current：清单文件中只会列出当前版本信息，不会出现版本相关字段。默认取值：无 |
| optionalFields         | ArrayList<String> | 可选     | 参数解释：在此选项中可以添加一些额外的对象元数据字段，生成的清单文件中会包含optionalFields中配置的字段。取值范围：Size：对象大小。LastModifiedDate：对象最后修改时间。StorageClass：对象的存储类别。ETag：对象的ETag值。IsMultipartUploaded：对象是否为多段上传。ReplicationStatus：对象的跨区域复制状态。EncryptionStatus：对象的加密状态。默认取值：无 |

#### 返回结果说明

表3 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //设置桶清单规则
    // 设置相关示例参数
    var exampleBucketName = "testbucketconfiguration"
    var exampleTargetBucketName = "testsetinventoryconfiguration"
    var exampleConfigurationId = "exampleConfigId001"
    var exampleInventoryPrefix = "exampleInventoryPrefix"
    var exampleObjectPrefix = "exampleObjectPrefix"
    // 设置桶清单配置规则详细参数
    var exampleConfiguration = InventoryConfiguration()
    exampleConfiguration.setDestinationBucket(exampleTargetBucketName)
    exampleConfiguration.setConfigurationId(exampleConfigurationId)
    exampleConfiguration.setInventoryFormat(InventoryFormatOptions.CSV)
    exampleConfiguration.setFrequency(FrequencyOptions.DAILY)
    exampleConfiguration.setEnabled(true)
    exampleConfiguration.setIncludedObjectVersions(IncludedObjectVersionsOptions.CURRENT)
    exampleConfiguration.setInventoryPrefix(exampleInventoryPrefix)
    exampleConfiguration.setObjectPrefix(exampleObjectPrefix)
    // 设置清单文件中会包含的额外的对象元数据字段
    exampleConfiguration.getOptionalFields().getOrThrow().append(OptionalFieldOptions.IS_MULTIPART_UPLOADED)
    exampleConfiguration.getOptionalFields().getOrThrow().append(OptionalFieldOptions.ETAG)
    exampleConfiguration.getOptionalFields().getOrThrow().append(OptionalFieldOptions.REPLICATION_STATUS)
    var request = SetInventoryConfigurationRequest(exampleBucketName, exampleConfiguration)
    // 设置桶清单配置规则
    var response = obsClient.setInventoryConfiguration(request)

```





# 18.获取桶清单规则(Cangjie SDK)



#### 功能说明

1. 您可以使用获取桶清单规则接口获取指定桶的清单规则，可以通过配置规则id来选择指定清单规则。。

#### 接口约束

- 您必须是桶拥有者或者拥有获取桶清单权限，才能获取桶清单。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetInventoryConfiguration权限，如果使用桶策略则需授予GetInventoryConfiguration权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.createTemporarySignature(request:TemporarySignatureRequest )

#### 请求参数说明

表1 GetInventoryConfigurationRequest

| 参数名称        | 参数类型 | 是否必选 | 描述                                                         |
| --------------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName      | String   | 是       | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| configurationId | String   | 是       | 参数解释**：清单配置的id。约束限制：最长64字节,必须由以下字符组成"a-z"、"A-Z"、"0-9"、"-"、"_"和"."默认取值：**无 |

#### 返回结果说明

表2 GetInventoryConfigurationResult

| 参数名称               | 参数类型               | 描述                                                         |
| ---------------------- | ---------------------- | ------------------------------------------------------------ |
| statusCode             | int                    | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders        | Map<String, Object>    | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| inventoryConfiguration | InventoryConfiguration | 参数解释：桶清单配置规则，详见InventoryConfiguration。       |

表3 InventoryConfiguration

| 参数名称               | 参数类型          | 是否必选 | 描述                                                         |
| ---------------------- | ----------------- | -------- | ------------------------------------------------------------ |
| configurationId        | String            | 必选     | 参数解释：桶清单配置规则的id。约束限制：必须由以下字符组成"a-z"、"A-Z"、"0-9"、"-"、"_"和"."。取值范围：长度最长为64的字符串。默认取值：无 |
| isEnabled              | boolean           | 必选     | 参数解释：桶清单配置规则是否启用。取值范围：true：生成清单文件。false：不生成清单文件。默认取值：true |
| objectPrefix           | String            | 可选     | 参数解释：前缀过滤条件，清单文件中只生成以此前缀开头的对象列表。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| frequency              | String            | 必选     | 参数解释：清单文件的生成周期，只支持按天和按周生成清单，第一次配置完桶清单，任务会在一个小时内启动，之后每隔一个周期启动一次。取值范围：Daily：按天生成清单Weekly：按周生成清单默认取值：无 |
| inventoryFormat        | String            | 必选     | 参数解释：生成的清单文件的格式，现只支持CSV格式。取值范围：CSV默认取值：无 |
| destinationBucket      | String            | 必选     | 参数解释**：存放清单文件的目标桶的桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| inventoryPrefix        | String            | 可选     | 参数解释：生成的清单文件对象名会以此前缀开头。取值范围：长度大于0且不超过1024的字符串。默认取值：BucketInventory，即如果不配置前缀，则生成的清单文件对象名默认以"BucketInventory"字符串为前缀开头。 |
| includedObjectVersions | String            | 必选     | 参数解释：清单文件中包含对象的多版本配置。取值范围：All：清单会包含对象所有的版本，清单中会增加版本相关的字段：VersionId、IsLatest和DeleteMarker。Current：清单文件中只会列出当前版本信息，不会出现版本相关字段。默认取值：无 |
| optionalFields         | ArrayList<String> | 可选     | 参数解释：在此选项中可以添加一些额外的对象元数据字段，生成的清单文件中会包含optionalFields中配置的字段。取值范围：Size：对象大小。LastModifiedDate：对象最后修改时间。StorageClass：对象的存储类别。ETag：对象的ETag值。IsMultipartUploaded：对象是否为多段上传。ReplicationStatus：对象的跨区域复制状态。EncryptionStatus：对象的加密状态。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //获取桶清单
    // 设置相关示例参数
    var exampleBucketName = "testbucketconfiguration"
    var exampleConfigurationId = "exampleConfigId001"
    var request = GetInventoryConfigurationRequest(exampleBucketName, exampleConfigurationId)
    // 获取桶清单配置规则
    var result = obsClient.getInventoryConfiguration(request)
    var inventoryConfiguration = result.getInventoryConfiguration().getOrThrow()
    // 打印inventoryConfiguration的所有成员
    println("ConfigurationId:" + inventoryConfiguration.getConfigurationId())
    println("DestinationBucket:" + inventoryConfiguration.getDestinationBucket())
    println("InventoryFormat:" + inventoryConfiguration.getInventoryFormat())
    println("Enabled:" + inventoryConfiguration.getEnabled().toString())
    println("Frequency:" + inventoryConfiguration.getFrequency())
    println("IncludedObjectVersions:" + inventoryConfiguration.getIncludedObjectVersions())
    println("InventoryPrefix:" + inventoryConfiguration.getInventoryPrefix())
    println("ObjectPrefix:" + inventoryConfiguration.getObjectPrefix())
    println("OptionalFields:" + inventoryConfiguration.getOptionalFields().toString())
    // 打印HTTP状态码
    println("HTTP Code: " + result.getStatusCode().toString())
    println("GetInventoryConfiguration succeeded")

```



# 19.列举桶清单规则(Cangjie SDK)



#### 功能说明

1. OBS使用不带清单id的GET操作来获取指定桶的所有清单配置，获取到的清单配置一次性返回，不分页。

#### 接口约束

- 您必须是桶拥有者或者拥有列举桶清单权限，才能列举桶清单。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetInventoryConfiguration权限，如果使用桶策略则需授予GetInventoryConfiguration权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.listInventoryConfiguration(request:ListInventoryConfigurationRequest )

#### 请求参数说明

表1 ListInventoryConfigurationRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 是       | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表2 ListInventoryConfigurationResult

| 参数名称                | 参数类型                   | 描述                                                         |
| ----------------------- | -------------------------- | ------------------------------------------------------------ |
| statusCode              | int                        | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders         | Map<String, Object>        | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| inventoryConfigurations | ListInventoryConfiguration | 参数解释：桶的所有桶清单配置规则，详见InventoryConfiguration |

表3 InventoryConfiguration

| 参数名称               | 参数类型          | 是否必选 | 描述                                                         |
| ---------------------- | ----------------- | -------- | ------------------------------------------------------------ |
| configurationId        | String            | 必选     | 参数解释：桶清单配置规则的id。约束限制：必须由以下字符组成"a-z"、"A-Z"、"0-9"、"-"、"_"和"."。取值范围：长度最长为64的字符串。默认取值：无 |
| isEnabled              | boolean           | 必选     | 参数解释：桶清单配置规则是否启用。取值范围：true：生成清单文件。false：不生成清单文件。默认取值：true |
| objectPrefix           | String            | 可选     | 参数解释：前缀过滤条件，清单文件中只生成以此前缀开头的对象列表。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| frequency              | String            | 必选     | 参数解释：清单文件的生成周期，只支持按天和按周生成清单，第一次配置完桶清单，任务会在一个小时内启动，之后每隔一个周期启动一次。取值范围：Daily：按天生成清单Weekly：按周生成清单默认取值：无 |
| inventoryFormat        | String            | 必选     | 参数解释：生成的清单文件的格式，现只支持CSV格式。取值范围：CSV默认取值：无 |
| destinationBucket      | String            | 必选     | 参数解释**：存放清单文件的目标桶的桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| inventoryPrefix        | String            | 可选     | 参数解释：生成的清单文件对象名会以此前缀开头。取值范围：长度大于0且不超过1024的字符串。默认取值：BucketInventory，即如果不配置前缀，则生成的清单文件对象名默认以"BucketInventory"字符串为前缀开头。 |
| includedObjectVersions | String            | 必选     | 参数解释：清单文件中包含对象的多版本配置。取值范围：All：清单会包含对象所有的版本，清单中会增加版本相关的字段：VersionId、IsLatest和DeleteMarker。Current：清单文件中只会列出当前版本信息，不会出现版本相关字段。默认取值：无 |
| optionalFields         | ArrayList<String> | 可选     | 参数解释：在此选项中可以添加一些额外的对象元数据字段，生成的清单文件中会包含optionalFields中配置的字段。取值范围：Size：对象大小。LastModifiedDate：对象最后修改时间。StorageClass：对象的存储类别。ETag：对象的ETag值。IsMultipartUploaded：对象是否为多段上传。ReplicationStatus：对象的跨区域复制状态。EncryptionStatus：对象的加密状态。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    var exampleBucketName = "testbucketconfiguration"
    var request = ListInventoryConfigurationRequest(exampleBucketName)
    // 列举桶清单配置规则
    var result = obsClient.listInventoryConfiguration(request)
    var inventoryConfigurations = result.getInventoryConfigurations().getOrThrow()
    // 打印inventoryConfigurations的所有规则的所有成员
    for (inventoryConfiguration in inventoryConfigurations) {
    println("ConfigurationId:" + inventoryConfiguration.getConfigurationId())
    println("DestinationBucket:" + inventoryConfiguration.getDestinationBucket())
    println("InventoryFormat:" + inventoryConfiguration.getInventoryFormat())
    println("Enabled:" + inventoryConfiguration.getEnabled().toString())
    println("Frequency:" + inventoryConfiguration.getFrequency())
    println("IncludedObjectVersions:" + inventoryConfiguration.getIncludedObjectVersions())
    println("InventoryPrefix:" + inventoryConfiguration.getInventoryPrefix())
    println("ObjectPrefix:" + inventoryConfiguration.getObjectPrefix())
    println("OptionalFields:" + inventoryConfiguration.getOptionalFields().toString())
    println("--------------------------------")
    }
    // 打印HTTP状态码
    println("HTTP Code: " + result.getStatusCode().toString())
    println("ListInventoryConfiguration succeeded")

```





# 20.删除桶清单规则(Cangjie SDK)



#### 功能说明

1. OBS使用DELETE操作来删除指定桶的清单配置（通过清单规则id来指定确认要删除的桶清单规则）

#### 接口约束

- 您必须是桶拥有者或者拥有获取桶清单权限，才能获取桶清单。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:DeleteBucketInventoryConfiguration权限，如果使用桶策略则需授予DeleteBucketInventoryConfiguration权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.deleteInventoryConfiguration(request:DeleteInventoryConfigurationRequest )

#### 请求参数说明

表1 DeleteInventoryConfigurationRequest

| 参数名称        | 参数类型 | 是否必选 | 描述                                                         |
| --------------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName      | String   | 是       | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| configurationId | String   | 是       | 参数解释**：要删除的清单配置的id。最长64字节,必须由以下字符组成"a-z"、"A-Z"、"0-9"、"-"、"_"和"."默认取值：**无 |

#### 返回结果说明

表2 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //删除桶清单
    var exampleBucketName = "testbucketconfiguration"
    var exampleConfigurationId = "exampleConfigId001"
    var request = DeleteInventoryConfigurationRequest(exampleBucketName, exampleConfigurationId)
    // 删除桶清单配置规则
    var result = obsClient.deleteInventoryConfiguration(request)
    // 打印HTTP状态码
    println("HTTP Code: " + result.getStatusCode().toString())
    println("DeleteInventoryConfiguration succeeded")

```



# 21.创建并行文件系统(Cangjie SDK)



#### 功能说明

1. 并行文件系统（Parallel File System）是对象存储服务（Object Storage Service，OBS）提供的一种经过优化的高性能文件系统，提供毫秒级别访问时延，TB/s级别带宽和百万级别的IOPS，能够快速处理高性能计算（HPC）工作负载。

   作为对象存储服务的子产品，并行文件系统支持用户按照标准的OBS接口读取数据。也支持通过部署在弹性云服务器中的PFS客户端（obsfs工具），按照POSIX文件语义读写数据；通过obsfs用户可以将创建的并行文件系统挂载到云端Linux服务器上，并能像操作本地文件系统一样对并行文件系统内的文件和目录进行在线处理，包括：创建和删除文件/目录，重命名文件/目录，修改写文件等操作。

   您可以通过ObsClient.createBucket创建并行文件系统。



#### 接口约束

- 您必须拥有obs:bucket:CreateBucket权限，才能创建并行文件系统。建议使用IAM进行授权，配置方式详见使用IAM自定义策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

- 不支持将已有的OBS桶修改为并行文件系统。
- 并行文件系统暂不支持配额配置功能，默认无配额限制。
- 同一账号下，可以创建多个桶，数量上限是100个（包括对象桶和并行文件系统，不区分地域），存储桶中的对象数量和大小没有限制。
- 新创建并行文件系统的桶名在OBS中必须是唯一的。如果是同一个用户重复创建同一区域的同名桶时返回HTTP状态码200。除此以外的其他场景重复创建同名桶返回HTTP状态码409，表明桶已存在。
- 用户删除并行文件系统后，需要等待30分钟才能创建同名桶和并行文件系统。
- 并不是所有区域都支持创建多AZ并行文件系统，你可以在产品价格详情页面，查询指定区域是否支持多AZ。

#### 方法定义

obsClient.createBucket(request:CreateBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                         |
| -------- | ------------------- | -------- | ------------------------------------------------------------ |
| request  | CreateBucketRequest | 是       | 参数解释：创建并行文件系统相关信息。详见CreateBucketRequest。 |

表2 CreateBucketRequest

| 参数名称               | 参数类型                                        | 是否必选                                                     | 描述                                                         |
| ---------------------- | ----------------------------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选                                                         | 参数解释：并行文件系统的桶名。约束限制：需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名并行文件系统不会报错，创建的并行文件系统属性以第一次请求为准。默认取值：无 |
| location               | String                                          | 如果请求的OBS服务地址所在区域为默认区域，则可为空，否则为必选。 | 参数解释：并行文件系统所在的区域。约束限制：该参数定义了并行文件系统将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| acl                    | AccessControlList                               | 可选                                                         | 参数解释：创并行文件系统时可指定并行文件系统的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：AccessControlList.REST_CANNED_PRIVATE |
| storageClass           | StorageClassEnum                                | 可选                                                         | 参数解释：创建并行文件系统时暂不支持配置并行文件系统默认存储类别。您可以通过设置桶存储类别(Java SDK)接口配置并行文件系统存储类别。默认取值：无 |
| extensionPermissionMap | Map<ExtensionBucketPermissionEnum, Set<String>> | 可选                                                         | 参数解释：并行文件系统ACL的授权Map，您可以为一个或多个账号授予并行文件系统权限。Map的ExtensionBucketPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionBucketPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?默认取值：无 |
| epid                   | String                                          | 可选                                                         | 参数解释：创并行文件系统时可指定的企业项目ID，开通企业项目的用户可以从企业项目服务获取。约束限制：Epid格式为uuid，未开通企业项目的用户可以不带该头域。示例：9892d768-2d13-450f-aac7-ed0e44c2585f默认取值：无 |
| availableZone          | AvailableZoneEnum                               | 可选                                                         | 参数解释：创并行文件系统时可指定的数据冗余类型，即AZ类型。约束限制：归档存储不支持多AZ。如果并行文件系统所在区域不支持多AZ存储，则该并行文件系统的存储类别默认为单AZ。取值范围：如果将并行文件系统配置为多AZ，则取值为"MULTI_AZ"。如果将并行文件系统配置为单AZ，则无需选择此选项，系统默认赋值。默认取值：不设置该参数，则默认设置并行文件系统为单AZ。 |
| bucketType             | BucketTypeEnum                                  | 可选                                                         | 参数解释：创建的并行文件系统类型。取值范围：创建并行文件系统时，bucketType必须选择PFS。默认取值：无 |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ExtensionBucketPermissionEnum

| 常量名                       | 描述                                                         |
| ---------------------------- | ------------------------------------------------------------ |
| GRANT_READ                   | 授予对应账号ID的账号READ权限。账号被授予READ权限后，针对当前正在创建的桶，允许列举桶内对象、列举桶中多段任务、列举桶中多版本对象、获取桶元数据。 |
| GRANT_WRITE                  | 授予对应账号ID的账号READ权限。账号被授予WRITE权限后，针对当前正在创建的桶，允许创建、删除、覆盖桶内所有对象，允许初始化段、上传段、拷贝段、合并段、取消多段上传任务。 |
| GRANT_READ_ACP               | 授予对应账号ID的账号READ_ACP权限。账号被授予READ_ACP权限后，针对当前正在创建的桶，允许读桶的ACL信息。 |
| GRANT_WRITE_ACP              | 授予对应账号ID的账号WRITE_ACP权限。账号被授予WRITE_ACP权限后，针对当前正在创建的桶，允许修改桶的ACL信息。 |
| GRANT_FULL_CONTROL           | 授予对应账号ID的账号FULL_CONTROL权限。账号被授予FULL_CONTROL权限后，针对当前正在创建的桶，允许进行任何操作。 |
| GRANT_READ_DELIVERED         | 授予对应账号ID的账号READ权限，并且在默认情况下，该READ权限将传递给桶内所有对象。 |
| GRANT_FULL_CONTROL_DELIVERED | 授予对应账号ID的账号FULL_CONTROL权限，并且在默认情况下，该FULL_CONTROL权限将传递给桶内所有对象。 |

表5 AccessControlList

| 参数名称  | 参数类型              | 是否必选 | 描述                                                         |
| --------- | --------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                 | 可选     | 参数解释：并行文件系统所有者的信息，详见Owner。              |
| delivered | boolean               | 可选     | 参数解释：并行文件系统的ACL是否向并行文件系统内对象传递，作用于并行文件系统内所有对象。取值范围：true：是，并行文件系统ACL向并行文件系统内对象传递。false：否，并行文件系统ACL不向并行文件系统内对象传递，仅作用于并行文件系统。默认取值：false |
| grants    | SetGrantAndPermission | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表6 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表7 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：并行文件系统的ACL是否向并行文件系统内对象传递，作用于并行文件系统内所有对象。取值范围：true：是，并行文件系统ACL向并行文件系统内对象传递。false：否，并行文件系统ACL不向并行文件系统内对象传递，仅作用于并行文件系统。默认取值：false |

表8 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表9 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表10 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表11 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表12 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表13 AvailableZoneEnum

| 常量名   | 原始值 | 说明     |
| -------- | ------ | -------- |
| MULTI_AZ | 3az    | 多az类型 |

#### 返回结果说明

表14 response

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| bucketName      | String              | 参数解释**：并行文件系统名。约束限制：并行文件系统的名字需全局唯一，不能与已有的任何并行文件系统名称重复，包括其他用户创建的并行文件系统。并行文件系统命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名并行文件系统不会报错，创建的并行文件系统属性以第一次请求为准。默认取值：**无 |
| owner           | Owner               | 参数解释：并行文件系统拥有者信息，详见Owner。                |
| creationDate    | java.util.Date      | 参数解释：并行文件系统创建时间。默认取值：无                 |
| location        | String              | 参数解释**：并行文件系统所在的区域。约束限制：该参数定义了并行文件系统将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| storageClass    | StorageClassEnum    | 参数解释**：创建并行文件系统时暂不支持配置并行文件系统默认存储类别。您可以通过设置桶存储类别(Java SDK)接口配置并行文件系统存储类别。默认取值：**无 |
| acl             | AccessControlList   | 参数解释**：创并行文件系统时可指定并行文件系统的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |
| bucketTypeEnum  | BucketTypeEnum      | 参数解释**：创建的并行文件系统类型。取值范围：创建并行文件系统时，bucketType为PFS。默认取值：**无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //创建并行系统
    var request = CreateBucketRequest("testpfsbucket")
    request.setBucketType(BucketTypeEnum.PFS)
    request.setLocation("cn-east-3")
    var ret = obsClient.createBucket(request)
    println(ret.getStatusCode())

```





# 22.列举并行文件系统(Cangjie SDK)



#### 功能说明

OBS客户端支持通过访问密钥、请求方法类型、请求参数等信息生成一个在Query参数中携带鉴权信息的URL，可将该URL提供给其他用户进行临时访问。在生成URL时，您需要指定URL的有效期来限制访客用户的访问时长。

如果您想授予其他用户对桶或对象临时进行其他操作的权限（例如上传或下载对象），则需要生成带对应请求的URL后（例如使用生成PUT请求的URL上传对象），将该URL提供给其他用户。

如果遇到跨域报错、签名不匹配问题，请参考以下步骤排查问题：

1. 未配置跨域，需要在控制台配置CORS规则，请参考配置桶允许跨域请求。
2. 签名计算问题，请参考URL中携带签名排查签名参数是否正确；比如上传对象功能，后端将Content-Type参与计算签名生成授权URL，但是前端使用授权URL时没有设置Content-Type字段或者传入错误的值，此时会出现跨域错误。解决方案为：Content-Type字段前后端保持一致。
3. 不支持通过CDN加速后的域名生成临时访问URL。





通过该方式可支持的操作以及相关信息见下表：

表1 HttpMethodEnum & SpecialParamEnum

| 操作名             | HTTP请求方法（OBS Cangjie SDK对应值） | 特殊操作符（OBS Cangjie SDK对应值） | 是否需要桶名 | 是否需要对象名 |
| ------------------ | ------------------------------------- | ----------------------------------- | ------------ | -------------- |
| 创建桶             | HttpMethodEnum.PUT                    | N/A                                 | 是           | 否             |
| 获取桶列表         | HttpMethodEnum.GET                    | N/A                                 | 否           | 否             |
| 删除桶             | HttpMethodEnum.DELETE                 | N/A                                 | 是           | 否             |
| 列举桶内对象       | HttpMethodEnum.GET                    | N/A                                 | 是           | 否             |
| 列举桶内多版本对象 | HttpMethodEnum.GET                    | SpecialParamEnum.VERSIONS           | 是           | 否             |
| 列举分段上传任务   | HttpMethodEnum.GET                    | SpecialParamEnum.UPLOADS            | 是           | 否             |
| 获取桶元数据       | HttpMethodEnum.HEAD                   | N/A                                 | 是           | 否             |
| 获取桶区域位置     | HttpMethodEnum.GET                    | SpecialParamEnum.LOCATION           | 是           | 否             |
| 获取桶存量信息     | HttpMethodEnum.GET                    | SpecialParamEnum.STORAGEINFO        | 是           | 否             |
| 设置桶配额         | HttpMethodEnum.PUT                    | SpecialParamEnum.QUOTA              | 是           | 否             |
| 获取桶配额         | HttpMethodEnum.GET                    | SpecialParamEnum.QUOTA              | 是           | 否             |
| 设置桶存储类别     | HttpMethodEnum.PUT                    | SpecialParamEnum.STORAGEPOLICY      | 是           | 否             |
| 获取桶存储类别     | HttpMethodEnum.GET                    | SpecialParamEnum.STORAGEPOLICY      | 是           | 否             |
| 设置桶访问权限     | HttpMethodEnum.PUT                    | SpecialParamEnum.ACL                | 是           | 否             |
| 获取桶访问权限     | HttpMethodEnum.GET                    | SpecialParamEnum.ACL                | 是           | 否             |
| 开启/关闭桶日志    | HttpMethodEnum.PUT                    | SpecialParamEnum.LOGGING            | 是           | 否             |
| 查看桶日志         | HttpMethodEnum.GET                    | SpecialParamEnum.LOGGING            | 是           | 否             |
| 设置桶策略         | HttpMethodEnum.PUT                    | SpecialParamEnum.POLICY             | 是           | 否             |
| 查看桶策略         | HttpMethodEnum.GET                    | SpecialParamEnum.POLICY             | 是           | 否             |
| 删除桶策略         | HttpMethodEnum.DELETE                 | SpecialParamEnum.POLICY             | 是           | 否             |
| 设置生命周期规则   | HttpMethodEnum.PUT                    | SpecialParamEnum.LIFECYCLE          | 是           | 否             |
| 查看生命周期规则   | HttpMethodEnum.GET                    | SpecialParamEnum.LIFECYCLE          | 是           | 否             |
| 删除生命周期规则   | HttpMethodEnum.DELETE                 | SpecialParamEnum.LIFECYCLE          | 是           | 否             |
| 设置托管配置       | HttpMethodEnum.PUT                    | SpecialParamEnum.WEBSITE            | 是           | 否             |
| 查看托管配置       | HttpMethodEnum.GET                    | SpecialParamEnum.WEBSITE            | 是           | 否             |
| 清除托管配置       | HttpMethodEnum.DELETE                 | SpecialParamEnum.WEBSITE            | 是           | 否             |
| 设置桶多版本状态   | HttpMethodEnum.PUT                    | SpecialParamEnum.VERSIONING         | 是           | 否             |
| 查看桶多版本状态   | HttpMethodEnum.GET                    | SpecialParamEnum.VERSIONING         | 是           | 否             |
| 设置跨域规则       | HttpMethodEnum.PUT                    | SpecialParamEnum.CORS               | 是           | 否             |
| 查看跨域规则       | HttpMethodEnum.GET                    | SpecialParamEnum.CORS               | 是           | 否             |
| 删除跨域规则       | HttpMethodEnum.DELETE                 | SpecialParamEnum.CORS               | 是           | 否             |
| 设置桶标签         | HttpMethodEnum.PUT                    | SpecialParamEnum.TAGGING            | 是           | 否             |
| 查看桶标签         | HttpMethodEnum.GET                    | SpecialParamEnum.TAGGING            | 是           | 否             |
| 删除桶标签         | HttpMethodEnum.DELETE                 | SpecialParamEnum.TAGGING            | 是           | 否             |
| 上传对象           | HttpMethodEnum.PUT                    | N/A                                 | 是           | 是             |
| 追加上传           | HttpMethodEnum.POST                   | SpecialParamEnum.APPEND             | 是           | 是             |
| 下载对象           | HttpMethodEnum.GET                    | N/A                                 | 是           | 是             |
| 复制对象           | HttpMethodEnum.PUT                    | N/A                                 | 是           | 是             |
| 删除对象           | HttpMethodEnum.DELETE                 | N/A                                 | 是           | 是             |
| 批量删除对象       | HttpMethodEnum.POST                   | SpecialParamEnum.DELETE             | 是           | 是             |
| 获取对象属性       | HttpMethodEnum.HEAD                   | N/A                                 | 是           | 是             |
| 设置对象访问权限   | HttpMethodEnum.PUT                    | SpecialParamEnum.ACL                | 是           | 是             |
| 查看对象访问权限   | HttpMethodEnum.GET                    | SpecialParamEnum.ACL                | 是           | 是             |
| 初始化分段上传任务 | HttpMethodEnum.POST                   | SpecialParamEnum.UPLOADS            | 是           | 是             |
| 上传段             | HttpMethodEnum.PUT                    | N/A                                 | 是           | 是             |
| 复制段             | HttpMethodEnum.PUT                    | N/A                                 | 是           | 是             |
| 列举已上传的段     | HttpMethodEnum.GET                    | N/A                                 | 是           | 是             |
| 合并段             | HttpMethodEnum.POST                   | N/A                                 | 是           | 是             |
| 取消分段上传任务   | HttpMethodEnum.DELETE                 | N/A                                 | 是           | 是             |
| 恢复归档存储对象   | HttpMethodEnum.POST                   | SpecialParamEnum.RESTORE            | 是           | 是             |

通过OBS Cangjie SDK生成临时URL访问OBS的步骤如下：

1. 通过ObsClient.createTemporarySignature生成带签名信息的URL。
2. 使用任意HTTP库发送HTTP/HTTPS请求，访问OBS服务。

#### 接口约束

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.createTemporarySignature(request:TemporarySignatureRequest )

#### 请求参数说明

表2 请求参数列表

| 参数名称 | 参数类型                  | 是否必选 | 描述                                                       |
| -------- | ------------------------- | -------- | ---------------------------------------------------------- |
| request  | TemporarySignatureRequest | 必选     | 参数解释：临时url创建请求，详见TemporarySignatureRequest。 |

表3 TemporarySignatureRequest

| 参数名称     | 参数类型            | 是否必选 | 描述                                                         |
| ------------ | ------------------- | -------- | ------------------------------------------------------------ |
| bucketName   | String              | 可选     | 参数解释：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| objectKey    | String              | 可选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| specialParam | SpecialParamEnum    | 可选     | 参数解释：请求中可能用到的特殊参数，代表要操作的子资源。取值范围：详见SpecialParamEnum。默认取值：无 |
| method       | HttpMethodEnum      | 必选     | 参数解释：HTTP方法类型。取值范围：详见HttpMethodEnum。默认取值：无 |
| headers      | Map<String, String> | 可选     | 参数解释：请求中携带的头域。请求头域列表Map中第一个String代表请求头域的名称，第二个String代表对应请求头域名称的取值。默认取值：无 |
| queryParams  | Map<String, Object> | 可选     | 参数解释：请求中携带的查询参数。参数列表Map中的String为查询参数的名称，Object为对应查询参数名称的取值。默认取值：无 |
| expires      | long                | 必选     | 参数解释：带授权信息的URL的过期时间。取值范围：大于等于0的整型数，单位：秒。默认取值：300秒 |
| requestDate  | Date                | 必选     | 参数解释：发起请求的时间。默认取值：无                       |

#### 返回结果说明

表4 TemporarySignatureResponse

| 参数名称                   | 参数类型            | 描述                                                         |
| -------------------------- | ------------------- | ------------------------------------------------------------ |
| signedUrl                  | String              | 参数解释：带授权信息的URL。默认取值：无                      |
| actualSignedRequestHeaders | Map<String, String> | 参数解释：通过带授权信息的URL发起请求时实际应携带的头域。头域列表Map中第一个String为请求头域的名称，第二个String为对应请求头域名称的取值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //列举并行系统
    var request = ListBucketsRequest()
    request.setBucketType(BucketTypeEnum.PFS)
    var buckets = obsClient.listBuckets(request)
    for (bucket in buckets.getBuckets().getOrThrow()) {
    println(bucket.getBucketName())
    }

```





# 23.列举并行文件系统内对象(Cangjie SDK)



#### 功能说明

1. 您可以通过ObsClient.listObjects列举出指定并行文件系统里的对象。

#### 接口约束

- 您必须是并行文件系统拥有者或拥有列举并行文件系统内对象的权限，才能列举并行文件系统内对象。建议使用IAM或策略进行授权，如果使用IAM则需授予obs:bucket:ListBucket权限，如果使用策略则需授予ListBucket权限。建议使用IAM进行授权，配置方式详见使用IAM自定义策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.listObjects(request:ListObjectsRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型           | 是否必选 | 描述                                                         |
| -------- | ------------------ | -------- | ------------------------------------------------------------ |
| request  | ListObjectsRequest | 必选     | 参数解释**：**获取并行文件系统内对象列表请求参数，详见ListObjectsRequest。 |

表2 ListObjectsRequest

| 参数名称     | 参数类型 | 是否必选 | 描述                                                         |
| ------------ | -------- | -------- | ------------------------------------------------------------ |
| bucketName   | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| prefix       | String   | 可选     | 参数解释：限定返回的对象名必须带有prefix前缀。约束限制：长度大于0且不超过1024的字符串。默认取值：无 |
| marker       | String   | 可选     | 参数解释：列举桶内对象列表时，指定一个标识符，从该标识符以后按对象名的字典顺序返回对象列表。约束限制：仅用于非多版本列举。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| maxKeys      | int      | 可选     | 参数解释：列举对象的最大数目，返回的对象列表将是按照字典顺序的最多前maxKeys个对象。取值范围：1~1000，当超出范围时，按照默认的1000进行处理。默认取值：1000 |
| delimiter    | String   | 可选     | 参数解释：将对象名进行分组的分隔符。如果指定了prefix，从prefix到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes；如果没有指定prefix，从对象名的首字符到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes。例如，桶中有3个对象，分别为abcd、abcde、bbcde。如果指定delimiter为d，prefix为a，abcd、abcde会被分成一组，形成一条前缀为abcd的commonPrefix；如果只指定delimiter为d，abcd、abcde会被分成一组，形成一条前缀为abcd的commonPrefix，而bbcde会被单独分成一组，形成一条前缀为bbcd的commonPrefix。对于并行文件系统，不携带此参数时默认列举是递归列举此目录下所有内容，会列举子目录。在大数据场景下（目录层级深、目录下文件多）的列举，建议设置[delimiter=/]，只列举当前目录下的内容，不列举子目录，提高列举效率。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| encodingType | String   | 可选     | 参数解释：对响应中的部分元素进行指定类型的编码。如果 delimiter、marker、prefix、nextMarker 和 objectKey 包含xml 1.0标准不支持的控制字符，可通过设置 encodingType 对响应中的 delimiter、marker、prefix（包括commonPrefixes 中的 prefix）、nextMarker 和 objectKey 进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |

#### 返回结果说明

ObsClient.listObjects返回结果如下：

表3 ObjectListing

| 参数名称        | 参数类型                                                     | 描述                                                         |
| --------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| bucketName      | String                                                       | 参数解释**：并行文件系统的并行文件系统名。约束限制：并行文件系统的名字需全局唯一，不能与已有的任何并行文件系统名称重复，包括其他用户创建的并行文件系统。并行文件系统命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名并行文件系统不会报错，创建的并行文件系统属性以第一次请求为准。默认取值：**无 |
| prefix          | String                                                       | 参数解释：对象名的前缀，与请求中的该参数对应。例如，假设您拥有以下对象：logs/day1、logs/day2、logs/day3和ExampleObject.jpg。如果您将logs/指定为前缀，将返回以字符串“logs/”开头的三个对象。如果您指定空的前缀且请求中没有其他过滤条件，将返回并行文件系统中的所有对象。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| objectSummaries | List[ObsObject](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_0506.html#obs_21_0506__table6401127151616) | 参数解释：并行文件系统内对象列表，详见ObsObject。            |
| commonPrefixes  | List<String>                                                 | 参数解释：当请求中设置了Delimiter分组字符时，返回按Delimiter分组后的对象名称前缀列表。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| truncated       | boolean                                                      | 参数解释：表明本次请求是否返回了全部结果。因为每次列举返回对象的数量上限是1000个，如果对象个数大于1000，则无法通过一次请求返回全部结果。取值范围：true：表示没有返回全部结果。false：表示已返回了全部结果。默认取值：无 |
| marker          | String                                                       | 参数解释：列举对象的起始位置，与请求中的该参数对应。列举并行文件系统内对象列表时，指定一个标识符，从该标识符以后按对象名的字典顺序返回对象列表。约束限制：仅用于非多版本列举。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| maxKeys         | int                                                          | 参数解释：列举对象的最大数目，与请求中的该参数对应。返回的对象列表将是按照字典顺序的最多前maxKeys个对象。取值范围：1~1000，当超出范围时，按照默认的1000进行处理。默认取值：1000 |
| delimiter       | String                                                       | 参数解释：对象名按照此标识符进行分组。通常与prefix参数搭配使用，如果指定了prefix，从prefix到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes；如果没有指定prefix，从对象名的首字符到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes。例如，并行文件系统中有3个对象，分别为abcd、abcde、bbcde。如果指定delimiter为d，prefix为a，abcd、abcde会被分成一组，形成一条前缀为abcd的CommonPrefixes；如果只指定delimiter为d，abcd、abcde会被分成一组，形成一条前缀为abcd的CommonPrefixes，而bbcde会被单独分成一组，形成一条前缀为bbcd的CommonPrefixes。对于并行文件系统，不携带此参数时默认列举是递归列举此目录下所有内容，会列举子目录。在大数据场景下（目录层级深、目录下文件多）的列举，建议设置[delimiter=/]，只列举当前目录下的内容，不列举子目录，提高列举效率。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| nextMarker      | String                                                       | 参数解释：下次列举对象请求的起始位置。如果本次没有返回全部结果，响应请求中将包含此字段，用于标明本次请求列举到的最后一个对象。后续请求可以指定Marker参数等于该值来列举剩余的对象。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| location        | String                                                       | 参数解释**：并行文件系统所在的区域。约束限制：该参数定义了并行文件系统将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| statusCode      | int                                                          | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object>                                          | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

表4 ObsObject

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储并行文件系统中的唯一标识。对象名是对象在并行文件系统中的完整路径，路径中不包含并行文件系统名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| bucketName    | String         | 参数解释**：并行文件系统名。约束限制：并行文件系统的名字需全局唯一，不能与已有的任何并行文件系统名称重复，包括其他用户创建的并行文件系统。并行文件系统命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名并行文件系统不会报错，创建的并行文件系统属性以第一次请求为准。默认取值：**无 |
| objectContent | InputStream    | 参数解释：获取对象的数据流。默认取值：无                     |
| owner         | Owner          | 参数解释：对象的所有者，包含对象拥有者DomainId和对象拥有者名称，详见Owner。默认取值：无。 |
| metadata      | ObjectMetadata | 参数解释：对象的元数据信息。取值范围：对象的元数据信息，详见ObjectMetadata。默认取值：无 |

表5 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表6 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表7 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以并行文件系统的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当并行文件系统设置了Website配置，可以将获取这个对象的请求重定向到并行文件系统内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到并行文件系统内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为并行文件系统根目录下的对象设置重定向，不支持为并行文件系统中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //列举并行系统对象
    var request = ListObjectsRequest("testpfsbucket")
    request.setMaxKeys(2)
    var ret = obsClient.listObjects(request)
    for (object in ret.getObjects().getOrThrow()) {
    println(object.getObjectKey())
    }
```





# 24.修改写对象(Cangjie SDK)



#### 功能说明

1. 将指定并行文件系统内的一个对象从指定位置起修改为其他内容。

#### 接口约束

- 您必须是并行文件系统拥有者或拥有修改写对象的权限，才能修改写对象。建议使用IAM或策略进行授权，如果使用IAM则需授予obs:bucket:PutObject权限，如果使用策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 目前接口仅在并行文件系统支持，普通对象并行文件系统不支持，如何创建并行文件系统请参考创建并行文件系统(Java SDK)。

#### 方法定义

obsClient.modifyObject(request:ModifyObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                        |
| -------- | ------------------- | -------- | ----------------------------------------------------------- |
| request  | ModifyObjectRequest | 必选     | 参数解释**：**修改写对象请求参数，详见ModifyObjectRequest。 |

表2 ModifyObjectRequest

| 参数名称      | 参数类型    | 是否可选 | 描述                                                         |
| ------------- | ----------- | -------- | ------------------------------------------------------------ |
| bucketName    | String      | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey     | String      | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| position      | long        | 必选     | 参数解释：修改写操作的位置。取值范围：不小于0的长整型。单位：字节。默认取值：无 |
| input         | InputStream | 可选     | 参数解释：待上传对象的数据流。默认取值：无                   |
| file          | File        | 可选     | 参数解释：待上传的本地文件。默认取值：无                     |
| encodeHeaders | boolean     | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

#### 返回结果说明

表3 ModifyObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //修改写对象
    var request = ModifyObjectRequest()
    request.setBucketName("testpfsbucket")
    request.setObjectKey("pfsTestObject2")
    request.setPosition(0)
    var str = "HELLO OBS FIRST1111"
    var byteStream = ByteArrayStream()
    byteStream.write(str.toArray())
    request.setInput(byteStream)
    var result = obsClient.modifyObject(request)

```





# 25.重命名对象(Cangjie SDK)



#### 功能说明

1. 重命名对象操作是指将指定并行文件系统内的一个对象重命名为其他对象名。

#### 接口约束

- 您必须是并行文件系统拥有者或拥有重命名文件的权限，才能重命名文件。建议使用IAM或策略进行授权，如果使用IAM则需授予obs:bucket:PutObject权限，如果使用策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 目前接口仅在并行文件系统支持，普通对象并行文件系统不支持，如何创建并行文件系统请参考创建并行文件系统(Java SDK)。

#### 方法定义

obsClient.renameObject(request:RenameObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                        |
| -------- | ------------------- | -------- | ----------------------------------------------------------- |
| request  | RenameObjectRequest | 必选     | 参数解释**：**重命名对象请求参数，详见RenameObjectRequest。 |

表2 RenameObjectRequest

| 参数名称     | 参数类型 | 是否可选 | 描述                                                         |
| ------------ | -------- | -------- | ------------------------------------------------------------ |
| bucketName   | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey    | String   | 必选     | 参数解释：原对象名称。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| newObjectKey | String   | 必选     | 参数解释：修改后的目标对象名称。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |

#### 返回结果说明

表3 RenameObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 重命名对象
    var request = RenameObjectRequest()
    request.setBucketName("testpfsbucket")
    // objectKey 为原对象的完整对象名
    request.setObjectKey("pfsTestObject1")
    // newObjectKey 为目标对象的完整对象名
    request.setNewObjectKey("newPfsObject")
    var result = obsClient.renameObject(request)
    println(result.getStatusCode())

```





# 26.截断对象(Cangjie SDK)



#### 功能说明

截断对象操作是指将指定并行文件系统内的一个对象截断到指定大小。



#### 接口约束

- 您必须是并行文件系统拥有者或拥有截断对象的权限，才能截断对象。建议使用IAM或策略进行授权，如果使用IAM则需授予obs:bucket:PutObject权限，如果使用策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 目前接口仅在并行文件系统支持，普通对象并行文件系统不支持，如何创建并行文件系统请参考创建并行文件系统(Java SDK)

#### 方法定义

obsClient.truncateObject(request:TruncateObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型              | 是否必选 | 描述                                                        |
| -------- | --------------------- | -------- | ----------------------------------------------------------- |
| request  | TruncateObjectRequest | 必选     | 参数解释**：**截断对象请求参数，详见TruncateObjectRequest。 |

表2 TruncateObjectRequest

| 参数名称   | 参数类型 | 是否可选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String   | 必选     | 参数解释：文件对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| newLength  | long     | 必选     | 参数解释**：文件截断后的大小。默认取值：**无                 |

#### 返回结果说明

表3 TruncateObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //截断对象
    var request = TruncateObjectRequest()
    request.setBucketName("testpfsbucket")
    request.setObjectKey("pfsTestObject2")
    request.setNewLength(2)
    var result = obsClient.truncateObject(request)
    println(result.getStatusCode())

```



# 27.流式上传(Cangjie SDK)

#### 功能说明

您可以将本地文件直接通过Internet上传至OBS指定的位置。待上传的文件可以是任何类型：文本文件、图片、视频等。

通过SDK的流式上传，可以上传小于5GB的文件。本章节介绍如何使用Cangjie SDK流式上传对象。流式上传使用Cangjie.io.InputStream作为对象的数据源，您可以通过ObsClient.putObject上传您的数据流到OBS。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有上传对象的权限，才能上传对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 单次上传对象大小范围是[0, 5GB]。
- 如果需要上传超过5GB的大文件，需要通过分段上传(Cangjie SDK)来分段上传。
- 推荐使用文件上传(Cangjie SDK)的形式上传本地文件，而不是文件流形式。

#### 方法定义

obsClient.putObject(request)

#### 请求参数说明

表1 请求参数列表

| 参数名**称** | 参数类型         | 是否必选 | 描述                                               |
| ------------ | ---------------- | -------- | -------------------------------------------------- |
| request      | PutObjectRequest | 必选     | 参数解释：上传对象请求参数，详见PutObjectRequest。 |

表2 PutObjectRequest

| 参数名称               | 参数类型                                        | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| metadata               | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释：创建对象时可指定的预定义访问策略，可选择的访问策略选项参见AccessControlList，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：无 |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：服务端加密头信息。详见SseKmsHeader。默认取值：无   |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：服务端加密头信息。详见SseCHeader默认取值：无       |
| input                  | Cangjie.io.InputStream                          | 可选     | 参数解释：待上传对象的数据流。默认取值：无                   |
| file                   | Cangjie.io.File                                 | 可选     | 参数解释：待上传对象的文件。默认取值：无                     |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?默认取值：无 |
| expires                | int                                             | 可选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算）。过期之后对象会被自动删除。约束说明：此字段对于每个对象支持上传时配置，也支持后期通过修改元数据接口附带头域x-obs-expires修改。取值范围：大于0的整型数，单位：天。默认取值：无 |
| progressListener       | ProgressListener                                | 可选     | 参数解释：上传进度，详见ProgressListener。                   |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表5 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表6 AccessControlList

| 参数名称  | 参数类型                | 是否必选 | 参数类型                                                     |
| --------- | ----------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                   | 可选     | 参数解释：桶所有者的信息，详见Owner。                        |
| delivered | boolean                 | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set<GrantAndPermission> | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表7 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表8 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表9 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表10 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表11 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表12 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。若有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。若有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。若有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。若有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。若有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。若有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。若有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表13 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表14 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式，对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。若默认主密钥不存在，将默认创建并使用。 |

表15 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表16 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表17 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表18 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表19 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表20 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表21 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| storageClass    | StorageClassEnum    | 参数解释：对象的存储类别。当对象存储类别是标准存储时，该值为空。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。如果桶的多版本状态为开启，则会返回对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| etag            | String              | 参数解释：对象的etag值，即Base64编码的128位MD5摘要。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //输入流上传
    var putObjectRequest = PutObjectRequest()
    var str = "hello world"
    var byteStream = ByteArrayStream()
    byteStream.write(str.toArray())
    putObjectRequest.setInput(byteStream)
    putObjectRequest.setBucketName("cangjie12")
    putObjectRequest.setObjectKey("hello")
    var obsfile = obsClient.putObject(putObjectRequest)
    println(obsfile.getObjectUrl())
    
```





# 28.文件上传(Cangjie SDK)





#### 功能说明

您可以将本地文件直接通过Internet上传至OBS指定的桶中。待上传的文件可以是任何类型。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有上传对象的权限，才能上传对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 单次上传对象大小范围是[0, 5GB]。
- 如果需要上传超过5GB的大文件，需要通过分段上传来分段上传。

#### 方法定义

obsClient.putObject(request)

#### 请求参数说明

表1 请求参数列表

| 参数名**称** | 参数类型         | 是否必选 | 描述                                               |
| ------------ | ---------------- | -------- | -------------------------------------------------- |
| request      | PutObjectRequest | 必选     | 参数解释：上传对象请求参数，详见PutObjectRequest。 |

表2 PutObjectRequest

| 参数名称               | 参数类型                                        | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| metadata               | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释：创建对象时可指定的预定义访问策略，您可选择的访问策略选项参见AccessControlList，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：无 |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：服务端加密头信息。详见SseKmsHeader。默认取值：无   |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：服务端加密头信息。详见SseCHeader。默认取值：无     |
| input                  | Cangjie.io.InputStream                          | 可选     | 参数解释：待上传对象的数据流。默认取值：无                   |
| file                   | Cangjie.io.File                                 | 可选     | 参数解释：待上传对象的文件。默认取值：无                     |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?默认取值：无 |
| expires                | int                                             | 可选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算）。过期之后对象会被自动删除。约束限制：此字段对于每个对象支持上传时配置，也支持后期通过修改元数据接口附带头域x-obs-expires修改。取值范围：大于0的整型数，单位：天。默认取值：无 |
| progressListener       | ProgressListener                                | 可选     | 参数解释：上传进度，详见ProgressListener。                   |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表4 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表5 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表6 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表7 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：以SSE-KMS方式加密对象。参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。若默认主密钥不存在，将默认创建并使用。 |

表8 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表9 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表10 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表11 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表12 AccessControlList

| 参数名称  | 参数类型                 | 是否必选 | 参数类型                                                     |
| --------- | ------------------------ | -------- | ------------------------------------------------------------ |
| owner     | Owner                    | 可选     | 参数解释：桶所有者的信息，详见Owner。                        |
| delivered | boolean                  | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set<[GrantAndPermission> | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表13 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表14 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表15 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。若有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。若有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。若有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。若有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。若有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。若有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。若有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表16 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表17 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表18 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表19 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表20 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表21 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| storageClass    | StorageClassEnum    | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。如果桶的多版本状态为开启，则会返回对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| etag            | String              | 参数解释：对象的etag值，即Base64编码的128位MD5摘要。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    //文件上传
    var path = Path("src/test/ObsTestFile.txt")
    var file = File(path, OpenOption.Open(true, false))
    var putObjectRequest = PutObjectRequest()
    putObjectRequest.setFile(file)
    putObjectRequest.setFileName("ObsTestFile.txt")
    putObjectRequest.setBucketName("cangjie12")
    putObjectRequest.setObjectKey("Obstestkey")
    var obsfile = obsClient.putObject(putObjectRequest)
    println(obsfile.getObjectUrl())
```





# 29.获取上传进度(Cangjie SDK)



#### 功能说明

获取指定对象的上传进度。

您可以通过PutObjectRequest.setProgressListener设置数据传输接口来获取上传的进度。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须拥有obs:object:PutObject权限，才能获取获取上传进度。相关授权操作可参见典型权限场景配置案例。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 支持获取上传进度的接口包括：流式上传、文件上传、上传段、追加上传和断点续传上传。
- 如果ProgressStatus.getTransferPercentage()返回-1，表明是流式上传，此时必须设置对象属性中的对象长度（Content-Length）。

#### 方法定义

PutObjectRequest.setProgressListener(progressListener)

#### 参数说明

表1 请求参数列表

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| progressListener | ProgressListener | 必选     | 参数解释：设置数据传输监听器，用于获取上传进度，详见ProgressListener。 |

表2 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                          |
| --------------- | ---------- | -------- | --------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。 |

表3 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                         |
| -------- | -------------- | -------- | -------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。 |

表4 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    var putObjectRequest = PutObjectRequest()
    //创建进度监听
    putObjectRequest.setProgressListener(PutProgressListener())
    var str = "hello world"
    var byteStream = ByteArrayStream()
    byteStream.write(str.toArray())
    putObjectRequest.setInput(byteStream)
    putObjectRequest.setBucketName("cangjie12")
    putObjectRequest.setObjectKey("hello333")
   
    
    public class PutProgressListener <: ProgressListener {
        public override func progressChanged(status: ProgressStatus) {
            // 获取上传平均速率
            println("AverageSpeed:" + status.getAverageSpeed().toString());
            // 获取上传进度百分比
            println("TransferPercentage:" + status.getTransferPercentage().toString());
        }
	}
```



# 30.创建文件夹(Cangjie SDK)



#### 功能说明

您可以在已创建的桶中新建一个文件夹，从而更方便的对存储在OBS中的数据进行分类管理。

OBS本身是没有文件夹的概念的，桶中存储的元素只有对象。创建文件夹实际上是创建了一个大小为0且对象名以“/”结尾的对象，这类对象与其他对象无任何差异，可以进行下载、删除等操作，只是OBS控制台会将这类以“/”结尾的对象以文件夹的方式展示。

#### 接口约束

- 您必须是桶拥有者或拥有上传对象的权限，才能创建文件夹。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 多级文件夹创建最后一级即可，比如src1/src2/src3/，创建src1/src2/src3/即可，无需创建src1/、src1/src2/。

#### 方法定义

obsClient.putObject(request:PutObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                   |
| -------- | ---------------- | -------- | ------------------------------------------------------ |
| request  | PutObjectRequest | 必选     | 参数解释**：**上传对象请求参数，详见PutObjectRequest。 |

表2 PutObjectRequest

| 参数名称               | 参数类型                                        | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| metadata               | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释：创建对象时可指定的预定义访问策略，可选择的访问策略选项参见AccessControlList，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：无 |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：服务端加密头信息。详见SseKmsHeader。默认取值：无   |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：服务端加密头信息。详见SseCHeader。默认取值：无     |
| input                  | java.io.InputStream                             | 可选     | 参数解释：待上传对象的数据流。默认取值：无                   |
| file                   | java.io.File                                    | 可选     | 参数解释：待上传对象的文件。默认取值：无                     |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| expires                | int                                             | 可选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算）。过期之后对象会被自动删除。约束限制：此字段对于每个对象支持上传时配置，也支持后期通过修改元数据接口附带头域x-obs-expires修改。取值范围：大于0的整型数，单位：天。默认取值：无 |
| progressListener       | ProgressListener                                | 可选     | 参数解释：上传进度，详见ProgressListener。                   |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表8 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表9 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表10 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表11 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表12 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表13 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表14 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表15 AccessControlList

| 参数名称  | 参数类型              | 是否必选 | 参数类型                                                     |
| --------- | --------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                 | 可选     | 参数解释：桶所有者的信息，详见Owner。                        |
| delivered | boolean               | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | SetGrantAndPermission | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表16 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表17 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表18 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表19 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表20 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表21 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

#### 返回结果说明

表22 PutObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| storageClass    | StorageClassEnum    | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。如果桶的多版本状态为开启，则会返回对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| etag            | String              | 参数解释：对象的etag值，即Base64编码的128位MD5摘要。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //创建文件夹
    var keySuffixWithSlash = "parent_directory/"
    var request = PutObjectRequest()
    var str = ""
    var byteStream = ByteArrayStream()
    byteStream.write(str.toArray())
    request.setBucketName("testputobject")
    request.setInput(byteStream)
    request.setObjectKey(keySuffixWithSlash)
    obsClient.putObject(request)
    // 在文件夹下创建对象
    var requestObject = PutObjectRequest()
    var strObject = "Hello OBS"
    var byteStreamObject = ByteArrayStream()
    byteStream.write(strObject.toArray())
    requestObject.setBucketName("testputobject")
    requestObject.setObjectKey(keySuffixWithSlash + "objectname")
    requestObject.setInput(byteStreamObject)
    obsClient.putObject(requestObject)
    println("putObject successfully")

```





# 31.设置对象元数据(Cangjie SDK)



#### 功能说明

您可以在上传对象时设置对象元数据。对象元数据包含对象长度、对象MIME类型、对象MD5值（用于校验）、对象存储类别、对象自定义元数据。对象元数据可以在多种上传方式下（流式上传、文件上传、分段上传），或复制对象时进行设置。

#### 接口约束

- 您必须是桶拥有者或拥有上传对象的权限，才能上传时设置对象元数据。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 一个对象可以有多个元数据，总大小不能超过8KB。
- 当前元数据名称不支持非ASCII码字符，元数据值包含非ASCII码字符时需进行Base64编码

#### 方法定义

obsClient.putObject(request:PutObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                   |
| -------- | ---------------- | -------- | ------------------------------------------------------ |
| request  | PutObjectRequest | 必选     | 参数解释**：**上传对象请求参数，详见PutObjectRequest。 |

表2 PutObjectRequest

| 参数名称               | 参数类型                                        | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| metadata               | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释：创建对象时可指定的预定义访问策略，可选择的访问策略选项参见AccessControlList，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：无 |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：服务端加密头信息。详见SseKmsHeader。默认取值：无   |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：服务端加密头信息。详见SseCHeader。默认取值：无     |
| input                  | java.io.InputStream                             | 可选     | 参数解释：待上传对象的数据流。默认取值：无                   |
| file                   | java.io.File                                    | 可选     | 参数解释：待上传对象的文件。默认取值：无                     |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| expires                | int                                             | 可选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算）。过期之后对象会被自动删除。约束限制：此字段对于每个对象支持上传时配置，也支持后期通过修改元数据接口附带头域x-obs-expires修改。取值范围：大于0的整型数，单位：天。默认取值：无 |
| progressListener       | ProgressListener                                | 可选     | 参数解释：上传进度，详见ProgressListener。                   |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表8 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表9 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表10 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表11 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表12 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表13 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表14 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表15 AccessControlList

| 参数名称  | 参数类型              | 是否必选 | 参数类型                                                     |
| --------- | --------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                 | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean               | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | SetGrantAndPermission | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表16 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表17 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表18 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表19 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表20 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表21 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

#### 返回结果说明

表22 PutObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| storageClass    | StorageClassEnum    | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。如果桶的多版本状态为开启，则会返回对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| etag            | String              | 参数解释：对象的etag值，即Base64编码的128位MD5摘要。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 设置对象元数据
    var metadata = ObjectMetadata()
    metadata.setContentLength(1024 * 1024) // 1MB
    var request = PutObjectRequest()
    var str = "test cangjie"
    var byteStream = ByteArrayStream()
    byteStream.write(str.toArray())
    request.setBucketName("testputobject")
    request.setInput(byteStream)
    request.setObjectKey("testkeyMeta")
    request.setMetadata(metadata)
    obsClient.putObject(request)
    println("putObject successfully")

```





# 32.初始化分段上传任务(Cangjie SDK)



#### 功能说明

使用分段上传方式传输数据前，必须先通知OBS初始化一个分段上传任务。该操作会返回一个OBS服务端创建的全局唯一标识（Upload ID），用于标识本次分段上传任务。您可以根据这个唯一标识来发起相关的操作，如取消分段上传任务、列举分段上传任务、列举已上传的段等。

#### 接口约束

- 您必须是桶拥有者或拥有初始化分段上传任务的权限，才能初始化分段上传任务。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 初始化上传段任务并上传一个或多个段之后，您必须合并段或取消多段上传任务，否则碎片会占用您的存储空间并产生一定的存储费用。

#### 方法定义

obsClient.initiateMultipartUpload(request:InitiateMultipartUploadRequest )

#### 请求参数说明

表1 initiateMultipartUpload请求参数列表

| 参数名称 | 参数类型                       | 是否必选 | 描述                                                         |
| -------- | ------------------------------ | -------- | ------------------------------------------------------------ |
| request  | InitiateMultipartUploadRequest | 必选     | 参数解释：初始化分段上传任务，详见InitiateMultipartUploadRequest。 |

表2 InitiateMultipartUploadRequest

| 参数名称               | 参数类型                                        | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| metadata               | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释**：创桶时可指定桶的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：服务端加密头信息。详见SseKmsHeader。默认取值：无   |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：服务端加密头信息。详见SseCHeader。默认取值：无     |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| expires                | int                                             | 可选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算）。过期之后对象会被自动删除。约束限制：此字段对于每个对象支持上传时配置，也支持后期通过修改元数据接口附带头域x-obs-expires修改。取值范围：大于0的整型数，单位：天。默认取值：无 |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表5 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表6 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表7 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表8 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表9 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表10 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表11 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表12 AccessControlList

| 参数名称  | 参数类型              | 是否必选 | 参数类型                                                     |
| --------- | --------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                 | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean               | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | SetGrantAndPermission | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表13 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表14 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表15 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表16 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表17 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表18 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

#### 返回结果

表19 返回值类型 InitiateMultipartUploadResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| uploadId        | String              | 参数解释：OBS服务端创建的全局唯一标识（Upload ID），用于标识本次分段上传任务取值范围：长度大于0且不超过32的字符串。默认取值：无 |
| bucketName      | String              | 参数解释**：分段上传任务的桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey       | String              | 参数解释：分段上传任务的对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 初始化分段上传任务
    var request = InitiateMultipartUploadRequest("testputobject", "multpartTest.txt")
    var result = obsClient.initiateMultipartUpload(request)
    var uploadId = result.getUploadId()

```





# 33.上传段(Cangjie SDK)



#### 功能说明

初始化分段上传任务后，通过分段上传任务的ID，上传段到指定桶中。除了最后一段以外，其他段的大小范围是100KB~5GB；最后一段的大小范围是0~5GB。上传的段的编号也有范围限制，其范围是1~10000。

上传段时，除了指定上传ID，还必须指定段编号。您可以选择1和10000之间的任意段编号。段编号在您正在上传的对象中唯一地标示了段及其位置。如果您使用之前上传的段的同一段编号上传新段，则之前上传的段将被覆盖。无论您何时上传段，OBS都将在其响应中返回ETag标头。对于每个段上传任务，您必须记录每个段编号和ETag值。您在后续的合并请求中需要添加这些值以完成多段上传。

#### 接口约束

- 您必须是桶拥有者或拥有上传段的权限，才能上传段。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 初始化上传段任务并上传一个或多个段之后，您必须合并段或取消多段上传任务，否则碎片会占用您的存储空间并产生一定的存储费用。
- 段任务中的partNumber是唯一的，重复上传相同partNumber的段，后一次上传会覆盖前一次上传内容。多并发上传同一对象的同一partNumber时，服务端遵循Last Write Win策略，但“Last Write”的时间定义为段元数据创建时间。为了保证数据准确性，客户端需要加锁保证同一对象的同一个段上传的并发性。同一对象的不同段并发上传不需要加锁。

#### 方法定义

obsClient.uploadPart(request:UploadPartRequest )

#### 请求参数说明

表1 uploadPart请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                              |
| -------- | ----------------- | -------- | ------------------------------------------------- |
| request  | UploadPartRequest | 必选     | 参数解释：上传段请求参数，详见UploadPartRequest。 |

表2 UploadPartRequest

| 参数名称         | 参数类型            | 是否必选 | 描述                                                         |
| ---------------- | ------------------- | -------- | ------------------------------------------------------------ |
| bucketName       | String              | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey        | String              | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| partNumber       | int                 | 必选     | 参数解释：段号。取值范围：[1,10000]，超出这个范围，OBS将返回400 Bad Request错误。默认取值：无 |
| uploadId         | String              | 必选     | 参数解释：分段上传任务的ID。任务ID可以通过初始化分段上传任务生成。例如：000001648453845DBB78F2340DD460D8。约束限制：长度为32的字符串。默认取值：无 |
| input            | java.io.InputStream | 可选     | 参数解释：待上传对象的数据流。约束限制：file为null，需要设置input字段不为空；input为null ，需要设置file字段不为空。二者需要选其一。默认取值：无 |
| file             | java.io.File        | 可选     | 参数解释：待上传对象的文件。约束限制：file为null，需要设置input字段不为空；input为null ，需要设置file字段不为空。二者必须选其一。默认取值：无 |
| offset           | long                | 可选     | 参数解释：源文件中某一分段的起始偏移大小。取值范围：非负整数，不大于待上传对象的大小，单位：字节。默认取值：0 |
| partSize         | Long                | 可选     | 参数解释：当前段的长度。约束限制：上传段接口要求除最后一段以外，其他的段大小都要大于100KB。但是上传段接口并不会立即校验上传段的大小（因为不知道是否为最后一段），只有调用合并段接口时才会校验。OBS 3.0的桶支持最小段的大小为100KB，OBS 2.0的桶支持最小段的大小为5MB。取值范围：100KB~5GB，单位：字节。默认取值：102400字节 |
| sseCHeader       | SseCHeader          | 可选     | 参数解释：服务端加密头域。详见SseCHeader。默认取值：无       |
| attachMd5        | boolean             | 可选     | 参数解释：是否自动计算待上传数据的MD5值。为了保证数据在网络传输过程中不出现错误，可以通过设置UploadPartRequest.setAttachMd5为true来让SDK自动计算每段数据的MD5值（仅在数据源为本地文件时有效），并放到Content-MD5请求头中。OBS服务端会计算上传数据的MD5值与SDK计算的MD5值比较，保证数据完整性。约束限制：attachMd5和contentMd5同时使用时，忽略attachMd5字段。取值范围：true：自动计算上传数据的MD5值。false：不自动计算上传数据的MD5值。默认取值：false |
| contentMd5       | String              | 可选     | 参数解释：待上传段数据的MD5值（经过Base64编码），是上传段数据内容的唯一标识，可以通过该值识别对象内容是否有变化。约束限制：attachMd5和contentMd5同时使用时，忽略attachMd5字段。取值范围：长度为32的字符串。默认取值：无 |
| progressListener | ProgressListener    | 可选     | 参数解释：上传进度，详见ProgressListener。                   |
| progressInterval | long                | 可选     | 参数解释上传进度反馈间隔。例子：1024 * 1024L，每上传1MB数据反馈上传进度。默认取值：100 * 1024L，单位：字节。 |
| autoClose        | boolean             | 可选     | 参数解释：上传完成后，自动关闭数据流。取值范围：true：自动关闭数据流。false：不自动关闭数据流。默认取值：true |

表3 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表4 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表5 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表6 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表7 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表8 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表9 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

#### 返回结果说明

表10 UploadPartResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| partNumber      | int                 | 参数解释：段号。取值范围：[1,10000]默认取值：无              |
| etag            | String              | 参数解释：段的Base64编码的128位MD5摘要。ETag是段内容的唯一标识，可以通过该值识别段内容是否有变化。OBS会将服务端收到段数据的ETag值（段数据的MD5值）返回给用户。比如上传段时ETag为A，下载段时ETag为B，则说明段内容发生了变化。ETag只反映变化的内容，而不是其元数据。上传的段或拷贝操作创建的段，都有唯一的ETag。约束限制：当对象是服务端加密的对象时，ETag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //上传段
    var partEtags: ArrayList<PartEtag> = ArrayList<PartEtag>()
    for (i in 0..2) {
    let partNumber = Int64(i + 1)
    var uploadPartRequest = UploadPartRequest()
    uploadPartRequest.setBucketName("testputobject")
    uploadPartRequest.setObjectKey("multpartTest.txt")
    uploadPartRequest.setUploadId(uploadId)
    //内容  todo 段最小要是100kb  除了最后一段
    let data = ObsUtil.repeat(
    "testMultipartUpload/testMultipartUpload/testMultipartUpload/testMultipartUpload/testMultipartUpload",
    10100)
    var input = ByteArrayStream()
    input.write(data.toArray())
    uploadPartRequest.setInput(input)
    uploadPartRequest.setPartNumber(partNumber)

var uploadPartResult = obsClient.uploadPart(uploadPartRequest)
println("Part#" + partNumber.toString() + " done\n")
partEtags.append(PartEtag(uploadPartResult.getEtag(), uploadPartResult.getPartNumber()))
}

```





# 34.合并段(Cangjie SDK)



#### 功能说明

如果用户上传完所有的段，就可以调用合并段接口，系统将在服务端将用户指定的段合并成一个完整的对象。在执行“合并段”操作以前，用户不能下载已经上传的数据。在合并段时需要将多段上传任务初始化时记录的附加消息头信息拷贝到对象元数据中，其处理过程和普通上传对象带这些消息头的处理过程相同。在并发合并段的情况下，仍然遵循Last Write Win策略，但“Last Write”的时间定义为段任务的初始化时间。

已经上传的段，只要没有取消对应的多段上传任务，都要占用用户的容量配额；对应的多段上传任务“合并段”操作完成后，只有指定的多段数据占用容量配额，用户上传的其他此多段任务对应的段数据如果没有包含在“合并段”操作制定的段列表中，“合并段”完成后系统将删除多余的段数据，且同时释放容量配额。

合并段时，OBS通过按升序的段编号规范化多段来创建对象。如果在初始化上传段任务中提供了任何对象元数据，则OBS会将该元数据与对象相关联。成功完成请求后，段将不再存在。合并段请求必须包括上传ID、段编号和相应的ETag值的列表。OBS响应包括可唯一地识别组合对象数据的ETag。此ETag无需成为对象数据的MD5哈希。

#### 接口约束

- 您必须是桶拥有者或拥有合并段的权限，才能合并段。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 如果上传了10个段，但合并时只选择了9个段进行合并，那么未被合并的段将会被系统自动删除，未被合并的段删除后不能恢复。在进行合并之前请使用列出已上传的段接口进行查询，仔细核对所有段，确保没有段被遗漏。

#### 方法定义

obsClient.completeMultipartUpload(request:CompleteMultipartUploadRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                       | 是否必选 | 描述                                                         |
| -------- | ------------------------------ | -------- | ------------------------------------------------------------ |
| request  | CompleteMultipartUploadRequest | 必选     | 参数解释：合并段请求参数，详见CompleteMultipartUploadRequest。 |

表2 CompleteMultipartUploadRequest

| 参数名称     | 参数类型                                                     | 是否必选 | 描述                                                         |
| ------------ | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| bucketName   | String                                                       | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey    | String                                                       | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| partEtag     | List[PartEtag](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_0617.html#obs_21_0617__table79958214518) | 必选     | 参数解释：待合并的段列表。详情参见PartEtag。                 |
| uploadId     | String                                                       | 必选     | 参数解释：分段上传任务的ID，例如：000001648453845DBB78F2340DD460D8取值范围：长度为32的字符串。默认取值：无 |
| encodingType | String                                                       | 可选     | 参数解释：对响应中的对象名objectKey进行指定类型的编码。如果objectKey包含xml 1.0标准不支持的控制字符，可通过设置该参数对响应中的objectKey进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |
| userHeaders  | HashMap<String, String>                                      | 可选     | 参数解释：用户头域列表。HashMap中第一个String代表用户头域名称，第二个String代表用户头域对应的取值。通过每个SDK设置的用户头域userHeader透传给服务端，使SDK不做处理，让后续使用更灵活。默认取值：无 |

表3 PartEtag

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| etag       | String   | 是       | 参数解释：段的ETag值。分段的Base64编码的128位MD5摘要。取值范围：长度为32的字符串。默认取值：无 |
| partNumber | Integer  | 是       | 参数解释：段号。分段号可以是不连续的。取值范围：取值范围是[1,10000]的非负整数。默认取值：无 |

#### 返回结果说明

表4 CompleteMultipartUploadResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| etag            | String              | 参数解释：对象的Base64编码的128位MD5摘要。ETag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时ETag为A，下载对象时ETag为B，则说明对象内容发生了变化。ETag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的ETag。约束限制：当对象是服务端加密的对象时，ETag值不是对象的MD5值，详情可参考合并段。取值范围：长度为32的字符串。默认取值：无 |
| bucketName      | String              | 参数解释：合并段所在的桶的桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| objectKey       | String              | 参数解释：合并段后得到的对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| location        | String              | 参数解释：合并段后得到的对象的url。例如：https://example-Bucket.obs.regions.myhuaweicloud.com/example-Object默认取值：无 |
| versionId       | String              | 参数解释：合并段后得到的对象版本号。如果桶的多版本状态为开启，则会返回对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| objectUrl       | String              | 参数解释：合并段后得到的对象的全路径。默认取值：无           |
| encodingType    | String              | 参数解释：用于指定对响应中的对象名objectKey进行指定类型的编码。如果objectKey包含xml 1.0标准不支持的控制字符，可通过设置该参数对响应中的objectKey进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 合并段
    var completeMultipartUploadRequest = CompleteMultipartUploadRequest("testputobject", "multpartTest.txt",
    uploadId, partEtags)
    var result1 = obsClient.completeMultipartUpload(completeMultipartUploadRequest)
    println("completeMultipartUpload successfully")

```





# 35.取消分段上传任务(Cangjie SDK)



#### 功能说明

通过分段上传任务的ID，取消指定桶中的分段上传任务。

您可以选择取消多段上传任务，取消多段上传任务之后无法再次使用该上传ID上传任何段。然后，OBS将释放被取消的多段上传任务中的每个段数据的所有存储。如果有多段上传已在进行中，即使您已执行中止操作，它们仍可以上传成功或失败。如果要释放所有分段使用的所有存储，必须在完成所有多段上传后再取消多段上传任务。

#### 接口约束

- 您必须是桶拥有者或拥有取消分段上传任务的权限，才能取消分段上传任务。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:AbortMultipartUpload权限，如果使用桶策略则需授予AbortMultipartUpload权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.abortMultipartUpload(request:AbortMultipartUploadRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                    | 是否必选 | 描述                                                         |
| -------- | --------------------------- | -------- | ------------------------------------------------------------ |
| request  | AbortMultipartUploadRequest | 必选     | 参数解释：取消分段请求参数，详见AbortMultipartUploadRequest。 |

表2 AbortMultipartUploadRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 桶名。参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| uploadId   | String   | 必选     | 参数解释：分段上传任务的ID，例如：000001648453845DBB78F2340DD460D8取值范围：长度为32的字符串。默认取值：无 |

#### 返回结果说明

表3 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //初始化分段上传任务
    var request = InitiateMultipartUploadRequest("testputobject", "AbortMultipart")
    var result = obsClient.initiateMultipartUpload(request)
    var uploadId = result.getUploadId()
    // 取消分段上传任务请求
    var request1 = AbortMultipartUploadRequest("testputobject", "AbortMultipart", uploadId)
    // 取消分段上传任务接口
    obsClient.abortMultipartUpload(request1)
    println("AbortMultipartUpload successfully")

```



# 36.列举已上传的段(Cangjie SDK)



#### 功能说明

通过分段上传任务的ID，列举指定桶中已上传的段。

您可以列出特定多段上传任务或所有正在进行的多段上传任务的分段。列举已上传的段操作将返回特定多段上传任务中正在进行上传的段信息，单次最多列举1000个分段。如果多段上传中的段超过1000个，您必须发送一系列列举已上传的段请求以检索所有段。请注意，返回的分段列表不包括已合并的分段。

#### 接口约束

- 您必须是桶拥有者或拥有列举已上传的段的权限，才能列举已上传的段。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:ListMultipartUploadParts权限，如果使用桶策略则需授予ListMultipartUploadParts权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.listParts(request:ListPartsRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                 |
| -------- | ---------------- | -------- | ---------------------------------------------------- |
| request  | ListPartsRequest | 必选     | 参数解释：列举上传段请求参数，详见ListPartsRequest。 |

表2 ListPartsRequest

| 参数名称         | 参数类型 | 是否必选 | 描述                                                         |
| ---------------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName       | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey        | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| uploadId         | String   | 必选     | 参数解释：分段上传任务的ID，例如：000001648453845DBB78F2340DD460D8取值范围：长度大于0且不超过32的字符串。默认取值：无 |
| maxParts         | Integer  | 可选     | 参数解释：列举已上传段的返回结果最大段数目，即分页时每一页中段数目。约束限制：如果该参数超出1000时，则按照默认的1000进行处理。取值范围：[1，1000]默认取值：1000 |
| partNumberMarker | Integer  | 可选     | 参数解释：列举已上传段的起始位置。约束限制：只有PartNumber数目大于该参数的段会被列出默认取值：无 |
| encodingType     | String   | 可选     | 参数解释：对响应中的对象名key进行指定类型的编码。如果key包含xml 1.0标准不支持的控制字符，可通过设置该参数对响应中的key进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |

#### 返回结果说明

表3 ListPartsResult

| 参数名称             | 参数类型                                                     | 描述                                                         |
| -------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| statusCode           | int                                                          | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders      | Map<String, Object>                                          | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| bucket               | String                                                       | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| key                  | String                                                       | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| uploadId             | String                                                       | 参数解释：分段上传任务的ID，例如：000001648453845DBB78F2340DD460D8取值范围：长度为32的字符串。默认取值：无 |
| initiator            | Owner                                                        | 参数解释：分段上传任务的创建者，详见Owner。默认取值：无      |
| owner                | Owner                                                        | 参数解释：和initiator相同，代表分段上传任务的创建者，详见Owner。默认取值：无 |
| storageClass         | StorageClassEnum                                             | 参数解释：分段上传的对象的存储类别。取值范围：存储类别取值范围参见StorageClassEnum。默认取值：无 |
| multipartList        | List[Multipart](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_0620.html#obs_21_0620__table796713360494) | 参数解释：已上传段信息列表，详见Multipart。默认取值：无      |
| maxParts             | Integer                                                      | 参数解释：列举段的返回结果最大段数目，与请求中的该参数对应。列举已上传段的返回结果最大段数目，即分页时每一页中段数目。约束限制：如果该参数超出取值范围时，按照默认的1000进行处理。取值范围：[1，1000]默认取值：1000 |
| isTruncated          | boolean                                                      | 参数解释：表明本次请求是否返回了全部结果。取值范围：true：表示没有返回全部结果。false：表示已返回了全部结果。默认取值：无 |
| partNumberMarker     | String                                                       | 参数解释：列举段的起始位置，与请求中的该参数对应。默认取值：无 |
| nextPartNumberMarker | String                                                       | 参数解释：下次列举段请求的起始位置。如果本次没有返回全部结果，响应请求中将包含此字段，用于标明接下来请求的partNumberMarker值。默认取值：无 |

表4 Multipart

| 参数名称     | 参数类型 | 描述                                                         |
| ------------ | -------- | ------------------------------------------------------------ |
| partNumber   | Integer  | 参数解释：段号。取值范围：取值范围是[1,10000]的非负整数。默认取值：无 |
| lastModified | Date     | 参数解释：段的最后上传时间。默认取值：无                     |
| etag         | String   | 参数解释：段的ETag值。分段的base64编码的128位MD5摘要。取值范围：长度为32的字符串。默认取值：无 |
| size         | Long     | 参数解释：段的大小。默认取值：无                             |

表5 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表6 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
	// 列举已上传的段，其中uploadId来自于initiateMultipartUpload
        var request1 = ListPartsRequest("testputobject", "testListParts.txt")
        request1.setUploadId(uploadId)
        var result1 = obsClient.listParts(request1)
        println(result1.getInitiator().getOrThrow().getId())
        println(result1.getOwner().getOrThrow().getId())
        for (part in result1.getMultipartList().getOrThrow()) {
            // 分段号，上传时候指定
            println("PartNumber:" + part.getPartNumber().toString())
            // 段数据大小
            println("Size:" + part.getSize().toString())
            // 分段的ETag值
            println("Etag:" + part.getEtag())
            // 段的最后上传时间
            println("LastModified:" + part.getLastModified().getOrThrow().toString())
        }
        println("listParts successfully")

```

# 37.列举分段上传任务(Cangjie SDK)



#### 功能说明

通过分段上传任务的ID，列举指定桶中已上传的段。

您可以列出特定多段上传任务或所有正在进行的多段上传任务的分段。列举已上传的段操作将返回特定多段上传任务中正在进行上传的段信息，单次最多列举1000个分段。如果多段上传中的段超过1000个，您必须发送一系列列举已上传的段请求以检索所有段。请注意，返回的分段列表不包括已合并的分段。

#### 接口约束

- 您必须是桶拥有者或拥有列举已上传的段的权限，才能列举已上传的段。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:ListMultipartUploadParts权限，如果使用桶策略则需授予ListMultipartUploadParts权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.listParts(request:ListPartsRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                 |
| -------- | ---------------- | -------- | ---------------------------------------------------- |
| request  | ListPartsRequest | 必选     | 参数解释：列举上传段请求参数，详见ListPartsRequest。 |

表2 ListPartsRequest

| 参数名称         | 参数类型 | 是否必选 | 描述                                                         |
| ---------------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName       | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey        | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| uploadId         | String   | 必选     | 参数解释：分段上传任务的ID，例如：000001648453845DBB78F2340DD460D8取值范围：长度大于0且不超过32的字符串。默认取值：无 |
| maxParts         | Integer  | 可选     | 参数解释：列举已上传段的返回结果最大段数目，即分页时每一页中段数目。约束限制：如果该参数超出1000时，则按照默认的1000进行处理。取值范围：[1，1000]默认取值：1000 |
| partNumberMarker | Integer  | 可选     | 参数解释：列举已上传段的起始位置。约束限制：只有PartNumber数目大于该参数的段会被列出默认取值：无 |
| encodingType     | String   | 可选     | 参数解释：对响应中的对象名key进行指定类型的编码。如果key包含xml 1.0标准不支持的控制字符，可通过设置该参数对响应中的key进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |

#### 返回结果说明

表3 ListPartsResult

| 参数名称             | 参数类型            | 描述                                                         |
| -------------------- | ------------------- | ------------------------------------------------------------ |
| statusCode           | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders      | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| bucket               | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| key                  | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| uploadId             | String              | 参数解释：分段上传任务的ID，例如：000001648453845DBB78F2340DD460D8取值范围：长度为32的字符串。默认取值：无 |
| initiator            | Owner               | 参数解释：分段上传任务的创建者，详见Owner。默认取值：无      |
| owner                | Owner               | 参数解释：和initiator相同，代表分段上传任务的创建者，详见Owner。默认取值：无 |
| storageClass         | StorageClassEnum    | 参数解释：分段上传的对象的存储类别。取值范围：存储类别取值范围参见StorageClassEnum。默认取值：无 |
| multipartList        | ListMultipart       | 参数解释：已上传段信息列表，详见Multipart。默认取值：无      |
| maxParts             | Integer             | 参数解释：列举段的返回结果最大段数目，与请求中的该参数对应。列举已上传段的返回结果最大段数目，即分页时每一页中段数目。约束限制：如果该参数超出取值范围时，按照默认的1000进行处理。取值范围：[1，1000]默认取值：1000 |
| isTruncated          | boolean             | 参数解释：表明本次请求是否返回了全部结果。取值范围：true：表示没有返回全部结果。false：表示已返回了全部结果。默认取值：无 |
| partNumberMarker     | String              | 参数解释：列举段的起始位置，与请求中的该参数对应。默认取值：无 |
| nextPartNumberMarker | String              | 参数解释：下次列举段请求的起始位置。如果本次没有返回全部结果，响应请求中将包含此字段，用于标明接下来请求的partNumberMarker值。默认取值：无 |

表4 Multipart

| 参数名称     | 参数类型 | 描述                                                         |
| ------------ | -------- | ------------------------------------------------------------ |
| partNumber   | Integer  | 参数解释：段号。取值范围：取值范围是[1,10000]的非负整数。默认取值：无 |
| lastModified | Date     | 参数解释：段的最后上传时间。默认取值：无                     |
| etag         | String   | 参数解释：段的ETag值。分段的base64编码的128位MD5摘要。取值范围：长度为32的字符串。默认取值：无 |
| size         | Long     | 参数解释：段的大小。默认取值：无                             |

表5 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表6 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    var request1 = InitiateMultipartUploadRequest("testputobject", "testListMultipartUploads")
    obsClient.initiateMultipartUpload(request1)
    //列举分段上传任务
    var request = ListMultipartUploadsRequest("testputobject")
    var result = obsClient.listMultipartUploads(request)
    for (upload in result.getMultipartTaskList().getOrThrow()) {
    println("UploadId:" + upload.getUploadId())
    println("ObjectKey:" + upload.getObjectKey())
    println("InitiatedDate:" + upload.getInitiatedDate().getOrThrow().toString())
    }
    println("ListMultipartUploads successfully")

```



# 38.设置对象生命周期(Cangjie SDK)



#### 功能说明

OBS支持用户配置指定的规则，实现定时删除桶中的对象或者定时转换对象的存储类别，从而节省存储费用，更多生命周期相关信息请参见生命周期管理。此接口设置的对象过期时间，其优先级高于桶生命周期规则。

上传对象或者初始化分段上传任务时，您可以直接指定对象的过期时间。

#### 接口约束

- 单个桶的生命周期规则条数没有限制，但一个桶中所有生命周期规则的XML描述总大小不能超过20KB。
- 您最多可以在一个并行文件系统下配置20条生命周期管理规则，超过20条将提示不支持。
- 您必须是桶拥有者或拥有设置桶的生命周期配置的权限，才能设置桶的生命周配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutLifecycleConfiguration权限，如果使用桶策略则需授予PutLifecycleConfiguration权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 此接口仅支持设置以天为单位的对象过期时间，过期后的对象会被OBS服务端自动清理。

#### 方法定义

obsClient.putObject(request:PutObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名**称** | 参数类型         | 是否必选 | 描述                                                   |
| ------------ | ---------------- | -------- | ------------------------------------------------------ |
| request      | PutObjectRequest | 必选     | 参数解释**：**上传对象请求参数，详见PutObjectRequest。 |

表2 PutObjectRequest

| 参数名称               | 参数类型                                        | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| metadata               | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释**：创桶时可指定桶的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：SSE-KMS服务端加密头信息。详见SseKmsHeader。默认取值：无 |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：SSE-C服务端加密头信息。详见SseCHeader。默认取值：无 |
| input                  | java.io.InputStream                             | 可选     | 参数解释：待上传对象的数据流。默认取值：无                   |
| file                   | java.io.File                                    | 可选     | 参数解释：待上传对象的文件。默认取值：无                     |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| expires                | int                                             | 可选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算）。过期之后对象会被自动删除。约束限制：此字段对于每个对象支持上传时配置，也支持后期通过修改元数据接口附带头域x-obs-expires修改。对象生命周期到期以后，对象将会永久删除，无法恢复。取值范围：大于0的整型数，单位：天。默认取值：无 |
| progressListener       | ProgressListener                                | 可选     | 参数解释：上传进度，详见ProgressListener。                   |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表8 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表9 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表10 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表11 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表12 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表13 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表14 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。约束限制：归档存储不支持多AZ，因此不支持使用生命周期的存储类别转换功能，将多AZ的桶或对象转化为归档存储。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表15 AccessControlList

| 参数名称  | 参数类型                                                     | 是否必选 | 参数类型                                                     |
| --------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| owner     | Owner                                                        | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean                                                      | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set[GrantAndPermission](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_0608.html#obs_21_0608__table1966620295123) | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表16 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表17 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表18 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表19 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表20 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表21 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

#### 返回结果说明

表22 PutObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| storageClass    | StorageClassEnum    | 参数解释：对象的存储类别，当对象存储类别是标准存储时，该值为空。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。如果桶的多版本状态为开启，则会返回对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| etag            | String              | 参数解释：对象的etag值，即Base64编码的128位MD5摘要。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //设置对象生命周期
    var request = PutObjectRequest()
    var str = "test cangjie"
    var byteStream = ByteArrayStream()
    byteStream.write(str.toArray())
    request.setBucketName("testputobject")
    request.setInput(byteStream)
    request.setObjectKey("testkeyexpires")
    // 上传对象时，设置对象30天后过期
    request.setExpires(30)
    obsClient.putObject(request)
    println("putObject successfully")

```



# 39.追加上传(Cangjie SDK)



#### 功能说明

1. 您可以根据需要上传文件或者文件夹至已有的OBS桶。待上传的文件可以是任何类型：文本文件、图片、视频等。
2. 追加对象可以实现在桶中指定的对象尾直接追加上传数据，不存在相同名称的对象则创建新对象。每次追加上传都会更新该对象的最后修改时间。
3. 每次追加上传成功后，可通过AppendObjectResult.getNextPosition获取下次追加上传的位置；或者通过ObsClient.getObjectMetadata接口获取下次追加上传的位置。

#### 接口约束

- 您必须是桶拥有者或拥有上传对象的权限，才能上传对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 每次追加上传的长度不能超过单次上传长度上限5G的限制。
- 每个Appendable对象追加写次数最多为10000次，如果对象追加写次数超过10000次，OBS返回409 Conflict，错误码为ObjectNotAppendable。
- 如果对象存储类别为COLD（归档存储），则不能调用该接口。
- 如果桶设置了跨区域复制配置，则不能调用该接口。
- 并行文件系统不支持追加写对象。
- ObsClient.putObject上传的对象可覆盖ObsClient.appendObject上传的对象，覆盖后对象变为普通对象，不可再进行追加上传。
- 对已有对象进行追加上传，要求对象必须为可追加上传的对象，否则将抛出异常（HTTP状态码为409）。判断对象是否可追加上传可通过获取对象元数据查询。

#### 方法定义

obsClient.appendObject(request:AppendObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                         |
| -------- | ------------------- | -------- | ------------------------------------------------------------ |
| request  | AppendObjectRequest | 必选     | 参数解释**：**追加上传对象请求参数，详见AppendObjectRequest。 |

表2 AppendObjectRequest

| 参数名称               | 参数类型                                        | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| metadata               | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释**：创桶时可指定桶的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：服务端加密头信息。详见SseKmsHeader。约束限制：服务端加密SSE-KMS方式，有且只有第一次上传且桶内不存在同名对象时，才设置诸如x-obs-server-side-encryption之类的请求Header，后续追加上传不携带。默认取值：无 |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：服务端加密头信息。详见SseCHeader。约束限制：服务端加密SSE-C方式，那么追加上传和初始化段一样，设置诸如x-obs-server-side-encryption之类的请求Header，后续追加上传也必须携带。默认取值：无 |
| input                  | java.io.InputStream                             | 可选     | 参数解释：待上传对象的数据流。默认取值：无                   |
| file                   | java.io.File                                    | 可选     | 参数解释：待上传对象的文件。默认取值：无                     |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?默认取值：无 |
| expires                | int                                             | 可选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算），单位是天。过期之后对象会被自动删除。约束限制：此字段对于每个对象支持上传时配置，也支持后期通过修改元数据接口附带头域x-obs-expires修改。取值范围：大于0的整型数，单位：天。默认取值：无 |
| progressListener       | ProgressListener                                | 可选     | 参数解释：上传进度，详见ProgressListener                     |
| position               | long                                            | 必选     | 参数解释：追加写位置。约束限制：需要追加写的对象首次上传时就必须指定position为0，下次追加需要填写的position会在服务端本次上传成功返回消息的头域x-obs-next-append-position中携带。默认取值：无 |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表8 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表9 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表10 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表11 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表12 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表13 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表14 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表15 AccessControlList

| 参数名称  | 参数类型                                                     | 是否必选 | 参数类型                                                     |
| --------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| owner     | Owner                                                        | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean                                                      | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set[GrantAndPermission](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_0609.html#obs_21_0609__table1966620295123) | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表16 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表17 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表18 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表19 GranteeInterface

| 参数名称         | 描述                                                         |
| ---------------- | ------------------------------------------------------------ |
| CanonicalGrantee | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表20 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表21 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

#### 返回结果说明

表22 AppendObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| etag            | String              | 参数解释：etag值即Base64编码的128位MD5摘要，追加上传返回的etag是追加数据内容的etag，不是完整对象的etag。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| storageClass    | StorageClassEnum    | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| nextPosition    | long                | 参数解释：下一次请求应该提供的position，即追加上传的位置。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 第一次追加上传
    var request = AppendObjectRequest()
    request.setBucketName("testputobject")
    request.setObjectKey("appendTest")
    //追加的位置,对象首次上传必须是0
    request.setPosition(0)
    var input1 = ByteArrayStream()
    input1.write("Hello OBS".toArray())
    request.setInput(input1)
    var result = obsClient.appendObject(request)
    // 第二次追加上传
    request.setPosition(result.getNextPosition())
    var input2 = ByteArrayStream()
    input2.write("Hello OBS Again".toArray())
    request.setInput(input2)
    result = obsClient.appendObject(request)
    result.getBucketName()
    result.getObjectKey()
    result.getObjectStorageClass()
    result.getObjectUrl()
    println("appendObject successfully")
    println("NextPosition:" + result.getNextPosition().toString())
    println("Etag:" + result.getEtag())
    // 通过获取对象属性接口获取下次追加上传的位置

var metadata = obsClient.getObjectMetadata(GetObjectMetadataRequest("testputobject", "appendTest"))
println("NextPosition from metadata:" + metadata.getNextPosition().toString())

```

# 40.断点续传上传(Cangjie SDK)



#### 功能说明

对分段上传的封装和加强，解决上传大文件时由于网络不稳定或程序崩溃导致上传失败的问题。其原理是将待上传的文件分成若干个分段分别上传，并实时地将每段上传结果统一记录在checkpoint文件中，仅当所有分段都上传成功时返回上传成功的结果，否则返回错误信息提醒用户再次调用接口进行重新上传（重新上传时因为有checkpoint文件记录当前的上传进度，避免重新上传所有分段，从而节省资源提高效率）。

#### 接口约束

- 您必须是桶拥有者或拥有上传对象的权限，才能上传对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 断点续传上传接口传入的文件大小至少要100K以上。
- 使用SDK的断点续传接口时，必须开启断点续传选项后才能在进程再次进入时读取上一次上传的进度。

#### 方法定义

obsClient.uploadFile(request:UploadFileRequest )

#### 请求参数说明

表1 uploadFile请求参数

| 参数    | 类型              | 是否必选 | 描述                                                    |
| ------- | ----------------- | -------- | ------------------------------------------------------- |
| request | UploadFileRequest | 是       | 参数解释**：**上传对象请求参数，详见UploadFileRequest。 |

表2 UploadFileRequest

| 参数                   | 类型                                            | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| objectMetadata         | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释**：创桶时可指定桶的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：服务端加密头信息。详见SseKmsHeader。默认取值：无   |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：服务端加密头信息。详见SseCHeader。默认取值：无     |
| enableCheckpoint       | boolean                                         | 可选     | 参数解释：是否开启断点续传模式。取值范围：true：开启断点续传模式。false：关闭断点续传模式。默认取值：false |
| checkpointFile         | String                                          | 可选     | 参数解释：断点续传过程中，会生成一个进度记录文件，文件中会记录段的上传进度和段的相关信息。checkpointFile参数为该记录文件的文件路径。约束限制：仅在断点续传模式下有效。默认取值：当该值为空时，默认为待上传的本地文件的同级目录。 |
| uploadFile             | String                                          | 必选     | 参数解释：待上传文件或文件夹的完整路径，如aa/bb.txt，或aa/。默认取值：无 |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?默认取值：无 |
| progressListener       | ProgressListener                                | 可选     | 参数解释：设置数据传输监听器，用于获取上传进度。详见ProgressListener |
| partSize               | long                                            | 可选     | 参数解释：分段大小。取值范围：100KB~5GB，单位：字节。默认取值：9MB |
| taskNum                | int                                             | 可选     | 参数解释：分段上传时的最大并发数。取值范围：1~10000，单位：个。默认取值：1，即不设置则默认单任务上传。 |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表8 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表9 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表10 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表11 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表12 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表13 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表14 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表15 AccessControlList

| 参数名称  | 参数类型                                                     | 是否必选 | 参数类型                                                     |
| --------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| owner     | Owner                                                        | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean                                                      | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set[GrantAndPermission](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_0611.html#obs_21_0611__table1966620295123) | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表16 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表17 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表18 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表19 GranteeInterface

| 参数名称         | 描述                                                         |
| ---------------- | ------------------------------------------------------------ |
| CanonicalGrantee | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表20 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表21 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

#### 返回结果说明

表22 CompleteMultipartUploadResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| etag            | String              | 参数解释：对象的etag值，即Base64编码的128位MD5摘要。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。如果桶的多版本状态为开启，则会返回对象的版本号。取值范围：长度为32的字符串。默认取值：无 |

#### 返回结果说明

表4 TemporarySignatureResponse

| 参数名称                   | 参数类型            | 描述                                                         |
| -------------------------- | ------------------- | ------------------------------------------------------------ |
| signedUrl                  | String              | 参数解释：带授权信息的URL。默认取值：无                      |
| actualSignedRequestHeaders | Map<String, String> | 参数解释：通过带授权信息的URL发起请求时实际应携带的头域。头域列表Map中第一个String为请求头域的名称，第二个String为对应请求头域名称的取值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //断点上传
    var request: UploadFileRequest = UploadFileRequest("testputobject", "breakpoint.txt")
    // 设置待上传的本地文件，localfile为待上传的本地文件路径，需要指定到具体带文件后缀的文件名
    request.setUploadFile("src/obstest/breakpoint.txt")
    // 设置分段上传时的最大并发数
    request.setTaskNum(5)
    // 设置分段大小为100kb
    request.setPartSize(10 * 1024)
    // 开启断点续传模式
    request.setEnableCheckpoint(true)
    // 进行断点续传上传
    var result: CompleteMultipartUploadResult = UploadResumableClient(obsClient).uploadFileResume(request)

```

# 41.基于表单上传(Cangjie SDK)



#### 功能说明

基于表单上传是使用HTML表单形式上传对象到指定桶中，对象最大不能超过5GB。

您可以通过ObsClient.createPostSignature生成基于表单上传的请求参数。使用代码模拟表单上传的完整代码示例，参见PostObjectSample。您也可以通过如下步骤进行表单上传：

1. 使用ObsClient.createPostSignature生成用于鉴权的请求参数。
2. 准备表单HTML页面。
3. 将生成的请求参数填入HTML页面。
4. 选择本地文件，进行表单上传。

#### 接口约束

- 您必须是桶拥有者或拥有上传对象的权限，才能上传对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- HTML表单中的policy，signature的值均是从ObsClient.createPostSignature的返回结果中获取。
- 上传对象 contentType字段需要手动修改为对应的Content-Type值。
- 在设置对象ACL权限时，HTML表单中的acl取值参见 OBS预定义的权限控制策略。
- 您可以直接下载表单HTML示例PostDemo。

#### 方法定义

obsClient.createPostSignature(request:PostSignatureRequest )

#### 请求参数说明

表1 createPostSignature请求参数

| 参数    | 类型                 | 是否必选 | 描述                                                         |
| ------- | -------------------- | -------- | ------------------------------------------------------------ |
| request | PostSignatureRequest | 是       | 参数解释**：**基于表单上传请求参数，详见PostSignatureRequest。 |

表2 PostSignatureRequest

| 参数        | 类型                | 是否必选 | 描述                                                         |
| ----------- | ------------------- | -------- | ------------------------------------------------------------ |
| bucketName  | String              | 可选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey   | String              | 可选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| requestDate | Date                | 可选     | 参数解释：发起请求的时间。默认取值：无                       |
| expiryDate  | Date                | 可选     | 参数解释：有效截止日期。默认取值：无                         |
| expires     | long                | 可选     | 参数解释：表单上传鉴权的过期时间。取值范围：大于0的整型数。单位：秒。默认取值：300 |
| conditions  | List<String>        | 可选     | 参数解释：设置表单限制条件，如果设置了该值，将直接使用该值计算policy而忽略请求的表单参数中的设置。默认取值：无 |
| formParams  | Map<String, Object> | 可选     | 参数解释：请求的表单参数。参数列表Map中String为请求时的表单参数名称，Object为对应表单参数名称的取值。默认取值：无 |

#### 返回结果说明

表3 PostSignatureResponse

| 参数名称     | 参数类型 | 描述                                                         |
| ------------ | -------- | ------------------------------------------------------------ |
| OriginPolicy | String   | 参数解释：Policy未经过Base64之前的值，仅用于校验。示例如下：{"expiration":"2023-09-12T12:52:59Z","conditions":[{"content-type":"text/plain"},{"bucket":"examplebucket"},{"key":"example/objectname"},]}"默认取值：无 |
| Policy       | String   | 参数解释：表单中的policy，已经Base64之后的值。示例如下：eyJleHBpcmF0aW9uIjoiMjAyMy0wOS0xMlQxMjo1Mjo1OVoiLCJjb25kaXRpb25zIjpbeyJjb250ZW50LXR5cGUiOiJ0ZXh0L3BsYWluIn0seyJidWNrZXQiOiJleGFtcGxlYnVja2V0In0seyJrZXkiOiJleGFtcGxlL29iamVjdG5hbWUifSxdfQ==默认取值：无 |
| Signature    | String   | 参数解释：表单中的signature。示例如下：g0jQr4v9VWd1Q2FOFDG6LGfV9Cw=默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 生成基于表单上传的请求
        var request = PostSignatureRequest()
        // 设置表单参数
        var formParams = HashMap<String, Any>()
        // 设置对象访问权限为公共读
        formParams.put("x-obs-acl", "public-read")
        // 设置对象MIME类型
        formParams.put("content-type", "text/plain")
        request.setFormParams(formParams)
        // 设置表单上传请求有效期，单位：秒
        request.setExpires(3600)
        var response = obsClient.createPostSignatureResponse(request)
        println("createPostSignature successfully")
        // 获取表单上传请求参数
        println("Policy:" + response.getPolicy())
        println("Signature:" + response.getSignature())

```





# 42.流式下载(Cangjie SDK)

#### 功能说明

您可以根据需要将存储在OBS中的对象通过ObsClient.getObject接口进行流式下载。ObsClient.getObject返回的ObsObject实例包含对象所在的桶、对象名、对象属性、对象输入流等内容，同时可以通过操作对象输入流将对象的内容读取到本地文件或者内存中。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有下载对象的权限，才能下载对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 对于存储类别为归档存储的对象，需要确认对象的状态为“已恢复”才能对其进行下载。
- ObsObject.getObjectContent获取的对象输入流一定要显式关闭，否则会造成资源泄露。

#### 方法定义

obsClient.getObject(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                   |
| -------- | ---------------- | -------- | ------------------------------------------------------ |
| request  | GetObjectRequest | 必选     | 参数解释：桶下载对象时请求参数，详见GetObjectRequest。 |

表2 GetObjectRequest

| 参数名称          | 参数类型               | 是否必选 | 描述                                                         |
| ----------------- | ---------------------- | -------- | ------------------------------------------------------------ |
| bucketName        | String                 | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey         | String                 | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId         | String                 | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| imageProcess      | String                 | 可选     | 参数解释：图片处理参数，描述针对对象的图片处理命令或处理样式。例如表示对图片依次进行缩放、旋转，取值：image/resize,m_fixed,w_100,h_100/rotate,90。取值范围：命令方式：image/命令参数。样式方式：style/样式名称。详细参数说明参见处理图片。默认取值：若不输入处理命令，将返回原图。 |
| rangeStart        | Long                   | 可选     | 参数解释：指定下载对象的起始位置。取值范围：非负整数。默认取值：无 |
| rangeEnd          | Long                   | 可选     | 参数解释：指定下载对象的结束位置。约束限制：如果该值大于对象长度-1，实际仍取对象长度-1。默认取值：无 |
| ifMatchTag        | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| ifNoneMatchTag    | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值不相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| IfModifiedSince   | Date                   | 可选     | 参数解释：如果对象的修改时间晚于该参数值指定的时间，则返回对象内容，否则返回错误。默认取值：无 |
| IfUnmodifiedSince | Date                   | 可选     | 参数解释：如果对象的修改时间早于该参数值指定的时间，则返回对象内容，否则返回错误。默认取值：无 |
| sseCHeader        | SseCHeader             | 可选     | 参数解释：服务端解密头信息，详见SseCHeader。                 |
| replaceMetadata   | ObjectRepleaceMetadata | 可选     | 参数解释：指定OBS返回请求的相关信息，详见ObjectRepleaceMetadata。 |
| progressListener  | ProgressListener       | 可选     | 参数解释：设置数据传输监听器，用于获取下载进度，详见ProgressListener。 |
| encodeHeaders     | boolean                | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ObjectRepleaceMetadata

| 参数名称           | 参数类型 | 是否必选 | 描述                                                         |
| ------------------ | -------- | -------- | ------------------------------------------------------------ |
| contentType        | String   | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：无 |
| contentLanguage    | String   | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires            | String   | 可选     | 参数解释：响应中的Expires头。指定对象被下载时的网页的缓存过期时间。默认取值：无 |
| cacheControl       | String   | 可选     | 参数解释：响应中的Cache-Control头，指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentDisposition | String   | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示或在访问时弹出文件下载对话框。默认取值：无 |
| contentEncoding    | String   | 可选     | 参数解释：响应中的Content-Encoding头。指定对象被下载时的内容编码格式。默认取值：无 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表8 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表9 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表10 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表11 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表12 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

#### 返回结果说明

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| bucketName    | String         | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| owner         | Owner          | 参数解释：所有者，详见Owner。                                |
| metadata      | ObjectMetadata | 参数解释：对象元数据，详见ObjectMetadata。                   |
| objectContent | InputStream    | 参数解释：对象数据流。默认取值：无                           |

#### 代码示例

```
// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    var getObjectRequest = GetObjectRequest()
    getObjectRequest.setBucketName("cangjie12")
    getObjectRequest.setObjectKey("Obstestkey1")
    var obsobject = obsClient.getObject(getObjectRequest)
    var input = obsobject.getInputStream().getOrThrow()
    let output = ByteArrayStream()
    IOUtils.copyToStream(input, output)
    println(output.bytes().toString())
    println(String.fromUtf8(output.bytes()))  
```





# 43.范围下载(Cangjie SDK)

#### 功能说明

如果只需要下载对象的其中一部分数据，可以使用范围下载，下载指定范围的数据。如果指定的下载范围是0~1000，则返回第1到第1001个字节的数据，共1001字节的数据。如果指定的范围无效，则返回整个对象的数据。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有下载对象的权限，才能下载对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 对于存储类别为归档存储的对象，需要确认对象的状态为“已恢复”才能对其进行下载。
- 如果指定的范围无效（比如开始位置、结束位置为负数，开始位置大于结束位置），接口会抛异常，如果指定范围有效且结束位置大于文件大小，则返回整个对象。

#### 方法定义

obsClient.getObject(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                   |
| -------- | ---------------- | -------- | ------------------------------------------------------ |
| request  | GetObjectRequest | 必选     | 参数解释：桶下载对象时请求参数，详见GetObjectRequest。 |

表2 GetObjectRequest

| 参数名称          | 参数类型               | 是否必选 | 描述                                                         |
| ----------------- | ---------------------- | -------- | ------------------------------------------------------------ |
| bucketName        | String                 | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey         | String                 | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId         | String                 | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| imageProcess      | String                 | 可选     | 参数解释：图片处理参数，描述针对对象的图片处理命令或处理样式。例如表示对图片依次进行缩放、旋转，取值：image/resize,m_fixed,w_100,h_100/rotate,90。取值范围：命令方式：image/命令参数。样式方式：style/样式名称。详细参数说明参见处理图片。默认取值：若不输入处理命令，将返回原图。 |
| rangeStart        | Long                   | 可选     | 参数解释：指定下载对象的起始位置。取值范围：非负整数。默认取值：无 |
| rangeEnd          | Long                   | 可选     | 参数解释：指定下载对象的结束位置。约束限制：如果该值大于对象长度-1，实际仍取对象长度-1。默认取值：无 |
| ifMatchTag        | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| ifNoneMatchTag    | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值不相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| IfModifiedSince   | Date                   | 可选     | 参数解释：如果对象的修改时间晚于该参数值指定的时间，则返回对象内容，否则返回错误。默认取值：无 |
| IfUnmodifiedSince | Date                   | 可选     | 参数解释：如果对象的修改时间早于该参数值指定的时间，则返回对象内容，否则返回错误。默认取值：无 |
| sseCHeader        | SseCHeader             | 可选     | 参数解释：服务端解密头信息，详见SseCHeader。                 |
| replaceMetadata   | ObjectRepleaceMetadata | 可选     | 参数解释：指定OBS返回请求的相关信息，详见ObjectRepleaceMetadata。 |
| progressListener  | ProgressListener       | 可选     | 参数解释：设置数据传输监听器，用于获取下载进度，详见ProgressListener。 |
| encodeHeaders     | boolean                | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ObjectRepleaceMetadata

| 参数名称           | 参数类型 | 是否必选 | 描述                                                         |
| ------------------ | -------- | -------- | ------------------------------------------------------------ |
| contentType        | String   | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：无 |
| contentLanguage    | String   | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires            | String   | 可选     | 参数解释：响应中的Expires头。指定对象被下载时的网页的缓存过期时间。默认取值：无 |
| cacheControl       | String   | 可选     | 参数解释：响应中的Cache-Control头，指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentDisposition | String   | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示或在访问时弹出文件下载对话框。默认取值：无 |
| contentEncoding    | String   | 可选     | 参数解释：响应中的Content-Encoding头。指定对象被下载时的内容编码格式。默认取值：无 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表8 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表9 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表10 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表11 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表12 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

#### 返回结果说明

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| bucketName    | String         | 参数解释：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| owner         | Owner          | 参数解释：所有者，详见Owner。                                |
| metadata      | ObjectMetadata | 参数解释：对象元数据，详见ObjectMetadata。                   |
| objectContent | InputStream    | 参数解释：对象数据流。默认取值：无                           |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint
    var getObjectRequest = GetObjectRequest()
    getObjectRequest.rangeStart = 0
    getObjectRequest.rangeEnd = 10
    getObjectRequest.setBucketName("cangjie12")
    getObjectRequest.setObjectKey("Obstestkey1")
    var obsobject = obsClient.getObject(getObjectRequest)
    var input = obsobject.getInputStream().getOrThrow()
    let output = ByteArrayStream()
    IOUtils.copyToStream(input, output)
    println(output.bytes().toString())
    println(String.fromUtf8(output.bytes())) 
```

# 44.获取下载进度(Cangjie SDK)

#### 功能说明

获取指定对象的下载进度。

您可以通过GetObjectRequest.setProgressInterval设置数据传输接口来获取下载的进度。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有下载对象的权限，才能获取获取下载进度。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 支持获取下载进度的接口包括：流式下载、范围下载和断点续传下载。

#### 方法定义

GetObjectRequest.setProgressListener(progressListener)

#### 参数说明

表1 请求参数列表

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| progressListener | ProgressListener | 必选     | 参数解释：设置数据传输监听器，用于获取下载进度，详见ProgressListener。 |

表2 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                          |
| --------------- | ---------- | -------- | --------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。 |

表3 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                          |
| -------- | -------------- | -------- | --------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据.，详见ProgressStatus。 |

表4 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
       var getObjectRequest = GetObjectRequest()
    getObjectRequest.setProgressListener(PutProgressListener())
    getObjectRequest.setBucketName("cangjie12")
    getObjectRequest.setObjectKey("testkey")
    var obsobject = obsClient.getObject(getObjectRequest)
    
    
    public class PutProgressListener <: ProgressListener {
        public override func progressChanged(status: ProgressStatus) {
            // 获取上传平均速率
            println("AverageSpeed:" + status.getAverageSpeed().toString());
            // 获取上传进度百分比
            println("TransferPercentage:" + status.getTransferPercentage().toString());
        }
	}
    
    
```



# 45.重写响应头(Cangjie SDK)



#### 功能说明

下载对象时，可以重写HTTP/HTTPS中部分响应头的信息：Content-Type、Content-Language、Expires、Cache-Control、Content-Disposition、Content-Encoding。

#### 接口约束

- 您必须是桶拥有者或拥有下载对象的权限，才能下载对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getObject(request:GetObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                         |
| -------- | ---------------- | -------- | ------------------------------------------------------------ |
| request  | GetObjectRequest | 必选     | 参数解释**：**获取桶下载对象的请求参数，详见GetObjectRequest。 |

表2 GetObjectRequest

| 参数名称          | 参数类型               | 是否必选 | 描述                                                         |
| ----------------- | ---------------------- | -------- | ------------------------------------------------------------ |
| bucketName        | String                 | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey         | String                 | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId         | String                 | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| imageProcess      | String                 | 可选     | 参数解释：图片处理参数，描述针对对象的图片处理命令或处理样式。例如表示对图片依次进行缩放、旋转，取值：image/resize,m_fixed,w_100,h_100/rotate,90。取值范围：命令方式：image/命令参数。样式方式：style/样式名称。详细参数说明参见处理图片。默认取值：如果不输入处理命令，将返回原图。 |
| rangeStart        | Long                   | 可选     | 参数解释：指定下载对象的起始位置。取值范围：非负整数。默认取值：无 |
| rangeEnd          | Long                   | 可选     | 参数解释：指定下载对象的结束位置。约束限制：如果该值大于对象长度-1，实际仍取对象长度-1。默认取值：无 |
| ifMatchTag        | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| ifNoneMatchTag    | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值不相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| IfModifiedSince   | Date                   | 可选     | 参数解释：如果对象在指定的时间后有修改，则返回对象内容，否则返回错误。默认取值：无 |
| IfUnmodifiedSince | Date                   | 可选     | 参数解释：如果对象在指定的时间后没有修改，则返回对象内容，否则返回错误。默认取值：无 |
| sseCHeader        | SseCHeader             | 可选     | 参数解释：服务端解密头信息，详见SseCHeader。                 |
| replaceMetadata   | ObjectRepleaceMetadata | 可选     | 参数解释：指定OBS返回请求的相关信息，详见ObjectRepleaceMetadata。 |
| progressListener  | ProgressListener       | 可选     | 参数解释：设置数据传输监听器，用于获取下载进度，详见ProgressListener。 |

表3 ObjectRepleaceMetadata

| 参数名称           | 参数类型 | 是否必选 | 描述                                                         |
| ------------------ | -------- | -------- | ------------------------------------------------------------ |
| contentType        | String   | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：无 |
| contentLanguage    | String   | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires            | String   | 可选     | 参数解释：响应中的Expires头。指定对象被下载时的网页的缓存过期时间。默认取值：无 |
| cacheControl       | String   | 可选     | 参数解释：响应中的Cache-Control头，指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentDisposition | String   | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示或在访问时弹出文件下载对话框。默认取值：无 |
| contentEncoding    | String   | 可选     | 参数解释：响应中的Content-Encoding头。指定对象被下载时的内容编码格式。默认取值：无 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                    |
| --------------- | ---------- | -------- | ------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                   |
| -------- | -------------- | -------- | ------------------------------------------------------ |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表8 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表9 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表10 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表11 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表12 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |



#### 返回结果说明

表13 ObsObject

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| bucketName    | String         | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| owner         | Owner          | 参数解释：所有者，详见Owner。                                |
| metadata      | ObjectMetadata | 参数解释：对象元数据，详见ObjectMetadata。                   |
| objectContent | InputStream    | 参数解释：对象数据流。默认取值：无                           |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 重写响应头
    var request = GetObjectRequest("testgetobject", "getobjectTest")
    var replaceMetadata = ObjectRepleaceMetadata()
    replaceMetadata.setContentType("image/jpeg")
    request.setReplaceMetadata(replaceMetadata)
    var obsObject = obsClient.getObject(request)
    println(obsObject.getMetadata().getOrThrow().getContentType())
    println("getObject successfully")

```

# 46.获取自定义元数据(Cangjie SDK)



#### 功能说明

元数据（Metadata）为描述对象属性的信息，是一组键值对，用作对象管理的一部分。

本接口可以在下载对象成功后返回对象的自定义元数据。

#### 接口约束

- 您必须是桶拥有者或拥有获取对象元数据的权限，才能获取自定义元数据。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getObject(request:GetObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                       |
| -------- | ---------------- | -------- | ---------------------------------------------------------- |
| request  | GetObjectRequest | 必选     | 参数解释**：**桶下载对象时请求参数，详见GetObjectRequest。 |

表2 GetObjectRequest

| 参数名称          | 参数类型               | 是否必选 | 描述                                                         |
| ----------------- | ---------------------- | -------- | ------------------------------------------------------------ |
| bucketName        | String                 | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey         | String                 | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId         | String                 | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| imageProcess      | String                 | 可选     | 参数解释：图片处理参数，描述针对对象的图片处理命令或处理样式。例如表示对图片依次进行缩放、旋转，取值：image/resize,m_fixed,w_100,h_100/rotate,90。取值范围：命令方式：image/命令参数。样式方式：style/样式名称。详细参数说明参见处理图片。默认取值：如果不输入处理命令，将返回原图。 |
| rangeStart        | Long                   | 可选     | 参数解释：指定下载对象的起始位置。取值范围：非负整数。默认取值：无 |
| rangeEnd          | Long                   | 可选     | 参数解释：指定下载对象的结束位置。约束限制：如果该值大于对象长度-1，实际仍取对象长度-1。默认取值：无 |
| ifMatchTag        | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| ifNoneMatchTag    | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值不相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| IfModifiedSince   | Date                   | 可选     | 参数解释：如果对象在指定的时间后有修改，则返回对象内容，否则返回错误。默认取值：无 |
| IfUnmodifiedSince | Date                   | 可选     | 参数解释：如果对象在指定的时间后没有修改，则返回对象内容，否则返回错误。默认取值：无 |
| sseCHeader        | SseCHeader             | 可选     | 参数解释：服务端解密头信息，详见SseCHeader。                 |
| replaceMetadata   | ObjectRepleaceMetadata | 可选     | 参数解释：指定OBS返回请求的相关信息，详见ObjectRepleaceMetadata。 |
| progressListener  | ProgressListener       | 可选     | 参数解释：设置数据传输监听器，用于获取下载进度，详见ProgressListener。 |
| encodeHeaders     | boolean                | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ObjectRepleaceMetadata

| 参数名称           | 参数类型 | 是否必选 | 描述                                                         |
| ------------------ | -------- | -------- | ------------------------------------------------------------ |
| contentType        | String   | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：无 |
| contentLanguage    | String   | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires            | String   | 可选     | 参数解释：响应中的Expires头。指定对象被下载时的网页的缓存过期时间。默认取值：无 |
| cacheControl       | String   | 可选     | 参数解释：响应中的Cache-Control头，指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentDisposition | String   | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示或在访问时弹出文件下载对话框。默认取值：无 |
| contentEncoding    | String   | 可选     | 参数解释：响应中的Content-Encoding头。指定对象被下载时的内容编码格式。默认取值：无 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                    |
| --------------- | ---------- | -------- | ------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                   |
| -------- | -------------- | -------- | ------------------------------------------------------ |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表8 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表9 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表10 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表11 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表12 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

#### 返回结果说明

表13 ObsObject

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| bucketName    | String         | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| owner         | Owner          | 参数解释：所有者，详见Owner。                                |
| metadata      | ObjectMetadata | 参数解释：对象元数据，详见ObjectMetadata。                   |
| objectContent | InputStream    | 参数解释：对象数据流。默认取值：无                           |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 获取自定义元数据
    // 上传对象，设置自定义元数据
    var request = PutObjectRequest("testgetobject", "matedateTest")
    var metadata = ObjectMetadata()
    metadata.addUserMetadata("property", "property-value")
    request.setMetadata(metadata)
    obsClient.putObject(request)
    // 下载对象，获取对象自定义元数据
    var request1 = GetObjectRequest("testgetobject", "matedateTest")
    var obsObject = obsClient.getObject(request1)
    println("getObject successfully")
    // 读取对象元数据
    println(obsObject.getMetadata().getOrThrow().getContentType())
    // 获取名为property的自定义元数据
    println(obsObject.getMetadata().getOrThrow().getUserMetadata("property").getOrThrow() as String)
    // 获取所有自定义元数据
    for ((k, v) in metadata.getAllMetadata()) {
    println(k)
    println(v as String)
    }

```

# 47.恢复归档存储对象(Cangjie SDK)



#### 功能说明

如果要下载归档存储对象，需要先将归档存储对象恢复。恢复归档存储对象的恢复选项可支持两类，见下表：

| 选项     | 说明                      | OBS Java SDK对应值        |
| -------- | ------------------------- | ------------------------- |
| 快速恢复 | 恢复耗时1~5分钟。         | RestoreTierEnum.EXPEDITED |
| 标准恢复 | 恢复耗时3~5小时。默认值。 | RestoreTierEnum.STANDARD  |

#### 接口约束

- 您必须是桶拥有者或拥有恢复归档存储对象的权限，才能恢复归档存储对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:RestoreObject权限，如果使用桶策略则需授予RestoreObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- ObsClient.restoreObject中指定的对象必须是归档存储类别，否则调用该接口会抛出异常。

#### 方法定义

obsClient.restoreObject(request:RestoreObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型             | 是否必选 | 描述                                                         |
| -------- | -------------------- | -------- | ------------------------------------------------------------ |
| request  | RestoreObjectRequest | 必选     | 参数解释**：**桶下载对象时请求参数，详见RestoreObjectRequest。 |

表2 RestoreObjectRequest

| 参数名称   | 参数类型        | 是否必选 | 描述                                                         |
| ---------- | --------------- | -------- | ------------------------------------------------------------ |
| bucketName | String          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String          | 可选     | 参数解释：待恢复归档存储对象的版本号。默认取值：无，如果不设置则默认指定最新版本的对象。 |
| days       | int             | 必选     | 参数解释：恢复对象后，会生成一个对象的标准存储副本，此参数指定恢复有效期，即标准存储副本的保存时间。约束限制：取值必须是正整数。取值范围：[1, 30]，单位：天。默认取值：无 |
| tier       | RestoreTierEnum | 可选     | 参数解释：恢复选项。表示恢复对象所耗的时间。取值范围：详见RestoreTierEnum。默认取值：默认为标准恢复。 |

表3 RestoreTierEnum

| 可选值    | 原始值    | 描述                        |
| --------- | --------- | --------------------------- |
| EXPEDITED | Expedited | 快速恢复，恢复耗时1~5分钟。 |
| STANDARD  | Standard  | 标准恢复，恢复耗时3~5小时。 |

#### 返回结果说明

表4 RestoreObjectStatus

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //创建归档存储桶
    var createBucketRequest = CreateBucketRequest("cn-east-3", "testrestoreobjectbucket")
    createBucketRequest.setAcl(AccessControlList.REST_CANNED_PUBLIC_READ)
    createBucketRequest.setStorageClass(StorageClassEnum.COLD)
    obsClient.createBucket(createBucketRequest)

//上传对象归档
var putObjectRequest = PutObjectRequest()
var str = "hello world  hello cangjie"
var byteStream = ByteArrayStream()
byteStream.write(str.toArray())
putObjectRequest.setInput(byteStream)
putObjectRequest.setBucketName("testrestoreobjectbucket")
putObjectRequest.setObjectKey("RestoreObject")
var obsfile = obsClient.putObject(putObjectRequest)
println(obsfile.getObjectUrl())
//恢复归档存储
var request: RestoreObjectRequest = RestoreObjectRequest("testrestoreobjectbucket", "RestoreObject", 1)
request.setRestoreTier(RestoreTierEnum.EXPEDITED)
obsClient.restoreObject(request)
println("RestoreObject successfully")

```

# 48.断点续传下载(Cangjie SDK)



#### 功能说明

1. 当下载大对象到本地文件时，经常出现因网络不稳定或程序崩溃导致下载失败的情况。失败后再次重新下载不仅浪费资源，而且当网络不稳定时仍然有下载失败的风险。断点续传下载接口能有效地解决此类问题引起的下载失败，其原理是将待下载的对象分成若干个分段分别下载，并实时地将每段下载结果统一记录在checkpoint文件中，仅当所有分段都下载成功时返回下载成功的结果，否则抛出异常提醒用户再次调用接口进行重新下载（重新下载时因为有checkpoint文件记录当前的下载进度，避免重新下载所有分段，从而节省资源提高效率）。
2. 断点续传下载接口是利用范围下载(Java SDK)特性实现的，是对范围下载的封装和加强。
3. 断点续传下载接口不仅能在失败重下时节省资源提高效率，还因其对分段进行并发下载的机制能加快下载速度，帮助用户快速完成下载业务；且其对用户透明，用户不用关心checkpoint文件的创建和删除、分段任务的切分、并发下载的实现等内部细节。

#### 接口约束

- 您必须是桶拥有者或拥有下载对象的权限，才能下载对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.downloadFile(request:DownloadFileRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                         |
| -------- | ------------------- | -------- | ------------------------------------------------------------ |
| request  | DownloadFileRequest | 必选     | 参数解释**：**下载大对象请求参数列表，详见DownloadFileRequest。 |

表2 DownloadFileRequest

| 参数名称          | 参数类型         | 是否必选 | 描述                                                         |
| ----------------- | ---------------- | -------- | ------------------------------------------------------------ |
| bucketName        | String           | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey         | String           | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| downloadFile      | String           | 可选     | 参数解释：下载对象的本地文件全路径。默认取值：当该值为空时，默认为当前程序的运行目录。 |
| partSize          | long             | 可选     | 参数解释：分段大小。取值范围：取值范围是100KB~5GB，单位：字节。默认取值：9MB |
| taskNum           | int              | 可选     | 参数解释：分段下载时的最大并发数。取值范围：(0, 文件大小/分段大小]，即大于0小于等于文件大小除以分段大小向上取整。默认取值：1，即不设置则默认单任务下载。 |
| enableCheckpoint  | boolean          | 可选     | 参数解释：是否开启断点续传模式。取值范围：true：开启断点续传模式。false：关闭断点续传模式。默认取值：false |
| checkpointFile    | String           | 可选     | 参数解释：断点续传过程中，会生成一个进度记录文件，文件中会记录段的上传进度和段的相关信息。checkpointFile参数为该记录文件的文件路径。约束限制：仅在断点续传模式下有效。默认取值：当该值为空时，默认为当前目录。 |
| enableCheckSum    | boolean          | 可选     | 参数解释：是否校验待上传文件的内容，如果开启该参数，会在每次任务重新开始前对待上传文件进行校验，验证是否与任务初始化时使用文件为同一文件。约束限制：仅在断点续传模式下有效。取值范围：true：校验待上传文件的内容。false：不校验待上传文件的内容。默认取值：false |
| versionId         | String           | 可选     | 参数解释：对象的版本号，用于获取指定版本号的对象。例如：G001117FCE89978B0000401205D5DC9。取值范围：长度为32的字符串。默认取值：无，如果不设置则默认获取最新版本的对象。 |
| encodeHeaders     | boolean          | 可选     | 参数解释：是否自动解码响应头默认取值：无                     |
| ifModifiedSince   | Date             | 可选     | 参数解释：如果对象在指定的时间后有修改，则返回对象内容，否则返回错误。默认取值：无 |
| ifUnmodifiedSince | Date             | 可选     | 参数解释：如果对象在指定的时间后没有修改，则返回对象内容，否则返回错误。默认取值：无 |
| ifMatchTag        | String           | 可选     | 参数解释：如果对象的ETag值与该参数值相同，则返回对象内容，否则抛出异常。默认取值：无 |
| ifNoneMatchTag    | String           | 可选     | 参数解释：如果对象的ETag值与该参数值不相同，则返回对象内容，否则抛出异常。默认取值：无 |
| progressListener  | ProgressListener | 可选     | 参数解释：设置数据传输监听器，用于获取下载进度。详见ProgressListener。 |
| encodeHeaders     | boolean          | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                    |
| --------------- | ---------- | -------- | ------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged默认取值：无 |

表4 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                   |
| -------- | -------------- | -------- | ------------------------------------------------------ |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus默认取值：无 |

表5 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表6 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表7 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

#### 返回结果说明

表8 DownloadFileResult

| 参数名称       | 参数类型       | 描述                                       |
| -------------- | -------------- | ------------------------------------------ |
| objectMetadata | ObjectMetadata | 参数解释：对象元数据，详见ObjectMetadata。 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //断点下载
    var request: DownloadFileRequest = DownloadFileRequest("testgetobject", "breakpoint.txt")
    // 设置下载对象的本地文件路径
    request.setDownloadFile("./breakpoint.txt")
    request.setPartSize(10 * 4096)
    // 开启断点续传模式
    request.setEnableCheckpoint(true)
    // 进行断点续传下载
    var result: DownloadFileResult = DownloadResumableClient(obsClient).downloadFileResume(request)

println("Etag: ${result.getObjectMetadata().getOrThrow().getEtag().getOrThrow()}")

```



# 49.下载对象接口实现图片处理(Cangjie SDK)



#### 功能说明

OBS为用户提供了稳定、安全、高效、易用、低成本的图片处理服务。当要下载的对象是图片文件时，您可以通过传入图片处理参数对图片文件进行图片剪切、图片缩放、图片水印、格式转换等处理。

#### 接口约束

- 您必须是桶拥有者或拥有下载对象的权限，才能下载对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

- 所有的图片处理操作均不会修改存储在桶中的原图。
- 归档存储不支持图片处理。
- 深度归档存储不支持图片处理。
- 处理后的图片直接返回浏览器展示，不会保存在OBS中，也不会占用存储空间，不会产生存储费用。图片处理只收取处理的费用。

#### 方法定义

obsClient.getObject(request:GetObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                       |
| -------- | ---------------- | -------- | ---------------------------------------------------------- |
| request  | GetObjectRequest | 必选     | 参数解释**：**桶下载对象时请求参数，详见GetObjectRequest。 |

表2 GetObjectRequest

| 参数名称          | 参数类型               | 是否必选 | 描述                                                         |
| ----------------- | ---------------------- | -------- | ------------------------------------------------------------ |
| bucketName        | String                 | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey         | String                 | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId         | String                 | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| imageProcess      | String                 | 可选     | 参数解释：图片处理参数，描述针对对象的图片处理命令或处理样式。例如表示对图片依次进行缩放、旋转，取值：image/resize,m_fixed,w_100,h_100/rotate,90。取值范围：命令方式：image/命令参数。样式方式：style/样式名称。详细参数说明参见处理图片。默认取值：如果不输入处理命令，将返回原图。 |
| rangeStart        | Long                   | 可选     | 参数解释：指定下载对象的起始位置。取值范围：非负整数。默认取值：无 |
| rangeEnd          | Long                   | 可选     | 参数解释：指定下载对象的结束位置。约束限制：如果该值大于对象长度-1，实际仍取对象长度-1。默认取值：无 |
| ifMatchTag        | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| ifNoneMatchTag    | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值不相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| IfModifiedSince   | Date                   | 可选     | 参数解释：如果对象在指定的时间后有修改，则返回对象内容，否则返回错误。默认取值：无 |
| IfUnmodifiedSince | Date                   | 可选     | 参数解释：如果对象在指定的时间后没有修改，则返回对象内容，否则返回错误。默认取值：无 |
| sseCHeader        | SseCHeader             | 可选     | 参数解释：服务端解密头信息，详见SseCHeader。                 |
| replaceMetadata   | ObjectRepleaceMetadata | 可选     | 参数解释：指定OBS返回请求的相关信息，详见ObjectRepleaceMetadata。 |
| progressListener  | ProgressListener       | 可选     | 参数解释：设置数据传输监听器，用于获取下载进度，详见ProgressListener。 |

表3 ObjectRepleaceMetadata

| 参数名称           | 参数类型 | 是否必选 | 描述                                                         |
| ------------------ | -------- | -------- | ------------------------------------------------------------ |
| contentType        | String   | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：无 |
| contentLanguage    | String   | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires            | String   | 可选     | 参数解释：响应中的Expires头。指定对象被下载时的网页的缓存过期时间。默认取值：无 |
| cacheControl       | String   | 可选     | 参数解释：响应中的Cache-Control头，指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentDisposition | String   | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示或在访问时弹出文件下载对话框。默认取值：无 |
| contentEncoding    | String   | 可选     | 参数解释：响应中的Content-Encoding头。指定对象被下载时的内容编码格式。默认取值：无 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                    |
| --------------- | ---------- | -------- | ------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                   |
| -------- | -------------- | -------- | ------------------------------------------------------ |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表8 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表9 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表10 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表11 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表12 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

#### 返回结果说明

getObject返回结果如下

表13 ObsObject

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| bucketName    | String         | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| owner         | Owner          | 参数解释：所有者，详见Owner。                                |
| metadata      | ObjectMetadata | 参数解释：对象元数据，详见ObjectMetadata。                   |
| objectContent | InputStream    | 参数解释：对象数据流。默认取值：无                           |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    var request = GetObjectRequest("testgetobject", "testimg.jpg")
    // 设置图片处理参数，对图片依次进行缩放、旋转
    request.setImageProcess("image/resize,m_fixed,w_100,h_100/rotate,90")
    var obsObject = obsClient.getObject(request)
    println("getObject successfully")

```

# 50.临时授权方式实现图片处理(Cangjie SDK)



#### 功能说明

OBS为用户提供了稳定、安全、高效、易用、低成本的图片处理服务。您可以通过临时授权方式传入图片处理参数，对图片文件进行图片剪切、图片缩放、图片水印、格式转换等处理。

#### 接口约束

- 您必须是桶拥有者或拥有下载对象的权限，才能下载对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

- 所有的图片处理操作均不会修改存储在桶中的原图。
- 归档存储不支持图片处理。
- 深度归档存储不支持图片处理。
- 处理后的图片直接返回浏览器展示，不会保存在OBS中，也不会占用存储空间，不会产生存储费用。图片处理只收取处理的费用。

#### 方法定义

obsClient.createTemporarySignature(request:TemporarySignatureRequest )

#### 请求参数说明

表1 createTemporarySignature请求参数列表

| 参数名称 | 参数类型                  | 是否必选 | 描述                                                         |
| -------- | ------------------------- | -------- | ------------------------------------------------------------ |
| request  | TemporarySignatureRequest | 必选     | 参数解释**：**临时url创建请求参数列表，详见TemporarySignatureRequest。 |

表2 TemporarySignatureRequest

| 参数名称     | 参数类型            | 是否必选 | 描述                                                         |
| ------------ | ------------------- | -------- | ------------------------------------------------------------ |
| bucketName   | String              | 可选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey    | String              | 可选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| specialParam | SpecialParamEnum    | 可选     | 参数解释：请求中可能用到的特殊参数，详见SpecialParamEnum。   |
| method       | HttpMethodEnum      | 必选     | 参数解释：HTTP方法类型，详见HttpMethodEnum。                 |
| headers      | Map<String, String> | 可选     | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中第一个String代表响应消息头的名称，第二个String代表响应消息头的值。默认取值：无 |
| queryParams  | Map<String, Object> | 可选     | 参数解释：请求中携带的查询参数。Map中类型为String的key代表request中的查询参数，类型为Obeject的value是查询参数取得的值。默认取值：无 |
| expires      | long                | 必选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算），单位是天。过期之后对象会被自动删除。约束限制：此字段对于每个对象仅支持上传时配置，不支持后期通过修改元数据接口修改。取值范围：大于0的整型数，单位：天。默认取值：无 |
| requestDate  | Date                | 必选     | 参数解释：发起请求的时间。默认取值：无                       |

表3 HttpMethodEnum & SpecialParamEnum

| 操作名             | HTTP请求方法（OBS Java SDK对应值） | 特殊操作符（OBS Java SDK对应值） | 是否需要桶名 | 是否需要对象名 |
| ------------------ | ---------------------------------- | -------------------------------- | ------------ | -------------- |
| 创建桶             | HttpMethodEnum.PUT                 | N/A                              | 是           | 否             |
| 获取桶列表         | HttpMethodEnum.GET                 | N/A                              | 否           | 否             |
| 删除桶             | HttpMethodEnum.DELETE              | N/A                              | 是           | 否             |
| 列举桶内对象       | HttpMethodEnum.GET                 | N/A                              | 是           | 否             |
| 列举桶内多版本对象 | HttpMethodEnum.GET                 | SpecialParamEnum.VERSIONS        | 是           | 否             |
| 列举分段上传任务   | HttpMethodEnum.GET                 | SpecialParamEnum.UPLOADS         | 是           | 否             |
| 获取桶元数据       | HttpMethodEnum.HEAD                | N/A                              | 是           | 否             |
| 获取桶区域位置     | HttpMethodEnum.GET                 | SpecialParamEnum.LOCATION        | 是           | 否             |
| 获取桶存量信息     | HttpMethodEnum.GET                 | SpecialParamEnum.STORAGEINFO     | 是           | 否             |
| 设置桶配额         | HttpMethodEnum.PUT                 | SpecialParamEnum.QUOTA           | 是           | 否             |
| 获取桶配额         | HttpMethodEnum.GET                 | SpecialParamEnum.QUOTA           | 是           | 否             |
| 设置桶存储类别     | HttpMethodEnum.PUT                 | SpecialParamEnum.STORAGEPOLICY   | 是           | 否             |
| 获取桶存储类别     | HttpMethodEnum.GET                 | SpecialParamEnum.STORAGEPOLICY   | 是           | 否             |
| 设置桶访问权限     | HttpMethodEnum.PUT                 | SpecialParamEnum.ACL             | 是           | 否             |
| 获取桶访问权限     | HttpMethodEnum.GET                 | SpecialParamEnum.ACL             | 是           | 否             |
| 开启/关闭桶日志    | HttpMethodEnum.PUT                 | SpecialParamEnum.LOGGING         | 是           | 否             |
| 查看桶日志         | HttpMethodEnum.GET                 | SpecialParamEnum.LOGGING         | 是           | 否             |
| 设置桶策略         | HttpMethodEnum.PUT                 | SpecialParamEnum.POLICY          | 是           | 否             |
| 查看桶策略         | HttpMethodEnum.GET                 | SpecialParamEnum.POLICY          | 是           | 否             |
| 删除桶策略         | HttpMethodEnum.DELETE              | SpecialParamEnum.POLICY          | 是           | 否             |
| 设置生命周期规则   | HttpMethodEnum.PUT                 | SpecialParamEnum.LIFECYCLE       | 是           | 否             |
| 查看生命周期规则   | HttpMethodEnum.GET                 | SpecialParamEnum.LIFECYCLE       | 是           | 否             |
| 删除生命周期规则   | HttpMethodEnum.DELETE              | SpecialParamEnum.LIFECYCLE       | 是           | 否             |
| 设置托管配置       | HttpMethodEnum.PUT                 | SpecialParamEnum.WEBSITE         | 是           | 否             |
| 查看托管配置       | HttpMethodEnum.GET                 | SpecialParamEnum.WEBSITE         | 是           | 否             |
| 清除托管配置       | HttpMethodEnum.DELETE              | SpecialParamEnum.WEBSITE         | 是           | 否             |
| 设置桶多版本状态   | HttpMethodEnum.PUT                 | SpecialParamEnum.VERSIONING      | 是           | 否             |
| 查看桶多版本状态   | HttpMethodEnum.GET                 | SpecialParamEnum.VERSIONING      | 是           | 否             |
| 设置跨域规则       | HttpMethodEnum.PUT                 | SpecialParamEnum.CORS            | 是           | 否             |
| 查看跨域规则       | HttpMethodEnum.GET                 | SpecialParamEnum.CORS            | 是           | 否             |
| 删除跨域规则       | HttpMethodEnum.DELETE              | SpecialParamEnum.CORS            | 是           | 否             |
| 设置桶标签         | HttpMethodEnum.PUT                 | SpecialParamEnum.TAGGING         | 是           | 否             |
| 查看桶标签         | HttpMethodEnum.GET                 | SpecialParamEnum.TAGGING         | 是           | 否             |
| 删除桶标签         | HttpMethodEnum.DELETE              | SpecialParamEnum.TAGGING         | 是           | 否             |
| 上传对象           | HttpMethodEnum.PUT                 | N/A                              | 是           | 是             |
| 追加上传           | HttpMethodEnum.POST                | SpecialParamEnum.APPEND          | 是           | 是             |
| 下载对象           | HttpMethodEnum.GET                 | N/A                              | 是           | 是             |
| 复制对象           | HttpMethodEnum.PUT                 | N/A                              | 是           | 是             |
| 删除对象           | HttpMethodEnum.DELETE              | N/A                              | 是           | 是             |
| 批量删除对象       | HttpMethodEnum.POST                | SpecialParamEnum.DELETE          | 是           | 是             |
| 获取对象属性       | HttpMethodEnum.HEAD                | N/A                              | 是           | 是             |
| 设置对象访问权限   | HttpMethodEnum.PUT                 | SpecialParamEnum.ACL             | 是           | 是             |
| 查看对象访问权限   | HttpMethodEnum.GET                 | SpecialParamEnum.ACL             | 是           | 是             |
| 初始化分段上传任务 | HttpMethodEnum.POST                | SpecialParamEnum.UPLOADS         | 是           | 是             |
| 上传段             | HttpMethodEnum.PUT                 | N/A                              | 是           | 是             |
| 复制段             | HttpMethodEnum.PUT                 | N/A                              | 是           | 是             |
| 列举已上传的段     | HttpMethodEnum.GET                 | N/A                              | 是           | 是             |
| 合并段             | HttpMethodEnum.POST                | N/A                              | 是           | 是             |
| 取消分段上传任务   | HttpMethodEnum.DELETE              | N/A                              | 是           | 是             |
| 恢复归档存储对象   | HttpMethodEnum.POST                | SpecialParamEnum.RESTORE         | 是           | 是             |

#### 返回结果说明

表4 TemporarySignatureResponse

| 参数名称                   | 参数类型            | 描述                                                         |
| -------------------------- | ------------------- | ------------------------------------------------------------ |
| signedUrl                  | String              | 参数解释：带授权信息的URL。默认取值：无                      |
| actualSignedRequestHeaders | Map<String, String> | 参数解释：通过带授权信息的URL发起请求时实际应携带的头域。头域列表Map中第一个String为请求头域的名称，第二个String为对应请求头域名称的取值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    var expireSeconds = 3600
    var request = TemporarySignatureRequest()
    request.setMethod(HttpMethodEnum.GET)
    request.setExpires(expireSeconds)

request.setBucketName("testgetobject")
request.setObjectKey("testimg.jpg")
// 设置图片处理参数，对图片依次进行缩放、旋转
var queryParams = HashMap<String, String>()
queryParams.put("x-image-process", "image/resize,m_fixed,w_100,h_100/rotate,90")
request.setQueryParams(queryParams)
// 生成临时授权URL
var response = obsClient.createTemporarySignature(request)
println("getSignedUrl successfully")
println(response.getSignedUrl())

```







# 51.设置对象元数据(Cangjie SDK)



#### 功能说明

元数据（Metadata）为描述对象属性的信息，是一组名称值对，用作对象管理的一部分。

当前仅支持系统定义的元数据。

系统定义的元数据又分为两种类别：系统控制和用户控制。如Last-Modified日期等数据由系统控制，不可修改；如为对象配置的ContentLanguage，用户可以通过接口进行修改。

对指定桶中的对象发送HEAD请求，设置对象的元数据信息。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有设置对象元数据的权限，才能设置对象元数据。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:ModifyObjectMetaData权限，如果使用桶策略则需授予ModifyObjectMetaData权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 一个对象可以有多个元数据，总大小不能超过8KB。
- 当前元数据名称不支持非ASCII码字符，元数据值包含非ASCII码字符时需进行Base64编码。
- 当桶开启多版本控制时，最新版本的对象支持设置元数据，历史版本的对象不支持设置元数据。
- 对于存储类别为归档存储对象，不能对其设置对象的元数据。
- 当文件夹或目录是实际的对象时，对象桶支持对其元数据的修改；如果是创建对象test/test1.txt时带的模拟目录test/ ，对象桶不支持模拟目录修改元数据。

#### 方法定义

obsClient.setObjectMetadata(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                 | 是否必选 | 描述                                            |
| -------- | ------------------------ | -------- | ----------------------------------------------- |
| request  | SetObjectMetadataRequest | 必选     | 参数解释**：**设置对象元数据请求参数，详见表2。 |

表2 SetObjectMetadataRequest

| 参数名称                | 参数类型                | 是否必选 | 描述                                                         |
| ----------------------- | ----------------------- | -------- | ------------------------------------------------------------ |
| bucketName              | String                  | 必选     | 参数解释：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| objectKey               | String                  | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId               | String                  | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| storageClass            | StorageClassEnum        | 可选     | 参数解释：指定对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| removeUnset             | boolean                 | 可选     | 参数解释：以前设置的元数据是否被移除。取值范围：true：设置为true后，此次设置元数据请求调用成功后，会把其他以前设置的元数据删除（标准元数据不受影响）。false：设置为false后，此次设置元数据请求调用成功后，保留以前设置元数据（标准元数据不受影响）。默认取值：false |
| userMetadata            | Map<String, String>     | 可选     | 参数解释：对象的自定义元数据。OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中第一个String代表以“x-obs-meta-”开头的自定义元数据名称，第二个String代表自定义元数据的值。当用户获取此对象或查询此对象元数据时，加入的自定义元数据将会在返回的消息头中出现。约束限制：所有自定义元数据大小的总和不超过8K。单个自定义元数据大小的计算方式为：每个键和值的UTF-8 编码中的字节总数。自定义元数据的key值不区分大小写，OBS统一转为小写进行存储。value值区分大小写。自定义元数据key-value对都必须符合US-ASCII。如果一定要使用非ASCII码或不可识别字符，需要客户端自行做编解码处理，可以采用URL编码或者Base64编码，服务端不会做解码处理。例如x-obs-meta-中文：中文 经URL编码后发送，“中文”的URL编码为：%E4%B8%AD%E6%96%87，则响应为x-obs-meta-%E4%B8%AD%E6%96%87: %E4%B8%AD%E6%96%87。默认取值：无 |
| userHeaders             | HashMap<String, String> | 可选     | 参数解释：用户头域列表。HashMap中第一个String代表用户头域名称，第二个String代表用户头域对应的取值。通过每个SDK设置的用户头域userHeader透传给服务端，使SDK不做处理，让后续使用更灵活。默认取值：无 |
| encodeHeaders           | boolean                 | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |
| replaceMetadata         | ObjectRepleaceMetadata  | 可选     | 参数解释：指定Object被下载时的相关元数据，详见ObjectRepleaceMetadata。 |
| webSiteRedirectLocation | String                  | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/OBS将这个值从头域中取出，保存在对象的元数据“WebsiteRedirectLocation”中。约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |

表3 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表4 ObjectRepleaceMetadata

| 参数名称           | 参数类型 | 是否必选 | 描述                                                         |
| ------------------ | -------- | -------- | ------------------------------------------------------------ |
| contentType        | String   | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：无 |
| contentLanguage    | String   | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires            | String   | 可选     | 参数解释：响应中的Expires头。指定对象被下载时的网页的缓存过期时间。默认取值：无 |
| cacheControl       | String   | 可选     | 参数解释：响应中的Cache-Control头，指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentDisposition | String   | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示或在访问时弹出文件下载对话框。默认取值：无 |
| contentEncoding    | String   | 可选     | 参数解释：响应中的Content-Encoding头。指定对象被下载时的内容编码格式。默认取值：无 |

#### 返回结果说明

| 参数名称                | 参数类型            | 是否必选                               | 描述                                                         |
| ----------------------- | ------------------- | -------------------------------------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选                                   | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选                                   | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：无 |
| contentEncoding         | String              | 可选                                   | 参数解释：指定对象被下载时的内容编码格式。默认取值：无       |
| contentDisposition      | String              | 可选                                   | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示或在访问时弹出文件下载对话框。默认取值：无 |
| cacheControl            | String              | 可选                                   | 参数解释：指定对象被下载时的网页的缓存行为。默认取值：无     |
| contentLanguage         | String              | 可选                                   | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选                                   | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选                                   | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选                                   | 参数解释：对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选                                   | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选                                   | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选                                   | 参数解释：对象是否为Appendable对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选                                   | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。默**认取值：**无 |
| statusCode              | int                 | 不需要手动设置，作为请求响应时自动设置 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders         | Map<String, Object> | 不需要手动设置，作为请求响应时自动设置 | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
      	var request = SetObjectMetadataRequest("cangjie12", "testkey")
      request.setExpires("Expires")
      request.addUserMetadata("property1", "property-value1")
      var userHeaders = HashMap<String, String>()
      userHeaders.put("property2", "property-value2")
      userHeaders.put("x-obs-meta-property3", "property-value3")
      request.setUserHeaders(userHeaders)
      var metadata = obsClient.setObjectMetadataImpl(request)
     var  mate =  metadata.getUserMetadata("property1").getOrThrow()
      println((mate as String).getOrThrow())
    
```





# 52.获取对象元数据(Cangjie SDK)



#### 功能说明

元数据（Metadata）为描述对象属性的信息，是一组名称值对，用作对象管理的一部分。

拥有对象读权限的用户可以执行HEAD操作命令获取对象元数据，返回信息包含对象的元数据信息。

该操作支持服务端加密功能。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有获取对象元数据的权限，才能获取对象元数据。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 您也可以通过metadata.getOriginalHeaders获取所有原始响应头的信息。

#### 方法定义

obsClient.getObjectMetadata(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                 | 是否必选 | 描述                                        |
| -------- | ------------------------ | -------- | ------------------------------------------- |
| request  | GetObjectMetadataRequest | 必选     | 参数解释：获取对象元数据请求参数，详见表2。 |

表2 GetObjectMetadataRequest

| 参数名称      | 参数类型                | 是否必选 | 描述                                                         |
| ------------- | ----------------------- | -------- | ------------------------------------------------------------ |
| bucketName    | String                  | 必选     | 参数解释：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| objectKey     | String                  | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId     | String                  | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| userHeaders   | HashMap<String, String> | 可选     | 参数解释：用户头域列表。HashMap中第一个String代表用户头域名称，第二个String代表用户头域对应的取值。通过每个SDK设置的用户头域userHeader透传给服务端，使SDK不做处理，让后续使用更灵活。取值范围：长度为32的字符串。默认取值：无 |
| encodeHeaders | boolean                 | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |
| sseHeader     | SseCHeader              | 可选     | 参数解释：服务端解密头信息。详见SseCHeader。                 |

表3 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表4 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表5 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

#### 返回结果说明

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默认取值：无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默认取值：无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默认取值：无 |

表7 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    var getetObjectMetadataRequest = GetObjectMetadataRequest()
    getetObjectMetadataRequest.setBucketName("cangjie12")
    getetObjectMetadataRequest.setObjectKey("testkey")
    var ret = obsClient.getObjectMetadata(getetObjectMetadataRequest)
    println(ret.getContentType())
    println(ret.getContentLength())
    println(ret.getUserMetadata("property1").getOrThrow() as String)
    var heards = ret.getOriginalHeaders().getOrThrow()
    for ((k, v) in heards) {
        println(k)
        println(v as String)
    }
```





# 53.设置对象ACL(Cangjie SDK)



#### 功能说明

OBS支持对对象的操作进行权限控制。默认情况下，只有对象的创建者才有该对象的读写权限。用户也可以设置其他的访问策略，比如对一个对象可以设置公共访问策略，允许所有人对其都有读权限。SSE-KMS方式加密的对象即使设置了ACL，跨租户也不生效。

OBS用户在上传对象时可以设置权限控制策略，也可以通过ACL操作API接口对已存在的对象更改或者获取ACL(access control list) 。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有设置对象ACL的权限，才能设置对象ACL。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObjectAcl权限，如果使用桶策略则需授予PutObjectAcl权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 一个对象的ACL最多支持配置100条授权策略。

#### 方法定义

obsClient.setObjectAcl(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                         |
| -------- | ------------------- | -------- | -------------------------------------------- |
| request  | SetObjectAclRequest | 必选     | 参数解释**：**设置对象ACL请求参数，详见表2。 |

表2 SetObjectAclRequest

| 参数名称   | 参数类型          | 是否必选 | 描述                                                         |
| ---------- | ----------------- | -------- | ------------------------------------------------------------ |
| bucketName | String            | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String            | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String            | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| acl        | AccessControlList | 可选     | 参数解释：指定对象的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：AccessControlList.REST_CANNED_PRIVATE |

表3 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表4 AccessControlList

| 参数名称  | 参数类型                | 是否必选 | 描述                                                         |
| --------- | ----------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                   | 可选     | 参数解释：桶所有者的信息，详见Owner。                        |
| delivered | boolean                 | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set<GrantAndPermission> | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表5 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表6 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表7 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表8 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表9 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表10 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

#### 返回结果说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    var request = SetObjectAclRequest("cangjie12", "testkey",AccessControlList.REST_CANNED_PRIVATE)
    var  response = obsClient.setObjectAcl(request)
    println(response.getStatusCode())
```





# 54.获取对象ACL(Cangjie SDK)



#### 功能说明

用户执行获取对象ACL的操作，返回信息包含指定对象的权限控制列表信息。可以通过本接口获取指定桶中对象的访问权限。

#### 接口约束

- 您必须是桶拥有者或拥有获取对象ACL的权限，才能获取对象ACL。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObjectAcl权限，如果使用桶策略则需授予GetObjectAcl权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getObjectAcl(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                     |
| -------- | ------------------- | -------- | -------------------------------------------------------- |
| request  | GetObjectAclRequest | 必选     | 参数解释：获取对象ACL请求参数，详见GetObjectAclRequest。 |

表2 GetObjectAclRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String   | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |

#### 返回结果说明

表3 AccessControlList

| 参数名称        | 参数类型                | 描述                                                         |
| --------------- | ----------------------- | ------------------------------------------------------------ |
| statusCode      | int                     | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object>     | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| owner           | Owner                   | 参数解释：对象的所有者。详见Owner。                          |
| grants          | Set<GrantAndPermission> | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |
| delivered       | boolean                 | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表4 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表5 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表6 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表7 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表8 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表9 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
      var response = obsClient.getObjectAcl("cangjie12", "testkey")
    println(response.getOrThrow().getOwner().getOrThrow().getId())
    println(response.getOrThrow().getOwner().getOrThrow().getDisplayName())
    var grantAndPermissions = response.getOrThrow().getGrantAndPermissions()
    for (v in grantAndPermissions) {
        var value1 = v.getGrantee().getOrThrow()
        println(value1.getIdentifier())
        var value2 = v.getPermission().getOrThrow()
        println(value2.getPermissionString())
        println(v.isDelivered())
    }
```





# 55.列举对象(Cangjie SDK)



#### 功能说明

调用列举桶内对象接口，可列举指定桶内的部分或所有对象的描述信息。您还可以通过设置前缀、数量、起始位置等参数，返回符合您筛选条件的对象信息。返回结果以对象名的字典序排序。

#### 接口约束

- 您必须是桶拥有者或拥有列举桶内对象的权限，才能列举桶内对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:ListBucket权限，如果使用桶策略则需授予ListBucket权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 每次至多返回1000个多版本对象，如果指定桶包含的对象数量大于1000，可以采用分页列举的方式返回桶中所有多版本对象。列举时，ListVersionsResult.isTruncated为true表明本次没有返回全部对象，可以通过ListVersionsResult.getNextKeyMarker和ListVersionsResult.getNextVersionIdMarker获取下次列举的起始位置。

#### 方法定义

obsClient.listObjects(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型           | 是否必选 | 描述                                                  |
| -------- | ------------------ | -------- | ----------------------------------------------------- |
| request  | ListObjectsRequest | 必选     | 参数解释：列举对象请求参数，详见ListObjectsRequest 。 |

表2 ListObjectsRequest

| 参数         | 参数类型 | 是否必选 | 描述                                                         |
| ------------ | -------- | -------- | ------------------------------------------------------------ |
| bucketName   | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| prefix       | String   | 可选     | 参数解释：列举桶内对象列表时，指定一个前缀，限定返回的对象名必须带有指定前缀。例如，假设您拥有以下对象：logs/day1、logs/day2、logs/day3和ExampleObject.jpg。如果您将logs/指定为前缀，将返回以字符串“logs/”开头的三个对象。如果您指定空的前缀且请求中没有其他过滤条件，将返回桶中的所有对象。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| marker       | String   | 可选     | 参数解释：列举桶内对象列表时，指定一个标识符，作为列举时的起始位置，从该标识符以后按对象名的字典顺序返回对象列表。例如，您拥有以下对象：test/a、test/b、test/c、test/d。如果您将test/b指定为标识符，将返回test/c、test/d两个对象。约束限制：仅用于非多版本列举。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| maxKeys      | int      | 可选     | 参数解释：列举对象的最大数目，返回的对象列表将是按照字典顺序的最多前MaxKeys个对象。取值范围：1~1000，当超出范围时，按照默认的1000进行处理。默认取值：1000 |
| delimiter    | String   | 可选     | 参数解释：对象名按照此标识符进行分组。通常与prefix参数搭配使用，如果指定了prefix，从prefix到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes；如果没有指定prefix，从对象名的首字符到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes。例如，桶中有3个对象，分别为abcd、abcde、bbcde。如果指定delimiter为d，prefix为a，abcd、abcde会被分成一组，形成一条前缀为abcd的CommonPrefixes；如果只指定delimiter为d，abcd、abcde会被分成一组，形成一条前缀为abcd的CommonPrefixes，而bbcde会被单独分成一组，形成一条前缀为bbcd的CommonPrefixes。对于并行文件系统，不携带此参数时默认列举是递归列举此目录下所有内容，会列举子目录。在大数据场景下（目录层级深、目录下文件多）的列举，建议设置[delimiter=/]，只列举当前目录下的内容，不列举子目录，提高列举效率。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| encodingType | String   | 可选     | 参数解释：对响应中的部分元素进行指定类型的编码。如果 delimiter、marker、prefix、nextMarker 和 objectKey 包含xml 1.0标准不支持的控制字符，可通过设置 encodingType 对响应中的 delimiter、marker、prefix（包括commonPrefixes 中的 prefix）、nextMarker 和 objectKey 进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |

#### 返回结果说明

表3 ObjectListing

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| prefix          | String              | 参数解释：对象名的前缀，与请求中的该参数对应。例如，假设您拥有以下对象：logs/day1、logs/day2、logs/day3和ExampleObject.jpg。如果您将logs/指定为前缀，将返回以字符串“logs/”开头的三个对象。如果您指定空的前缀且请求中没有其他过滤条件，将返回桶中的所有对象。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| objectSummaries | List<ObsObject>     | 参数解释：桶内对象列表，详见表4。                            |
| commonPrefixes  | List<String>        | 参数解释：当请求中设置了Delimiter分组字符时，返回按Delimiter分组后的对象名称前缀列表。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| truncated       | boolean             | 参数解释：表明本次请求是否返回了全部结果。因为每次列举返回对象的数量上限是1000个，如果对象个数大于1000，则无法通过一次请求返回全部结果。取值范围：true：表示没有返回全部结果。false：表示已返回了全部结果。默认取值：无 |
| marker          | String              | 参数解释：列举对象的起始位置，与请求中的该参数对应。列举桶内对象列表时，指定一个标识符，从该标识符以后按对象名的字典顺序返回对象列表。例如，您拥有以下对象：test/a、test/b、test/c、test/d。如果您将test/b指定为标识符，将返回test/c、test/d两个对象。约束限制：仅用于非多版本列举。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| maxKeys         | int                 | 参数解释：列举对象的最大数目，与请求中的该参数对应。返回的对象列表将是按照字典顺序的最多前MaxKeys个对象。取值范围：1~1000，当超出范围时，按照默认的1000进行处理。默认取值：1000 |
| delimiter       | String              | 参数解释：对象名按照此标识符进行分组。通常与prefix参数搭配使用，如果指定了prefix，从prefix到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes；如果没有指定prefix，从对象名的首字符到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes。例如，桶中有3个对象，分别为abcd、abcde、bbcde。如果指定delimiter为d，prefix为a，abcd、abcde会被分成一组，形成一条前缀为abcd的CommonPrefixes；如果只指定delimiter为d，abcd、abcde会被分成一组，形成一条前缀为abcd的CommonPrefixes，而bbcde会被单独分成一组，形成一条前缀为bbcd的CommonPrefixes。对于并行文件系统，不携带此参数时默认列举是递归列举此目录下所有内容，会列举子目录。在大数据场景下（目录层级深、目录下文件多）的列举，建议设置[delimiter=/]，只列举当前目录下的内容，不列举子目录，提高列举效率。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| nextMarker      | String              | 参数解释：下次列举对象请求的起始位置。如果本次没有返回全部结果，响应请求中将包含此字段，用于标明本次请求列举到的最后一个对象。后续请求可以指定Marker参数等于该值来列举剩余的对象。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| location        | String              | 参数解释**：桶所在的区域。约束限制：该参数定义了桶将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

表4 ObsObject

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串默认取值：无 |
| bucketName    | String         | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectContent | InputStream    | 参数解释：获取对象的数据流。默认取值：无                     |
| owner         | Owner          | 参数解释：对象的所有者，包含对象拥有者DomainId和对象拥有者名称，详见Owner。默认取值：无。 |
| metadata      | ObjectMetadata | 参数解释：对象的元数据信息。取值范围：对象的元数据信息，详见ObjectMetadata。默认取值：无 |

表5 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表6 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表7 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默认取值：无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默认取值：无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默认取值：无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    var request = ListObjectsRequest()
    request.setMaxKeys(2)
    request.setBucketName("cangjie12")
    var objectListing = obsClient.listObjects(request)
    var  objects= objectListing.getObjects().getOrThrow()
    for(v  in  objects){
      println(v.getBucketName())
      println(v.getObjectKey())
      println(v.getOwner().getOrThrow().getId())
    }
```





# 56.删除对象(Cangjie SDK)



#### 功能说明

为节省空间和成本，您可以根据需要删除指定桶中的对象。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有删除对象的权限，才能删除对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:DeleteObject权限，如果使用桶策略则需授予DeleteObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 桶没有开启多版本控制功能时，已删除的对象不可恢复，请谨慎操作。

#### 方法定义

obsClient.deleteObject(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                  |
| -------- | ------------------- | -------- | ----------------------------------------------------- |
| request  | DeleteObjectRequest | 必选     | 参数解释：删除对象请求参数，详见DeleteObjectRequest。 |

表2 DeleteObjectRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String   | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |

#### 返回结果说明

表3 DeleteObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| deleteMarker    | boolean             | 参数解释：标识删除的对象是否是删除标记。取值范围：true：是删除标记。false：不是删除标记。默认取值：false |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
     var request = DeleteObjectRequest("cangjie", "testkey")
    var response = obsClient.deleteObject(request)
    println(response.getStatusCode())
    println(response.getObjectKey())
```



# 57.批量删除对象(Cangjie SDK)



#### 功能说明

为节省空间和成本，您可以根据需要删除指定桶中的多个对象。

批量删除对象特性用于将一个桶内的部分对象一次性删除，删除后不可恢复。批量删除对象要求返回结果里包含每个对象的删除结果。OBS的批量删除对象使用同步删除对象的方式，每个对象的删除结果返回给请求用户。

#### 接口约束

- 您必须是桶拥有者或拥有批量删除对象的权限，才能批量删除对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:DeleteObject权限，如果使用桶策略则需授予DeleteObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 桶没有开启多版本控制功能时，已删除的对象不可恢复，请谨慎操作。
- 批量删除对象一次能接收最大对象数目为1000个，如果超出限制，服务端会返回请求不合法。
- 并发任务分配后，在循环删除多个对象过程中， 如果发生内部错误， 有可能出现数据不一致的情况（某个对象索引数据删除但还有元数据）。

#### 方法定义

obsClient.deleteObjects(deleteRequest)

#### 请求参数说明

表1 请求参数列表

| 参数名称      | 参数类型             | 是否必选 | 描述                                                       |
| ------------- | -------------------- | -------- | ---------------------------------------------------------- |
| deleteRequest | DeleteObjectsRequest | 必选     | 参数解释：批量删除对象请求参数，详见DeleteObjectsRequest。 |

表2 DeleteObjectsRequest

| 参数名称       | 参数类型            | 是否必选 | 描述                                                         |
| -------------- | ------------------- | -------- | ------------------------------------------------------------ |
| bucketName     | String              | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| keyAndVersions | List<KeyAndVersion> | 必选     | 参数解释：待删除的对象列表，详情参考KeyAndVersion。          |
| quiet          | boolean             | 可选     | 参数解释：批量删除对象的响应方式。取值范围：false：表示详细模式，返回删除成功和删除失败的所有结果。true：表示简单模式，只返回删除过程中出错的结果。默认取值：false |
| encodingType   | String              | 可选     | 参数解释：用于指定对响应中的对象名objectKey进行指定类型的编码。如果objectKey包含xml 1.0标准不支持的控制字符，可通过设置该参数对响应中的objectKey进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |

表3 KeyAndVersion

| 参数名称  | 参数类型 | 是否必选 | 描述                                                         |
| --------- | -------- | -------- | ------------------------------------------------------------ |
| key       | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId | String   | 可选     | 参数解释：对象的版本号，用于删除指定版本号的对象。取值范围：长度为32的字符串。默认取值：无，如果不设置则默认删除最新版本的对象。 |

#### 返回结果说明

表4 DeleteObjectsResult

| 参数名称             | 参数类型                 | 描述                                                         |
| -------------------- | ------------------------ | ------------------------------------------------------------ |
| statusCode           | int                      | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders      | Map<String, Object>      | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| deletedObjectResults | List<DeleteObjectResult> | 参数解释：删除对象后的响应结果，详见DeleteObjectResult。     |
| errorResults         | List<ErrorResult>        | 参数解释：删除失败的对象列表，详见ErrorResult。              |

表5 DeleteObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| deleteMarker    | boolean             | 参数解释：标识删除的对象是否是删除标记。取值范围：true：是删除标记。false：不是删除标记。默认取值：false |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |

表6 ErrorResult

| 参数名称  | 参数类型 | 描述                                                         |
| --------- | -------- | ------------------------------------------------------------ |
| versionId | String   | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| errorCode | String   | 参数解释：删除失败的错误码。可参考OBS错误码。                |
| objectKey | String   | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| message   | String   | 参数解释：删除失败的错误原因。可参考OBS错误码。              |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
    var listVersionsRequest = ListVersionsRequest()
    listVersionsRequest.setMaxKeys(1)
    listVersionsRequest.setBucketName("cangjie")
    var ret = obsClient.listVersions(listVersionsRequest)
    var deleteRequest = DeleteObjectsRequest("cangjie")
    //详细模式 false   简单模式  true   返回结果的不同
    deleteRequest.setQuiet(false)
    for (v in ret.getVersions()) {
        deleteRequest.addKeyAndVersion(v.getKey(), v.getVersionId())
    }
    var response = obsClient.deleteObjects(deleteRequest)
    var deletedObjectResults = response.getDeletedObjectResults()
    if (deletedObjectResults.isSome()) {
        for (v in deletedObjectResults.getOrThrow()) {
            println(v.getObjectKey())
        }
    }
```





# 58.复制对象(Cangjie SDK)



#### 功能说明

用户可以根据需要将存储在OBS上的对象复制到其他路径下。复制对象操作将创建需要复制的对象的副本。在单次操作中，您可以创建最大5GB的对象副本。

为指定桶中的对象创建一个副本。



开发过程中，您有任何问题可以在github上提交issue，或者在华为云对象存储服务论坛中发帖求助。

#### 接口约束

- 您必须是桶拥有者或拥有复制对象的权限，才能复制对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- 用户有待复制的源对象的读权限。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 复制对象操作的请求需要通过头域携带拷贝的原桶和对象信息，不能携带消息实体。
- 支持同区域跨桶复制，不支持跨区域复制。
- 目标对象大小范围是[0, 5GB]，如果源对象大小超过5GB，只能使用分段复制功能复制对象。
- 如果待复制的源对象是归档存储类别，则必须先恢复源对象才能进行复制。

#### 方法定义

obsClient.copyObject(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                |
| -------- | ----------------- | -------- | --------------------------------------------------- |
| request  | CopyObjectRequest | 必选     | 参数解释：复制对象请求参数，详见CopyObjectRequest。 |

表2 CopyObjectRequest

| 参数名称                | 参数类型          | 是否必选 | 描述                                                         |
| ----------------------- | ----------------- | -------- | ------------------------------------------------------------ |
| bucketName              | String            | 必选     | 参数解释**：目标桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey               | String            | 必选     | 参数解释：目标对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| sseKmsHeader            | SseKmsHeader      | 可选     | 参数解释：服务端加密头信息，用于加密目标对象。详见SseKmsHeader。默认取值：无 |
| sseCHeader              | SseCHeader        | 可选     | 参数解释：服务端加密头信息，用于加密目标对象。详见SseCHeader。默认取值：无 |
| acl                     | AccessControlList | 可选     | 参数解释：指定对象的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：AccessControlList.REST_CANNED_PRIVATE |
| successRedirectLocation | String            | 可选     | 参数解释：此参数的值是一个URL，用于指定当此次请求操作成功响应后的重定向的地址。如果此参数值有效且操作成功，响应码为303，返回值中的Location头域由此参数以及桶名、对象名、对象的ETag组成。如果此参数值无效，则OBS忽略此参数的作用，返回值中的Location头域为对象地址，响应码根据操作成功或失败正常返回。默认取值：无 |
| sourceBucketName        | String            | 必选     | 参数解释：源桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| sourceObjectKey         | String            | 必选     | 参数解释：源对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| newObjectMetadata       | ObjectMetadata    | 可选     | 参数解释：目标对象的自定义元数据，详见ObjectMetadata。约束限制：replaceMetadata需与newObjectMetadata配合使用。默认取值：无 |
| replaceMetadata         | boolean           | 可选     | 参数解释：复制对象时，是否重写源对象的元数据。约束限制：replaceMetadata需与newObjectMetadata配合使用。取值范围：true：重写源对象的元数据。false：不重写源对象的元数据。默认取值：无 |
| ifModifiedSince         | Cangjie.util.Date | 可选     | 参数解释：如果源对象的修改时间早于该参数值指定的时间，则进行复制，否则返回错误。约束限制：如果包含ifUnmodifiedSince并且不符合，或者包含ifMatchTag并且不符合，或者包含ifModifiedSince并且不符合，或者包含ifNoneMatchTag并且不符合，则复制失败，抛出异常中HTTP状态码为：412 precondition failed。ifModifiedSince和ifNoneMatchTag可以一起使用；ifUnmodifiedSince和ifMatchTag可以一起使用。默认取值：无 |
| ifUnmodifiedSince       | Cangjie.util.Date | 可选     | 参数解释：如果源对象的修改时间晚于该参数值指定的时间，则进行复制，否则返回错误。约束限制：如果包含ifUnmodifiedSince并且不符合，或者包含ifMatchTag并且不符合，或者包含ifModifiedSince并且不符合，或者包含ifNoneMatchTag并且不符合，则复制失败，抛出异常中HTTP状态码为：412 precondition failed。ifModifiedSince和ifNoneMatchTag可以一起使用；ifUnmodifiedSince和ifMatchTag可以一起使用。默认取值：无 |
| ifMatchTag              | String            | 可选     | 参数解释：指定一个预设的Etag值，如果源对象的ETag值与该参数值相同，则返回对象内容，否则返回错误。其中，源对象的ETag值是指源对象数据的MD5校验值。约束限制：如果包含ifUnmodifiedSince并且不符合，或者包含ifMatchTag并且不符合，或者包含ifModifiedSince并且不符合，或者包含ifNoneMatchTag并且不符合，则复制失败，抛出异常中HTTP状态码为：412 precondition failed。ifModifiedSince和ifNoneMatchTag可以一起使用；ifUnmodifiedSince和ifMatchTag可以一起使用。取值范围：长度为32的字符串。默认取值：无 |
| ifNoneMatchTag          | String            | 可选     | 参数解释：指定一个预设的Etag值，如果源对象的ETag值与该参数值不相同，则返回对象内容，否则返回错误。其中，源对象的ETag值是指源对象数据的MD5校验值。约束限制：如果包含ifUnmodifiedSince并且不符合，或者包含ifMatchTag并且不符合，或者包含ifModifiedSince并且不符合，或者包含ifNoneMatchTag并且不符合，则复制失败，抛出异常中HTTP状态码为：412 precondition failed。ifModifiedSince和ifNoneMatchTag可以一起使用；ifUnmodifiedSince和ifMatchTag可以一起使用。取值范围：长度为32的字符串。默认取值：无 |
| versionId               | String            | 可选     | 参数解释：源对象版本号。取值范围：长度为32的字符串。默认取值：无 |
| sseCHeaderSource        | SseCHeader        | 可选     | 参数解释：服务端解密头信息，用于解密源对象。详见SseCHeader。默认取值：无 |

表3 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表4 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表5 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表6 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表7 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表8 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

表9 AccessControlList

| 参数名称  | 参数类型                | 是否必选 | 参数类型                                                     |
| --------- | ----------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                   | 可选     | 参数解释：桶所有者的信息，详见Owner。                        |
| delivered | boolean                 | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set<GrantAndPermission> | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表10 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表11 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表12 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表13 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表14 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表15 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表16 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Cangjie SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默认取值：无 |

表17 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

#### 返回结果说明

表18 CopyObjectResult

| 参数名称            | 参数类型            | 描述                                                         |
| ------------------- | ------------------- | ------------------------------------------------------------ |
| statusCode          | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders     | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| lastModified        | Cangjie.util.Date   | 参数解释：目标对象的最近一次修改时间。默认取值：无           |
| etag                | String              | 参数解释：目标对象的ETag值。对象的Base64编码的128位MD5摘要。ETag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时ETag为A，下载对象时ETag为B，则说明对象内容发生了变化。ETag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的ETag。约束限制：当对象是服务端加密的对象时，ETag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| versionId           | String              | 参数解释：目标对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| copySourceVersionId | String              | 参数解释：源对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| storageClass        | StorageClassEnum    | 参数解释：目标对象的存储类别。取值范围：详见StorageClassEnum。默认取值：无 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
       var copyObjectRequest =  CopyObjectRequest("cangjie12", "testkey", "cangjie", "testkey")
     var copyObjectResult =  obsClient.copyObject(copyObjectRequest)
     println(copyObjectResult.getEtag())
```

# 59.分段复制(Cangjie SDK)



#### 功能说明

分段复制是分段上传的一种特殊情况，即分段上传任务中的段可以通过复制OBS指定桶中现有对象（或对象的一部分）来实现。

您可以通过ObsClient.copyPart来复制段。

#### 接口约束

- 您必须是桶拥有者或拥有复制对象的权限，才能复制对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- 用户有待复制的源对象的读权限。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 复制对象操作的请求需要通过头域携带拷贝的原桶和对象信息，不能携带消息实体。
- 支持同区域跨桶复制，不支持跨区域复制。
- 如果待复制的源对象是归档存储类别，则必须先恢复源对象才能进行复制。

#### 方法定义

obsClient.copyPart(request:CopyPartRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型        | 是否必选 | 描述                                                  |
| -------- | --------------- | -------- | ----------------------------------------------------- |
| request  | CopyPartRequest | 必选     | 参数解释：分段复制对象请求参数，详见CopyPartRequest。 |

表2 CopyPartRequest

| 参数名称              | 参数类型   | 是否必选 | 描述                                                         |
| --------------------- | ---------- | -------- | ------------------------------------------------------------ |
| sourceBucketName      | String     | 必选     | 参数解释：源桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| sourceObjectKey       | String     | 必选     | 参数解释：源对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| destinationBucketName | String     | 必选     | 参数解释**：目标桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| destinationObjectKey  | String     | 必选     | 参数解释：目标对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| byteRangeStart        | Long       | 可选     | 参数解释：指定复制源对象的起始位置。取值范围：非负整数，单位：字节。默认取值：0 |
| byteRangeEnd          | Long       | 可选     | 参数解释：指定复制源对象的结束位置。约束限制：取值必须大于RangeStart，如果该值大于对象长度-1，实际仍取对象长度-1，单位为字节。取值范围：非负整数，单位：字节。默认取值：无 |
| sseCHeaderSource      | SseCHeader | 可选     | 参数解释：服务端加密头信息，用于解密源对象。详情参见SseCHeader。 |
| sseCHeaderDestination | SseCHeader | 可选     | 参数解释：服务端加密头信息，用于加密目标对象。详情参见SseCHeader。约束限制：如果客户端的对象上传时，使用了客户提供的加密密钥进行服务端加密，当下载对象时，同样也必须在消息中提供密钥。 |
| versionId             | String     | 可选     | 参数解释：源对象的版本号。例如：G001117FCE89978B0000401205D5DC9A。如果源对象存在多个版本，可以指定该参数。取值范围：长度为32的字符串。默认取值：无 |
| partNumber            | int        | 必选     | 参数解释：段号。取值范围：取值范围是[1,10000]的非负整数。默认取值：无 |
| uploadId              | String     | 必选     | 参数解释：分段上传任务的ID，例如：000001648453845DBB78F2340DD460D8。取值范围：长度为32的字符串。默认取值：无 |

表3 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表4 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表5 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

#### 分段复制返回结果说明

表6 CopyPartResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| partNumber      | int                 | 数解释：段号。取值范围：取值范围是[1,10000]的非负整数。默认取值：无 |
| etag            | String              | 参数解释：对象的etag值，即Base64编码的128位MD5摘要。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| lastModified    | java.util.Date      | 参数解释：目标段的最近一次修改时间。默认取值：无             |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
	//创建桶
        var createBucketRequest = CreateBucketRequest("cn-east-3", "testcopypartsourceobject")
        obsClient.createBucket(createBucketRequest)
        //创建桶
        var createBucketRequest1 = CreateBucketRequest("cn-east-3", "testcopypartdestobject")
        obsClient.createBucket(createBucketRequest1)
        //文件上传
        var path = Path("src/obstest/breakpoint.txt")
        var file = File(path, OpenOption.Open(true, false))
        var putObjectRequest = PutObjectRequest()
        putObjectRequest.setFile(file)
        putObjectRequest.setFileName("breakpoint.txt")
        putObjectRequest.setBucketName("testcopypartsourceobject")
        putObjectRequest.setObjectKey("copypartobjectsource")
        var obsfile = obsClient.putObject(putObjectRequest)
        println(obsfile.getObjectUrl())

        // 初始化分段上传任务
        var request = InitiateMultipartUploadRequest("testcopypartdestobject", "copypartobjectdest")
        var result = obsClient.initiateMultipartUpload(request)
        var uploadId = result.getUploadId()
        println("uploadId:" + uploadId + "\n")
        // 获取大对象信息

        var metadata = obsClient.getObjectMetadata(
            GetObjectMetadataRequest("testcopypartsourceobject", "copypartobjectsource"))
        // 每段复制100MB
        var partSize = 1000 * 1024
        var objectSize = metadata.getContentLength()
        // 计算需要复制的段数
        var partCount = objectSize / partSize + 1
        if (objectSize % partSize == 0) {
            partCount = objectSize / partSize
        }

        var partEtags: ArrayList<PartEtag> = ArrayList<PartEtag>()
        // 执行并发复制段

        for (i in 0..partCount) {
            // 复制段起始位置
            var rangeStart = i * partSize
            // 复制段结束位置
            var rangeEnd = rangeStart + partSize - 1
            if (i + 1 == partCount) {
                rangeEnd = objectSize - 1
            }
            // 分段号
            var partNumber = i + 1
            var request = CopyPartRequest()
            request.setUploadId(uploadId)
            request.setSourceBucketName("testcopypartsourceobject")
            request.setSourceObjectKey("copypartobjectsource")
            request.setDestinationBucketName("testcopypartdestobject")
            request.setDestinationObjectKey("copypartobjectdest")
            request.setByteRangeStart(rangeStart)
            request.setByteRangeEnd(rangeEnd)
            request.setPartNumber(partNumber)
            var result = CopyPartResult()
            try {
                result = obsClient.copyPart(request)
                println("Part# ${partNumber} done\n")
                partEtags.append(PartEtag(result.getEtag().getOrThrow(), result.getPartNumber().getOrThrow()))
            } catch (e: Exception) {
                e.printStackTrace()
            }
        }

        // 合并段
        var completeMultipartUploadRequest = CompleteMultipartUploadRequest("testcopypartdestobject",
            "copypartobjectdest", uploadId, partEtags)
        obsClient.completeMultipartUpload(completeMultipartUploadRequest)
        println("copyObject successfully")

```









# 60.判断对象是否存在(Cangjie SDK)



#### 功能说明

判断对象是否存在，返回的结果中HTTP状态码为200表明对象存在，否则返回404表明对象或桶不存在。

#### 接口约束

- 您必须是桶拥有者或拥有列举桶内对象的权限，才能判断判断对象是否存在。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:ListBucket权限，如果使用桶策略则需授予ListBucket权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

doesObjectExist(request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                 | 是否必选 | 描述                                                         |
| -------- | ------------------------ | -------- | ------------------------------------------------------------ |
| request  | GetObjectMetadataRequest | 必选     | 参数解释：设置对象属性请求参数，详见GetObjectMetadataRequest。 |

表2 GetObjectMetadataRequest

| 参数名称      | 参数类型                | 是否必选 | 描述                                                         |
| ------------- | ----------------------- | -------- | ------------------------------------------------------------ |
| bucketName    | String                  | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey     | String                  | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId     | String                  | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| userHeaders   | HashMap<String, String> | 可选     | 参数解释：用户头域列表。HashMap中第一个String代表用户头域名称，第二个String代表用户头域名称对应的取值。通过每个SDK设置的用户头域userHeader透传给服务端，使SDK不做处理，让后续使用更灵活。取值范围：长度为32的字符串。默认取值：无 |
| encodeHeaders | boolean                 | 可选     | 参数解释：设置对象元数据接口允许指定是否编解码http头域。取值范围：true：对象元数据接口允许进行编解码http头域。false：对象元数据接口允许不进行编解码http头域。默认取值：默认为true，默认会进行编解码。 |
| sseHeader     | SseCHeader              | 可选     | 参数解释：服务端解密头信息。详见SseCHeader。                 |

表3 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表4 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表5 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

#### 返回结果说明

| 方法名称                                                | 返回值类型 | 说明                           |
| ------------------------------------------------------- | ---------- | ------------------------------ |
| doesObjectExist(final GetObjectMetadataRequest request) | boolean    | 用于判断桶中相关对象是否存在。 |

#### 代码示例

```
	// endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "xxxxxxxxx"
    var sk = "xxxxxxxxxxxx"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak,sk,endPoint)
      var  exists =  obsClient.doesObjectExist("cangjie", "testkey")
     println(exists)
```





# 61.通过临时URL访问OBS(Cangjie SDK)



#### 功能说明

OBS客户端支持通过访问密钥、请求方法类型、请求参数等信息生成一个在Query参数中携带鉴权信息的URL，可将该URL提供给其他用户进行临时访问。在生成URL时，您需要指定URL的有效期来限制访客用户的访问时长。

如果您想授予其他用户对桶或对象临时进行其他操作的权限（例如上传或下载对象），则需要生成带对应请求的URL后（例如使用生成PUT请求的URL上传对象），将该URL提供给其他用户。

如果遇到跨域报错、签名不匹配问题，请参考以下步骤排查问题：

1. 未配置跨域，需要在控制台配置CORS规则，请参考配置桶允许跨域请求。
2. 签名计算问题，请参考URL中携带签名排查签名参数是否正确；比如上传对象功能，后端将Content-Type参与计算签名生成授权URL，但是前端使用授权URL时没有设置Content-Type字段或者传入错误的值，此时会出现跨域错误。解决方案为：Content-Type字段前后端保持一致。
3. 不支持通过CDN加速后的域名生成临时访问URL。





通过该方式可支持的操作以及相关信息见下表：

表1 HttpMethodEnum & SpecialParamEnum

| 操作名             | HTTP请求方法（OBS Cangjie SDK对应值） | 特殊操作符（OBS Cangjie SDK对应值） | 是否需要桶名 | 是否需要对象名 |
| ------------------ | ------------------------------------- | ----------------------------------- | ------------ | -------------- |
| 创建桶             | HttpMethodEnum.PUT                    | N/A                                 | 是           | 否             |
| 获取桶列表         | HttpMethodEnum.GET                    | N/A                                 | 否           | 否             |
| 删除桶             | HttpMethodEnum.DELETE                 | N/A                                 | 是           | 否             |
| 列举桶内对象       | HttpMethodEnum.GET                    | N/A                                 | 是           | 否             |
| 列举桶内多版本对象 | HttpMethodEnum.GET                    | SpecialParamEnum.VERSIONS           | 是           | 否             |
| 列举分段上传任务   | HttpMethodEnum.GET                    | SpecialParamEnum.UPLOADS            | 是           | 否             |
| 获取桶元数据       | HttpMethodEnum.HEAD                   | N/A                                 | 是           | 否             |
| 获取桶区域位置     | HttpMethodEnum.GET                    | SpecialParamEnum.LOCATION           | 是           | 否             |
| 获取桶存量信息     | HttpMethodEnum.GET                    | SpecialParamEnum.STORAGEINFO        | 是           | 否             |
| 设置桶配额         | HttpMethodEnum.PUT                    | SpecialParamEnum.QUOTA              | 是           | 否             |
| 获取桶配额         | HttpMethodEnum.GET                    | SpecialParamEnum.QUOTA              | 是           | 否             |
| 设置桶存储类别     | HttpMethodEnum.PUT                    | SpecialParamEnum.STORAGEPOLICY      | 是           | 否             |
| 获取桶存储类别     | HttpMethodEnum.GET                    | SpecialParamEnum.STORAGEPOLICY      | 是           | 否             |
| 设置桶访问权限     | HttpMethodEnum.PUT                    | SpecialParamEnum.ACL                | 是           | 否             |
| 获取桶访问权限     | HttpMethodEnum.GET                    | SpecialParamEnum.ACL                | 是           | 否             |
| 开启/关闭桶日志    | HttpMethodEnum.PUT                    | SpecialParamEnum.LOGGING            | 是           | 否             |
| 查看桶日志         | HttpMethodEnum.GET                    | SpecialParamEnum.LOGGING            | 是           | 否             |
| 设置桶策略         | HttpMethodEnum.PUT                    | SpecialParamEnum.POLICY             | 是           | 否             |
| 查看桶策略         | HttpMethodEnum.GET                    | SpecialParamEnum.POLICY             | 是           | 否             |
| 删除桶策略         | HttpMethodEnum.DELETE                 | SpecialParamEnum.POLICY             | 是           | 否             |
| 设置生命周期规则   | HttpMethodEnum.PUT                    | SpecialParamEnum.LIFECYCLE          | 是           | 否             |
| 查看生命周期规则   | HttpMethodEnum.GET                    | SpecialParamEnum.LIFECYCLE          | 是           | 否             |
| 删除生命周期规则   | HttpMethodEnum.DELETE                 | SpecialParamEnum.LIFECYCLE          | 是           | 否             |
| 设置托管配置       | HttpMethodEnum.PUT                    | SpecialParamEnum.WEBSITE            | 是           | 否             |
| 查看托管配置       | HttpMethodEnum.GET                    | SpecialParamEnum.WEBSITE            | 是           | 否             |
| 清除托管配置       | HttpMethodEnum.DELETE                 | SpecialParamEnum.WEBSITE            | 是           | 否             |
| 设置桶多版本状态   | HttpMethodEnum.PUT                    | SpecialParamEnum.VERSIONING         | 是           | 否             |
| 查看桶多版本状态   | HttpMethodEnum.GET                    | SpecialParamEnum.VERSIONING         | 是           | 否             |
| 设置跨域规则       | HttpMethodEnum.PUT                    | SpecialParamEnum.CORS               | 是           | 否             |
| 查看跨域规则       | HttpMethodEnum.GET                    | SpecialParamEnum.CORS               | 是           | 否             |
| 删除跨域规则       | HttpMethodEnum.DELETE                 | SpecialParamEnum.CORS               | 是           | 否             |
| 设置桶标签         | HttpMethodEnum.PUT                    | SpecialParamEnum.TAGGING            | 是           | 否             |
| 查看桶标签         | HttpMethodEnum.GET                    | SpecialParamEnum.TAGGING            | 是           | 否             |
| 删除桶标签         | HttpMethodEnum.DELETE                 | SpecialParamEnum.TAGGING            | 是           | 否             |
| 上传对象           | HttpMethodEnum.PUT                    | N/A                                 | 是           | 是             |
| 追加上传           | HttpMethodEnum.POST                   | SpecialParamEnum.APPEND             | 是           | 是             |
| 下载对象           | HttpMethodEnum.GET                    | N/A                                 | 是           | 是             |
| 复制对象           | HttpMethodEnum.PUT                    | N/A                                 | 是           | 是             |
| 删除对象           | HttpMethodEnum.DELETE                 | N/A                                 | 是           | 是             |
| 批量删除对象       | HttpMethodEnum.POST                   | SpecialParamEnum.DELETE             | 是           | 是             |
| 获取对象属性       | HttpMethodEnum.HEAD                   | N/A                                 | 是           | 是             |
| 设置对象访问权限   | HttpMethodEnum.PUT                    | SpecialParamEnum.ACL                | 是           | 是             |
| 查看对象访问权限   | HttpMethodEnum.GET                    | SpecialParamEnum.ACL                | 是           | 是             |
| 初始化分段上传任务 | HttpMethodEnum.POST                   | SpecialParamEnum.UPLOADS            | 是           | 是             |
| 上传段             | HttpMethodEnum.PUT                    | N/A                                 | 是           | 是             |
| 复制段             | HttpMethodEnum.PUT                    | N/A                                 | 是           | 是             |
| 列举已上传的段     | HttpMethodEnum.GET                    | N/A                                 | 是           | 是             |
| 合并段             | HttpMethodEnum.POST                   | N/A                                 | 是           | 是             |
| 取消分段上传任务   | HttpMethodEnum.DELETE                 | N/A                                 | 是           | 是             |
| 恢复归档存储对象   | HttpMethodEnum.POST                   | SpecialParamEnum.RESTORE            | 是           | 是             |

通过OBS Cangjie SDK生成临时URL访问OBS的步骤如下：

1. 通过ObsClient.createTemporarySignature生成带签名信息的URL。
2. 使用任意HTTP库发送HTTP/HTTPS请求，访问OBS服务。

#### 接口约束

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.createTemporarySignature(request:TemporarySignatureRequest )

#### 请求参数说明

表2 请求参数列表

| 参数名称 | 参数类型                  | 是否必选 | 描述                                                       |
| -------- | ------------------------- | -------- | ---------------------------------------------------------- |
| request  | TemporarySignatureRequest | 必选     | 参数解释：临时url创建请求，详见TemporarySignatureRequest。 |

表3 TemporarySignatureRequest

| 参数名称     | 参数类型            | 是否必选 | 描述                                                         |
| ------------ | ------------------- | -------- | ------------------------------------------------------------ |
| bucketName   | String              | 可选     | 参数解释：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| objectKey    | String              | 可选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| specialParam | SpecialParamEnum    | 可选     | 参数解释：请求中可能用到的特殊参数，代表要操作的子资源。取值范围：详见SpecialParamEnum。默认取值：无 |
| method       | HttpMethodEnum      | 必选     | 参数解释：HTTP方法类型。取值范围：详见HttpMethodEnum。默认取值：无 |
| headers      | Map<String, String> | 可选     | 参数解释：请求中携带的头域。请求头域列表Map中第一个String代表请求头域的名称，第二个String代表对应请求头域名称的取值。默认取值：无 |
| queryParams  | Map<String, Object> | 可选     | 参数解释：请求中携带的查询参数。参数列表Map中的String为查询参数的名称，Object为对应查询参数名称的取值。默认取值：无 |
| expires      | long                | 必选     | 参数解释：带授权信息的URL的过期时间。取值范围：大于等于0的整型数，单位：秒。默认取值：300秒 |
| requestDate  | Date                | 必选     | 参数解释：发起请求的时间。默认取值：无                       |

#### 返回结果说明

表4 TemporarySignatureResponse

| 参数名称                   | 参数类型            | 描述                                                         |
| -------------------------- | ------------------- | ------------------------------------------------------------ |
| signedUrl                  | String              | 参数解释：带授权信息的URL。默认取值：无                      |
| actualSignedRequestHeaders | Map<String, String> | 参数解释：通过带授权信息的URL发起请求时实际应携带的头域。头域列表Map中第一个String为请求头域的名称，第二个String为对应请求头域名称的取值。默认取值：无 |

#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
	var request = AbstractTemporarySignatureRequest()
    request.setMethod(HttpMethodEnum.GET)
    request.setExpires(1000)
    request.setBucketName("cangjie12")
    request.setObjectKey("testkey")
    var requestParamsMap = HashMap<String, String>()
    requestParamsMap.put("key", "testvalue")
    requestParamsMap.put("key1111", "testvalue11111")
    request.setQueryParams(requestParamsMap)
    var hearderMap = HashMap<String, String>()
    hearderMap.put("hearderKey", "hearderValue")
    hearderMap.put("hearderKey11111", "hearderValue11111")
    request.setHeaders(hearderMap)
    request.setSpecialParam(SpecialParamEnum.ACCESSLABEL)
    var response = obsClient.createTemporarySignature(request)
    println(response.getSignedUrl())

```



# 62.设置桶多版本状态(Cangjie SDK)



#### 功能说明

OBS支持多版本控制，您可以在一个桶中保留对象的多个版本，使您更方便地检索和还原各个版本，在意外操作或应用程序故障时快速恢复数据。更多多版本相关信息请参见多版本控制。

调用设置桶的多版本状态接口，您可以为指定桶设置多版本状态。



#### 接口约束

- 您必须是桶拥有者或拥有设置桶的多版本状态的权限，才能设置桶的多版本状态。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketVersioning权限，如果使用桶策略则需授予PutBucketVersioning权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。



#### 方法定义

obsClient.setBucketVersioning(request:SetBucketVersioningRequest )



#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                   | 是否必选 | 描述                                                         |
| -------- | -------------------------- | -------- | ------------------------------------------------------------ |
| request  | SetBucketVersioningRequest | 必选     | 参数解释：设置桶多版本状态请求参数，详见SetBucketVersioningRequest。 |

表2 SetBucketVersioningRequest

| 参数名称   | 参数类型             | 是否必选 | 描述                                                         |
| ---------- | -------------------- | -------- | ------------------------------------------------------------ |
| bucketName | String               | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| status     | VersioningStatusEnum | 必选     | 参数解释**：桶的多版本状态。取值范围：**详见VersioningStatusEnum。 |

表3 VersioningStatusEnum

| 常量名    | 原始值    | 说明         |
| --------- | --------- | ------------ |
| SUSPENDED | Suspended | 暂停多版本。 |
| ENABLED   | Enabled   | 开启多版本。 |

#### 返回结果说明

表4 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //创建桶
    var createBucketRequest = CreateBucketRequest("cn-east-3", "testsetbucketversioning")
    obsClient.createBucket(createBucketRequest)

//设置桶多版本状态
var request = SetBucketVersioningRequest("testsetbucketversioning", VersioningStatusEnum.ENABLED)
var ret = obsClient.setBucketVersioning(request)
println(ret.getStatusCode())

```



# 63.获取桶多版本状态(Cangjie SDK)



#### 功能说明

OBS支持多版本控制，您可以在一个桶中保留对象的多个版本，使您更方便地检索和还原各个版本，在意外操作或应用程序故障时快速恢复数据。更多多版本相关信息请参见多版本控制。

调用获取桶的多版本状态接口，您可以获取指定桶的多版本状态。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶的多版本状态的权限，才能获取桶的多版本状态。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketVersioning权限，如果使用桶策略则需授予GetBucketVersioning权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketVersioning(request:BaseBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                        |
| -------- | ----------------- | -------- | ----------------------------------------------------------- |
| request  | BaseBucketRequest | 必选     | 参数解释：查看桶多版本状态请求参数，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 BucketVersioningConfiguration

| 参数名称        | 参数类型             | 描述                                                         |
| --------------- | -------------------- | ------------------------------------------------------------ |
| statusCode      | int                  | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object>  | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| status          | VersioningStatusEnum | 参数解释**：桶的多版本状态。取值范围：**详见VersioningStatusEnum。 |

表4 VersioningStatusEnum

| 常量名    | 原始值    | 说明         |
| --------- | --------- | ------------ |
| SUSPENDED | Suspended | 暂停多版本。 |
| ENABLED   | Enabled   | 开启多版本。 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //获取桶对版本状态
        var request = BaseBucketRequest("testsetbucketversioning")
        var ret = obsClient.getBucketVersioning(request)
        println(ret.getStatusCode())

```



# 64.获取多版本对象(Cangjie SDK)



#### 功能说明

您可以通过ObsClient.getObject接口传入版本号（versionId）来获取桶中指定版本的对象。

#### 接口约束

- 您必须是桶拥有者或拥有下载对象的权限，才能下载对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObject权限，如果使用桶策略则需授予GetObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

- 对于存储类别为归档存储的对象，需要确认对象的状态为“已恢复”才能对其进行下载。

#### 方法定义

obsClient.getObject(request:GetObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型         | 是否必选 | 描述                                                       |
| -------- | ---------------- | -------- | ---------------------------------------------------------- |
| request  | GetObjectRequest | 必选     | 参数解释**：**桶下载对象时请求参数，详见GetObjectRequest。 |

表2 GetObjectRequest

| 参数名称          | 参数类型               | 是否必选 | 描述                                                         |
| ----------------- | ---------------------- | -------- | ------------------------------------------------------------ |
| bucketName        | String                 | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey         | String                 | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId         | String                 | 可选     | 参数解释：对象的版本号。版本号为空，默认下载最新版本的对象。取值范围：长度为32的字符串。默认取值：无。 |
| imageProcess      | String                 | 可选     | 参数解释：图片处理参数，描述针对对象的图片处理命令或处理样式。例如表示对图片依次进行缩放、旋转，取值：image/resize,m_fixed,w_100,h_100/rotate,90。取值范围：命令方式：image/命令参数。样式方式：style/样式名称。详细参数说明参见处理图片。默认取值：如果不输入处理命令，将返回原图。 |
| rangeStart        | Long                   | 可选     | 参数解释：指定下载对象的起始位置。取值范围：非负整数。默认取值：无 |
| rangeEnd          | Long                   | 可选     | 参数解释：指定下载对象的结束位置。约束限制：如果该值大于对象长度-1，实际仍取对象长度-1。默认取值：无 |
| ifMatchTag        | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| ifNoneMatchTag    | String                 | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值不相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| IfModifiedSince   | Date                   | 可选     | 参数解释：如果对象在指定的时间后有修改，则返回对象内容，否则返回错误。默认取值：无 |
| IfUnmodifiedSince | Date                   | 可选     | 参数解释：如果对象在指定的时间后没有修改，则返回对象内容，否则返回错误。默认取值：无 |
| sseCHeader        | SseCHeader             | 可选     | 参数解释：服务端解密头信息，详见SseCHeader。                 |
| replaceMetadata   | ObjectRepleaceMetadata | 可选     | 参数解释：指定OBS返回请求的相关信息，详见ObjectRepleaceMetadata。 |
| progressListener  | ProgressListener       | 可选     | 参数解释：设置数据传输监听器，用于获取下载进度，详见ProgressListener。 |

表3 ObjectRepleaceMetadata

| 参数名称           | 参数类型 | 是否必选 | 描述                                                         |
| ------------------ | -------- | -------- | ------------------------------------------------------------ |
| contentType        | String   | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：无 |
| contentLanguage    | String   | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires            | String   | 可选     | 参数解释：响应中的Expires头。指定对象被下载时的网页的缓存过期时间。默认取值：无 |
| cacheControl       | String   | 可选     | 参数解释：响应中的Cache-Control头，指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentDisposition | String   | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示或在访问时弹出文件下载对话框。默认取值：无 |
| contentEncoding    | String   | 可选     | 参数解释：响应中的Content-Encoding头。指定对象被下载时的内容编码格式。默认取值：无 |

表4 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表5 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表6 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表7 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表8 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表9 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表10 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表11 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表12 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

#### 返回结果说明

表13 ObsObject

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| bucketName    | String         | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| owner         | Owner          | 参数解释：所有者，详见Owner。                                |
| metadata      | ObjectMetadata | 参数解释：对象元数据，详见ObjectMetadata。                   |
| objectContent | InputStream    | 参数解释：对象数据流。默认取值：无                           |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
  //获取多版本对象
  var getObjectRequest = GetObjectRequest()
  getObjectRequest.setBucketName("testsetbucketversioning")
  getObjectRequest.setObjectKey(objectKey)
  getObjectRequest.setVersionId(versionId)
  var obsObject = obsClient.getObject(getObjectRequest)
  var input = obsObject.getInputStream().getOrThrow()
  let output = ByteArrayStream()
  IOUtils.copyToStream(input, output)
  println(output.bytes().toString())
  println(String.fromUtf8(output.bytes()))

```





# 65.复制多版本对象(Cangjie SDK)



#### 功能说明

用户可以根据需要将存储在OBS上的多版本对象复制到其他路径下，为指定桶中的多版本对象创建一个副本。

您可以通过ObsClient.copyObject接口传入版本号（versionId）来复制多版本对象。

#### 接口约束

- 您必须是桶拥有者或拥有复制对象的权限，才能复制对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- 用户有待复制的源对象的读权限。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 复制对象操作的请求需要通过头域携带拷贝的原桶和对象信息，不能携带消息实体。
- 支持同区域跨桶复制，不支持跨区域复制。
- 目标对象大小范围是[0, 5GB]，如果源对象大小超过5GB，只能使用分段复制功能复制对象。
- 如果待复制的源对象是归档存储类别，则必须先恢复源对象才能进行复制。

#### 方法定义

obsClient.copyObject(request:CopyObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                |
| -------- | ----------------- | -------- | --------------------------------------------------- |
| request  | CopyObjectRequest | 必选     | 参数解释：复制对象请求参数，详见CopyObjectRequest。 |

表2 CopyObjectRequest

| 参数名称                | 参数类型          | 是否必选 | 描述                                                         |
| ----------------------- | ----------------- | -------- | ------------------------------------------------------------ |
| bucketName              | String            | 必选     | 参数解释**：目标桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey               | String            | 必选     | 参数解释：目标对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| sseKmsHeader            | SseKmsHeader      | 可选     | 参数解释：服务端加密头信息，用于加密目标对象。详见SseKmsHeader。默认取值：无 |
| sseCHeader              | SseCHeader        | 可选     | 参数解释：服务端加密头信息，用于加密目标对象。详见SseCHeader。默认取值：无 |
| acl                     | AccessControlList | 可选     | 参数解释：复制对象时可指定的预定义访问策略。详见AccessControlList。默认取值：无 |
| successRedirectLocation | String            | 可选     | 参数解释：此参数的值是一个URL，用于指定当此次请求操作成功响应后的重定向的地址。如果此参数值有效且操作成功，响应码为303，返回值中的Location头域由此参数以及桶名、对象名、对象的ETag组成。如果此参数值无效，则OBS忽略此参数的作用，返回值中的Location头域为对象地址，响应码根据操作成功或失败正常返回。默认取值：无 |
| sourceBucketName        | String            | 必选     | 参数解释：源桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| sourceObjectKey         | String            | 必选     | 参数解释：源对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| newObjectMetadata       | ObjectMetadata    | 可选     | 参数解释：目标对象的自定义元数据，详见ObjectMetadata。约束限制：newObjectMetadata需与replaceMetadata配合使用。默认取值：无 |
| replaceMetadata         | boolean           | 可选     | 参数解释：复制对象时，是否重写源对象的元数据。约束限制：replaceMetadata需与newObjectMetadata配合使用。取值范围：true：重写源对象的元数据。false：不重写源对象的元数据。默认取值：无 |
| ifModifiedSince         | java.util.Date    | 可选     | 参数解释：如果源对象在指定的时间后有修改，则进行复制，否则抛出异常。默认取值：无 |
| ifUnmodifiedSince       | java.util.Date    | 可选     | 参数解释：如果源对象在指定的时间后没有修改，则进行复制，否则抛出异常。。默认取值：无 |
| ifMatchTag              | String            | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值相同，则返回对象内容，否则返回错误。其中，源对象的ETag值是指源对象数据的MD5校验值。约束限制：如果包含ifUnmodifiedSince并且不符合，或者包含ifMatchTag并且不符合，或者包含ifModifiedSince并且不符合，或者包含ifNoneMatchTag并且不符合，则复制失败，抛出异常中HTTP状态码为：412 precondition failed。ifModifiedSince和ifNoneMatchTag可以一起使用；ifUnmodifiedSince和ifMatchTag可以一起使用。取值范围：长度为32的字符串。默认取值：无 |
| ifNoneMatchTag          | String            | 可选     | 参数解释：指定一个预设的Etag值，如果下载对象的ETag值与该参数值不相同，则返回对象内容，否则返回错误。取值范围：长度为32的字符串。默认取值：无 |
| versionId               | String            | 可选     | 参数解释：源对象版本号。取值范围：长度为32的字符串。默认取值：无 |
| sseCHeaderSource        | SseCHeader        | 可选     | 参数解释：服务端解密头信息，用于解密源对象。详见SseCHeader。默认取值：无 |

表3 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表4 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表5 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表6 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表7 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表8 AccessControlList

| 参数名称  | 参数类型                                                     | 是否必选 | 参数类型                                                     |
| --------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| owner     | Owner                                                        | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean                                                      | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set[GrantAndPermission](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1005.html#obs_21_1005__table1966620295123) | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表9 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表10 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表11 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表12 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表13 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表14 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表15 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表16 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

#### 返回结果说明

表17 CopyObjectResult

| 参数名称            | 参数类型            | 描述                                                         |
| ------------------- | ------------------- | ------------------------------------------------------------ |
| statusCode          | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders     | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| lastModified        | java.util.Date      | 参数解释：目标对象的最近一次修改时间。默认取值：无           |
| etag                | String              | 参数解释：目标对象的ETag值。对象的Base64编码的128位MD5摘要。ETag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时ETag为A，下载对象时ETag为B，则说明对象内容发生了变化。ETag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的ETag。约束限制：当对象是服务端加密的对象时，ETag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| versionId           | String              | 参数解释：目标对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| copySourceVersionId | String              | 参数解释：源对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| storageClass        | StorageClassEnum    | 参数解释：目标对象的存储类别。取值范围：详见StorageClassEnum。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
     // 复制多版本对象
     var request: CopyObjectRequest = CopyObjectRequest()
     request.setSourceBucketName("testsetbucketversioning")
     request.setSourceObjectKey(objectKey)
     // 设置要复制对象的版本号
     request.setVersionId(versionId)
     request.setDestinationBucketName("testsetbucketversioningcopy")
     request.setDestinationObjectKey("copyObjectKey")
     obsClient.copyObject(request)
     println("copyObject successfully")

```



# 66.恢复多版本归档存储对象(Cangjie SDK)



#### 功能说明

如果要下载归档存储对象，需要先将归档存储对象恢复。恢复归档存储对象的恢复选项可支持两类，见RestoreTierEnum：

您可以通过ObsClient.restoreObject接口传入版本号（versionId）来恢复多版本归档存储对象。

#### 接口约束

- 您必须是桶拥有者或拥有恢复归档存储对象的权限，才能恢复归档存储对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:RestoreObject权限，如果使用桶策略则需授予RestoreObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的Region与Endpoint的对应关系，详细信息请参见地区与终端节点。
- ObsClient.restoreObject中指定的对象必须是归档存储类别，否则调用该接口会抛出异常。

#### 方法定义

obsClient.restoreObject(request:RestoreObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型             | 是否必选 | 描述                                                         |
| -------- | -------------------- | -------- | ------------------------------------------------------------ |
| request  | RestoreObjectRequest | 必选     | 参数解释**：**恢复多版本归档存储对象请求参数，详见RestoreObjectRequest。 |

表2 RestoreObjectRequest

| 参数名称   | 参数类型        | 是否必选 | 描述                                                         |
| ---------- | --------------- | -------- | ------------------------------------------------------------ |
| bucketName | String          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String          | 可选     | 参数解释：待恢复归档存储对象的版本号。取值范围：长度为32的字符串。默认取值：无，如果不设置则默认指定最新版本的对象。 |
| days       | int             | 必选     | 参数解释：恢复对象后，会生成一个对象的标准存储副本，此参数指定恢复有效期，即标准存储副本的保存时间。约束限制：取值必须是正整数。取值范围：[1, 30]，单位：天。默认取值：无 |
| tier       | RestoreTierEnum | 可选     | 参数解释：恢复选项，表示恢复对象所耗的时间。取值范围：详见RestoreTierEnum。默认取值：默认取值为标准恢复。 |

表3 RestoreTierEnum

| 可选值    | 原始值    | 描述                        |
| --------- | --------- | --------------------------- |
| EXPEDITED | Expedited | 快速恢复，恢复耗时1~5分钟。 |
| STANDARD  | Standard  | 标准恢复，恢复耗时3~5小时。 |

#### 返回结果说明

表4 RestoreObjectStatus

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
   //恢复多版本存档
   var request: RestoreObjectRequest = RestoreObjectRequest("testrestoreobjectversion", "versionObject", 1)
   request.setRestoreTier(RestoreTierEnum.EXPEDITED)
   request.setVersionId(versionId)
   obsClient.restoreObject(request)
   println("RestoreObject successfully")

```





# 67.列举多版本对象(Cangjie SDK)



#### 功能说明

用列举桶内对象接口，可列举指定桶内的部分或所有多版本对象的描述信息。您还可以通过设置前缀、数量、起始位置等参数，返回符合您筛选条件的多版本对象信息。返回结果以多版本对象名的字典序排序。

ObsClient.listVersions返回结果包含多版本对象和对象删除标记。

#### 接口约束

- 您必须是桶拥有者或拥有列举桶内多版本对象的权限，才能列举桶内多版本对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:ListBucketVersions权限，如果使用桶策略则需授予ListBucketVersions权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 每次至多返回1000个多版本对象，如果指定桶包含的对象数量大于1000，可以采用分页列举的方式返回桶中所有多版本对象。列举时，ListVersionsResult.isTruncated为true表明本次没有返回全部对象，可以通过ListVersionsResult.getNextKeyMarker和ListVersionsResult.getNextVersionIdMarker获取下次列举的起始位置。

#### 方法定义

obsClient.listVersions(request:ListVersionsRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                         |
| -------- | ------------------- | -------- | ------------------------------------------------------------ |
| request  | ListVersionsRequest | 必选     | 参数解释**：**列举多版本对象请求参数，详见ListVersionsRequest。 |

表2 请求参数ListVersionsRequest成员说明

| 参数**名称**    | 参数类型 | 是否必选 | 描述                                                         |
| --------------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName      | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| prefix          | String   | 可选     | 参数解释：限定返回的对象名必须带有prefix前缀。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| keyMarker       | String   | 可选     | 参数解释：列举多版本对象的起始位置，返回的对象列表将是对象名按照字典序排序后该参数以后的所有对象。约束限制：该字段仅用于多版本列举。取值范围：上次请求返回体的nextKeyMarker值。默认取值：无 |
| maxKeys         | int      | 可选     | 参数解释：列举多版本对象的最大数目，返回的对象列表将是按照字典顺序的最多前maxKeys个对象。取值范围：1~1000，当超出范围时，按照默认的1000进行处理。默认取值：1000 |
| delimiter       | String   | 可选     | 参数解释：将对象名进行分组的分隔符。如果指定了prefix，从prefix到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes；如果没有指定prefix，从对象名的首字符到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes。例如，桶中有3个对象，分别为abcd、abcde、bbcde。如果指定delimiter为d，prefix为a，abcd、abcde会被分成一组，形成一条前缀为abcd的commonPrefix；如果只指定delimiter为d，abcd、abcde会被分成一组，形成一条前缀为abcd的commonPrefix，而bbcde会被单独分成一组，形成一条前缀为bbcd的commonPrefix。对于并行文件系统，不携带此参数时默认列举是递归列举此目录下所有内容，会列举子目录。在大数据场景下（目录层级深、目录下文件多）的列举，建议设置[delimiter=/]，只列举当前目录下的内容，不列举子目录，提高列举效率。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionIdMarker | String   | 可选     | 参数解释：与keyMarker配合使用，返回的对象列表将是对象名和版本号按照字典序排序后该参数以后的所有对象。keyMarker指定对象名，versionIdMarker指定该对象的具体版本号，两者共同确定对象版本。约束限制：该字段只适用于多版本列举场景。如果versionIdMarker不是keyMarker的一个版本号，则该参数无效。取值范围：对象的版本号，即上次请求返回体的nextVersionIdMarker值。默认取值：无 |
| encodingType    | String   | 可选     | 参数解释：对响应中的部分元素进行指定类型的编码。如果 delimiter、keyMarker、prefix、nextKeyMarker 和 key 包含 xml 1.0 标准不支持的控制字符，可通过设置 encodingType 对响应中的 delimiter、keyMarker、prefix（包括 commonPrefixes 中的 prefix）、nextKeyMarker 和 key 进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |

#### 返回结果说明

表3 ListVersionsResult

| 参数名称            | 参数类型                                                     | 描述                                                         |
| ------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| bucketName          | String                                                       | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| prefix              | String                                                       | 参数解释：对象名的前缀，与请求中的该参数对应。例如，假设您拥有以下对象：logs/day1、logs/day2、logs/day3和ExampleObject.jpg。如果您将logs/指定为前缀，将返回以字符串“logs/”开头的三个对象。如果您指定空的前缀且请求中没有其他过滤条件，将返回桶中的所有对象。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionIdMarker     | String                                                       | 参数解释：keyMarker对象的对应版本号。与KeyMarker配合使用。返回的对象列表将是对象名和版本号按照字典序排序后该参数以后的所有对象。KeyMarker指定对象名，versionIdMarker指定该对象的具体版本号，两者共同确定对象版本约束限制：该字段只适用于多版本列举场景。如果versionIdMarker不是keyMarker的一个版本号，则该参数无效。取值范围：长度为32的字符串。默认取值：无 |
| nextVersionIdMarker | String                                                       | 参数解释：下次列举多版本对象请求的起始位置（versionIdMarker），与nextKeyMarker配合使用。如果本次没有返回全部结果，响应请求中将包含该元素，用于标明接下来请求的versionIdMarker值。约束限制：该字段只适用于多版本列举场景。取值范围：长度为32的字符串。默认取值：无 |
| objectSummaries     | List[ObsObject](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1007.html#obs_21_1007__table6401127151616) | 参数解释：对象信息，详见ObsObject。                          |
| commonPrefixes      | List<String>                                                 | 参数解释：当请求中设置了delimiter分组字符时，返回按Delimiter分组后的对象名称前缀列表。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| truncated           | boolean                                                      | 参数解释：表明本次请求是否返回了全部结果。因为每次列举返回对象的数量上限是1000个，如果对象个数大于1000，则无法通过一次请求返回全部结果。取值范围：true：表示没有返回全部结果。false：表示已返回了全部结果。默认取值：无 |
| keyMarker           | String                                                       | 参数解释：列举多版本对象的起始位置，与请求中的该参数对应。返回的对象列表将是对象名按照字典序排序后该参数以后的所有对象。约束限制：该字段仅用于多版本列举。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| maxKeys             | int                                                          | 参数解释：列举对象的最大数目，与请求中的该参数对应。返回的对象列表将是按照字典顺序的最多前maxKeys个对象。取值范围：1~1000，当超出范围时，按照默认的1000进行处理。默认取值：1000 |
| delimiter           | String                                                       | 参数解释：对象名按照此标识符进行分组。通常与prefix参数搭配使用，如果指定了prefix，从prefix到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes；如果没有指定prefix，从对象名的首字符到第一次出现delimiter间具有相同字符串的对象名会被分成一组，形成一条CommonPrefixes。例如，桶中有3个对象，分别为abcd、abcde、bbcde。如果指定delimiter为d，prefix为a，abcd、abcde会被分成一组，形成一条前缀为abcd的CommonPrefixes；如果只指定delimiter为d，abcd、abcde会被分成一组，形成一条前缀为abcd的CommonPrefixes，而bbcde会被单独分成一组，形成一条前缀为bbcd的CommonPrefixes。对于并行文件系统，不携带此参数时默认列举是递归列举此目录下所有内容，会列举子目录。在大数据场景下（目录层级深、目录下文件多）的列举，建议设置[delimiter=/]，只列举当前目录下的内容，不列举子目录，提高列举效率。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| nextKeyMarker       | String                                                       | 参数解释：下次列举多版本对象请求的起始位置。如果本次没有返回全部结果，响应请求中将包含该元素，用于标明接下来请求的keyMarker值。约束限制：该字段仅用于多版本列举。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| location            | String                                                       | 参数解释**：桶所在的区域。约束限制：该参数定义了桶将会被创建在哪个区域，如果使用的终端节点是obs.myhuaweicloud.com，可以不携带此参数；如果使用的终端节点不是obs.myhuaweicloud.com，则必须携带此参数。取值范围：当前有效的OBS区域和终端节点的更多信息，请参考地区和终端节点。终端节点即调用API的请求地址，不同服务不同区域的终端节点不同，您可以向企业管理员获取区域和终端节点信息。默认取值：**终端节点为obs.myhuaweicloud.com且用户未设定区域时，默认为华北-北京一（cn-north-1）。 |
| statusCode          | int                                                          | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders     | Map<String, Object>                                          | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| versions            | VersionOrDeleteMarker[]                                      | 参数解释：对象多版本信息，详见VersionOrDeleteMarker。        |

表4 ObsObject

| 参数名称      | 参数类型       | 描述                                                         |
| ------------- | -------------- | ------------------------------------------------------------ |
| bucketName    | String         | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey     | String         | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| owner         | Owner          | 参数解释：所有者，详见Owner。                                |
| metadata      | ObjectMetadata | 参数解释：对象元数据，详见ObjectMetadata。                   |
| objectContent | InputStream    | 参数解释：对象数据流。默认取值：无                           |

表5 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表6 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表7 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表8 VersionOrDeleteMarker

| 参数名称       | 参数类型         | 描述                                                         |
| -------------- | ---------------- | ------------------------------------------------------------ |
| bucketName     | String           | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| key            | String           | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId      | String           | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| isLatest       | boolean          | 参数解释：标识对象是否是最新的版本。取值范围：true：代表是最新的版本。false：代表非最新版本。默认取值：false |
| lastModified   | Date             | 参数解释：对象最近一次被修改的时间（UTC时间）。取值范围：UTC时间默认取值：无 |
| owner          | Owner            | 参数解释：用户信息，包含对象拥有者DomainId和对象拥有者名称，详见Owner。 |
| etag           | String           | 参数解释：对象的Base64编码的128位MD5摘要。ETag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。实际标签是对象的哈希。比如上传对象时ETag为A，下载对象时ETag为B，则说明对象内容发生了变化。ETag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，通过MD5加密后都有唯一的ETag。约束限制：当对象是服务端加密的对象时，ETag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| size           | long             | 参数解释：对象的字节数。取值范围：0~48.8TB，单位：字节。默认取值：无 |
| storageClass   | StorageClassEnum | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| isDeleteMarker | boolean          | 参数解释：是否为删除标记。取值范围：true：为删除标记。false：不为删除标记。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 简单列举多版本对象
    var request = ListVersionsRequest()
    request.setBucketName("testrestoreobjectversion")
    var result: ListVersionsResult = obsClient.listVersions(request)

```







# 68.设置多版本对象acl(Cangjie SDK)



#### 功能说明

OBS支持对对象的操作进行权限控制。默认情况下，只有对象的创建者才有该对象的读写权限。用户也可以设置其他的访问策略，比如对一个对象可以设置公共访问策略，允许所有人对其都有读权限。SSE-KMS方式加密的对象即使设置了ACL，跨租户也不生效。

OBS用户在上传对象时可以设置权限控制策略，也可以通过ACL操作API接口对已存在的对象更改或者获取ACL(access control list) 。

#### 接口约束

- 您必须是桶拥有者或拥有设置对象ACL的权限，才能设置对象ACL。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObjectAcl权限，如果使用桶策略则需授予PutObjectAcl权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 一个对象的ACL最多支持100条Grant授权。

#### 方法定义

obsClient.setObjectAcl(request:SetObjectAclRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                         |
| -------- | ------------------- | -------- | ------------------------------------------------------------ |
| request  | SetObjectAclRequest | 必选     | 参数解释**：**设置对象ACL请求参数，详见SetObjectAclRequest。 |

表2 SetObjectAclRequest

| 参数名称   | 参数类型          | 是否必选 | 描述                                                         |
| ---------- | ----------------- | -------- | ------------------------------------------------------------ |
| bucketName | String            | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String            | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String            | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| acl        | AccessControlList | 可选     | 参数解释**：指定对象的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |

表3 AccessControlList

| 参数名称  | 参数类型                                                     | 是否必选 | 参数类型                                                     |
| --------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| owner     | Owner                                                        | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean                                                      | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set[GrantAndPermission](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1008.html#obs_21_1008__table1966620295123) | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表4 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表5 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表6 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表7 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表8 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表9 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表10 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

#### 返回结果说明

表11 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 通过预定义访问策略设置多版本对象访问权限为私有读写
    var request2 = SetObjectAclRequest("testsetbucketversioning", objectKey,
    AccessControlList.REST_CANNED_PRIVATE, versionId)
    obsClient.setObjectAcl(request2)
    var acl: AccessControlList = AccessControlList()
    var owner = Owner()
    owner.setId(ownerid)
    // 租户id，必填
    acl.setOwner(owner)
    // 为所有用户设置读权限
    acl.grantPermission(GroupGrantee.ALL_USERS, Permission.PERMISSION_READ)
    // 设置多版本对象访问权限
    var request1 = SetObjectAclRequest("testsetbucketversioning", objectKey, acl, versionId)
    obsClient.setObjectAcl(request1)
    println("setObjectAcl successfully")

```

# 69.获取多版本对象权限(Cangjie SDK)



#### 功能说明

OBS支持对对象的操作进行权限控制。默认情况下，只有对象的创建者才有该对象的读写权限。OBS用户可以通过ACL操作API接口对已存在的对象更改或者获取ACL(access control list) 。

调用获取桶的获取多版本对象权限接口，将获取指定桶的获取多版本对象权限。

#### 接口约束

- 您必须是桶拥有者或拥有获取对象ACL的权限，才能获取对象ACL。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:GetObjectAcl权限，如果使用桶策略则需授予GetObjectAcl权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。

- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 用户必须拥有对指定对象读ACP(access control policy)的权限，才能执行获取对象ACL的操作。

#### 方法定义

obsClient.getObjectAcl(request:GetObjectAclRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                         |
| -------- | ------------------- | -------- | ------------------------------------------------------------ |
| request  | GetObjectAclRequest | 必选     | 参数解释**：**获取对象ACL请求参数，详见GetObjectAclRequest。 |

表2 GetObjectAclRequest请求参数列表

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String   | 必选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |

#### 返回结果说明

表3 AccessControlList

| 参数名称  | 参数类型                                                     | 是否必选 | 描述                                                         |
| --------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| owner     | Owner                                                        | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean                                                      | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | Set[GrantAndPermission](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1010.html#obs_21_1010__table1966620295123) | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表4 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?默认取值：无 |

表5 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表6 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表7 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表8 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表9 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 获取多版本对象访问权限
    var request3 = GetObjectAclRequest("testsetbucketversioning", objectKey)
    request3.setVersionId(versionId)
    var acl1 = obsClient.getObjectAcl(request3)
    println("getObjectAcl successfully")
    println(acl1.getOrThrow().toString())

```



# 70.删除多版本对象(Cangjie SDK)



#### 功能说明

为节省空间和成本，您可以根据需要删除指定桶中的对象。

您可以通过ObsClient.deleteObject接口传入版本号（versionId）删除多版本对象。

#### 接口约束

- 您必须是桶拥有者或拥有删除对象的权限，才能删除对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:DeleteObject权限，如果使用桶策略则需授予DeleteObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 桶没有开启多版本控制功能时，已删除的对象不可恢复，请谨慎操作。

#### 方法定义

obsClient.deleteObject(request:DeleteObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                      |
| -------- | ------------------- | -------- | --------------------------------------------------------- |
| request  | DeleteObjectRequest | 必选     | 参数解释**：**删除对象请求参数，详见DeleteObjectRequest。 |

表2 DeleteObjectRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String   | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |

#### 返回结果说明

表3 DeleteObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| deleteMarker    | boolean             | 参数解释：标识删除的对象是否是删除标记。取值范围：true：是删除标记。false：不是删除标记。默认取值：false |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 删除单个对象
    var request = DeleteObjectRequest("testdeletebbjectversion", objectkey, versionId)
    obsClient.deleteObject(request)
    println("deleteObject successfully")

```



# 71.批量删除多版本对象(Cangjie SDK)



#### 功能说明

为节省空间和成本，您可以根据需要删除指定桶中的多个对象。

批量删除对象特性用于将一个桶内的部分对象一次性删除，删除后不可恢复。批量删除对象要求返回结果里包含每个对象的删除结果。OBS的批量删除对象使用同步删除对象的方式，每个对象的删除结果返回给请求用户。

您可以通过ObsClient.deleteObjects接口传入版本号（versionId）删除多版本对象。

#### 接口约束

您必须是桶拥有者或拥有批量删除对象的权限，才能批量删除对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:DeleteObject权限，如果使用桶策略则需授予DeleteObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。
OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
桶没有开启多版本控制功能时，已删除的对象不可恢复，请谨慎操作。
批量删除对象一次能接收最大对象数目为1000个，如果超出限制，服务端会返回请求不合法。
并发任务分配后，在循环删除多个对象过程中， 如果发生内部错误， 有可能出现数据不一致的情况（某个对象索引数据删除但还有元数据）。

#### 方法定义

obsClient.deleteObjects(deleteRequest:DeleteObjectsRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称      | 参数类型             | 是否必选 | 描述                                                         |
| ------------- | -------------------- | -------- | ------------------------------------------------------------ |
| deleteRequest | DeleteObjectsRequest | 必选     | 参数解释**：**批量删除对象请求参数，详见DeleteObjectsRequest。 |

表2 DeleteObjectsRequest

| 参数名称       | 参数类型                                                     | 是否必选 | 描述                                                         |
| -------------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| bucketName     | String                                                       | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| keyAndVersions | List[KeyAndVersion](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1011.html#obs_21_1011__table1681555143414) | 必选     | 参数解释：待删除的对象列表，详情参考KeyAndVersion。          |
| quiet          | boolean                                                      | 可选     | 参数解释：批量删除对象的响应方式。取值范围：false：表示详细模式，返回删除成功和删除失败的所有结果。true：表示简单模式，只返回删除过程中出错的结果。默认取值：false |
| encodingType   | String                                                       | 可选     | 参数解释：用于指定对响应中的对象名objectKey进行指定类型的编码。如果objectKey包含xml 1.0标准不支持的控制字符，可通过设置该参数对响应中的objectKey进行编码。取值范围：可选值为url。默认取值：无，不设置则不编码。 |

表3 KeyAndVersion

| 参数名称  | 参数类型 | 是否必选 | 描述                                                         |
| --------- | -------- | -------- | ------------------------------------------------------------ |
| key       | String   | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId | String   | 可选     | 参数解释：对象的版本号，用于删除指定版本号的对象。取值范围：长度为32的字符串。默认取值：无，如果不设置则默认删除最新版本的对象。 |

#### 返回结果说明

表4 DeleteObjectsResult

| 参数名称             | 参数类型                                                     | 描述                                                         |
| -------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| statusCode           | int                                                          | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders      | Map<String, Object>                                          | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| deletedObjectResults | List[DeleteObjectResult](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1011.html#obs_21_1011__table15127104401815) | 参数解释：删除对象后的响应结果，详见DeleteObjectResult。     |
| errorResults         | List[ErrorResult](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1011.html#obs_21_1011__table93551914173820) | 参数解释：删除失败的对象列表，详见ErrorResult。              |

表5 DeleteObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| deleteMarker    | boolean             | 参数解释：标识删除的对象是否是删除标记。取值范围：true：是删除标记。false：不是删除标记。默认取值：false |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |

表6 ErrorResult

| 参数名称  | 参数类型 | 描述                                                         |
| --------- | -------- | ------------------------------------------------------------ |
| versionId | String   | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| errorCode | String   | 参数解释：删除失败的错误码。可参考OBS错误码。                |
| objectKey | String   | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| message   | String   | 参数解释：删除失败的错误原因。可参考OBS错误码。              |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    var request2 = DeleteObjectsRequest("testdeletebbjectversion")
    request2.setQuiet(false)
    var toDelete: ArrayList<KeyAndVersion> = ArrayList<KeyAndVersion>()
    for (v in result.getVersions()) {
    versionId = v.getVersionId()

    toDelete.append(KeyAndVersion(v.getObjectKey(), versionId))
    }

    request2.setKeyAndVersions(toDelete)
    var result1: DeleteObjectsResult = obsClient.deleteObjects(request2)
    println("deleteObjects successfully")
    for (result1 in result1.getDeletedObjectResults().getOrThrow()) {
    println("getDeletedObjectResults:" + result1.getObjectKey())
    }

    for (errorResults in result1.getErrorResults().getOrThrow()) {
    println("getErrorResults:" + errorResults.getObjectKey())
    }

```

# 72.设置生命周期规则(Cangjie SDK)



#### 功能说明

OBS支持用户调用设置桶的生命周期配置接口，为指定桶设置生命周期规则，实现定时删除桶中的对象或者定时转换对象的存储类别，从而节省存储费用，更多生命周期相关信息请参见生命周期管理。

1. 对象过期后会被OBS服务端自动删除。
2. 对象转换策略中的时间必须早于对象过期时间；历史版本对象转换策略中的时间也必须早于历史版本对象的过期时间。
3. 桶的多版本状态必须处于Enabled或者Suspended，历史版本对象转换策略和历史版本对象过期时间配置才能生效。

#### 接口约束

- 单个桶的生命周期规则条数没有限制，但一个桶中所有生命周期规则的XML描述总大小不能超过20KB。
- 您最多可以在一个并行文件系统下配置20条生命周期管理规则，超过20条将提示不支持。
- 您必须是桶拥有者或拥有设置桶的生命周期配置的权限，才能设置桶的生命周期配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutLifecycleConfiguration权限，如果使用桶策略则需授予PutLifecycleConfiguration权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
- 对象生命周期到期以后，对象将会永久删除，无法恢复。
- 归档存储不支持多AZ，因此不支持使用生命周期的存储类别转换功能，将多AZ的桶或对象转化为归档存储。

#### 方法定义

obsClient.setBucketLifecycle(request:SetBucketLifecycleRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称      | 参数类型                  | 是否必选 | 描述                                                         |
| ------------- | ------------------------- | -------- | ------------------------------------------------------------ |
| deleteRequest | SetBucketLifecycleRequest | 必选     | 参数解释**：**设置生命周期请求参数，详见SetBucketLifecycleRequest。 |

表2 SetBucketLifecycleRequest

| 参数名称        | 参数类型               | 是否必选 | 描述                                                         |
| --------------- | ---------------------- | -------- | ------------------------------------------------------------ |
| bucketName      | String                 | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值**：无 |
| lifecycleConfig | LifecycleConfiguration | 必选     | 参数解释：桶生命周期规则列表，详见LifecycleConfiguration。   |

表3 LifecycleConfiguration

| 参数名称 | 参数类型                                                     | 是否必选 | 描述                                     |
| -------- | ------------------------------------------------------------ | -------- | ---------------------------------------- |
| rules    | List[Rule](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1102.html#obs_21_1102__table1579215919527) | 可选     | 参数解释：桶生命周期规则列表，详见Rule。 |

表4 Rule

| 参数名称                     | 参数类型                                                     | 是否必选 | 描述                                                         |
| ---------------------------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| id                           | String                                                       | 可选     | 参数解释：生命周期规则ID。取值范围：长度大于0且不超过255的字符串。默认取值：无 |
| prefix                       | String                                                       | 必选     | 参数解释：对象名前缀，用以标识哪些对象可以匹配到当前这条规则。可为空字符串，代表匹配桶内所有对象。例如，假设您拥有以下对象：logs/day1、logs/day2、logs/day3和ExampleObject.jpg。如果您将ExampleObject.jpg指定为前缀，则规则仅应用于该特定对象。如果您将logs/指定为前缀，规则将应用于密钥名称以字符串“logs/”开头的三个对象。如果您指定空的前缀，规则将应用于桶中的所有对象。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| enabled                      | boolean                                                      | 必选     | 参数解释：标识当前规则是否启用。取值范围：true：当前规则启用。false：当前规则未启用。默认取值：无 |
| expiration                   | Expiration                                                   | 可选     | 参数解释：对象过期时间配置。详见Expiration。默认取值：无     |
| noncurrentVersionExpiration  | NoncurrentVersionExpiration                                  | 可选     | 参数解释：历史版本对象过期时间配置，详见NoncurrentVersionExpiration。约束限制：仅针对对象的历史版本。当前桶已启用（或开启后暂停）多版本。默认取值：无 |
| transitions                  | List[Transition](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1102.html#obs_21_1102__table459074282218) | 可选     | 参数解释：对象转换策略列表，用于使用生命周期规则转换对象的存储类别，包含生命周期配置的迁移时间和迁移后对象存储级别，详见Transition。约束限制：仅针对对象的最新版本。默认取值：无 |
| noncurrentVersionTransitions | List[NoncurrentVersionTransition](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1102.html#obs_21_1102__table159971744122413) | 可选     | 参数解释：历史版本对象转换策略列表，用于使用生命周期规则转换历史版本对象的存储类别，包含生命周期配置的迁移时间和迁移后对象存储级别，详见NoncurrentVersionTransition。约束限制：仅针对对象的历史版本。当前桶已启用（或开启后暂停）多版本。默认取值：无 |

表5 Expiration

| 参数名称 | 参数类型 | 是否必选               | 描述                                                         |
| -------- | -------- | ---------------------- | ------------------------------------------------------------ |
| days     | Integer  | 如果没有设置date则必选 | 参数解释：指定生命周期规则在对象最后更新过后多少天生效，即执行过期删除操作。约束限制：仅适用于对象的最新版本。取值范围：正整数，单位：天。默认取值：无 |
| date     | Date     | 如果没有设置days则必选 | 参数解释：指定OBS对该日期之前的对象执行生命周期规则，即执行过期删除操作。默认取值：无 |

表6 NoncurrentVersionExpiration

| 参数名称 | 参数类型 | 是否必选 | 描述                                                         |
| -------- | -------- | -------- | ------------------------------------------------------------ |
| days     | Integer  | 必选     | 参数解释：表示对象成为历史版本后第几天时过期。约束限制：仅针对历史版本。取值范围：正整数，单位：天。默认取值：无 |

表7 Transition

| 参数名称     | 参数类型         | 是否必选               | 描述                                                         |
| ------------ | ---------------- | ---------------------- | ------------------------------------------------------------ |
| days         | Integer          | 如果没有设置date则必选 | 参数解释：表示在对象创建时间后第几天时转换。约束限制：仅适用于对象的最新版本。取值范围：正整数，单位：天。默认取值：无 |
| date         | Date             | 如果没有设置days则必选 | 参数解释：表示对象转换的日期。默认取值：无                   |
| storageClass | StorageClassEnum | 必选                   | 参数解释：对象转换后的存储类别。约束限制：对象存储类别转换限制：仅支持将标准存储对象转换为低频访问存储对象，低频访问存储对象转换为标准存储对象需手动转换。仅支持将标准存储或低频访问存储对象转换为归档存储对象。如果要将归档存储对象转换为标准存储或低频访问存储对象，需要手动先恢复对象，然后手动转换存储类别。归档存储不支持多AZ。因此不支持使用生命周期的存储类别转换功能，将多AZ桶或对象的存储类别转化为归档存储。取值范围：生命周期转换的目标存储类别取值范围详见StorageClassEnum。默认取值：无 |

表8 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表9 NoncurrentVersionTransition

| 参数名称     | 参数类型         | 是否必选               | 描述                                                         |
| ------------ | ---------------- | ---------------------- | ------------------------------------------------------------ |
| days         | Integer          | 如果没有设置date则必选 | 参数解释：表示在对象创建时间后第几天时转换。约束限制：仅适用于历史版本。取值范围：正整数，单位：天。默认取值：无 |
| storageClass | StorageClassEnum | 必选                   | 参数解释：对象转换后的存储类别。约束限制：对象存储类别转换限制：仅支持将标准存储对象转换为低频访问存储对象，低频访问存储对象转换为标准存储对象需手动转换。仅支持将标准存储或低频访问存储对象转换为归档存储对象。如果要将归档存储对象转换为标准存储或低频访问存储对象，需要手动先恢复对象，然后手动转换存储类别。归档存储不支持多AZ。因此不支持使用生命周期的存储类别转换功能，将多AZ桶或对象的存储类别转化为归档存储。取值范围：生命周期转换的目标存储类别取值范围详见StorageClassEnum。默认取值：无 |

说明：

Transitions、Expiration、NoncurrentVersionTransitions、NoncurrentVersionExpiration、AbortIncompleteMultipartUpload不能全为空。

#### 返回结果说明

表10 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
 	//设置桶生命周期
     // 设置对象转换策略
     var config = LifecycleConfiguration()
     var rule = Rule()
     rule.setEnabled(true)
     rule.setId("rule3")
     rule.setPrefix("prefix")
     var transition = Transition()
     // 指定满足前缀的对象创建30天后转换
     transition.setDays(30)
     // 指定对象转换后的存储类型
     transition.setObjectStorageClass(StorageClassEnum.WARM)
     // 直接指定满足前缀的对象转换日期
     // transition.setDate(new SimpleDateFormat("yyyy-MM-dd").parse("2018-10-31"))
     rule.getTransitions().getOrThrow().append(transition)
     var noncurrentVersionTransition = NoncurrentVersionTransition()
     // 指定满足前缀的对象成为历史版本30天后转换
     noncurrentVersionTransition.setDays(30)
     // 指定历史版本对象转换后的存储类型
     noncurrentVersionTransition.setObjectStorageClass(StorageClassEnum.COLD)
     rule.getNoncurrentVersionTransitions().getOrThrow().append(noncurrentVersionTransition)
     // 设置碎片过期时间
     var abortIncompleteMultipartUpload = AbortIncompleteMultipartUpload()
     abortIncompleteMultipartUpload.setDaysAfterInitiation(7)
     rule.setAbortIncompleteMultipartUpload(abortIncompleteMultipartUpload)
     config.addRule(rule)
     var request = SetBucketLifecycleRequest("testsetbucketlifecycle", config)
     var ret = obsClient.setBucketLifecycle(request)
     println(ret.getStatusCode())
     println("setBucketLifecycle successfully")

```



# 73.获取生命周期规则(Cangjie SDK)



#### 功能说明

OBS支持用户配置指定的规则，实现定时删除桶中的对象或者定时转换对象的存储类别，从而节省存储费用，更多生命周期相关信息请参见生命周期管理。

调用获取桶的生命周期配置接口，您可以获取指定桶的生命周期策略。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶的生命周期配置的权限，才能获取桶的生命周期配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetLifecycleConfiguration权限，如果使用桶策略则需授予GetLifecycleConfiguration权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketLifecycle(request:BaseBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                         |
| -------- | ----------------- | -------- | ------------------------------------------------------------ |
| request  | BaseBucketRequest | 必选     | 参数解释**：**桶的基本信息请求参数列表，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 LifecycleConfiguration

| 参数名称        | 参数类型                                                     | 描述                                                         |
| --------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| rules           | List[Rule](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1103.html#obs_21_1103__table1579215919527) | 参数解释：桶生命周期规则列表，详见Rule。                     |
| statusCode      | int                                                          | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object>                                          | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

表4 Rule

| 参数名称                     | 参数类型                                                     | 是否必选 | 描述                                                         |
| ---------------------------- | ------------------------------------------------------------ | -------- | ------------------------------------------------------------ |
| id                           | String                                                       | 可选     | 参数解释：生命周期规则ID。取值范围：长度大于0且不超过255的字符串。默认取值：无 |
| prefix                       | String                                                       | 必选     | 参数解释：对象名前缀，用以标识哪些对象可以匹配到当前这条规则。可为空字符串，代表匹配桶内所有对象。例如，假设您拥有以下对象：logs/day1、logs/day2、logs/day3和ExampleObject.jpg。如果您将ExampleObject.jpg指定为前缀，则规则仅应用于该特定对象。如果您将logs/指定为前缀，规则将应用于密钥名称以字符串“logs/”开头的三个对象。如果您指定空的前缀，规则将应用于桶中的所有对象。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| enabled                      | boolean                                                      | 必选     | 参数解释：标识当前规则是否启用。取值范围：true：当前规则启用。false：当前规则未启用。默认取值：无 |
| expiration                   | Expiration                                                   | 可选     | 参数解释：对象过期时间配置。详见Expiration。默认取值：无     |
| noncurrentVersionExpiration  | NoncurrentVersionExpiration                                  | 可选     | 参数解释：历史版本对象过期时间配置，详见NoncurrentVersionExpiration。约束限制：仅针对对象的历史版本。当前桶已启用（或开启后暂停）多版本。默认取值：无 |
| transitions                  | List[Transition](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1103.html#obs_21_1103__table459074282218) | 可选     | 参数解释：对象转换策略列表，用于使用生命周期规则转换对象的存储类别，包含生命周期配置的迁移时间和迁移后对象存储级别，详见Transition。约束限制：仅针对对象的最新版本。默认取值：无 |
| noncurrentVersionTransitions | List[NoncurrentVersionTransition](https://support.huaweicloud.com/sdk-java-devg-obs/obs_21_1103.html#obs_21_1103__table159971744122413) | 可选     | 参数解释：历史版本对象转换策略列表，用于使用生命周期规则转换历史版本对象的存储类别，包含生命周期配置的迁移时间和迁移后对象存储级别，详见NoncurrentVersionTransition。约束限制：仅针对对象的历史版本。当前桶已启用（或开启后暂停）多版本。默认取值：无 |

表5 Expiration

| 参数名称 | 参数类型 | 是否必选               | 描述                                                         |
| -------- | -------- | ---------------------- | ------------------------------------------------------------ |
| days     | Integer  | 如果没有设置date则必选 | 参数解释：指定生命周期规则在对象最后更新过后多少天生效，即执行过期删除操作。约束限制：仅适用于对象的最新版本。取值范围：正整数，单位：天。默认取值：无 |
| date     | Date     | 如果没有设置days则必选 | 参数解释：指定OBS对该日期之前的对象执行生命周期规则，即执行过期删除操作。默认取值：无 |

表6 NoncurrentVersionExpiration

| 参数名称 | 参数类型 | 是否必选 | 描述                                                         |
| -------- | -------- | -------- | ------------------------------------------------------------ |
| days     | Integer  | 必选     | 参数解释：表示对象成为历史版本后第几天时过期。约束限制：仅针对历史版本。取值范围：正整数，单位：天。默认取值：无 |

表7 Transition

| 参数名称     | 参数类型         | 是否必选               | 描述                                                         |
| ------------ | ---------------- | ---------------------- | ------------------------------------------------------------ |
| days         | Integer          | 如果没有设置date则必选 | 参数解释：表示在对象创建时间后第几天时转换。约束限制：仅适用于对象的最新版本。取值范围：正整数，单位：天。默认取值：无 |
| date         | Date             | 如果没有设置days则必选 | 参数解释：表示对象转换的日期。默认取值：无                   |
| storageClass | StorageClassEnum | 必选                   | 参数解释：对象转换后的存储类别。约束限制：对象存储类别转换限制：仅支持将标准存储对象转换为低频访问存储对象，低频访问存储对象转换为标准存储对象需手动转换。仅支持将标准存储或低频访问存储对象转换为归档存储对象。如果要将归档存储对象转换为标准存储或低频访问存储对象，需要手动先恢复对象，然后手动转换存储类别。归档存储不支持多AZ。因此不支持使用生命周期的存储类别转换功能，将多AZ桶或对象的存储类别转化为归档存储。取值范围：生命周期转换的目标存储类别取值范围详见StorageClassEnum。默认取值：无 |

表8 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表9 NoncurrentVersionTransition

| 参数名称     | 参数类型         | 是否必选               | 描述                                                         |
| ------------ | ---------------- | ---------------------- | ------------------------------------------------------------ |
| days         | Integer          | 如果没有设置date则必选 | 参数解释：表示在对象创建时间后第几天时转换。约束限制：仅适用于历史版本。取值范围：正整数，单位：天。默认取值：无 |
| storageClass | StorageClassEnum | 必选                   | 参数解释：对象转换后的存储类别。约束限制：对象存储类别转换限制：仅支持将标准存储对象转换为低频访问存储对象，低频访问存储对象转换为标准存储对象需手动转换。仅支持将标准存储或低频访问存储对象转换为归档存储对象。如果要将归档存储对象转换为标准存储或低频访问存储对象，需要手动先恢复对象，然后手动转换存储类别。归档存储不支持多AZ。因此不支持使用生命周期的存储类别转换功能，将多AZ桶或对象的存储类别转化为归档存储。取值范围：生命周期转换的目标存储类别取值范围详见StorageClassEnum。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
	//获取桶生命周期
    var request = BaseBucketRequest("testsetbucketlifecycle")
    var ret = obsClient.getBucketLifecycle(request)
    var rules = ret.getRules().getOrThrow()
    for (rule in rules) {
    println(rule.getId())
    println(rule.getPrefix())
    println(rule.getEnabled())

    var transitions = rule.getTransitions().getOrThrow()
    for (transition in transitions) {
    println(transition.getDays())
    println(StorageClassEnum.getName(transition.getObjectStorageClass().getOrThrow()))
    }
    var noncurrentVersionTransitions = rule.getNoncurrentVersionTransitions().getOrThrow()
    for (noncurrentVersionTransition in noncurrentVersionTransitions) {
    println(noncurrentVersionTransition.getDays())
    println(StorageClassEnum.getName(noncurrentVersionTransition.getObjectStorageClass().getOrThrow()))
    }
    var abortIncompleteMultipartUpload = rule.getAbortIncompleteMultipartUpload().getOrThrow()
    println(abortIncompleteMultipartUpload.getDaysAfterInitiation())
    }

```



# 74.删除生命周期规则(Cangjie SDK)



#### 功能说明

OBS支持用户配置指定的规则，实现定时删除桶中的对象或者定时转换对象的存储类别，从而节省存储费用，更多生命周期相关信息请参见生命周期管理。

调用删除桶的生命周期配置接口，您可以删除指定桶的生命周期策略。

#### 接口约束

您必须是桶拥有者或拥有删除桶的生命周期配置的权限，才能删除桶的生命周期配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutLifecycleConfiguration权限，如果使用桶策略则需授予PutLifecycleConfiguration权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。
Java SDK暂不支持指定规则ID删除，调用删除生命周期规则接口时，将删除桶内所有的生命周期规则。

#### 方法定义

obsClient.deleteBucketLifecycle(final BaseBucketRequest request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                         |
| -------- | ----------------- | -------- | ------------------------------------------------------------ |
| request  | BaseBucketRequest | 必选     | 参数解释**：**桶的基本信息请求参数列表，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //删除桶生命周期
    var resquest = BaseBucketRequest("testsetbucketlifecycle")
    var ret = obsClient.deleteBucketLifecycle(resquest)
    println(ret.getStatusCode())
    println("deleteBucketLifecycle successfully")

```

# 75.设置跨资源共享规则(Cangjie SDK)



#### 功能说明

跨域资源共享（Cross Origin Resource Sharing，CORS）是由W3C标准化组织提出的一种网络浏览器的规范机制，定义了一个域中加载的客户端Web应用程序与另一个域中的资源交互的方式。而在通常的网页请求中，由于同源安全策略（Same Origin Policy，SOP）的存在，不同域之间的网站脚本和内容是无法进行交互的。OBS支持CORS规范，允许跨域请求访问OBS中的资源。

您可以通过ObsClient.setBucketCors设置桶的跨域规则，如果原规则存在则覆盖原规则。

#### 接口约束

- 您必须是桶拥有者或拥有设置桶的CORS配置的权限，才能设置桶的CORS配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketCORS权限，如果使用桶策略则需授予PutBucketCORS权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsclient.setBucketCors(request:SetBucketCorsRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型             | 是否必选 | 描述                                             |
| -------- | -------------------- | -------- | ------------------------------------------------ |
| request  | SetBucketCorsRequest | 必选     | 设置跨域规则请求参数，详见SetBucketCorsRequest。 |

表2 SetBucketCorsRequest

| 参数名称   | 参数类型   | 是否必选 | 描述                                                         |
| ---------- | ---------- | -------- | ------------------------------------------------------------ |
| bucketName | String     | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| bucketCors | BucketCors | 必选     | 参数解释**：**桶的CORS规则列表。详见BucketCors。             |

表3 BucketCors

| 参数名称 | 参数类型           | 是否必选 | 描述                                             |
| -------- | ------------------ | -------- | ------------------------------------------------ |
| rules    | ListBucketCorsRule | 必选     | 参数解释：桶的CORS规则列表。详见BucketCorsRule。 |

表4 BucketCorsRule

| 参数名称      | 参数类型     | 是否必选 | 描述                                                         |
| ------------- | ------------ | -------- | ------------------------------------------------------------ |
| id            | String       | 可选     | 参数解释：CORS规则ID取值范围：长度大于0且不超过255的字符串。默认取值：无 |
| allowedMethod | List<String> | 必选     | 参数解释：指定允许的跨域请求HTTP方法，即桶和对象的几种操作类型。取值范围：支持以下HTTP方法：GETPUTHEADPOSTDELETE默认取值：无 |
| allowedOrigin | List<String> | 必选     | 参数解释：指定允许的跨域请求的来源，即允许来自该域名下的请求访问该桶。约束限制：表示域名的字符串，每个匹配规则允许使用最多一个“”通配符。例如：https://.vbs.example.com。默认取值：无 |
| allowedHeader | List<String> | 可选     | 参数解释：指定允许的跨域请求的头域。只有匹配上允许的头域中的配置，才被视为是合法的CORS请求。约束限制：最多可填写一个“*”通配符，不支持&、:、<、空格以及中文字符。默认取值：无 |
| maxAgeSeconds | int          | 可选     | 参数解释：CORS规则允许客户端可以对跨域请求返回结果的缓存时间。约束限制：每个BucketCorsRule可以包含至多一个maxAgeSeconds。取值范围：不小于0的整型数，单位：秒。默认取值：100 |
| exposeHeader  | List<String> | 可选     | 参数解释：CORS规则允许响应中可返回的附加头域，给客户端提供额外的信息。默认情况下浏览器只能访问以下头域：Content-Length、Content-Type，如果需要访问其他头域，需要在附加头域中配置。约束限制：不支持*、&、:、<、空格以及中文字符。默认取值：无 |

#### 返回结果说明

表5 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
	// 设置跨域规则
    var cors = BucketCors()
    var rules: ArrayList<BucketCorsRule> = ArrayList<BucketCorsRule>()
    var rule: BucketCorsRule = BucketCorsRule()
    var allowedOrigin: ArrayList<String> = ArrayList<String>()
    // 指定允许跨域请求的来源
    allowedOrigin.append("http://www.a.com")
    allowedOrigin.append("http://www.b.com")
    rule.setAllowedOrigin(allowedOrigin)
    var allowedMethod: ArrayList<String> = ArrayList<String>()
    // 指定允许的跨域请求方法(GET/PUT/DELETE/POST/HEAD)
    allowedMethod.append("GET")
    allowedMethod.append("HEAD")
    allowedMethod.append("PUT")
    rule.setAllowedMethod(allowedMethod)
    var allowedHeader: ArrayList<String> = ArrayList<String>()
    // 控制在OPTIONS预取指令中Access-Control-Request-Headers头中指定的header是否被允许使用
    allowedHeader.append("x-obs-header")
    rule.setAllowedHeader(allowedHeader)
    var exposeHeader: ArrayList<String> = ArrayList<String>()
    // 指定允许用户从应用程序中访问的header
    exposeHeader.append("x-obs-expose-header")
    rule.setExposeHeader(exposeHeader)
    // 指定浏览器对特定资源的预取(OPTIONS)请求返回结果的缓存时间,单位为秒
    rule.setMaxAgeSecond(10)
    rules.append(rule)
    cors.setRules(rules)
    var request = SetBucketCorsRequest("testsetbucketcors", cors)
    var ret = obsClient.setBucketCors(request)
    println("setBucketCors successfully")

```



# 76.获取夸资源共享规则(Cangjie SDK)



#### 功能说明

跨域资源共享（Cross Origin Resource Sharing，CORS）是由W3C标准化组织提出的一种网络浏览器的规范机制，定义了一个域中加载的客户端Web应用程序与另一个域中的资源交互的方式。而在通常的网页请求中，由于同源安全策略（Same Origin Policy，SOP）的存在，不同域之间的网站脚本和内容是无法进行交互的。OBS支持CORS规范，允许跨域请求访问OBS中的资源。

调用获取桶的CORS配置接口，您可获取指定桶的跨域资源共享规则。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶的CORS配置的权限，才能获取桶的CORS配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketCORS权限，如果使用桶策略则需授予GetBucketCORS权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsclient.getBucketCors(request:BaseBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                        |
| -------- | ----------------- | -------- | ----------------------------------------------------------- |
| request  | BaseBucketRequest | 必选     | 参数解释**：**查看跨域规则请求参数，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 BucketCors

| 参数名称 | 参数类型           | 是否必选 | 描述                                             |
| -------- | ------------------ | -------- | ------------------------------------------------ |
| rules    | ListBucketCorsRule | 必选     | 参数解释：桶的CORS规则列表。详见BucketCorsRule。 |

表4 BucketCorsRule

| 参数名称      | 参数类型     | 是否必选 | 描述                                                         |
| ------------- | ------------ | -------- | ------------------------------------------------------------ |
| id            | String       | 可选     | 参数解释：CORS规则ID取值范围：长度大于0且不超过255的字符串。默认取值：无 |
| allowedMethod | List<String> | 必选     | 参数解释：指定允许的跨域请求HTTP方法，即桶和对象的几种操作类型。取值范围：支持以下HTTP方法：GETPUTHEADPOSTDELETE默认取值：无 |
| allowedOrigin | List<String> | 必选     | 参数解释：指定允许的跨域请求的来源，即允许来自该域名下的请求访问该桶。约束限制：表示域名的字符串，每个匹配规则允许使用最多一个“”通配符。例如：https://.vbs.example.com。默认取值：无 |
| allowedHeader | List<String> | 可选     | 参数解释：指定允许的跨域请求的头域。只有匹配上允许的头域中的配置，才被视为是合法的CORS请求。约束限制：最多可填写一个“*”通配符，不支持&、:、<、空格以及中文字符。默认取值：无 |
| maxAgeSeconds | int          | 可选     | 参数解释：CORS规则允许客户端可以对跨域请求返回结果的缓存时间。约束限制：每个BucketCorsRule可以包含至多一个maxAgeSeconds。取值范围：不小于0的整型数，单位：秒。默认取值：100 |
| exposeHeader  | List<String> | 可选     | 参数解释：CORS规则允许响应中可返回的附加头域，给客户端提供额外的信息。默认情况下浏览器只能访问以下头域：Content-Length、Content-Type，如果需要访问其他头域，需要在附加头域中配置。约束限制：不支持*、&、:、<、空格以及中文字符。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 获取跨域规则
    var request = BaseBucketRequest("testsetbucketcors")
    var cors: BucketCors = obsClient.getBucketCors(request)
    for (rule in cors.getRules().getOrThrow()) {
    println("Id:" + rule.getId())
    println("MaxAgeSecond:" + rule.getMaxAgeSecond().toString())
    println("AllowedHeader:" + rule.getAllowedHeader().toString())
    println("AllowedOrigin:" + rule.getAllowedOrigin().toString())
    println("AllowedMethod:" + rule.getAllowedMethod().toString())
    println("ExposeHeader:" + rule.getExposeHeader().toString())
    }
    println("getBucketCors successfully")

```



# 77.删除跨资源共享规则(Cangjie SDK)



#### 功能说明

跨域资源共享（Cross Origin Resource Sharing，CORS）是由W3C标准化组织提出的一种网络浏览器的规范机制，定义了一个域中加载的客户端Web应用程序与另一个域中的资源交互的方式。而在通常的网页请求中，由于同源安全策略（Same Origin Policy，SOP）的存在，不同域之间的网站脚本和内容是无法进行交互的。OBS支持CORS规范，允许跨域请求访问OBS中的资源。

调用删除桶的CORS配置接口，您可删除指定桶的跨域资源共享规则。

#### 接口约束

- 您必须是桶拥有者或拥有删除桶的CORS配置的权限，才能删除桶的CORS配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketCORS权限，如果使用桶策略则需授予PutBucketCORS权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsclient.deleteBucketCors(request:BaseBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                        |
| -------- | ----------------- | -------- | ----------------------------------------------------------- |
| request  | BaseBucketRequest | 必选     | 参数解释**：**删除跨域规则请求参数，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
	// 删除跨域规则
    var request = BaseBucketRequest("testsetbucketcors")
    obsClient.deleteBucketCors(request)
    println("deleteBucketCors successfully")

```



# 78.设置桶日志规则(Cangjie SDK)



#### 功能说明

调用设置桶日志管理配置接口，您可以为指定桶打开桶日志功能，并配置日志存放的目标桶。创建桶时，默认是不生成桶的日志的，调用Java SDK的设置桶日志管理配置接口时，接口会自动为您打开桶日志配置。桶日志功能开启后，桶的每次操作将会产生一条日志，并将多条日志打包成一个日志文件。日志文件存放位置需要在开启桶日志功能时指定，可以存放到开启日志功能的桶中，也可以存放到其他您有权限的桶中，但需要和开启日志功能的桶在同一个region中。您还可以根据需要配置日志文件的访问权限，以及日志文件的文件名前缀。

#### 接口约束

- 日志目标桶（存放日志的桶）与源桶（产生日志的桶）必须在同一个区域（region）。
- 如果桶的存储类别为低频访问存储或归档存储，则不能作为日志目标桶。
- 由于日志文件是OBS产生，并且由OBS上传到存放日志的桶中，因此OBS需要获得委托授权，用于上传生成的日志文件，所以在配置桶日志管理前，需要先到统一身份认证服务生成一个对OBS服务的委托，委托配置权限只需设置目标桶的上传对象权限。如何创建委托请参考创建云服务委托。
- 您必须是桶拥有者或拥有设置桶日志管理配置的权限，才能设置桶日志管理配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketLogging权限，如果使用桶策略则需授予PutBucketLogging权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.setBucketLogging(request:SetBucketLoggingRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                | 是否必选 | 描述                                                         |
| -------- | ----------------------- | -------- | ------------------------------------------------------------ |
| request  | SetBucketLoggingRequest | 必选     | 参数解释**：**设置桶日志请求参数，详见SetBucketLoggingRequest。 |

表2 SetBucketLoggingRequest

| 参数名称             | 参数类型                   | 是否必选 | 描述                                                         |
| -------------------- | -------------------------- | -------- | ------------------------------------------------------------ |
| bucketName           | String                     | 必选     | 参数解释**：产生日志的桶名称。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| loggingConfiguration | BucketLoggingConfiguration | 必选     | 参数解释**：**桶日志配置，详见BucketLoggingConfiguration。   |

表3 BucketLoggingConfiguration

| 参数名称         | 参数类型               | 是否必选                   | 描述                                                         |
| ---------------- | ---------------------- | -------------------------- | ------------------------------------------------------------ |
| agency           | String                 | 如果是设置桶日志配置则必选 | 参数解释：目标桶（存放日志文件的桶）的所有者通过统一身份认证服务（IAM）创建对OBS云服务委托的名称。可以选择账号下已有的IAM委托，也可以创建一个新的委托。创建委托参见创建IAM委托。约束限制：默认情况下，在为委托配置权限时只需设置日志存储桶的上传对象（PutObject）权限。如果日志存储桶开启了默认加密功能，还需要委托同时具有日志存储桶所在区域的KMS Administrator权限。默认取值：无 |
| targetBucketName | String                 | 可选                       | 参数解释：日志存储桶的桶名，该桶用于存放日志文件。约束限制：需要和开启日志功能的桶在同一个region中。桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| logfilePrefix    | String                 | 可选                       | 参数解释：日志文件对象的对象名前缀，设置后日志文件对象将携带统一前缀存储在日志存储桶中。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| targetGrantsList | ListGrantAndPermission | 可选                       | 参数解释：被授权用户的权限信息列表，定义哪些用户可以针对日志文件进行哪些访问操作，详见GrantAndPermission。 |

表4 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表5 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表6 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表7 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表8 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

#### 返回结果说明

表9 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 为日志对象设置权限
    var targetBucket = "testsetbucketloggingtaget"
    // 设置桶的日志配置
    var config = BucketLoggingConfiguration()
    // 设置委托名字，需要到统一身份认证服务（IAM）创建委托
    config.setAgency("obs桶日志")
    config.setTargetBucketName(targetBucket)
    config.setLogfilePrefix("prefix")
    // 为所有用户设置对日志对象的读权限
    var grant1 = GrantAndPermission(GroupGrantee.ALL_USERS, Permission.PERMISSION_READ)
    var array = ArrayList<GrantAndPermission>()
    array.append(grant1)
    config.setTargetGrants(array.toArray())
    var request = SetBucketLoggingRequest("testsetbucketlogging", config)
    obsClient.setBucketLogging(request)
    println("setBucketLogging successfully")

```



# 79.获取桶日志规则(Cangjie SDK)



#### 功能说明

调用获取桶日志管理配置，可获取指定桶的日志配置。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶日志管理配置的权限，才能获取桶日志管理配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketLogging权限，如果使用桶策略则需授予GetBucketLogging权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketLogging(request:BaseBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                         |
| -------- | ----------------- | -------- | ------------------------------------------------------------ |
| request  | BaseBucketRequest | 必选     | 参数解释**：**查看桶日志配置请求参数，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 BucketLoggingConfiguration

| 参数名称         | 参数类型               | 是否必选                   | 描述                                                         |
| ---------------- | ---------------------- | -------------------------- | ------------------------------------------------------------ |
| agency           | String                 | 如果是设置桶日志配置则必选 | 参数解释：目标桶（存放日志文件的桶）的所有者通过统一身份认证服务（IAM）创建对OBS云服务委托的名称。可以选择账号下已有的IAM委托，也可以创建一个新的委托。创建委托参见创建IAM委托。约束限制：默认情况下，在为委托配置权限时只需设置日志存储桶的上传对象（PutObject）权限。如果日志存储桶开启了默认加密功能，还需要委托同时具有日志存储桶所在区域的KMS Administrator权限。默认取值：无 |
| targetBucketName | String                 | 可选                       | 参数解释：日志存储桶的桶名，该桶用于存放日志文件。约束限制：需要和开启日志功能的桶在同一个region中。桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：无 |
| logfilePrefix    | String                 | 可选                       | 参数解释：日志文件对象的对象名前缀，设置后日志文件对象将携带统一前缀存储在日志存储桶中。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| targetGrantsList | ListGrantAndPermission | 可选                       | 参数解释：被授权用户的权限信息列表，定义哪些用户可以针对日志文件进行哪些访问操作，详见GrantAndPermission。 |

表4 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表5 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表6 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表7 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表8 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 查看桶日志配置
    var request = BaseBucketRequest("testsetbucketlogging")
    var config: BucketLoggingConfiguration = obsClient.getBucketLogging(request)
    println("TargetBucketName:" + config.getTargetBucketName())
    println("LogfilePrefix:" + config.getLogfilePrefix())
    println("getBucketLogging successfully")

```



# 80.网站文件托管(Cangjie SDK)



#### 功能说明

您可以将静态网站文件上传至OBS的桶中作为对象，并对这些对象赋予公共读权限，然后将该桶配置成静态网站托管模式，以实现在OBS上托管静态网站的目的。第三方用户在访问网站的时候，实际上是在访问OBS的桶中的对象。

#### 接口约束

- 您必须是桶拥有者或拥有上传对象的权限，才能上传对象。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:object:PutObject权限，如果使用桶策略则需授予PutObject权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、配置对象策略。

- 您必须是桶拥有者或拥有设置桶ACL的权限，才能设置桶ACL。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketAcl权限，如果使用桶策略则需授予PutBucketAcl权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.putObject(request:PutObjectRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名**称** | 参数类型         | 是否必选 | 描述                                                   |
| ------------ | ---------------- | -------- | ------------------------------------------------------ |
| request      | PutObjectRequest | 必选     | 参数解释**：**上传对象请求参数，详见PutObjectRequest。 |

表2 PutObjectRequest

| 参数名称               | 参数类型                                        | 是否必选 | 描述                                                         |
| ---------------------- | ----------------------------------------------- | -------- | ------------------------------------------------------------ |
| bucketName             | String                                          | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey              | String                                          | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| metadata               | ObjectMetadata                                  | 可选     | 参数解释：对象元数据，详见ObjectMetadata。默认取值：无       |
| acl                    | AccessControlList                               | 可选     | 参数解释：创建对象时可指定的预定义访问策略，您可选择的访问策略选项参见AccessControlList，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：无 |
| sseKmsHeader           | SseKmsHeader                                    | 可选     | 参数解释：服务端加密头信息。详见SseKmsHeader。默认取值：无   |
| sseCHeader             | SseCHeader                                      | 可选     | 参数解释：服务端加密头信息。详见SseCHeader。默认取值：无     |
| input                  | java.io.InputStream                             | 可选     | 参数解释：待上传对象的数据流。默认取值：无                   |
| file                   | java.io.File                                    | 可选     | 参数解释：待上传对象的文件。默认取值：无                     |
| extensionPermissionMap | Map<ExtensionObjectPermissionEnum, Set<String>> | 可选     | 参数解释：桶ACL的授权Map，您可以为一个或多个账号授予桶权限。Map的ExtensionObjectPermissionEnum用于指定权限，Map的Set<String>用于说明该权限授予的账号ID列表，即domain_id列表。取值范围：授予权限的范围详见ExtensionObjectPermissionEnum。如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| expires                | int                                             | 可选     | 参数解释：表示对象的过期时间（从对象最后修改时间开始计算）。过期之后对象会被自动删除。约束限制：此字段对于每个对象仅支持上传时配置，不支持后期通过修改元数据接口修改。取值范围：大于0的整型数，单位：天。默认取值：无 |
| progressListener       | ProgressListener                                | 可选     | 参数解释：上传进度，详见ProgressListener。                   |
| encodeHeaders          | boolean                                         | 可选     | 参数解释：是否开启OBS对请求头域的自动编码。由于HTTP编码规范限制，无法发送非ASCII码字符，SDK会在发送请求时对您头域中的中文汉字进行url编码，发送编码后数据。如您设置的值content-disposition为“attachment; filename="中文.txt"”，则对象元数据中存储的信息为“attachment; filename="%E4%B8%AD%E6%96%87.txt"”。使用浏览器访问时浏览器将会自动解码。取值范围：true：启用SDK编码。false：不启用SDK编码。默认取值：true |

表3 ProgressListener(传输进度接口)成员如下

| 方法名称        | 返回值类型 | 是否必选 | 描述                                                      |
| --------------- | ---------- | -------- | --------------------------------------------------------- |
| progressChanged | void       | 必选     | 参数解释：获取上传进度，详见progressChanged。默认取值：无 |

表4 progressChanged参数列表

| 参数名称 | 参数类型       | 是否必选 | 描述                                                     |
| -------- | -------------- | -------- | -------------------------------------------------------- |
| status   | ProgressStatus | 必选     | 参数解释：传输进度数据，详见ProgressStatus。默认取值：无 |

表5 ProgressStatus方法

| 方法名称                   | 返回值类型 | 说明             |
| -------------------------- | ---------- | ---------------- |
| getAverageSpeed()          | double     | 上传平均速率。   |
| getInstantaneousSpeed()    | double     | 上传瞬时速率。   |
| getTransferPercentage()    | int        | 上传进度百分比。 |
| getNewlyTransferredBytes() | long       | 新增的字节数。   |
| getTransferredBytes()      | long       | 已传输的字节数。 |
| getTotalBytes()            | long       | 待传输的字节数。 |

表6 ExtensionObjectPermissionEnum

| 常量值             | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| GRANT_READ         | 授权指定租户有读对象和获取对象元数据的权限。                 |
| GRANT_READ_ACP     | 授权指定租户有获取对象ACL的权限。                            |
| GRANT_WRITE_ACP    | 授权指定租户有写对象ACL的权限。                              |
| GRANT_FULL_CONTROL | 授权指定租户有读对象、获取对象元数据、获取对象ACL、写对象ACL的权限。 |

表7 SseKmsHeader

| 参数名称     | 参数类型         | 是否必选 | 描述                                                         |
| ------------ | ---------------- | -------- | ------------------------------------------------------------ |
| encryption   | ServerEncryption | 必选     | 参数解释：表示服务端加密是SSE-KMS方式。对象使用SSE-KMS方式加密。取值范围：可选值：kms，即选择SSE-KMS方式加密对象，详见ServerEncryption。默认取值：无 |
| sseAlgorithm | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持kms。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| kmsKeyId     | String           | 可选     | 参数解释：SSE-KMS加密方式下使用的KMS主密钥的ID值。取值范围：有效值支持两种格式：regionID:domainID(账号ID):key/key_idkey_id其中：regionID是使用密钥所属region的ID，可在地区和终端节点页面获取；domainID是使用密钥所属账号的账号ID，获取方法参见如何获取账号ID和用户ID?；key_id是从数据加密服务创建的密钥ID，获取方法请参见查看密钥。默认取值：如果用户没有提供该头域，那么默认的主密钥将会被使用。如果默认主密钥不存在，将默认创建并使用。 |

表8 SseCHeader

| 参数名称      | 参数类型         | 是否必选 | 描述                                                         |
| ------------- | ---------------- | -------- | ------------------------------------------------------------ |
| algorithm     | ServerAlgorithm  | 必选     | 参数解释：表示服务端加密是SSE-C方式，对象使用SSE-C加密方式。取值范围：可选值：AES256，即选择SSE-C方式，使用高级加密标准（Advanced Encryption Standard，AES）加密对象。详见ServerAlgorithm。默认取值：无 |
| sseAlgorithm  | SSEAlgorithmEnum | 可选     | 参数解释：加密算法。约束限制：只支持AES256。取值范围：详见SSEAlgorithmEnum。默认取值：无 |
| sseCKey       | byte[]           | 必选     | 参数解释：SSE-C方式下加密使用的原始密钥，byte[]形式，该密钥用于加密对象。默认取值：无 |
| sseCKeyBase64 | String           | 可选     | 参数解释：SSE-C方式下的密钥，由原始密钥经过Base64编码后得到，该密钥用于加密对象。默认取值：无 |

表9 ServerEncryption

| 常量值  | 原始值 |
| ------- | ------ |
| OBS_KMS | kms    |

表10 SSEAlgorithmEnum

| 常量值 | 原始值 |
| ------ | ------ |
| KMS    | kms    |
| AES256 | AES256 |

表11 ServerAlgorithm

| 常量值 | 原始值 |
| ------ | ------ |
| AES256 | AES256 |

表12 AccessControlList

| 参数名称  | 参数类型              | 是否必选 | 参数类型                                                     |
| --------- | --------------------- | -------- | ------------------------------------------------------------ |
| owner     | Owner                 | 可选     | 参数解释**：**桶所有者的信息，详见Owner。                    |
| delivered | boolean               | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |
| grants    | SetGrantAndPermission | 可选     | 参数解释：被授权用户相关信息，详见GrantAndPermission。       |

表13 Owner

| 参数名称    | 参数类型 | 是否必选 | 描述                                                         |
| ----------- | -------- | -------- | ------------------------------------------------------------ |
| id          | String   | 必选     | 参数解释：桶所有者的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选     | 参数解释：所有者的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表14 GrantAndPermission

| 参数名称   | 参数类型         | 是否必选 | 描述                                                         |
| ---------- | ---------------- | -------- | ------------------------------------------------------------ |
| grantee    | GranteeInterface | 必选     | 参数解释：被授权用户或用户组，详见GranteeInterface。         |
| permission | Permission       | 必选     | 参数解释：用户或用户组被授予的权限。取值范围：详见Permission。默认取值：无 |
| delivered  | boolean          | 可选     | 参数解释：桶的ACL是否向桶内对象传递，作用于桶内所有对象。取值范围：true：是，桶ACL向桶内对象传递。false：否，桶ACL不向桶内对象传递，仅作用于桶。默认取值：false |

表15 Permission

| 常量名                  | 原始值       | 说明                                                         |
| ----------------------- | ------------ | ------------------------------------------------------------ |
| PERMISSION_READ         | READ         | 读权限。如果有桶的读权限，则可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。如果有对象的读权限，则可以获取该对象内容和元数据。 |
| PERMISSION_WRITE        | WRITE        | 写权限。如果有桶的写权限，则可以上传、覆盖和删除该桶内任何对象和段。此权限在对象上不适用。 |
| PERMISSION_READ_ACP     | READ_ACP     | 读取ACL配置的权限。如果有读ACP的权限，则可以获取对应的桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有读对应桶或对象ACP的权限。 |
| PERMISSION_WRITE_ACP    | WRITE_ACP    | 修改ACL配置的权限。如果有写ACP的权限，则可以更新对应桶或对象的权限控制列表（ACL）。桶或对象的所有者永远拥有写对应桶或对象的ACP的权限。拥有了写ACP的权限，由于可以更改权限控制策略，实际上意味着拥有了完全访问的权限。 |
| PERMISSION_FULL_CONTROL | FULL_CONTROL | 完全控制权限，包括对桶或对象的读写权限，以及对桶或对象ACL配置的读写权限。如果有桶的完全控制权限意味着拥有READ、WRITE、READ_ACP和WRITE_ACP的权限。如果有对象的完全控制权限意味着拥有READ、READ_ACP和WRITE_ACP的权限。 |

表16 GranteeInterface

| 参数名称         | 参数类型         | 是否必选 | 描述                                                         |
| ---------------- | ---------------- | -------- | ------------------------------------------------------------ |
| CanonicalGrantee | CanonicalGrantee | 必选     | 参数解释：被授权用户的用户信息，详见CanonicalGrantee。       |
| GroupGrantee     | GroupGrantee     | 必选     | 参数解释：被授权用户组的用户组信息。取值范围：详见GroupGrantee。默认取值：无 |

表17 CanonicalGrantee

| 参数名称    | 参数类型 | 是否必选                 | 描述                                                         |
| ----------- | -------- | ------------------------ | ------------------------------------------------------------ |
| grantId     | String   | 如果Type为用户类型则必选 | 参数解释：被授权用户的账号ID，即domain_id。取值范围：如何获取账号ID请参见如何获取账号ID和用户ID?。默认取值：无 |
| displayName | String   | 可选                     | 参数描述：被授权用户的账号名。取值范围：如何获取账号名请参见如何获取账号名?。默认取值：无 |

表18 GroupGrantee

| 常量名              | 说明                 |
| ------------------- | -------------------- |
| ALL_USERS           | 所有用户。           |
| AUTHENTICATED_USERS | 授权用户，已废弃。   |
| LOG_DELIVERY        | 日志投递组，已废弃。 |

表19 ObjectMetadata

| 参数名称                | 参数类型            | 是否必选 | 描述                                                         |
| ----------------------- | ------------------- | -------- | ------------------------------------------------------------ |
| contentLength           | Long                | 可选     | 参数解释：对象数据的长度。约束限制：单次上传对象大小范围是[0, 5GB]。如果需要上传超过5GB的大文件，需要通过多段操作来分段上传。默认取值：如果不设置，则SDK会自动计算对象数据的长度。 |
| contentType             | String              | 可选     | 参数解释：对象的文件类型（MIME类型）。contentType（MIME）用于标识发送或接收数据的类型，浏览器根据该参数来决定数据的打开方式。取值范围：常见的contentType（MIME）列表参见如何理解Content-Type（MIME）？(Java SDK)。默认取值：如果未指定Content-Type，SDK会根据指定Object名称的后缀来判定文件类型并自动填充Content-Type（如.xml判断为application/xml文件；.html判断为text/html文件）。 |
| contentEncoding         | String              | 可选     | 参数解释：响应中的Content-Encoding头。指定对象内容编码格式。默认取值：无 |
| contentDisposition      | String              | 可选     | 参数解释：为请求的对象提供一个默认的文件名赋值给该对象，当下载对象或者访问对象时，以默认文件名命名的文件将直接在浏览器上显示，或在弹出文件下载对话框时显示。默认取值：无 |
| cacheControl            | String              | 可选     | 参数解释：响应中的Cache-Control头。指定对象被下载时的网页的缓存行为。默认取值：无 |
| contentLanguage         | String              | 可选     | 参数解释：说明访问者希望采用的语言或语言组合，以根据自己偏好的语言来定制。详情请参见HTTP协议中关于ContentLanguage的定义。默认取值：无 |
| expires                 | String              | 可选     | 参数解释：指对象在网页中的缓存过期时间。约束限制：日期格式为GMT的格式。默认取值：无 |
| contentMd5              | String              | 可选     | 参数解释：对象数据的MD5值（经过Base64编码），提供给OBS服务端，校验数据完整性。OBS服务端会将该MD5值与对象数据计算出的MD5值进行对比，如果不匹配则上传失败，返回HTTP 400错误。约束限制：对象数据的MD5值必须经过Base64编码。如果不设置对象的MD5值，OBS服务端会忽略对对象数据的MD5值校验。取值范围：按照RFC 1864标准计算出消息体的MD5摘要字符串，即消息体128-bit MD5值经过Base64编码后得到的字符串。示例：n58IG6hfM7vqI4K0vnWpog==默认取值：无 |
| storageClass            | StorageClassEnum    | 可选     | 参数解释：对象的存储类别。创建对象时，可以加上此头域设置对象的存储类别。如果未设置此头域，则以桶的默认存储类别作为对象的存储类别。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| webSiteRedirectLocation | String              | 可选     | 参数解释：当桶设置了Website配置，可以将获取这个对象的请求重定向到桶内另一个对象或一个外部的URL，该参数指明对象的重定向地址。例如，重定向请求到桶内另一对象：WebsiteRedirectLocation:/anotherPage.html或重定向请求到一个外部URL：WebsiteRedirectLocation:http://www.example.com/约束限制：必须以“/”、“http://”或“https://”开头，长度不超过2KB。OBS仅支持为桶根目录下的对象设置重定向，不支持为桶中文件夹下的对象设置重定向。默认取值：无 |
| nextPosition            | long                | 可选     | 参数解释：下次追加上传的位置。取值范围：0~对象长度，单位：字节。默**认取值：**无 |
| appendable              | boolean             | 可选     | 参数解释：对象是否为可追加上传的对象。取值范围：true：是，可追加上传。false：否，不可追加上传。默**认取值：**无 |
| userMetadata            | Map<String, Object> | 可选     | 参数解释：对象的自定义元数据，OBS支持用户使用以“x-obs-meta-”开头的消息头来加入自定义的元数据，以便对对象进行自定义管理。Map中的String代表以“x-obs-meta-”开头的自定义元数据名称，Object代表自定义元数据的值。对象的自定义元数据可以通过ObsClient.getObjectMetadata获取，参见获取对象元数据。约束限制：一个对象可以有多个元数据，总大小不能超过8KB。使用ObsClient.getObject下载对象时，对象的自定义元数据也会同时下载。默**认取值：**无 |

表20 StorageClassEnum

| 常量名   | 原始值   | 说明           |
| -------- | -------- | -------------- |
| STANDARD | STANDARD | 标准存储。     |
| WARM     | WARM     | 低频访问存储。 |
| COLD     | COLD     | 归档存储。     |

表21 ACL预定义访问策略

| 常量名                                                    | 说明                                                         |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| AccessControlList.REST_CANNED_PRIVATE                     | 私有读写。桶或对象的所有者拥有完全控制的权限，其他任何人都没有访问权限。 |
| AccessControlList.REST_CANNED_PUBLIC_READ                 | 公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、桶的多版本。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE           | 公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务。设在对象上，所有人可以获取该对象内容和元数据。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_DELIVERED       | 桶公共读，桶内对象公共读。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据，可以获取该桶内对象的内容和元数据。不能应用于对象。 |
| AccessControlList.REST_CANNED_PUBLIC_READ_WRITE_DELIVERED | 桶公共读写，桶内对象公共读写。设在桶上，所有人可以获取该桶内对象列表、桶内多段任务、桶的元数据、上传对象、删除对象、初始化段任务、上传段、合并段、拷贝段、取消多段上传任务，可以获取该桶内对象的内容和元数据。不能应用于对象。 |

#### 设置对象访问权限请求参数说明

表22 请求参数列表

| 参数名称 | 参数类型            | 是否必选 | 描述                                                         |
| -------- | ------------------- | -------- | ------------------------------------------------------------ |
| request  | SetObjectAclRequest | 必选     | 参数解释**：**设置对象ACL请求参数，详见SetObjectAclRequest。 |

表23 SetObjectAclRequest

| 参数名称   | 参数类型          | 是否必选 | 描述                                                         |
| ---------- | ----------------- | -------- | ------------------------------------------------------------ |
| bucketName | String            | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| objectKey  | String            | 必选     | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| versionId  | String            | 可选     | 参数解释：对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| acl        | AccessControlList | 可选     | 参数解释**：指定对象的ACL访问策略，您可以使用预定义的ACL策略，也可以自定义ACL策略，有关访问控制列表（Access Control List，ACL）功能的详细信息可参见ACL功能介绍。取值范围：如果使用预定义ACL策略，则可选策略参见ACL预定义访问策略。如果选择自定义ACL策略，则可以根据AccessControlList参数描述，自行给参数赋值。默认取值：**AccessControlList.REST_CANNED_PRIVATE |

#### 上传对象返回结果说明

表24 PutObjectResult

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |
| storageClass    | StorageClassEnum    | 参数解释：对象的存储类别。当对象存储类别是标准存储时，该值为空。取值范围：可选择的存储类别参见StorageClassEnum。默认取值：无 |
| versionId       | String              | 参数解释：对象的版本号。如果桶的多版本状态为开启，则会返回对象的版本号。取值范围：长度为32的字符串。默认取值：无 |
| etag            | String              | 参数解释：对象的etag值，即Base64编码的128位MD5摘要。etag是对象内容的唯一标识，可以通过该值识别对象内容是否有变化。比如上传对象时etag为A，下载对象时etag为B，则说明对象内容发生了变化。etag只反映变化的内容，而不是其元数据。上传的对象或拷贝操作创建的对象，都有唯一的etag。约束限制：当对象是服务端加密的对象时，etag值不是对象的MD5值。取值范围：长度为32的字符串。默认取值：无 |
| objectKey       | String              | 参数解释：对象名。对象名是对象在存储桶中的唯一标识。对象名是对象在桶中的完整路径，路径中不包含桶名。例如，您对象的访问地址为examplebucket.obs.cn-north-4.myhuaweicloud.com/folder/test.txt 中，对象名为folder/test.txt。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| bucketName      | String              | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 设置对象访问权限返回结果说明

表25 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //文件上传
    var path = Path("src/obstest/ObsTestFile.txt")
    var file = File(path, OpenOption.Open(true, false))
    var putObjectRequest = PutObjectRequest()
    putObjectRequest.setFile(file)
    putObjectRequest.setFileName("ObsTestFile.txt")
    putObjectRequest.setBucketName("testputobject")
    putObjectRequest.setObjectKey("filePutTest1")
    var metadata =  ObjectMetadata()
    metadata.setContentType("text/html")
    putObjectRequest.setMetadata(metadata)
    var obsfile = obsClient.putObject(putObjectRequest)
    

    


```



# 81.设置托管配置(Cangjie SDK)



#### 功能说明

OBS允许在桶内保存静态的网页资源，如.html网页文件、flash文件、音视频文件等，当客户端通过桶的Website接入点访问这些对象资源时，浏览器可以直接解析出这些支持的网页资源，呈现给最终用户。典型的应用场景有：

- 重定向所有的请求到另外一个站点。
- 设定特定的重定向规则来重定向特定的请求。

调用设置桶的网站配置接口，您可以为指定桶设置网站配置信息。

#### 接口约束

- 尽量避免目标桶名中带有“.”，否则通过HTTPS访问时可能出现客户端校验证书出错。
- 设置桶的网站配置请求消息体的上限是10KB。
- 您必须是桶拥有者或拥有设置桶的网站配置的权限，才能设置桶的网站配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketWebsite权限，如果使用桶策略则需授予PutBucketWebsite权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.setBucketWebsite( request:SetBucketWebsiteRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                | 是否必选 | 描述                                                         |
| -------- | ----------------------- | -------- | ------------------------------------------------------------ |
| request  | SetBucketWebsiteRequest | 必选     | 参数解释**：**设置托管配置请求参数，详见SetBucketWebsiteRequest。 |

表2 SetBucketWebsiteRequest

| 参数名称      | 参数类型             | 是否必选 | 描述                                                         |
| ------------- | -------------------- | -------- | ------------------------------------------------------------ |
| bucketName    | String               | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。取值范围：**长度为3～63个字符。 |
| websiteConfig | WebsiteConfiguration | 必选     | 参数解释**：**静态网站设置托管配置信息，详见WebsiteConfiguration。 |

表3 WebsiteConfiguration

| 参数名称              | 参数类型           | 是否必选 | 描述                                                         |
| --------------------- | ------------------ | -------- | ------------------------------------------------------------ |
| suffix                | String             | 可选     | 参数解释：该字段被追加在对文件夹的请求的末尾（例如：suffix参数设置为“index.html”，请求的是“samplebucket/images/”，返回的数据将是“samplebucket”桶内名为“images/index.html”的对象的内容）。约束限制：key、suffix和routeRules必须配套使用，且与redirectAllRequestsTo互斥。当设置了这三个字段时，不能设置redirectAllRequestsTo；反之，当设置了redirectAllRequestsTo时，不能设置key、suffix和routeRules。当key、suffix和routeRules三个字段一起使用时，routeRules可为空。设置key、suffix和routeRules时不能全为空。取值范围：该字段不能为空或者包含“/”字符。默认取值：无 |
| key                   | String             | 可选     | 参数解释：当4XX错误出现时使用的对象的名称。这个元素指定当错误出现时返回的页面。约束限制：key、suffix和routeRules必须配套使用，且与redirectAllRequestsTo互斥。当设置了这三个字段时，不能设置redirectAllRequestsTo；反之，当设置了redirectAllRequestsTo时，不能设置key、suffix和routeRules。当key、suffix和routeRules三个字段一起使用时，routeRules可为空。设置key、suffix和routeRules时不能全为空。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| routeRules            | ListRouteRule      | 可选     | 参数解释：请求重定向规则列表，详见RouteRule。约束限制：key、suffix和routeRules必须配套使用，且与redirectAllRequestsTo互斥。当设置了这三个字段时，不能设置redirectAllRequestsTo；反之，当设置了redirectAllRequestsTo时，不能设置key、suffix和routeRules。当key、suffix和routeRules三个字段一起使用时，routeRules可为空。设置key、suffix和routeRules时不能全为空。默认取值：无 |
| redirectAllRequestsTo | RedirectAllRequest | 可选     | 参数解释：所有请求重定向规则，详见RedirectAllRequest。约束限制：key、suffix和routeRules必须配套使用，且与redirectAllRequestsTo互斥。当设置了这三个字段时，不能设置redirectAllRequestsTo；反之，当设置了redirectAllRequestsTo时，不能设置key、suffix和routeRules。设置redirectAllRequestsTo时不能为空。默认取值：无 |

表4 RedirectAllRequest

| 参数名称 | 参数类型     | 是否必选 | 描述                                                         |
| -------- | ------------ | -------- | ------------------------------------------------------------ |
| hostName | String       | 必选     | 参数解释：重定向时使用的域名。如 www.example.com。约束限制：域名需符合域名规范。默认取值：无 |
| protocol | ProtocolEnum | 可选     | 参数解释：重定向时使用的协议。取值范围：详见ProtocolEnum。默认取值：无 |

表5 ProtocolEnum

| 常量名 | 原始值 | 说明                        |
| ------ | ------ | --------------------------- |
| HTTP   | http   | 重定向请求时使用HTTP协议。  |
| HTTPS  | https  | 重定向请求时使用HTTPS协议。 |

表6 RouteRule

| 参数名称  | 参数类型           | 是否必选 | 描述                                                     |
| --------- | ------------------ | -------- | -------------------------------------------------------- |
| condition | RouteRuleCondition | 可选     | 参数解释：重定向规则的匹配条件。详见RouteRuleCondition。 |
| redirect  | Redirect           | 必选     | 参数解释：重定向请求时的具体信息。详见Redirect。         |

表7 RouteRuleCondition

| 参数名称                    | 参数类型 | 是否必选 | 描述                                                         |
| --------------------------- | -------- | -------- | ------------------------------------------------------------ |
| keyPrefixEquals             | String   | 可选     | 参数解释：重定向生效时的对象名前缀。当向对象发送请求时，如果对象名前缀等于这个值，那么重定向生效。例如：重定向ExamplePage.html对象的请求，keyPrefixEquals设为ExamplePage.html。约束限制：与httpErrorCodeReturnedEquals参数不可同时使用，两者二选一。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| httpErrorCodeReturnedEquals | String   | 可选     | 参数解释：重定向生效时的HTTP错误码。当发生错误时，如果错误码等于这个值，那么重定向生效。例如：当返回的HTTP错误码为404时重定向到NotFound.html，可以将RouteRuleCondition中的httpErrorCodeReturnedEquals设置为404，Redirect中的replaceKeyWith设置为NotFound.html。约束限制：与keyPrefixEquals参数不可同时使用，两者二选一。取值范围：取值范围可参见错误码。默认取值：无 |

表8 Redirect

| 参数名称             | 参数类型     | 是否必选 | 描述                                                         |
| -------------------- | ------------ | -------- | ------------------------------------------------------------ |
| Protocol             | ProtocolEnum | 可选     | 参数解释：重定向时使用的协议。取值范围：详见ProtocolEnum。默认取值：无 |
| hostName             | String       | 可选     | 参数解释：重定向请求时使用的域名。默认取值：无               |
| replaceKeyPrefixWith | String       | 可选     | 参数解释：重定向请求时使用的对象名前缀。约束限制：不可与replaceKeyWith同时使用。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| replaceKeyWith       | String       | 可选     | 参数解释：重定向请求时使用的对象名。约束限制：不可与replaceKeyPrefixWith同时使用。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| httpRedirectCode     | String       | 可选     | 参数解释：重定向请求时响应中的HTTP状态码，详见状态码。默认取值：无 |

#### 返回结果说明

表9 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    var config = WebsiteConfiguration()
    // 配置默认主页
    config.setSuffix("index.html")
    // 配置错误页面
    config.setKey("error.html")
    var request = SetBucketWebsiteRequest("testsetbucketwebsite", config)
    obsClient.setBucketWebsite(request)
    println("setBucketWebsite successfully")

```



# 82.获取托管配置(Cangjie SDK)



#### 功能说明

OBS允许在桶内保存静态的网页资源，如.html网页文件、flash文件、音视频文件等，当客户端通过桶的Website接入点访问这些对象资源时，浏览器可以直接解析出这些支持的网页资源，呈现给最终用户。典型的应用场景有：

- 重定向所有的请求到另外一个站点。
- 设定特定的重定向规则来重定向特定的请求。

调用获取桶的网站配置接口，您可以获取指定桶的网站配置信息。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶的网站配置的权限，才能获取桶的网站配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketWebsite权限，如果使用桶策略则需授予GetBucketWebsite权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketWebsite(request:BaseBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                      |
| -------- | ----------------- | -------- | --------------------------------------------------------- |
| request  | BaseBucketRequest | 必选     | 参数解释**：**桶基本信息参数列表，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 WebsiteConfiguration

| 参数名称              | 参数类型           | 是否必选 | 描述                                                         |
| --------------------- | ------------------ | -------- | ------------------------------------------------------------ |
| suffix                | String             | 可选     | 参数解释：该字段被追加在对文件夹的请求的末尾（例如：suffix参数设置为“index.html”，请求的是“samplebucket/images/”，返回的数据将是“samplebucket”桶内名为“images/index.html”的对象的内容）。取值范围：该字段不能为空或者包含“/”字符。默认取值：无 |
| key                   | String             | 可选     | 参数解释：当4XX错误出现时使用的对象的名称。这个元素指定当错误出现时返回的页面。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| redirectAllRequestsTo | RedirectAllRequest | 可选     | 参数解释：所有请求重定向规则，详见RedirectAllRequest。       |
| routeRules            | ListRouteRule      | 可选     | 参数解释：请求重定向规则列表，详见RouteRule。                |

表4 RedirectAllRequest

| 参数名称 | 参数类型     | 是否必选 | 描述                                                         |
| -------- | ------------ | -------- | ------------------------------------------------------------ |
| hostName | String       | 必选     | 参数解释：重定向时使用的域名。如 www.example.com。约束限制：域名需符合域名规范。默认取值：无 |
| protocol | ProtocolEnum | 可选     | 参数解释：重定向时使用的协议。取值范围：详见ProtocolEnum。默认取值：无 |

表5 ProtocolEnum

| 常量名 | 原始值 | 说明                        |
| ------ | ------ | --------------------------- |
| HTTP   | http   | 重定向请求时使用HTTP协议。  |
| HTTPS  | https  | 重定向请求时使用HTTPS协议。 |

表6 RouteRule

| 参数名称  | 参数类型           | 是否必选 | 描述                                                     |
| --------- | ------------------ | -------- | -------------------------------------------------------- |
| condition | RouteRuleCondition | 可选     | 参数解释：重定向规则的匹配条件。详见RouteRuleCondition。 |
| redirect  | Redirect           | 必选     | 参数解释：重定向请求时的具体信息。详见Redirect。         |

表7 RouteRuleCondition

| 参数名称                    | 参数类型 | 是否必选 | 描述                                                         |
| --------------------------- | -------- | -------- | ------------------------------------------------------------ |
| keyPrefixEquals             | String   | 可选     | 参数解释：重定向生效时的对象名前缀。当向对象发送请求时，如果对象名前缀等于这个值，那么重定向生效。例如：重定向ExamplePage.html对象的请求，keyPrefixEquals设为ExamplePage.html。约束限制：与httpErrorCodeReturnedEquals参数不可同时使用，两者二选一。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| httpErrorCodeReturnedEquals | String   | 可选     | 参数解释：重定向生效时的HTTP错误码。当发生错误时，如果错误码等于这个值，那么重定向生效。例如：当返回的HTTP错误码为404时重定向到NotFound.html，可以将RouteRuleCondition中的httpErrorCodeReturnedEquals设置为404，Redirect中的replaceKeyWith设置为NotFound.html。约束限制：与keyPrefixEquals参数不可同时使用，两者二选一。取值范围：取值范围可参见错误码。默认取值：无 |

表8 Redirect

| 参数名称             | 参数类型     | 是否必选 | 描述                                                         |
| -------------------- | ------------ | -------- | ------------------------------------------------------------ |
| Protocol             | ProtocolEnum | 可选     | 参数解释：重定向时使用的协议。取值范围：详见ProtocolEnum。默认取值：无 |
| hostName             | String       | 可选     | 参数解释：重定向请求时使用的域名。默认取值：无               |
| replaceKeyPrefixWith | String       | 可选     | 参数解释：重定向请求时使用的对象名前缀。约束限制：不可与replaceKeyWith同时使用。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| replaceKeyWith       | String       | 可选     | 参数解释：重定向请求时使用的对象名。约束限制：不可与replaceKeyPrefixWith同时使用。取值范围：长度大于0且不超过1024的字符串。默认取值：无 |
| httpRedirectCode     | String       | 可选     | 参数解释：重定向请求时响应中的HTTP状态码，详见状态码。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 查看桶的托管配置
    var config = obsClient.getBucketWebsite(BaseBucketRequest("testsetbucketwebsite"))
    println("Key:" + config.getKey())
    println("Suffix:" + config.getSuffix())
    for (rule in config.getRouteRules().getOrThrow()) {
    println("rule:" + rule.toString())
    }
    println("getBucketWebsite successfully")

```



# 83.删除托管配置(Cangjie SDK)



#### 功能说明

OBS允许在桶内保存静态的网页资源，如.html网页文件、flash文件、音视频文件等，当客户端通过桶的Website接入点访问这些对象资源时，浏览器可以直接解析出这些支持的网页资源，呈现给最终用户。典型的应用场景有：

- 重定向所有的请求到另外一个站点。
- 设定特定的重定向规则来重定向特定的请求。

调用删除桶的网站配置接口，您可以删除指定桶的网站配置。

#### 接口约束

- 您必须是桶拥有者或拥有删除桶的网站配置的权限，才能删除桶的网站配置。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:DeleteBucketWebsite权限，如果使用桶策略则需授予DeleteBucketWebsite权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.deleteBucketWebsite(final BaseBucketRequest request)

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                      |
| -------- | ----------------- | -------- | --------------------------------------------------------- |
| request  | BaseBucketRequest | 必选     | 参数解释**：**桶基本信息参数列表，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
	 // 清除桶的托管配置
     obsClient.deleteBucketWebsite(BaseBucketRequest("testsetbucketwebsite"))
     println("deleteBucketWebsite successfully")

```



# 84.设置桶标签(Cangjie SDK)



#### 功能说明

为桶添加标签后，该桶上所有请求产生的计费话单里都会带上这些标签，从而可以针对话单报表做分类筛选，进行更详细的成本分析。例如：某个应用程序在运行过程会往桶里上传数据，我们可以用应用名称作为标签，设置到被使用的桶上。在分析话单时，就可以通过应用名的标签来分析此应用的成本。

调用设置桶标签接口，您可为指定桶添加标签。

#### 接口约束

- 每个桶最多能设置10个标签。
- 您必须是桶拥有者或拥有设置桶标签的权限，才能设置桶标签。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:PutBucketTagging权限，如果使用桶策略则需授予PutBucketTagging权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.setBucketTagging(request:SetBucketTaggingRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型                | 是否必选 | 描述                                                         |
| -------- | ----------------------- | -------- | ------------------------------------------------------------ |
| request  | SetBucketTaggingRequest | 必选     | 参数解释**：**设置桶标签请求参数，详见SetBucketTaggingRequest。 |

表2 SetBucketTaggingRequest

| 参数名称      | 参数类型      | 是否必选 | 描述                                                         |
| ------------- | ------------- | -------- | ------------------------------------------------------------ |
| bucketName    | String        | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |
| bucketTagInfo | BucketTagInfo | 必选     | 参数解释**：**桶标签信息，详见BucketTagInfo。                |

表3 BucketTagInfo

| 参数名称 | 参数类型 | 是否必选 | 描述                               |
| -------- | -------- | -------- | ---------------------------------- |
| tagSet   | TagSet   | 必选     | 参数解释**：**标签集，详见TagSet。 |

表4 TagSet

| 参数名称 | 参数类型 | 是否必选 | 描述                                  |
| -------- | -------- | -------- | ------------------------------------- |
| tags     | ListTag  | 必选     | 参数解释：标签列表，标签信息详见Tag。 |

表5 Tag

| 参数名称 | 参数类型 | 是否必选 | 描述                                                         |
| -------- | -------- | -------- | ------------------------------------------------------------ |
| key      | String   | 必选     | 参数解释：标签的键。约束限制：同一个桶标签的键不能重复。可以自定义，也可以选择预先在标签管理服务（TMS）创建好的标签。长度范围为1-36个字符。支持Unicode。不能以空格开头或结尾，不能包含字符“,”、“*”、“\|”、“/”、“<”、“>”、“=”、“\”以及ASCII码0x00--0x1F这些控制字符。区分大小写。默认取值：无 |
| value    | String   | 必选     | 参数解释：标签的值。约束限制：标签的值可以重复，并且可以为空。长度范围为0-43个字符。支持Unicode。不能包含字符“,”、“*”、“\|”、“/”、“<”、“>”、“=”、“\”以及ASCII码0x00--0x1F这些控制字符。区分大小写。默认取值：无 |

#### 返回结果说明

表6 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
   // 设置桶标签
   var bucketTagInfo = BucketTagInfo()
   var tagSet = TagSet()
   tagSet.addTag("tag1", "value1")
   tagSet.addTag("tag2", "value2")
   bucketTagInfo.setTagSet(tagSet)
   obsClient.setBucketTagging(SetBucketTaggingRequest("testsetbuckettagging", bucketTagInfo))
   println("setBucketTagging successfully")

```





# 85.获取桶标签(Cangjie SDK)



#### 功能说明

为桶添加标签后，该桶上所有请求产生的计费话单里都会带上这些标签，从而可以针对话单报表做分类筛选，进行更详细的成本分析。例如：某个应用程序在运行过程会往桶里上传数据，我们可以用应用名称作为标签，设置到被使用的桶上。在分析话单时，就可以通过应用名的标签来分析此应用的成本。

调用获取桶标签接口，您可获取指定桶的标签。

#### 接口约束

- 您必须是桶拥有者或拥有获取桶标签的权限，才能获取桶标签。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:GetBucketTagging权限，如果使用桶策略则需授予GetBucketTagging权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.getBucketTagging(request:BaseBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                      |
| -------- | ----------------- | -------- | --------------------------------------------------------- |
| request  | BaseBucketRequest | 必选     | 参数解释**：**桶基本信息参数列表，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 BucketTagInfo

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| tagSet          | TagSet              | 参数解释**：**标签集，详见TagSet。                           |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |

表4 TagSet

| 参数名称 | 参数类型 | 描述                                  |
| -------- | -------- | ------------------------------------- |
| tags     | ListTag  | 参数解释：标签列表，标签信息详见Tag。 |

表5 Tag

| 参数名称 | 参数类型 | 是否必选 | 描述                                                         |
| -------- | -------- | -------- | ------------------------------------------------------------ |
| key      | String   | 必选     | 参数解释：标签的键。约束限制：同一个桶标签的键不能重复。可以自定义，也可以选择预先在标签管理服务（TMS）创建好的标签。长度范围为1-36个字符。支持Unicode。不能以空格开头或结尾，不能包含字符“,”、“*”、“\|”、“/”、“<”、“>”、“=”、“\”以及ASCII码0x00--0x1F这些控制字符。区分大小写。默认取值：无 |
| value    | String   | 必选     | 参数解释：标签的值。约束限制：标签的值可以重复，并且可以为空。长度范围为0-43个字符。支持Unicode。不能包含字符“,”、“*”、“\|”、“/”、“<”、“>”、“=”、“\”以及ASCII码0x00--0x1F这些控制字符。区分大小写。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 获取桶标签
    var bucketTagInfo = obsClient.getBucketTagging(BaseBucketRequest("testsetbuckettagging"))
    for (tag in bucketTagInfo.getTagSet().getOrThrow().getTags().getOrThrow()) {
    println("\t" + tag.getKey() + ":" + tag.getValue())
    }
    println("getBucketTagging successfully")

```



# 86.删除桶标签(Cangjie SDK)



#### 功能说明

为桶添加标签后，该桶上所有请求产生的计费话单里都会带上这些标签，从而可以针对话单报表做分类筛选，进行更详细的成本分析。例如：某个应用程序在运行过程会往桶里上传数据，我们可以用应用名称作为标签，设置到被使用的桶上。在分析话单时，就可以通过应用名的标签来分析此应用的成本。

调用删除桶标签接口，您可删除指定桶的标签。

#### 接口约束

- 您必须是桶拥有者或拥有删除桶标签的权限，才能删除桶标签。建议使用IAM或桶策略进行授权，如果使用IAM则需授予obs:bucket:DeleteBucketTagging权限，如果使用桶策略则需授予DeleteBucketTagging权限。相关授权方式介绍可参见OBS权限控制概述，配置方式详见使用IAM自定义策略、自定义创建桶策略。
- OBS支持的region以及region与endPoint的对应关系，详细信息请参见地区与终端节点。

#### 方法定义

obsClient.deleteBucketTagging(request:BaseBucketRequest )

#### 请求参数说明

表1 请求参数列表

| 参数名称 | 参数类型          | 是否必选 | 描述                                                      |
| -------- | ----------------- | -------- | --------------------------------------------------------- |
| request  | BaseBucketRequest | 必选     | 参数解释**：**桶基本信息参数列表，详见BaseBucketRequest。 |

表2 BaseBucketRequest

| 参数名称   | 参数类型 | 是否必选 | 描述                                                         |
| ---------- | -------- | -------- | ------------------------------------------------------------ |
| bucketName | String   | 必选     | 参数解释**：桶名。约束限制：桶的名字需全局唯一，不能与已有的任何桶名称重复，包括其他用户创建的桶。桶命名规则如下：3～63个字符，数字或字母开头，支持小写字母、数字、“-”、“.”。禁止使用IP地址。禁止以“-”或“.”开头及结尾。禁止两个“.”相邻（如：“my..bucket”）。禁止“.”和“-”相邻（如：“my-.bucket”和“my.-bucket”）。同一用户在同一个区域多次创建同名桶不会报错，创建的桶属性以第一次请求为准。默认取值：**无 |

#### 返回结果说明

表3 返回结果HeaderResponse(SDK公共响应结果)各项属性说明

| 参数名称        | 参数类型            | 描述                                                         |
| --------------- | ------------------- | ------------------------------------------------------------ |
| statusCode      | int                 | 参数解释：HTTP状态码。取值范围：状态码是一组从2xx（成功）到4xx或5xx（错误）的数字代码，状态码表示了请求响应的状态。完整的状态码列表请参见状态码。默认取值：无 |
| responseHeaders | Map<String, Object> | 参数解释：HTTP响应消息头列表，由多个元组构成。元组中String代表响应消息头的名称，Object代表响应消息头的值。默认取值：无 |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    // 删除桶标签
    obsClient.deleteBucketTagging(BaseBucketRequest("testsetbuckettagging"))
    println("deleteBucketTagging successfully")

```



# 87.客户加密(Cangjie SDK)



#### 功能说明

客户端加密是指在传输数据前，使用您选择的加密方法与加密信息，在本地进行数据加密，再将加密后结果发送至OBS服务器，同时将加密方法与解密所需的必要辅助信息存储到对象元数据中。在下载时OBS SDK会依据您提供的密钥与存储在对象元数据中的解密辅助信息进行数据解密，直接返回解密后结果。

#### 元数据参数说明

| 参数名称                 | 是否可选                 | 描述                                             |
| ------------------------ | ------------------------ | ------------------------------------------------ |
| encrypted-algorithm      | 必选                     | 加密套件的信息。                                 |
| encrypted-object-key     | 必选（使用RSA加密套件时) | 使用RSA密钥加密后的数据密钥。                    |
| encrypted-start          | 必选                     | 加密该对象所使用的初始值经Base64编码后的字符串。 |
| master-key-info          | 可选                     | 加密密钥的信息。                                 |
| plaintext-sha256         | 可选                     | 加密前对象的sha256，流式上传不计算sha256。       |
| plaintext-content-length | 可选                     | 加密前对象的长度，流对象在上传之前无法获取长度。 |
| encrypted-sha256         | 可选                     | 加密后对象的sha256，流式上传不计算sha256。       |



#### 代码示例：

```
	
    // endpoint填写桶所在的endpoint
    var endPoint = "https://obs.cn-east-3.myhuaweicloud.com"
    // 您可以登录访问管理控制台获取访问密钥AK/SK
    var ak = "KOY6YMZKO70ZF3XO324E"
    var sk = "E2bYQFSlhXtMWee4YEPcpB4oxeaZ2K5Bms296B9o"
    // 创建ObsClient实例
    var obsClient = ObsClient().creatObsClient(ak, sk, endPoint)
    //创建桶
    var createBucketRequest = CreateBucketRequest("cn-east-3", "testCryptoClient")
    obsClient.createBucket(createBucketRequest)
    //客户端加密   密码必须是32位  使用填充模式的aes
    var exampleMasterKey = Array<UInt8>(32, item: 0)
    var secureRandom = SecureRandom()
    exampleMasterKey = secureRandom.nextBytes(32)
    var ctrCipherGenerator = CTRCipherGenerator("111111", exampleMasterKey, secureRandom)
    var cryptoObsClient = CryptoObsClient(ak, sk, endPoint, ctrCipherGenerator)
    var request = PutObjectRequest("testCryptoClient", "cryptotest.txt")
    request.setFile(File(Path("src/obstest/cryptotest.txt"), OpenOption.Open(true, true)))
    var obsfile = cryptoObsClient.putObjectImplCtr(request)

    var getObjectRequest = GetObjectRequest("testCryptoClient", "cryptotest.txt")
    var obsObject = cryptoObsClient.getObjectImplCry(getObjectRequest)
    var input = obsObject.getObjectContent()
    if (input.isSome()) {
    println(String.fromUtf8(IOUtils.copyToBytes(input.getOrThrow())))
    }

```



































