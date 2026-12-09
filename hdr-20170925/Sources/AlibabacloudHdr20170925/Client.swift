import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

open class Client : AlibabacloudOpenApi.Client {
    public override init(_ config: AlibabacloudOpenApi.Config) throws {
        try super.init(config)
        self._productId = "hdr"
        var gatewayClient: AlibabacloudGatewayPOP.Client = try AlibabacloudGatewayPOP.Client()
        self._spi = gatewayClient
        self._endpointRule = "regional"
        try checkConfig(config as! AlibabacloudOpenApi.Config)
        self._endpoint = try getEndpoint("hdr", self._regionId ?? "", self._endpointRule ?? "", self._network ?? "", self._suffix ?? "", self._endpointMap ?? [:], self._endpoint ?? "")
    }

    public func getEndpoint(_ productId: String, _ regionId: String, _ endpointRule: String, _ network: String, _ suffix: String, _ endpointMap: [String: String], _ endpoint: String) throws -> String {
        if (!TeaUtils.Client.empty(endpoint)) {
            return endpoint as! String
        }
        if (!TeaUtils.Client.isUnset(endpointMap) && !TeaUtils.Client.empty(endpointMap[regionId as! String])) {
            return endpointMap[regionId as! String] ?? ""
        }
        return try AlibabacloudEndpointUtil.Client.getEndpointRules(productId, regionId, endpointRule, network, suffix)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func addProtectionEntitiesIntoGroupWithOptions(_ request: AddProtectionEntitiesIntoGroupRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> AddProtectionEntitiesIntoGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentPort)) {
            body["AgentPort"] = request.agentPort!;
        }
        if (!TeaUtils.Client.isUnset(request.deletionProtection)) {
            body["DeletionProtection"] = request.deletionProtection!;
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceIds)) {
            body["InstanceIds"] = request.instanceIds ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.storageSetId)) {
            body["StorageSetId"] = request.storageSetId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.storageSetPartitionNumber)) {
            body["StorageSetPartitionNumber"] = request.storageSetPartitionNumber!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AddProtectionEntitiesIntoGroup",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(AddProtectionEntitiesIntoGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func addProtectionEntitiesIntoGroup(_ request: AddProtectionEntitiesIntoGroupRequest) async throws -> AddProtectionEntitiesIntoGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await addProtectionEntitiesIntoGroupWithOptions(request as! AddProtectionEntitiesIntoGroupRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func changeRecoveryPointWithOptions(_ request: ChangeRecoveryPointRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ChangeRecoveryPointResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.eipAddressId)) {
            query["EipAddressId"] = request.eipAddressId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryCpu)) {
            query["RecoveryCpu"] = request.recoveryCpu!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryEssdPerformanceLevel)) {
            query["RecoveryEssdPerformanceLevel"] = request.recoveryEssdPerformanceLevel ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInstanceName)) {
            query["RecoveryInstanceName"] = request.recoveryInstanceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInstanceType)) {
            query["RecoveryInstanceType"] = request.recoveryInstanceType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryIpAddress)) {
            query["RecoveryIpAddress"] = request.recoveryIpAddress ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryMemory)) {
            query["RecoveryMemory"] = request.recoveryMemory!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryNetwork)) {
            query["RecoveryNetwork"] = request.recoveryNetwork ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPointId)) {
            query["RecoveryPointId"] = request.recoveryPointId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPointTime)) {
            query["RecoveryPointTime"] = request.recoveryPointTime!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPostScriptContent)) {
            query["RecoveryPostScriptContent"] = request.recoveryPostScriptContent ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPostScriptType)) {
            query["RecoveryPostScriptType"] = request.recoveryPostScriptType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryReserveIp)) {
            query["RecoveryReserveIp"] = request.recoveryReserveIp!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseDhcp)) {
            query["RecoveryUseDhcp"] = request.recoveryUseDhcp!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseEssd)) {
            query["RecoveryUseEssd"] = request.recoveryUseEssd!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseSsd)) {
            query["RecoveryUseSsd"] = request.recoveryUseSsd!;
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ChangeRecoveryPoint",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ChangeRecoveryPointResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func changeRecoveryPoint(_ request: ChangeRecoveryPointRequest) async throws -> ChangeRecoveryPointResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await changeRecoveryPointWithOptions(request as! ChangeRecoveryPointRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func commitFailoverWithOptions(_ request: CommitFailoverRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CommitFailoverResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CommitFailover",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CommitFailoverResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func commitFailover(_ request: CommitFailoverRequest) async throws -> CommitFailoverResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await commitFailoverWithOptions(request as! CommitFailoverRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDrSitePairWithOptions(_ request: CreateDrSitePairRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateDrSitePairResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.autoCreateDrVpc)) {
            body["AutoCreateDrVpc"] = request.autoCreateDrVpc!;
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteCloudId)) {
            body["PrimarySiteCloudId"] = request.primarySiteCloudId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteName)) {
            body["PrimarySiteName"] = request.primarySiteName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteRegionId)) {
            body["PrimarySiteRegionId"] = request.primarySiteRegionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteType)) {
            body["PrimarySiteType"] = request.primarySiteType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteVpcId)) {
            body["PrimarySiteVpcId"] = request.primarySiteVpcId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteZoneId)) {
            body["PrimarySiteZoneId"] = request.primarySiteZoneId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationType)) {
            body["ReplicationType"] = request.replicationType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteCloudId)) {
            body["SecondarySiteCloudId"] = request.secondarySiteCloudId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteName)) {
            body["SecondarySiteName"] = request.secondarySiteName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteRegionId)) {
            body["SecondarySiteRegionId"] = request.secondarySiteRegionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteType)) {
            body["SecondarySiteType"] = request.secondarySiteType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteVpcId)) {
            body["SecondarySiteVpcId"] = request.secondarySiteVpcId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteZoneId)) {
            body["SecondarySiteZoneId"] = request.secondarySiteZoneId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairType)) {
            body["SitePairType"] = request.sitePairType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateDrSitePair",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateDrSitePairResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDrSitePair(_ request: CreateDrSitePairRequest) async throws -> CreateDrSitePairResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await createDrSitePairWithOptions(request as! CreateDrSitePairRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createNetworkMappingWithOptions(_ request: CreateNetworkMappingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateNetworkMappingResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.primaryInfrastructureId)) {
            body["PrimaryInfrastructureId"] = request.primaryInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primaryNetworkId)) {
            body["PrimaryNetworkId"] = request.primaryNetworkId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondaryInfrastructureId)) {
            body["SecondaryInfrastructureId"] = request.secondaryInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondaryNetworkId)) {
            body["SecondaryNetworkId"] = request.secondaryNetworkId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.zoneMappingId)) {
            body["ZoneMappingId"] = request.zoneMappingId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateNetworkMapping",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateNetworkMappingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createNetworkMapping(_ request: CreateNetworkMappingRequest) async throws -> CreateNetworkMappingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await createNetworkMappingWithOptions(request as! CreateNetworkMappingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createProtectionGroupWithOptions(_ request: CreateProtectionGroupRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateProtectionGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.drStorageSetId)) {
            body["DrStorageSetId"] = request.drStorageSetId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["Name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primaryInfrastructureId)) {
            body["PrimaryInfrastructureId"] = request.primaryInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primaryZoneId)) {
            body["PrimaryZoneId"] = request.primaryZoneId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productStorageSetId)) {
            body["ProductStorageSetId"] = request.productStorageSetId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicaBandwidth)) {
            body["ReplicaBandwidth"] = request.replicaBandwidth!;
        }
        if (!TeaUtils.Client.isUnset(request.rpo)) {
            body["Rpo"] = request.rpo!;
        }
        if (!TeaUtils.Client.isUnset(request.secondaryInfrastructureId)) {
            body["SecondaryInfrastructureId"] = request.secondaryInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondaryZoneId)) {
            body["SecondaryZoneId"] = request.secondaryZoneId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateProtectionGroup",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateProtectionGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createProtectionGroup(_ request: CreateProtectionGroupRequest) async throws -> CreateProtectionGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await createProtectionGroupWithOptions(request as! CreateProtectionGroupRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createRecoveryPlanWithOptions(_ request: CreateRecoveryPlanRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateRecoveryPlanResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.content)) {
            query["Content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.direction)) {
            query["Direction"] = request.direction ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            query["Name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            query["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateRecoveryPlan",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateRecoveryPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createRecoveryPlan(_ request: CreateRecoveryPlanRequest) async throws -> CreateRecoveryPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await createRecoveryPlanWithOptions(request as! CreateRecoveryPlanRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSecurityGroupMappingWithOptions(_ request: CreateSecurityGroupMappingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateSecurityGroupMappingResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.autoCreateSecurityGroup)) {
            body["AutoCreateSecurityGroup"] = request.autoCreateSecurityGroup!;
        }
        if (!TeaUtils.Client.isUnset(request.autoSyncRule)) {
            body["AutoSyncRule"] = request.autoSyncRule!;
        }
        if (!TeaUtils.Client.isUnset(request.createSecurityGroupName)) {
            body["CreateSecurityGroupName"] = request.createSecurityGroupName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primaryInfrastructureId)) {
            body["PrimaryInfrastructureId"] = request.primaryInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySecurityGroupId)) {
            body["PrimarySecurityGroupId"] = request.primarySecurityGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondaryInfrastructureId)) {
            body["SecondaryInfrastructureId"] = request.secondaryInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySecurityGroupId)) {
            body["SecondarySecurityGroupId"] = request.secondarySecurityGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.zoneMappingId)) {
            body["ZoneMappingId"] = request.zoneMappingId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateSecurityGroupMapping",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateSecurityGroupMappingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSecurityGroupMapping(_ request: CreateSecurityGroupMappingRequest) async throws -> CreateSecurityGroupMappingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await createSecurityGroupMappingWithOptions(request as! CreateSecurityGroupMappingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSitePairWithOptions(_ request: CreateSitePairRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateSitePairResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.primarySiteName)) {
            query["PrimarySiteName"] = request.primarySiteName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteRegionId)) {
            query["PrimarySiteRegionId"] = request.primarySiteRegionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteType)) {
            query["PrimarySiteType"] = request.primarySiteType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteVpcId)) {
            query["PrimarySiteVpcId"] = request.primarySiteVpcId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySiteZoneId)) {
            query["PrimarySiteZoneId"] = request.primarySiteZoneId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteName)) {
            query["SecondarySiteName"] = request.secondarySiteName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteRegionId)) {
            query["SecondarySiteRegionId"] = request.secondarySiteRegionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteType)) {
            query["SecondarySiteType"] = request.secondarySiteType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteVpcId)) {
            query["SecondarySiteVpcId"] = request.secondarySiteVpcId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteZoneId)) {
            query["SecondarySiteZoneId"] = request.secondarySiteZoneId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairType)) {
            query["SitePairType"] = request.sitePairType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateSitePair",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateSitePairResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSitePair(_ request: CreateSitePairRequest) async throws -> CreateSitePairResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await createSitePairWithOptions(request as! CreateSitePairRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createZoneMappingWithOptions(_ request: CreateZoneMappingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateZoneMappingResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.primaryZoneId)) {
            body["PrimaryZoneId"] = request.primaryZoneId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondaryZoneId)) {
            body["SecondaryZoneId"] = request.secondaryZoneId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateZoneMapping",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateZoneMappingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createZoneMapping(_ request: CreateZoneMappingRequest) async throws -> CreateZoneMappingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await createZoneMappingWithOptions(request as! CreateZoneMappingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDrSitePairWithOptions(_ request: DeleteDrSitePairRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteDrSitePairResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteDrSitePair",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteDrSitePairResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDrSitePair(_ request: DeleteDrSitePairRequest) async throws -> DeleteDrSitePairResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await deleteDrSitePairWithOptions(request as! DeleteDrSitePairRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteNetworkMappingWithOptions(_ request: DeleteNetworkMappingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteNetworkMappingResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.networkMappingId)) {
            body["NetworkMappingId"] = request.networkMappingId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteNetworkMapping",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteNetworkMappingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteNetworkMapping(_ request: DeleteNetworkMappingRequest) async throws -> DeleteNetworkMappingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await deleteNetworkMappingWithOptions(request as! DeleteNetworkMappingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteProtectionGroupWithOptions(_ request: DeleteProtectionGroupRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteProtectionGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteProtectionGroup",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteProtectionGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteProtectionGroup(_ request: DeleteProtectionGroupRequest) async throws -> DeleteProtectionGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await deleteProtectionGroupWithOptions(request as! DeleteProtectionGroupRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteRecoveryPlanWithOptions(_ request: DeleteRecoveryPlanRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteRecoveryPlanResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.recoveryPlanId)) {
            query["RecoveryPlanId"] = request.recoveryPlanId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteRecoveryPlan",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteRecoveryPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteRecoveryPlan(_ request: DeleteRecoveryPlanRequest) async throws -> DeleteRecoveryPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await deleteRecoveryPlanWithOptions(request as! DeleteRecoveryPlanRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSecurityGroupMappingWithOptions(_ request: DeleteSecurityGroupMappingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteSecurityGroupMappingResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityGroupMappingId)) {
            body["SecurityGroupMappingId"] = request.securityGroupMappingId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteSecurityGroupMapping",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteSecurityGroupMappingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSecurityGroupMapping(_ request: DeleteSecurityGroupMappingRequest) async throws -> DeleteSecurityGroupMappingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await deleteSecurityGroupMappingWithOptions(request as! DeleteSecurityGroupMappingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSitePairWithOptions(_ request: DeleteSitePairRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteSitePairResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            query["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteSitePair",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteSitePairResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSitePair(_ request: DeleteSitePairRequest) async throws -> DeleteSitePairResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await deleteSitePairWithOptions(request as! DeleteSitePairRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteZoneMappingWithOptions(_ request: DeleteZoneMappingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteZoneMappingResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.zoneMappingId)) {
            body["ZoneMappingId"] = request.zoneMappingId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteZoneMapping",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteZoneMappingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteZoneMapping(_ request: DeleteZoneMappingRequest) async throws -> DeleteZoneMappingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await deleteZoneMappingWithOptions(request as! DeleteZoneMappingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeAvailableInstanceTypesWithOptions(_ request: DescribeAvailableInstanceTypesRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeAvailableInstanceTypesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.chargeType)) {
            query["ChargeType"] = request.chargeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.diskType)) {
            query["DiskType"] = request.diskType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filter)) {
            query["Filter"] = request.filter ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ioOptimized)) {
            query["IoOptimized"] = request.ioOptimized!;
        }
        if (!TeaUtils.Client.isUnset(request.network)) {
            query["Network"] = request.network ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.order)) {
            query["Order"] = request.order ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.region)) {
            query["Region"] = request.region ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortBy)) {
            query["SortBy"] = request.sortBy ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userClient)) {
            query["UserClient"] = request.userClient!;
        }
        if (!TeaUtils.Client.isUnset(request.zoneId)) {
            query["ZoneId"] = request.zoneId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeAvailableInstanceTypes",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeAvailableInstanceTypesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeAvailableInstanceTypes(_ request: DescribeAvailableInstanceTypesRequest) async throws -> DescribeAvailableInstanceTypesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeAvailableInstanceTypesWithOptions(request as! DescribeAvailableInstanceTypesRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeDrSitePairsWithOptions(_ request: DescribeDrSitePairsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeDrSitePairsResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            body["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sitePairIds)) {
            body["SitePairIds"] = request.sitePairIds ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairType)) {
            body["SitePairType"] = request.sitePairType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.statistics)) {
            body["Statistics"] = request.statistics!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeDrSitePairs",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeDrSitePairsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeDrSitePairs(_ request: DescribeDrSitePairsRequest) async throws -> DescribeDrSitePairsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeDrSitePairsWithOptions(request as! DescribeDrSitePairsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeInfrastructuresWithOptions(_ request: DescribeInfrastructuresRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeInfrastructuresResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteId)) {
            query["SiteId"] = request.siteId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeInfrastructures",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeInfrastructuresResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeInfrastructures(_ request: DescribeInfrastructuresRequest) async throws -> DescribeInfrastructuresResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeInfrastructuresWithOptions(request as! DescribeInfrastructuresRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeNetworkMappingsWithOptions(_ request: DescribeNetworkMappingsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeNetworkMappingsResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.networkMappingId)) {
            body["NetworkMappingId"] = request.networkMappingId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.zoneMappingId)) {
            body["ZoneMappingId"] = request.zoneMappingId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeNetworkMappings",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeNetworkMappingsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeNetworkMappings(_ request: DescribeNetworkMappingsRequest) async throws -> DescribeNetworkMappingsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeNetworkMappingsWithOptions(request as! DescribeNetworkMappingsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeProtectionEntitiesWithOptions(_ request: DescribeProtectionEntitiesRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeProtectionEntitiesResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["InstanceId"] = request.instanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceName)) {
            body["InstanceName"] = request.instanceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            body["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.protectionInstanceId)) {
            body["ProtectionInstanceId"] = request.protectionInstanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.statuses)) {
            body["Statuses"] = request.statuses ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeProtectionEntities",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeProtectionEntitiesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeProtectionEntities(_ request: DescribeProtectionEntitiesRequest) async throws -> DescribeProtectionEntitiesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeProtectionEntitiesWithOptions(request as! DescribeProtectionEntitiesRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeProtectionGroupsWithOptions(_ request: DescribeProtectionGroupsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeProtectionGroupsResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directions)) {
            body["Directions"] = request.directions ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["Name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            body["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.remoteCloudId)) {
            body["RemoteCloudId"] = request.remoteCloudId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationTypes)) {
            body["ReplicationTypes"] = request.replicationTypes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairTypes)) {
            body["SitePairTypes"] = request.sitePairTypes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.statuses)) {
            body["Statuses"] = request.statuses ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeProtectionGroups",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeProtectionGroupsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeProtectionGroups(_ request: DescribeProtectionGroupsRequest) async throws -> DescribeProtectionGroupsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeProtectionGroupsWithOptions(request as! DescribeProtectionGroupsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeRecoveryPlanWithOptions(_ request: DescribeRecoveryPlanRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeRecoveryPlanResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.recoveryPlanId)) {
            query["RecoveryPlanId"] = request.recoveryPlanId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeRecoveryPlan",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeRecoveryPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeRecoveryPlan(_ request: DescribeRecoveryPlanRequest) async throws -> DescribeRecoveryPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeRecoveryPlanWithOptions(request as! DescribeRecoveryPlanRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeRecoveryPlansWithOptions(_ request: DescribeRecoveryPlansRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeRecoveryPlansResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            query["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeRecoveryPlans",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeRecoveryPlansResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeRecoveryPlans(_ request: DescribeRecoveryPlansRequest) async throws -> DescribeRecoveryPlansResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeRecoveryPlansWithOptions(request as! DescribeRecoveryPlansRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeRecoveryPointsWithOptions(_ request: DescribeRecoveryPointsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeRecoveryPointsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.startTime)) {
            query["StartTime"] = request.startTime!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeRecoveryPoints",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeRecoveryPointsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeRecoveryPoints(_ request: DescribeRecoveryPointsRequest) async throws -> DescribeRecoveryPointsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeRecoveryPointsWithOptions(request as! DescribeRecoveryPointsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeServerWithOptions(_ request: DescribeServerRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeServerResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeServer",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeServerResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeServer(_ request: DescribeServerRequest) async throws -> DescribeServerResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeServerWithOptions(request as! DescribeServerRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeServersWithOptions(_ request: DescribeServersRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeServersResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverIds)) {
            query["ServerIds"] = request.serverIds ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            query["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeServers",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeServersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeServers(_ request: DescribeServersRequest) async throws -> DescribeServersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeServersWithOptions(request as! DescribeServersRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSiteWithOptions(_ request: DescribeSiteRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeSiteResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.siteId)) {
            query["SiteId"] = request.siteId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeSite",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeSiteResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSite(_ request: DescribeSiteRequest) async throws -> DescribeSiteResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeSiteWithOptions(request as! DescribeSiteRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSitePairWithOptions(_ request: DescribeSitePairRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeSitePairResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            query["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeSitePair",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeSitePairResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSitePair(_ request: DescribeSitePairRequest) async throws -> DescribeSitePairResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeSitePairWithOptions(request as! DescribeSitePairRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSitePairSecurityGroupMappingsWithOptions(_ request: DescribeSitePairSecurityGroupMappingsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeSitePairSecurityGroupMappingsResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityGroupMappingId)) {
            body["SecurityGroupMappingId"] = request.securityGroupMappingId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeSitePairSecurityGroupMappings",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeSitePairSecurityGroupMappingsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSitePairSecurityGroupMappings(_ request: DescribeSitePairSecurityGroupMappingsRequest) async throws -> DescribeSitePairSecurityGroupMappingsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeSitePairSecurityGroupMappingsWithOptions(request as! DescribeSitePairSecurityGroupMappingsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSitePairStatisticsWithOptions(_ request: DescribeSitePairStatisticsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeSitePairStatisticsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            query["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeSitePairStatistics",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeSitePairStatisticsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSitePairStatistics(_ request: DescribeSitePairStatisticsRequest) async throws -> DescribeSitePairStatisticsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeSitePairStatisticsWithOptions(request as! DescribeSitePairStatisticsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSitePairsWithOptions(_ request: DescribeSitePairsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeSitePairsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sitePairType)) {
            query["SitePairType"] = request.sitePairType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeSitePairs",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeSitePairsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSitePairs(_ request: DescribeSitePairsRequest) async throws -> DescribeSitePairsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeSitePairsWithOptions(request as! DescribeSitePairsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSummaryWithOptions(_ request: DescribeSummaryRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeSummaryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeSummary",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeSummaryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeSummary(_ request: DescribeSummaryRequest) async throws -> DescribeSummaryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeSummaryWithOptions(request as! DescribeSummaryRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeTaskWithOptions(_ request: DescribeTaskRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeTaskResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            query["TaskId"] = request.taskId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeTask",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeTaskResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeTask(_ request: DescribeTaskRequest) async throws -> DescribeTaskResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeTaskWithOptions(request as! DescribeTaskRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeTasksWithOptions(_ request: DescribeTasksRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeTasksResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["PageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            query["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortBy)) {
            query["SortBy"] = request.sortBy ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeTasks",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeTasksResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeTasks(_ request: DescribeTasksRequest) async throws -> DescribeTasksResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeTasksWithOptions(request as! DescribeTasksRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeZoneMappingsWithOptions(_ request: DescribeZoneMappingsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeZoneMappingsResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.zoneMappingId)) {
            body["ZoneMappingId"] = request.zoneMappingId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeZoneMappings",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeZoneMappingsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeZoneMappings(_ request: DescribeZoneMappingsRequest) async throws -> DescribeZoneMappingsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await describeZoneMappingsWithOptions(request as! DescribeZoneMappingsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func disableReplicationWithOptions(_ request: DisableReplicationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DisableReplicationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DisableReplication",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DisableReplicationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func disableReplication(_ request: DisableReplicationRequest) async throws -> DisableReplicationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await disableReplicationWithOptions(request as! DisableReplicationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func enableReplicationWithOptions(_ request: EnableReplicationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> EnableReplicationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.crashConsistentPointPolicy)) {
            query["CrashConsistentPointPolicy"] = request.crashConsistentPointPolicy ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryNetwork)) {
            query["RecoveryNetwork"] = request.recoveryNetwork ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationNetwork)) {
            query["ReplicationNetwork"] = request.replicationNetwork ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationUseEssd)) {
            query["ReplicationUseEssd"] = request.replicationUseEssd!;
        }
        if (!TeaUtils.Client.isUnset(request.replicationUseSsd)) {
            query["ReplicationUseSsd"] = request.replicationUseSsd!;
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "EnableReplication",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(EnableReplicationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func enableReplication(_ request: EnableReplicationRequest) async throws -> EnableReplicationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await enableReplicationWithOptions(request as! EnableReplicationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func failbackWithOptions(_ request: FailbackRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> FailbackResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.recoveryCpu)) {
            query["RecoveryCpu"] = request.recoveryCpu!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInfrastructureId)) {
            query["RecoveryInfrastructureId"] = request.recoveryInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInstanceName)) {
            query["RecoveryInstanceName"] = request.recoveryInstanceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInstanceType)) {
            query["RecoveryInstanceType"] = request.recoveryInstanceType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryIpAddress)) {
            query["RecoveryIpAddress"] = request.recoveryIpAddress ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryMemory)) {
            query["RecoveryMemory"] = request.recoveryMemory!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryNetwork)) {
            query["RecoveryNetwork"] = request.recoveryNetwork ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPointId)) {
            query["RecoveryPointId"] = request.recoveryPointId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPostScriptContent)) {
            query["RecoveryPostScriptContent"] = request.recoveryPostScriptContent ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPostScriptType)) {
            query["RecoveryPostScriptType"] = request.recoveryPostScriptType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryReserveIp)) {
            query["RecoveryReserveIp"] = request.recoveryReserveIp!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseDhcp)) {
            query["RecoveryUseDhcp"] = request.recoveryUseDhcp!;
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "Failback",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(FailbackResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func failback(_ request: FailbackRequest) async throws -> FailbackResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await failbackWithOptions(request as! FailbackRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func forcedFailoverWithOptions(_ request: ForcedFailoverRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ForcedFailoverResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.eipAddressId)) {
            query["EipAddressId"] = request.eipAddressId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryCpu)) {
            query["RecoveryCpu"] = request.recoveryCpu!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryEssdPerformanceLevel)) {
            query["RecoveryEssdPerformanceLevel"] = request.recoveryEssdPerformanceLevel ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInstanceName)) {
            query["RecoveryInstanceName"] = request.recoveryInstanceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInstanceType)) {
            query["RecoveryInstanceType"] = request.recoveryInstanceType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryIpAddress)) {
            query["RecoveryIpAddress"] = request.recoveryIpAddress ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryMemory)) {
            query["RecoveryMemory"] = request.recoveryMemory!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryNetwork)) {
            query["RecoveryNetwork"] = request.recoveryNetwork ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPointId)) {
            query["RecoveryPointId"] = request.recoveryPointId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPointTime)) {
            query["RecoveryPointTime"] = request.recoveryPointTime!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPostScriptContent)) {
            query["RecoveryPostScriptContent"] = request.recoveryPostScriptContent ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPostScriptType)) {
            query["RecoveryPostScriptType"] = request.recoveryPostScriptType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryReserveIp)) {
            query["RecoveryReserveIp"] = request.recoveryReserveIp!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseDhcp)) {
            query["RecoveryUseDhcp"] = request.recoveryUseDhcp!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseEssd)) {
            query["RecoveryUseEssd"] = request.recoveryUseEssd!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseSsd)) {
            query["RecoveryUseSsd"] = request.recoveryUseSsd!;
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ForcedFailover",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ForcedFailoverResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func forcedFailover(_ request: ForcedFailoverRequest) async throws -> ForcedFailoverResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await forcedFailoverWithOptions(request as! ForcedFailoverRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func registerServersWithOptions(_ request: RegisterServersRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> RegisterServersResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentPort)) {
            query["AgentPort"] = request.agentPort!;
        }
        if (!TeaUtils.Client.isUnset(request.serverInstancesInfo)) {
            query["ServerInstancesInfo"] = request.serverInstancesInfo ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            query["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RegisterServers",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RegisterServersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func registerServers(_ request: RegisterServersRequest) async throws -> RegisterServersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await registerServersWithOptions(request as! RegisterServersRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeProtectionEntitiesFromGroupWithOptions(_ request: RemoveProtectionEntitiesFromGroupRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> RemoveProtectionEntitiesFromGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deletionProtection)) {
            body["DeletionProtection"] = request.deletionProtection!;
        }
        if (!TeaUtils.Client.isUnset(request.entityIds)) {
            body["EntityIds"] = request.entityIds ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RemoveProtectionEntitiesFromGroup",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RemoveProtectionEntitiesFromGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeProtectionEntitiesFromGroup(_ request: RemoveProtectionEntitiesFromGroupRequest) async throws -> RemoveProtectionEntitiesFromGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await removeProtectionEntitiesFromGroupWithOptions(request as! RemoveProtectionEntitiesFromGroupRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reversedDisableReplicationWithOptions(_ request: ReversedDisableReplicationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ReversedDisableReplicationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReversedDisableReplication",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReversedDisableReplicationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reversedDisableReplication(_ request: ReversedDisableReplicationRequest) async throws -> ReversedDisableReplicationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await reversedDisableReplicationWithOptions(request as! ReversedDisableReplicationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reversedEnableReplicationWithOptions(_ request: ReversedEnableReplicationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ReversedEnableReplicationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appConsistentPointPolicy)) {
            query["AppConsistentPointPolicy"] = request.appConsistentPointPolicy ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.crashConsistentPointPolicy)) {
            query["CrashConsistentPointPolicy"] = request.crashConsistentPointPolicy ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryNetwork)) {
            query["RecoveryNetwork"] = request.recoveryNetwork ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationComputeResource)) {
            query["ReplicationComputeResource"] = request.replicationComputeResource ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationDatastore)) {
            query["ReplicationDatastore"] = request.replicationDatastore ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationDns)) {
            query["ReplicationDns"] = request.replicationDns ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationGateway)) {
            query["ReplicationGateway"] = request.replicationGateway ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationInfrastructureId)) {
            query["ReplicationInfrastructureId"] = request.replicationInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationIpAddress)) {
            query["ReplicationIpAddress"] = request.replicationIpAddress ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationLocation)) {
            query["ReplicationLocation"] = request.replicationLocation ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationNetMask)) {
            query["ReplicationNetMask"] = request.replicationNetMask ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationNetwork)) {
            query["ReplicationNetwork"] = request.replicationNetwork ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicationUseDhcp)) {
            query["ReplicationUseDhcp"] = request.replicationUseDhcp!;
        }
        if (!TeaUtils.Client.isUnset(request.replicationUseOriginalInstance)) {
            query["ReplicationUseOriginalInstance"] = request.replicationUseOriginalInstance!;
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shadowInstanceType)) {
            query["ShadowInstanceType"] = request.shadowInstanceType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReversedEnableReplication",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReversedEnableReplicationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reversedEnableReplication(_ request: ReversedEnableReplicationRequest) async throws -> ReversedEnableReplicationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await reversedEnableReplicationWithOptions(request as! ReversedEnableReplicationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reversedRegisterServerWithOptions(_ request: ReversedRegisterServerRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ReversedRegisterServerResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentVersion)) {
            query["AgentVersion"] = request.agentVersion ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.bootMode)) {
            query["BootMode"] = request.bootMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.cpu)) {
            query["Cpu"] = request.cpu!;
        }
        if (!TeaUtils.Client.isUnset(request.disks)) {
            query["Disks"] = request.disks ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.gatewayId)) {
            query["GatewayId"] = request.gatewayId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.hostname)) {
            query["Hostname"] = request.hostname ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ipAddress)) {
            query["IpAddress"] = request.ipAddress ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.memory)) {
            query["Memory"] = request.memory!;
        }
        if (!TeaUtils.Client.isUnset(request.osDetail)) {
            query["OsDetail"] = request.osDetail ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.osType)) {
            query["OsType"] = request.osType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userUid)) {
            query["UserUid"] = request.userUid!;
        }
        if (!TeaUtils.Client.isUnset(request.volumes)) {
            query["Volumes"] = request.volumes ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReversedRegisterServer",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReversedRegisterServerResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reversedRegisterServer(_ request: ReversedRegisterServerRequest) async throws -> ReversedRegisterServerResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await reversedRegisterServerWithOptions(request as! ReversedRegisterServerRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func testCleanupWithOptions(_ request: TestCleanupRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> TestCleanupResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TestCleanup",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TestCleanupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func testCleanup(_ request: TestCleanupRequest) async throws -> TestCleanupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await testCleanupWithOptions(request as! TestCleanupRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func testFailoverWithOptions(_ request: TestFailoverRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> TestFailoverResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.eipAddressId)) {
            query["EipAddressId"] = request.eipAddressId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryCpu)) {
            query["RecoveryCpu"] = request.recoveryCpu!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryEssdPerformanceLevel)) {
            query["RecoveryEssdPerformanceLevel"] = request.recoveryEssdPerformanceLevel ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInstanceName)) {
            query["RecoveryInstanceName"] = request.recoveryInstanceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryInstanceType)) {
            query["RecoveryInstanceType"] = request.recoveryInstanceType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryIpAddress)) {
            query["RecoveryIpAddress"] = request.recoveryIpAddress ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryMemory)) {
            query["RecoveryMemory"] = request.recoveryMemory!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryNetwork)) {
            query["RecoveryNetwork"] = request.recoveryNetwork ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPointId)) {
            query["RecoveryPointId"] = request.recoveryPointId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPointTime)) {
            query["RecoveryPointTime"] = request.recoveryPointTime!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPostScriptContent)) {
            query["RecoveryPostScriptContent"] = request.recoveryPostScriptContent ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPostScriptType)) {
            query["RecoveryPostScriptType"] = request.recoveryPostScriptType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryReserveIp)) {
            query["RecoveryReserveIp"] = request.recoveryReserveIp!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseDhcp)) {
            query["RecoveryUseDhcp"] = request.recoveryUseDhcp!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseEssd)) {
            query["RecoveryUseEssd"] = request.recoveryUseEssd!;
        }
        if (!TeaUtils.Client.isUnset(request.recoveryUseSsd)) {
            query["RecoveryUseSsd"] = request.recoveryUseSsd!;
        }
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TestFailover",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TestFailoverResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func testFailover(_ request: TestFailoverRequest) async throws -> TestFailoverResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await testFailoverWithOptions(request as! TestFailoverRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func triggerReversedRegisterWithOptions(_ request: TriggerReversedRegisterRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> TriggerReversedRegisterResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TriggerReversedRegister",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TriggerReversedRegisterResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func triggerReversedRegister(_ request: TriggerReversedRegisterRequest) async throws -> TriggerReversedRegisterResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await triggerReversedRegisterWithOptions(request as! TriggerReversedRegisterRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func unregisterServerWithOptions(_ request: UnregisterServerRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> UnregisterServerResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.securityToken)) {
            query["SecurityToken"] = request.securityToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serverId)) {
            query["ServerId"] = request.serverId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UnregisterServer",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UnregisterServerResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func unregisterServer(_ request: UnregisterServerRequest) async throws -> UnregisterServerResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await unregisterServerWithOptions(request as! UnregisterServerRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDrSitePairWithOptions(_ request: UpdateDrSitePairRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateDrSitePairResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.primarySiteName)) {
            body["PrimarySiteName"] = request.primarySiteName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySiteName)) {
            body["SecondarySiteName"] = request.secondarySiteName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateDrSitePair",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateDrSitePairResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDrSitePair(_ request: UpdateDrSitePairRequest) async throws -> UpdateDrSitePairResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await updateDrSitePairWithOptions(request as! UpdateDrSitePairRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateNetworkMappingWithOptions(_ request: UpdateNetworkMappingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateNetworkMappingResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.drInfrastructureId)) {
            body["DrInfrastructureId"] = request.drInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.networkMappingId)) {
            body["NetworkMappingId"] = request.networkMappingId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primaryNetworkId)) {
            body["PrimaryNetworkId"] = request.primaryNetworkId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productInfrastructureId)) {
            body["ProductInfrastructureId"] = request.productInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondaryNetworkId)) {
            body["SecondaryNetworkId"] = request.secondaryNetworkId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateNetworkMapping",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateNetworkMappingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateNetworkMapping(_ request: UpdateNetworkMappingRequest) async throws -> UpdateNetworkMappingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await updateNetworkMappingWithOptions(request as! UpdateNetworkMappingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateProtectionGroupWithOptions(_ request: UpdateProtectionGroupRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateProtectionGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.drStorageSetId)) {
            body["DrStorageSetId"] = request.drStorageSetId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["Name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productStorageSetId)) {
            body["ProductStorageSetId"] = request.productStorageSetId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.replicaBandwidth)) {
            body["ReplicaBandwidth"] = request.replicaBandwidth!;
        }
        if (!TeaUtils.Client.isUnset(request.rpo)) {
            body["Rpo"] = request.rpo!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateProtectionGroup",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateProtectionGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateProtectionGroup(_ request: UpdateProtectionGroupRequest) async throws -> UpdateProtectionGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await updateProtectionGroupWithOptions(request as! UpdateProtectionGroupRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateRecoveryPlanWithOptions(_ request: UpdateRecoveryPlanRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateRecoveryPlanResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.content)) {
            query["Content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            query["Name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recoveryPlanId)) {
            query["RecoveryPlanId"] = request.recoveryPlanId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateRecoveryPlan",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateRecoveryPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateRecoveryPlan(_ request: UpdateRecoveryPlanRequest) async throws -> UpdateRecoveryPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await updateRecoveryPlanWithOptions(request as! UpdateRecoveryPlanRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSecurityGroupMappingWithOptions(_ request: UpdateSecurityGroupMappingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateSecurityGroupMappingResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.autoCreateSecurityGroup)) {
            body["AutoCreateSecurityGroup"] = request.autoCreateSecurityGroup!;
        }
        if (!TeaUtils.Client.isUnset(request.autoSyncRule)) {
            body["AutoSyncRule"] = request.autoSyncRule!;
        }
        if (!TeaUtils.Client.isUnset(request.createSecurityGroupName)) {
            body["CreateSecurityGroupName"] = request.createSecurityGroupName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.drInfrastructureId)) {
            body["DrInfrastructureId"] = request.drInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primarySecurityGroupId)) {
            body["PrimarySecurityGroupId"] = request.primarySecurityGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productInfrastructureId)) {
            body["ProductInfrastructureId"] = request.productInfrastructureId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.secondarySecurityGroupId)) {
            body["SecondarySecurityGroupId"] = request.secondarySecurityGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.securityGroupMappingId)) {
            body["SecurityGroupMappingId"] = request.securityGroupMappingId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sitePairId)) {
            body["SitePairId"] = request.sitePairId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.siteScopeType)) {
            body["SiteScopeType"] = request.siteScopeType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateSecurityGroupMapping",
            "version": "2017-09-25",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateSecurityGroupMappingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSecurityGroupMapping(_ request: UpdateSecurityGroupMappingRequest) async throws -> UpdateSecurityGroupMappingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await updateSecurityGroupMappingWithOptions(request as! UpdateSecurityGroupMappingRequest, runtime as! TeaUtils.RuntimeOptions)
    }
}
