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
package obs4cj

internal import obs4cj.services.*
internal import obs4cj.services.action.*
internal import obs4cj.services.model.*

public open class ObsClient <: AbstractBucketClient {

    public func creatObsClient(ak: String, sk: String, endPoint: String): ObsClient {
        this.setAccessKeyAndsecretKey(ak, sk, endPoint, "")
        return this
    }

    public func creatObsClientSecurityToken(ak: String, sk: String, endPoint: String, securityToken: String): ObsClient {
        this.setAccessKeyAndsecretKey(ak, sk, endPoint, securityToken)
        return this
    }

    public func createBucket(createBucketRequest: CreateBucketRequest) {
        this.createBucketImpl(createBucketRequest)
    }

    public func deleteBucket(bucketName: String): HeaderResponse {
        this.deleteBucketImpl(bucketName)
    }

    public func headBucket(bucketName: String): Bool {
        return this.headBucketImpl(bucketName)
    }

    public func setBucketAcl(bucketName: String, accessControlList: AccessControlList) {
        return this.setBucketAclImpl(bucketName, accessControlList)
    }

    public func getBucketAcl(bucketName: String): AccessControlList {
        return this.getBucketAclImpl(bucketName)
    }

    public func listBuckets(request: ListBucketsRequest): ListBucketsResult {
        return this.listAllBucketsImpl(request)
    }

    public func getBucketMetadata(bucketMetadataInfoRequest: BucketMetadataInfoRequest): GetBucketFSStatusResult {
        return this.getBucketMetadataImpl(bucketMetadataInfoRequest)
    }

      public func setBucketPolicy(bucketName: String, examplePolicy: String): HeaderResponse {
        return super.setBucketPolicyImpl(bucketName, examplePolicy)
    }

    public func deleteBucketPolicy(bucketName: String): HeaderResponse {
        return super.deleteBucketPolicyImpl(bucketName)
    }

    public func setBucketQuota(setBucketQuotaRequest: SetBucketQuotaRequest) {
        return super.setBucketQuotaImpl(setBucketQuotaRequest)
    }

    public func getBucketPolicy(bucketName: String): BucketPolicyResponse {
        return super.getBucketPolicyImpl(bucketName)
    }

    public func getBucketLocation(bucketName: String): BucketLocationResponse {
        return super.getBucketLocationImpl(bucketName)
    }

    public func getBucketStorageInfo(bucketName: String): BucketStorageInfo {
        return super.getBucketStorageInfoImpl(bucketName)
    }

    public func getBucketQuota(bucketName: String): BucketQuota {
        return super.getBucketQuotaImpl(bucketName)
    }

    public func setBucketStoragePolicy(request: SetBucketStoragePolicyRequest): HeaderResponse {
        return super.setBucketStorageImpl(request)
    }

    public func getBucketStoragePolicy(bucketName: String): BucketStoragePolicyConfiguration {
        return super.getBucketStoragePolicyImpl(bucketName)
    }

    public func putObject(putObjectRequest: PutObjectRequest): ObsFSFile {
        return super.putObjectImpl(putObjectRequest)
    }

    public func getObject(getObjectRequest: GetObjectRequest): ObsObject {
        return super.getObjectImpl(getObjectRequest)
    }

    public func setObjectMetadata(setObjectMetadataRequest: SetObjectMetadataRequest): ObsFSAttribute {
        return super.setObjectMetadataImpl(setObjectMetadataRequest)
    }

    public func getObjectMetadata(request: GetObjectMetadataRequest) {
        return super.getObjectMetadataImpl(request)
    }

    public func setObjectAcl(request: SetObjectAclRequest): HeaderResponse {
        return super.setObjectAclImpl(request)
    }

    public func getObjectAcl(getObjectAclRequest: GetObjectAclRequest): Option<AccessControlList> {
        return super.getObjectAclImpl(getObjectAclRequest)
    }

    public func listObjects(listObjectsRequest: ListObjectsRequest): ObjectListing {
        return super.listObjectsImpl(listObjectsRequest)
    }

    public func deleteObject(request: DeleteObjectRequest): DeleteObjectResult {
        return super.deleteObjectImpl(request)
    }

    public func doesObjectExist(bucketName: String, objectKey: String): Bool {
        return super.doesObjectExistImpl(bucketName, objectKey)
    }

    public func listVersions(listVersionsRequest: ListVersionsRequest): ListVersionsResult {
        return super.listVersionsImpl(listVersionsRequest)
    }

    public func deleteObjects(deleteRequest: DeleteObjectsRequest): DeleteObjectsResult {
        return super.deleteObjectsImpl(deleteRequest)
    }

    public func copyObject(request: CopyObjectRequest): CopyObjectResult {
        return super.copyObjectImpl(request)
    }

    public func createTemporarySignature(request: AbstractTemporarySignatureRequest) {
        return super.createTemporarySignatureResponse(request)
    }

    public func modifyObject(request: ModifyObjectRequest): ModifyObjectResult {
        return super.modifyObjectImpl(request)
    }

    public func renameObject(request: RenameObjectRequest): RenameObjectResult {
        return super.renameObjectImpl(request)
    }

    public func truncateObject(request: TruncateObjectRequest): TruncateObjectResult {
        return super.truncateObjectImpl(request)
    }

    public func setInventoryConfiguration(request: SetInventoryConfigurationRequest): HeaderResponse {
        return super.setInventoryConfigurationImpl(request)
    }

    public func getInventoryConfiguration(request: GetInventoryConfigurationRequest): GetInventoryConfigurationResult {
        return super.getInventoryConfigurationImpl(request)
    }

    public func listInventoryConfiguration(request: ListInventoryConfigurationRequest): ListInventoryConfigurationResult {
        return super.listInventoryConfigurationImpl(request)
    }

    public func deleteInventoryConfiguration(request: DeleteInventoryConfigurationRequest): HeaderResponse {
        return super.deleteInventoryConfigurationImpl(request)
    }

    public func setBucketLifecycle(request: SetBucketLifecycleRequest): HeaderResponse {
        return super.setBucketLifecycleConfigurationImpl(request)
    }

    public func getBucketLifecycle(request: BaseBucketRequest): LifecycleConfiguration {
        return super.getBucketLifecycleConfigurationImpl(request)
    }

    public func deleteBucketLifecycle(request: BaseBucketRequest): HeaderResponse {
        return super.deleteBucketLifecycleConfigurationImpl(request)
    }

    public func setBucketVersioning(request: SetBucketVersioningRequest): HeaderResponse {
        return super.setBucketVersioningImpl(request)
    }

    public func getBucketVersioning(request: BaseBucketRequest): BucketVersioningConfiguration {
        return super.getBucketVersioningImpl(request)
    }

    public func getObjectVersion(request: GetObjectRequest): ObsObject {
        return super.getObjectByVersion(request)
    }

    public func restoreObject(request: RestoreObjectRequest): RestoreObjectStatus {
        var result = super.restoreObjectImpl(request)
        var ret: RestoreObjectStatus = RestoreObjectStatus().valueOf(result.getStatusCode())
        ret.setResponseHeaders(result.getResponseHeaders().getOrThrow())
        ret.setStatusCode(result.getStatusCode())
        return ret
    }

    public func setBucketCors(request: SetBucketCorsRequest): HeaderResponse {
        return super.setBucketCorsImpl(request)
    }

    public func getBucketCors(request: BaseBucketRequest): BucketCors {
        return super.getBucketCorsImpl(request)
    }

    public func deleteBucketCors(request: BaseBucketRequest): HeaderResponse {
        return super.deleteBucketCorsImpl(request)
    }

    public func setBucketLogging(request: SetBucketLoggingRequest): HeaderResponse {
        return super.setBucketLoggingConfigurationImpl(request)
    }

    public func getBucketLogging(request: BaseBucketRequest): BucketLoggingConfiguration {
        return super.getBucketLoggingConfigurationImpl(request)
    }

    public func setBucketWebsite(request: SetBucketWebsiteRequest): HeaderResponse {
        return super.setBucketWebsiteConfigurationImpl(request)
    }

    public func getBucketWebsite(request: BaseBucketRequest): WebsiteConfiguration {
        return super.getBucketWebsiteConfigurationImpl(request)
    }

    public func deleteBucketWebsite(request: BaseBucketRequest): HeaderResponse {
        return super.deleteBucketWebsiteConfigurationImpl(request)
    }

    public func setBucketTagging(request: SetBucketTaggingRequest): HeaderResponse {
        return super.setBucketTaggingImpl(request)
    }

    public func getBucketTagging(request: BaseBucketRequest): BucketTagInfo {
        return super.getBucketTaggingImpl(request)
    }

    public func deleteBucketTagging(request: BaseBucketRequest): HeaderResponse {
        return super.deleteBucketTaggingImpl(request)
    }

    public func appendObject(request: AppendObjectRequest): AppendObjectResult {
        return super.appendObjectImpl(request)
    }

    public func initiateMultipartUpload(request: InitiateMultipartUploadRequest): InitiateMultipartUploadResult {
        return super.initiateMultipartUploadImpl(request)
    }

    public func uploadPart(request: UploadPartRequest): UploadPartResult {
        return super.uploadPartImpl(request)
    }

    public func completeMultipartUpload(request: CompleteMultipartUploadRequest): CompleteMultipartUploadResult {
        return super.completeMultipartUploadImpl(request)
    }

    public func abortMultipartUpload(request: AbortMultipartUploadRequest): HeaderResponse {
        return super.abortMultipartUploadImpl(request)
    }

    public func listParts(request: ListPartsRequest): ListPartsResult {
        return super.listPartsImpl(request)
    }

    public func listMultipartUploads(request: ListMultipartUploadsRequest): MultipartUploadListing {
        return super.listMultipartUploadsImpl(request)
    }

      public func copyPart(request: CopyPartRequest): CopyPartResult {
        return super.copyPartImpl(request)
    }
}
