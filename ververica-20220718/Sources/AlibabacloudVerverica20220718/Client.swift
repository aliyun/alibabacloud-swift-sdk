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
        self._productId = "ververica"
        var gatewayClient: AlibabacloudGatewayPOP.Client = try AlibabacloudGatewayPOP.Client()
        self._spi = gatewayClient
        self._endpointRule = "regional"
        try checkConfig(config as! AlibabacloudOpenApi.Config)
        self._endpoint = try getEndpoint("ververica", self._regionId ?? "", self._endpointRule ?? "", self._network ?? "", self._suffix ?? "", self._endpointMap ?? [:], self._endpoint ?? "")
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
    public func applyScheduledPlanWithOptions(_ namespace: String, _ scheduledPlanId: String, _ headers: ApplyScheduledPlanHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ApplyScheduledPlanResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ApplyScheduledPlan",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/scheduled-plans/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(scheduledPlanId)) + "%3Aapply",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ApplyScheduledPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func applyScheduledPlan(_ namespace: String, _ scheduledPlanId: String) async throws -> ApplyScheduledPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ApplyScheduledPlanHeaders = ApplyScheduledPlanHeaders([:])
        return try await applyScheduledPlanWithOptions(namespace as! String, scheduledPlanId as! String, headers as! ApplyScheduledPlanHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func cancelSqlPreviewWithOptions(_ namespace: String, _ request: CancelSqlPreviewRequest, _ headers: CancelSqlPreviewHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CancelSqlPreviewResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.queryId)) {
            query["queryId"] = request.queryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionClusterName)) {
            query["sessionClusterName"] = request.sessionClusterName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            query["sessionId"] = request.sessionId ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CancelSqlPreview",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-preview/cancel",
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CancelSqlPreviewResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func cancelSqlPreview(_ namespace: String, _ request: CancelSqlPreviewRequest) async throws -> CancelSqlPreviewResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CancelSqlPreviewHeaders = CancelSqlPreviewHeaders([:])
        return try await cancelSqlPreviewWithOptions(namespace as! String, request as! CancelSqlPreviewRequest, headers as! CancelSqlPreviewHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func chatAiAgentWithOptions(_ namespace: String, _ request: ChatAiAgentRequest, _ headers: ChatAiAgentHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ChatAiAgentResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.hitlDecisions)) {
            body["hitlDecisions"] = request.hitlDecisions ?? [];
        }
        if (!TeaUtils.Client.isUnset(request.refs)) {
            body["refs"] = request.refs!;
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userMessage)) {
            body["userMessage"] = request.userMessage ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ChatAiAgent",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/advisor/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/ai-agent/stream/agent/v2/chat",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ChatAiAgentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func chatAiAgent(_ namespace: String, _ request: ChatAiAgentRequest) async throws -> ChatAiAgentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ChatAiAgentHeaders = ChatAiAgentHeaders([:])
        return try await chatAiAgentWithOptions(namespace as! String, request as! ChatAiAgentRequest, headers as! ChatAiAgentHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createCustomRoleWithOptions(_ namespace: String, _ request: CreateCustomRoleRequest, _ headers: CreateCustomRoleHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateCustomRoleResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deniedPolicyIds)) {
            body["deniedPolicyIds"] = request.deniedPolicyIds ?? [];
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.policyIds)) {
            body["policyIds"] = request.policyIds ?? [];
        }
        if (!TeaUtils.Client.isUnset(request.roleName)) {
            body["roleName"] = request.roleName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateCustomRole",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/rbac/custom-role/full",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateCustomRoleResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createCustomRole(_ namespace: String, _ request: CreateCustomRoleRequest) async throws -> CreateCustomRoleResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateCustomRoleHeaders = CreateCustomRoleHeaders([:])
        return try await createCustomRoleWithOptions(namespace as! String, request as! CreateCustomRoleRequest, headers as! CreateCustomRoleHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDeploymentWithOptions(_ namespace: String, _ request: CreateDeploymentRequest, _ headers: CreateDeploymentHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateDeploymentResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateDeployment",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateDeploymentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDeployment(_ namespace: String, _ request: CreateDeploymentRequest) async throws -> CreateDeploymentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateDeploymentHeaders = CreateDeploymentHeaders([:])
        return try await createDeploymentWithOptions(namespace as! String, request as! CreateDeploymentRequest, headers as! CreateDeploymentHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDeploymentDraftWithOptions(_ namespace: String, _ request: CreateDeploymentDraftRequest, _ headers: CreateDeploymentDraftHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateDeploymentDraftResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateDeploymentDraft",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateDeploymentDraftResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDeploymentDraft(_ namespace: String, _ request: CreateDeploymentDraftRequest) async throws -> CreateDeploymentDraftResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateDeploymentDraftHeaders = CreateDeploymentDraftHeaders([:])
        return try await createDeploymentDraftWithOptions(namespace as! String, request as! CreateDeploymentDraftRequest, headers as! CreateDeploymentDraftHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDeploymentTargetWithOptions(_ namespace: String, _ request: CreateDeploymentTargetRequest, _ headers: CreateDeploymentTargetHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateDeploymentTargetResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentTargetName)) {
            query["deploymentTargetName"] = request.deploymentTargetName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateDeploymentTarget",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-targets",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateDeploymentTargetResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDeploymentTarget(_ namespace: String, _ request: CreateDeploymentTargetRequest) async throws -> CreateDeploymentTargetResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateDeploymentTargetHeaders = CreateDeploymentTargetHeaders([:])
        return try await createDeploymentTargetWithOptions(namespace as! String, request as! CreateDeploymentTargetRequest, headers as! CreateDeploymentTargetHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDeploymentTargetV2WithOptions(_ namespace: String, _ request: CreateDeploymentTargetV2Request, _ headers: CreateDeploymentTargetV2Headers, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateDeploymentTargetV2Response {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentTargetName)) {
            query["deploymentTargetName"] = request.deploymentTargetName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateDeploymentTargetV2",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-targets/support-elastic",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateDeploymentTargetV2Response(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createDeploymentTargetV2(_ namespace: String, _ request: CreateDeploymentTargetV2Request) async throws -> CreateDeploymentTargetV2Response {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateDeploymentTargetV2Headers = CreateDeploymentTargetV2Headers([:])
        return try await createDeploymentTargetV2WithOptions(namespace as! String, request as! CreateDeploymentTargetV2Request, headers as! CreateDeploymentTargetV2Headers, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createFolderWithOptions(_ namespace: String, _ request: CreateFolderRequest, _ headers: CreateFolderHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateFolderResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateFolder",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/folder",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateFolderResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createFolder(_ namespace: String, _ request: CreateFolderRequest) async throws -> CreateFolderResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateFolderHeaders = CreateFolderHeaders([:])
        return try await createFolderWithOptions(namespace as! String, request as! CreateFolderRequest, headers as! CreateFolderHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createMemberWithOptions(_ namespace: String, _ request: CreateMemberRequest, _ headers: CreateMemberHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateMemberResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateMember",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/members",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateMemberResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createMember(_ namespace: String, _ request: CreateMemberRequest) async throws -> CreateMemberResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateMemberHeaders = CreateMemberHeaders([:])
        return try await createMemberWithOptions(namespace as! String, request as! CreateMemberRequest, headers as! CreateMemberHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSavepointWithOptions(_ namespace: String, _ request: CreateSavepointRequest, _ headers: CreateSavepointHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateSavepointResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentId)) {
            body["deploymentId"] = request.deploymentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nativeFormat)) {
            body["nativeFormat"] = request.nativeFormat!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateSavepoint",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/savepoints",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateSavepointResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSavepoint(_ namespace: String, _ request: CreateSavepointRequest) async throws -> CreateSavepointResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateSavepointHeaders = CreateSavepointHeaders([:])
        return try await createSavepointWithOptions(namespace as! String, request as! CreateSavepointRequest, headers as! CreateSavepointHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createScheduledPlanWithOptions(_ namespace: String, _ request: CreateScheduledPlanRequest, _ headers: CreateScheduledPlanHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateScheduledPlanResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateScheduledPlan",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/scheduled-plans",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateScheduledPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createScheduledPlan(_ namespace: String, _ request: CreateScheduledPlanRequest) async throws -> CreateScheduledPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateScheduledPlanHeaders = CreateScheduledPlanHeaders([:])
        return try await createScheduledPlanWithOptions(namespace as! String, request as! CreateScheduledPlanRequest, headers as! CreateScheduledPlanHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSessionClusterWithOptions(_ namespace: String, _ request: CreateSessionClusterRequest, _ headers: CreateSessionClusterHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateSessionClusterResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateSessionCluster",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sessionclusters",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateSessionClusterResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSessionCluster(_ namespace: String, _ request: CreateSessionClusterRequest) async throws -> CreateSessionClusterResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateSessionClusterHeaders = CreateSessionClusterHeaders([:])
        return try await createSessionClusterWithOptions(namespace as! String, request as! CreateSessionClusterRequest, headers as! CreateSessionClusterHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSqlFileWithOptions(_ namespace: String, _ request: CreateSqlFileRequest, _ headers: CreateSqlFileHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateSqlFileResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateSqlFile",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-file",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateSqlFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSqlFile(_ namespace: String, _ request: CreateSqlFileRequest) async throws -> CreateSqlFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateSqlFileHeaders = CreateSqlFileHeaders([:])
        return try await createSqlFileWithOptions(namespace as! String, request as! CreateSqlFileRequest, headers as! CreateSqlFileHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createUdfArtifactWithOptions(_ namespace: String, _ request: CreateUdfArtifactRequest, _ headers: CreateUdfArtifactHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateUdfArtifactResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateUdfArtifact",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/udfartifacts",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateUdfArtifactResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createUdfArtifact(_ namespace: String, _ request: CreateUdfArtifactRequest) async throws -> CreateUdfArtifactResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateUdfArtifactHeaders = CreateUdfArtifactHeaders([:])
        return try await createUdfArtifactWithOptions(namespace as! String, request as! CreateUdfArtifactRequest, headers as! CreateUdfArtifactHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createVariableWithOptions(_ namespace: String, _ request: CreateVariableRequest, _ headers: CreateVariableHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateVariableResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateVariable",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/variables",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateVariableResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createVariable(_ namespace: String, _ request: CreateVariableRequest) async throws -> CreateVariableResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreateVariableHeaders = CreateVariableHeaders([:])
        return try await createVariableWithOptions(namespace as! String, request as! CreateVariableRequest, headers as! CreateVariableHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteCustomConnectorWithOptions(_ namespace: String, _ connectorName: String, _ headers: DeleteCustomConnectorHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteCustomConnectorResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteCustomConnector",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/connectors/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(connectorName)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteCustomConnectorResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteCustomConnector(_ namespace: String, _ connectorName: String) async throws -> DeleteCustomConnectorResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteCustomConnectorHeaders = DeleteCustomConnectorHeaders([:])
        return try await deleteCustomConnectorWithOptions(namespace as! String, connectorName as! String, headers as! DeleteCustomConnectorHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteCustomRoleWithOptions(_ namespace: String, _ roleId: String, _ request: DeleteCustomRoleRequest, _ headers: DeleteCustomRoleHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteCustomRoleResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteCustomRole",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/rbac/custom-role/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(roleId)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteCustomRoleResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteCustomRole(_ namespace: String, _ roleId: String, _ request: DeleteCustomRoleRequest) async throws -> DeleteCustomRoleResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteCustomRoleHeaders = DeleteCustomRoleHeaders([:])
        return try await deleteCustomRoleWithOptions(namespace as! String, roleId as! String, request as! DeleteCustomRoleRequest, headers as! DeleteCustomRoleHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDeploymentWithOptions(_ namespace: String, _ deploymentId: String, _ headers: DeleteDeploymentHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteDeploymentResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteDeployment",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteDeploymentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDeployment(_ namespace: String, _ deploymentId: String) async throws -> DeleteDeploymentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteDeploymentHeaders = DeleteDeploymentHeaders([:])
        return try await deleteDeploymentWithOptions(namespace as! String, deploymentId as! String, headers as! DeleteDeploymentHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDeploymentByNameWithOptions(_ namespace: String, _ request: DeleteDeploymentByNameRequest, _ headers: DeleteDeploymentByNameHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteDeploymentByNameResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentName)) {
            query["deploymentName"] = request.deploymentName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteDeploymentByName",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/deleteDeployment/byName",
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteDeploymentByNameResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDeploymentByName(_ namespace: String, _ request: DeleteDeploymentByNameRequest) async throws -> DeleteDeploymentByNameResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteDeploymentByNameHeaders = DeleteDeploymentByNameHeaders([:])
        return try await deleteDeploymentByNameWithOptions(namespace as! String, request as! DeleteDeploymentByNameRequest, headers as! DeleteDeploymentByNameHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDeploymentDraftWithOptions(_ namespace: String, _ deploymentDraftId: String, _ headers: DeleteDeploymentDraftHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteDeploymentDraftResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteDeploymentDraft",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentDraftId)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteDeploymentDraftResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDeploymentDraft(_ namespace: String, _ deploymentDraftId: String) async throws -> DeleteDeploymentDraftResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteDeploymentDraftHeaders = DeleteDeploymentDraftHeaders([:])
        return try await deleteDeploymentDraftWithOptions(namespace as! String, deploymentDraftId as! String, headers as! DeleteDeploymentDraftHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDeploymentTargetWithOptions(_ namespace: String, _ deploymentTargetName: String, _ headers: DeleteDeploymentTargetHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteDeploymentTargetResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteDeploymentTarget",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-targets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentTargetName)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteDeploymentTargetResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDeploymentTarget(_ namespace: String, _ deploymentTargetName: String) async throws -> DeleteDeploymentTargetResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteDeploymentTargetHeaders = DeleteDeploymentTargetHeaders([:])
        return try await deleteDeploymentTargetWithOptions(namespace as! String, deploymentTargetName as! String, headers as! DeleteDeploymentTargetHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteFolderWithOptions(_ namespace: String, _ folderId: String, _ headers: DeleteFolderHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteFolderResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteFolder",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/folder/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(folderId)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteFolderResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteFolder(_ namespace: String, _ folderId: String) async throws -> DeleteFolderResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteFolderHeaders = DeleteFolderHeaders([:])
        return try await deleteFolderWithOptions(namespace as! String, folderId as! String, headers as! DeleteFolderHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteJobWithOptions(_ namespace: String, _ jobId: String, _ headers: DeleteJobHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteJobResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteJob",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/jobs/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(jobId)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteJobResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteJob(_ namespace: String, _ jobId: String) async throws -> DeleteJobResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteJobHeaders = DeleteJobHeaders([:])
        return try await deleteJobWithOptions(namespace as! String, jobId as! String, headers as! DeleteJobHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteLatestJobWithOptions(_ namespace: String, _ deploymentId: String, _ request: DeleteLatestJobRequest, _ headers: DeleteLatestJobHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteLatestJobResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteLatestJob",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/latest-job",
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteLatestJobResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteLatestJob(_ namespace: String, _ deploymentId: String, _ request: DeleteLatestJobRequest) async throws -> DeleteLatestJobResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteLatestJobHeaders = DeleteLatestJobHeaders([:])
        return try await deleteLatestJobWithOptions(namespace as! String, deploymentId as! String, request as! DeleteLatestJobRequest, headers as! DeleteLatestJobHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteMemberWithOptions(_ namespace: String, _ member: String, _ headers: DeleteMemberHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteMemberResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteMember",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/members/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(member)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteMemberResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteMember(_ namespace: String, _ member: String) async throws -> DeleteMemberResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteMemberHeaders = DeleteMemberHeaders([:])
        return try await deleteMemberWithOptions(namespace as! String, member as! String, headers as! DeleteMemberHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSavepointWithOptions(_ namespace: String, _ savepointId: String, _ headers: DeleteSavepointHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteSavepointResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteSavepoint",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/savepoints/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(savepointId)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteSavepointResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSavepoint(_ namespace: String, _ savepointId: String) async throws -> DeleteSavepointResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteSavepointHeaders = DeleteSavepointHeaders([:])
        return try await deleteSavepointWithOptions(namespace as! String, savepointId as! String, headers as! DeleteSavepointHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteScheduledPlanWithOptions(_ namespace: String, _ scheduledPlanId: String, _ headers: DeleteScheduledPlanHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteScheduledPlanResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteScheduledPlan",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/scheduled-plans/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(scheduledPlanId)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteScheduledPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteScheduledPlan(_ namespace: String, _ scheduledPlanId: String) async throws -> DeleteScheduledPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteScheduledPlanHeaders = DeleteScheduledPlanHeaders([:])
        return try await deleteScheduledPlanWithOptions(namespace as! String, scheduledPlanId as! String, headers as! DeleteScheduledPlanHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSessionClusterWithOptions(_ namespace: String, _ sessionClusterName: String, _ headers: DeleteSessionClusterHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteSessionClusterResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteSessionCluster",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sessionclusters/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sessionClusterName)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteSessionClusterResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSessionCluster(_ namespace: String, _ sessionClusterName: String) async throws -> DeleteSessionClusterResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteSessionClusterHeaders = DeleteSessionClusterHeaders([:])
        return try await deleteSessionClusterWithOptions(namespace as! String, sessionClusterName as! String, headers as! DeleteSessionClusterHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSqlFileWithOptions(_ namespace: String, _ sqlFileId: String, _ request: DeleteSqlFileRequest, _ headers: DeleteSqlFileHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteSqlFileResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteSqlFile",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-file/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sqlFileId)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteSqlFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSqlFile(_ namespace: String, _ sqlFileId: String, _ request: DeleteSqlFileRequest) async throws -> DeleteSqlFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteSqlFileHeaders = DeleteSqlFileHeaders([:])
        return try await deleteSqlFileWithOptions(namespace as! String, sqlFileId as! String, request as! DeleteSqlFileRequest, headers as! DeleteSqlFileHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteUdfArtifactWithOptions(_ namespace: String, _ udfArtifactName: String, _ headers: DeleteUdfArtifactHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteUdfArtifactResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteUdfArtifact",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/udfartifacts/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(udfArtifactName)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteUdfArtifactResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteUdfArtifact(_ namespace: String, _ udfArtifactName: String) async throws -> DeleteUdfArtifactResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteUdfArtifactHeaders = DeleteUdfArtifactHeaders([:])
        return try await deleteUdfArtifactWithOptions(namespace as! String, udfArtifactName as! String, headers as! DeleteUdfArtifactHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteUdfFunctionWithOptions(_ namespace: String, _ functionName: String, _ request: DeleteUdfFunctionRequest, _ headers: DeleteUdfFunctionHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteUdfFunctionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.className)) {
            query["className"] = request.className ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.udfArtifactName)) {
            query["udfArtifactName"] = request.udfArtifactName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteUdfFunction",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/udfartifacts/function/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(functionName)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteUdfFunctionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteUdfFunction(_ namespace: String, _ functionName: String, _ request: DeleteUdfFunctionRequest) async throws -> DeleteUdfFunctionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteUdfFunctionHeaders = DeleteUdfFunctionHeaders([:])
        return try await deleteUdfFunctionWithOptions(namespace as! String, functionName as! String, request as! DeleteUdfFunctionRequest, headers as! DeleteUdfFunctionHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteVariableWithOptions(_ namespace: String, _ name: String, _ headers: DeleteVariableHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteVariableResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteVariable",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/variables/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(name)),
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteVariableResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteVariable(_ namespace: String, _ name: String) async throws -> DeleteVariableResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeleteVariableHeaders = DeleteVariableHeaders([:])
        return try await deleteVariableWithOptions(namespace as! String, name as! String, headers as! DeleteVariableHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deployDeploymentDraftAsyncWithOptions(_ namespace: String, _ request: DeployDeploymentDraftAsyncRequest, _ headers: DeployDeploymentDraftAsyncHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeployDeploymentDraftAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeployDeploymentDraftAsync",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts/async-deploy",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeployDeploymentDraftAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deployDeploymentDraftAsync(_ namespace: String, _ request: DeployDeploymentDraftAsyncRequest) async throws -> DeployDeploymentDraftAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DeployDeploymentDraftAsyncHeaders = DeployDeploymentDraftAsyncHeaders([:])
        return try await deployDeploymentDraftAsyncWithOptions(namespace as! String, request as! DeployDeploymentDraftAsyncRequest, headers as! DeployDeploymentDraftAsyncHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeCustomRoleWithOptions(_ namespace: String, _ roleId: String, _ request: DescribeCustomRoleRequest, _ headers: DescribeCustomRoleHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> DescribeCustomRoleResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DescribeCustomRole",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/rbac/custom-role/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(roleId)) + "/full",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DescribeCustomRoleResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func describeCustomRole(_ namespace: String, _ roleId: String, _ request: DescribeCustomRoleRequest) async throws -> DescribeCustomRoleResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: DescribeCustomRoleHeaders = DescribeCustomRoleHeaders([:])
        return try await describeCustomRoleWithOptions(namespace as! String, roleId as! String, request as! DescribeCustomRoleRequest, headers as! DescribeCustomRoleHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func executeSqlStatementWithOptions(_ namespace: String, _ request: ExecuteSqlStatementRequest, _ headers: ExecuteSqlStatementHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ExecuteSqlStatementResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ExecuteSqlStatement",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-statement/execute",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ExecuteSqlStatementResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func executeSqlStatement(_ namespace: String, _ request: ExecuteSqlStatementRequest) async throws -> ExecuteSqlStatementResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ExecuteSqlStatementHeaders = ExecuteSqlStatementHeaders([:])
        return try await executeSqlStatementWithOptions(namespace as! String, request as! ExecuteSqlStatementRequest, headers as! ExecuteSqlStatementHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func fetchGitWithOptions(_ namespace: String, _ request: FetchGitRequest, _ headers: FetchGitHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> FetchGitResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "FetchGit",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/fetch",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(FetchGitResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func fetchGit(_ namespace: String, _ request: FetchGitRequest) async throws -> FetchGitResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: FetchGitHeaders = FetchGitHeaders([:])
        return try await fetchGitWithOptions(namespace as! String, request as! FetchGitRequest, headers as! FetchGitHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func fetchSqlExecutionResultWithOptions(_ namespace: String, _ sqlExecutionId: String, _ request: FetchSqlExecutionResultRequest, _ headers: FetchSqlExecutionResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> FetchSqlExecutionResultResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "FetchSqlExecutionResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-execution/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sqlExecutionId)) + "%3AfetchSqlExecutionResult",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(FetchSqlExecutionResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func fetchSqlExecutionResult(_ namespace: String, _ sqlExecutionId: String, _ request: FetchSqlExecutionResultRequest) async throws -> FetchSqlExecutionResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: FetchSqlExecutionResultHeaders = FetchSqlExecutionResultHeaders([:])
        return try await fetchSqlExecutionResultWithOptions(namespace as! String, sqlExecutionId as! String, request as! FetchSqlExecutionResultRequest, headers as! FetchSqlExecutionResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func fetchSqlPreviewResultsWithOptions(_ namespace: String, _ request: FetchSqlPreviewResultsRequest, _ headers: FetchSqlPreviewResultsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> FetchSqlPreviewResultsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.queryId)) {
            query["queryId"] = request.queryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionClusterName)) {
            query["sessionClusterName"] = request.sessionClusterName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            query["sessionId"] = request.sessionId ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "FetchSqlPreviewResults",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-preview/fetchResults",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(FetchSqlPreviewResultsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func fetchSqlPreviewResults(_ namespace: String, _ request: FetchSqlPreviewResultsRequest) async throws -> FetchSqlPreviewResultsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: FetchSqlPreviewResultsHeaders = FetchSqlPreviewResultsHeaders([:])
        return try await fetchSqlPreviewResultsWithOptions(namespace as! String, request as! FetchSqlPreviewResultsRequest, headers as! FetchSqlPreviewResultsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func flinkApiProxyWithOptions(_ request: FlinkApiProxyRequest, _ headers: FlinkApiProxyHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> FlinkApiProxyResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.flinkApiPath)) {
            query["flinkApiPath"] = request.flinkApiPath ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.namespace)) {
            query["namespace"] = request.namespace ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceId)) {
            query["resourceId"] = request.resourceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceType)) {
            query["resourceType"] = request.resourceType ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "FlinkApiProxy",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/flink-ui/v2/proxy",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(FlinkApiProxyResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func flinkApiProxy(_ request: FlinkApiProxyRequest) async throws -> FlinkApiProxyResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: FlinkApiProxyHeaders = FlinkApiProxyHeaders([:])
        return try await flinkApiProxyWithOptions(request as! FlinkApiProxyRequest, headers as! FlinkApiProxyHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generateResourcePlanWithFlinkConfAsyncWithOptions(_ namespace: String, _ deploymentId: String, _ request: GenerateResourcePlanWithFlinkConfAsyncRequest, _ headers: GenerateResourcePlanWithFlinkConfAsyncHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GenerateResourcePlanWithFlinkConfAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GenerateResourcePlanWithFlinkConfAsync",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/resource-plan%3AasyncGenerate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GenerateResourcePlanWithFlinkConfAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generateResourcePlanWithFlinkConfAsync(_ namespace: String, _ deploymentId: String, _ request: GenerateResourcePlanWithFlinkConfAsyncRequest) async throws -> GenerateResourcePlanWithFlinkConfAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GenerateResourcePlanWithFlinkConfAsyncHeaders = GenerateResourcePlanWithFlinkConfAsyncHeaders([:])
        return try await generateResourcePlanWithFlinkConfAsyncWithOptions(namespace as! String, deploymentId as! String, request as! GenerateResourcePlanWithFlinkConfAsyncRequest, headers as! GenerateResourcePlanWithFlinkConfAsyncHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAiFunctionResultWithOptions(_ namespace: String, _ functionName: String, _ requestId: String, _ request: GetAiFunctionResultRequest, _ headers: GetAiFunctionResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetAiFunctionResultResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.dt)) {
            query["dt"] = request.dt ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetAiFunctionResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/aifunction/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(functionName)) + "/results/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(requestId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetAiFunctionResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAiFunctionResult(_ namespace: String, _ functionName: String, _ requestId: String, _ request: GetAiFunctionResultRequest) async throws -> GetAiFunctionResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetAiFunctionResultHeaders = GetAiFunctionResultHeaders([:])
        return try await getAiFunctionResultWithOptions(namespace as! String, functionName as! String, requestId as! String, request as! GetAiFunctionResultRequest, headers as! GetAiFunctionResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAppliedScheduledPlanWithOptions(_ namespace: String, _ request: GetAppliedScheduledPlanRequest, _ headers: GetAppliedScheduledPlanHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetAppliedScheduledPlanResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentId)) {
            query["deploymentId"] = request.deploymentId ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetAppliedScheduledPlan",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/scheduled-plans%3AgetExecutedScheduledPlan",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetAppliedScheduledPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAppliedScheduledPlan(_ namespace: String, _ request: GetAppliedScheduledPlanRequest) async throws -> GetAppliedScheduledPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetAppliedScheduledPlanHeaders = GetAppliedScheduledPlanHeaders([:])
        return try await getAppliedScheduledPlanWithOptions(namespace as! String, request as! GetAppliedScheduledPlanRequest, headers as! GetAppliedScheduledPlanHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAutopilotPolicyWithOptions(_ namespace: String, _ deploymentId: String, _ request: GetAutopilotPolicyRequest, _ headers: GetAutopilotPolicyHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetAutopilotPolicyResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetAutopilotPolicy",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/autopilot/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/autopilotpolicy-describe",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetAutopilotPolicyResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAutopilotPolicy(_ namespace: String, _ deploymentId: String, _ request: GetAutopilotPolicyRequest) async throws -> GetAutopilotPolicyResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetAutopilotPolicyHeaders = GetAutopilotPolicyHeaders([:])
        return try await getAutopilotPolicyWithOptions(namespace as! String, deploymentId as! String, request as! GetAutopilotPolicyRequest, headers as! GetAutopilotPolicyHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCatalogsWithOptions(_ namespace: String, _ request: GetCatalogsRequest, _ headers: GetCatalogsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCatalogsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.catalogName)) {
            query["catalogName"] = request.catalogName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCatalogs",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/catalogs",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCatalogsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCatalogs(_ namespace: String, _ request: GetCatalogsRequest) async throws -> GetCatalogsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetCatalogsHeaders = GetCatalogsHeaders([:])
        return try await getCatalogsWithOptions(namespace as! String, request as! GetCatalogsRequest, headers as! GetCatalogsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDatabasesWithOptions(_ namespace: String, _ catalogName: String, _ request: GetDatabasesRequest, _ headers: GetDatabasesHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetDatabasesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.databaseName)) {
            query["databaseName"] = request.databaseName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetDatabases",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/catalogs/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(catalogName)) + "/databases",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetDatabasesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDatabases(_ namespace: String, _ catalogName: String, _ request: GetDatabasesRequest) async throws -> GetDatabasesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetDatabasesHeaders = GetDatabasesHeaders([:])
        return try await getDatabasesWithOptions(namespace as! String, catalogName as! String, request as! GetDatabasesRequest, headers as! GetDatabasesHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeployDeploymentDraftResultWithOptions(_ namespace: String, _ ticketId: String, _ headers: GetDeployDeploymentDraftResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetDeployDeploymentDraftResultResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetDeployDeploymentDraftResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts/tickets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(ticketId)) + "/async-deploy",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetDeployDeploymentDraftResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeployDeploymentDraftResult(_ namespace: String, _ ticketId: String) async throws -> GetDeployDeploymentDraftResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetDeployDeploymentDraftResultHeaders = GetDeployDeploymentDraftResultHeaders([:])
        return try await getDeployDeploymentDraftResultWithOptions(namespace as! String, ticketId as! String, headers as! GetDeployDeploymentDraftResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentWithOptions(_ namespace: String, _ deploymentId: String, _ headers: GetDeploymentHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetDeploymentResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetDeployment",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetDeploymentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeployment(_ namespace: String, _ deploymentId: String) async throws -> GetDeploymentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetDeploymentHeaders = GetDeploymentHeaders([:])
        return try await getDeploymentWithOptions(namespace as! String, deploymentId as! String, headers as! GetDeploymentHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentDraftWithOptions(_ namespace: String, _ deploymentDraftId: String, _ headers: GetDeploymentDraftHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetDeploymentDraftResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetDeploymentDraft",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentDraftId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetDeploymentDraftResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentDraft(_ namespace: String, _ deploymentDraftId: String) async throws -> GetDeploymentDraftResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetDeploymentDraftHeaders = GetDeploymentDraftHeaders([:])
        return try await getDeploymentDraftWithOptions(namespace as! String, deploymentDraftId as! String, headers as! GetDeploymentDraftHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentDraftLockWithOptions(_ namespace: String, _ request: GetDeploymentDraftLockRequest, _ headers: GetDeploymentDraftLockHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetDeploymentDraftLockResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentDraftId)) {
            query["deploymentDraftId"] = request.deploymentDraftId ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetDeploymentDraftLock",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts/getLock",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetDeploymentDraftLockResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentDraftLock(_ namespace: String, _ request: GetDeploymentDraftLockRequest) async throws -> GetDeploymentDraftLockResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetDeploymentDraftLockHeaders = GetDeploymentDraftLockHeaders([:])
        return try await getDeploymentDraftLockWithOptions(namespace as! String, request as! GetDeploymentDraftLockRequest, headers as! GetDeploymentDraftLockHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentsByIpWithOptions(_ namespace: String, _ request: GetDeploymentsByIpRequest, _ headers: GetDeploymentsByIpHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetDeploymentsByIpResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.dstIp)) {
            query["dstIp"] = request.dstIp ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.dstPort)) {
            query["dstPort"] = request.dstPort ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ignoreJobSummary)) {
            query["ignoreJobSummary"] = request.ignoreJobSummary!;
        }
        if (!TeaUtils.Client.isUnset(request.ignoreResourceSetting)) {
            query["ignoreResourceSetting"] = request.ignoreResourceSetting!;
        }
        if (!TeaUtils.Client.isUnset(request.srcIp)) {
            query["srcIp"] = request.srcIp ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.srcPort)) {
            query["srcPort"] = request.srcPort ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetDeploymentsByIp",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/getDeployments/byIp",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetDeploymentsByIpResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentsByIp(_ namespace: String, _ request: GetDeploymentsByIpRequest) async throws -> GetDeploymentsByIpResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetDeploymentsByIpHeaders = GetDeploymentsByIpHeaders([:])
        return try await getDeploymentsByIpWithOptions(namespace as! String, request as! GetDeploymentsByIpRequest, headers as! GetDeploymentsByIpHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentsByLabelWithOptions(_ namespace: String, _ request: GetDeploymentsByLabelRequest, _ headers: GetDeploymentsByLabelHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetDeploymentsByLabelResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.ignoreJobSummary)) {
            query["ignoreJobSummary"] = request.ignoreJobSummary!;
        }
        if (!TeaUtils.Client.isUnset(request.ignoreResourceSetting)) {
            query["ignoreResourceSetting"] = request.ignoreResourceSetting!;
        }
        if (!TeaUtils.Client.isUnset(request.labelKey)) {
            query["labelKey"] = request.labelKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.labelValue)) {
            query["labelValue"] = request.labelValue ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetDeploymentsByLabel",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/getDeployments/byLabel",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetDeploymentsByLabelResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentsByLabel(_ namespace: String, _ request: GetDeploymentsByLabelRequest) async throws -> GetDeploymentsByLabelResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetDeploymentsByLabelHeaders = GetDeploymentsByLabelHeaders([:])
        return try await getDeploymentsByLabelWithOptions(namespace as! String, request as! GetDeploymentsByLabelRequest, headers as! GetDeploymentsByLabelHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentsByNameWithOptions(_ namespace: String, _ deploymentName: String, _ request: GetDeploymentsByNameRequest, _ headers: GetDeploymentsByNameHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetDeploymentsByNameResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.ignoreJobSummary)) {
            query["ignoreJobSummary"] = request.ignoreJobSummary!;
        }
        if (!TeaUtils.Client.isUnset(request.ignoreResourceSetting)) {
            query["ignoreResourceSetting"] = request.ignoreResourceSetting!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetDeploymentsByName",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/name/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentName)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetDeploymentsByNameResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getDeploymentsByName(_ namespace: String, _ deploymentName: String, _ request: GetDeploymentsByNameRequest) async throws -> GetDeploymentsByNameResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetDeploymentsByNameHeaders = GetDeploymentsByNameHeaders([:])
        return try await getDeploymentsByNameWithOptions(namespace as! String, deploymentName as! String, request as! GetDeploymentsByNameRequest, headers as! GetDeploymentsByNameHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getEventsWithOptions(_ namespace: String, _ request: GetEventsRequest, _ headers: GetEventsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetEventsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentId)) {
            query["deploymentId"] = request.deploymentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.deploymentName)) {
            query["deploymentName"] = request.deploymentName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetEvents",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/events",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetEventsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getEvents(_ namespace: String, _ request: GetEventsRequest) async throws -> GetEventsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetEventsHeaders = GetEventsHeaders([:])
        return try await getEventsWithOptions(namespace as! String, request as! GetEventsRequest, headers as! GetEventsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getFolderWithOptions(_ namespace: String, _ request: GetFolderRequest, _ headers: GetFolderHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetFolderResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.folderId)) {
            query["folderId"] = request.folderId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.rootType)) {
            query["rootType"] = request.rootType ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetFolder",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/folder",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetFolderResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getFolder(_ namespace: String, _ request: GetFolderRequest) async throws -> GetFolderResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetFolderHeaders = GetFolderHeaders([:])
        return try await getFolderWithOptions(namespace as! String, request as! GetFolderRequest, headers as! GetFolderHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGenerateResourcePlanResultWithOptions(_ namespace: String, _ ticketId: String, _ headers: GetGenerateResourcePlanResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetGenerateResourcePlanResultResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetGenerateResourcePlanResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/tickets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(ticketId)) + "/resource-plan%3AasyncGenerate",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetGenerateResourcePlanResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGenerateResourcePlanResult(_ namespace: String, _ ticketId: String) async throws -> GetGenerateResourcePlanResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetGenerateResourcePlanResultHeaders = GetGenerateResourcePlanResultHeaders([:])
        return try await getGenerateResourcePlanResultWithOptions(namespace as! String, ticketId as! String, headers as! GetGenerateResourcePlanResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGitStatusAsyncWithOptions(_ namespace: String, _ request: GetGitStatusAsyncRequest, _ headers: GetGitStatusAsyncHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetGitStatusAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetGitStatusAsync",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/async-status",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetGitStatusAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGitStatusAsync(_ namespace: String, _ request: GetGitStatusAsyncRequest) async throws -> GetGitStatusAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetGitStatusAsyncHeaders = GetGitStatusAsyncHeaders([:])
        return try await getGitStatusAsyncWithOptions(namespace as! String, request as! GetGitStatusAsyncRequest, headers as! GetGitStatusAsyncHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGitStatusResultWithOptions(_ namespace: String, _ ticketId: String, _ request: GetGitStatusResultRequest, _ headers: GetGitStatusResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetGitStatusResultResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetGitStatusResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/async-status/tickets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(ticketId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetGitStatusResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGitStatusResult(_ namespace: String, _ ticketId: String, _ request: GetGitStatusResultRequest) async throws -> GetGitStatusResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetGitStatusResultHeaders = GetGitStatusResultHeaders([:])
        return try await getGitStatusResultWithOptions(namespace as! String, ticketId as! String, request as! GetGitStatusResultRequest, headers as! GetGitStatusResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getHotUpdateJobResultWithOptions(_ namespace: String, _ jobHotUpdateId: String, _ headers: GetHotUpdateJobResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetHotUpdateJobResultResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetHotUpdateJobResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/jobs/hot-updates/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(jobHotUpdateId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetHotUpdateJobResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getHotUpdateJobResult(_ namespace: String, _ jobHotUpdateId: String) async throws -> GetHotUpdateJobResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetHotUpdateJobResultHeaders = GetHotUpdateJobResultHeaders([:])
        return try await getHotUpdateJobResultWithOptions(namespace as! String, jobHotUpdateId as! String, headers as! GetHotUpdateJobResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getJobWithOptions(_ namespace: String, _ jobId: String, _ headers: GetJobHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetJobResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetJob",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/jobs/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(jobId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetJobResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getJob(_ namespace: String, _ jobId: String) async throws -> GetJobResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetJobHeaders = GetJobHeaders([:])
        return try await getJobWithOptions(namespace as! String, jobId as! String, headers as! GetJobHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getJobDiagnosisWithOptions(_ namespace: String, _ deploymentId: String, _ jobId: String, _ headers: GetJobDiagnosisHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetJobDiagnosisResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetJobDiagnosis",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/jobs/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(jobId)) + "/job-diagnoses/lite",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetJobDiagnosisResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getJobDiagnosis(_ namespace: String, _ deploymentId: String, _ jobId: String) async throws -> GetJobDiagnosisResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetJobDiagnosisHeaders = GetJobDiagnosisHeaders([:])
        return try await getJobDiagnosisWithOptions(namespace as! String, deploymentId as! String, jobId as! String, headers as! GetJobDiagnosisHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getLatestJobWithOptions(_ namespace: String, _ deploymentId: String, _ request: GetLatestJobRequest, _ headers: GetLatestJobHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetLatestJobResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetLatestJob",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/latest-job",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetLatestJobResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getLatestJob(_ namespace: String, _ deploymentId: String, _ request: GetLatestJobRequest) async throws -> GetLatestJobResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetLatestJobHeaders = GetLatestJobHeaders([:])
        return try await getLatestJobWithOptions(namespace as! String, deploymentId as! String, request as! GetLatestJobRequest, headers as! GetLatestJobHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getLatestJobStartLogWithOptions(_ namespace: String, _ deploymentId: String, _ headers: GetLatestJobStartLogHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetLatestJobStartLogResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetLatestJobStartLog",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/latest_jobmanager_start_log",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetLatestJobStartLogResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getLatestJobStartLog(_ namespace: String, _ deploymentId: String) async throws -> GetLatestJobStartLogResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetLatestJobStartLogHeaders = GetLatestJobStartLogHeaders([:])
        return try await getLatestJobStartLogWithOptions(namespace as! String, deploymentId as! String, headers as! GetLatestJobStartLogHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getLineageInfoWithOptions(_ request: GetLineageInfoRequest, _ headers: GetLineageInfoHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetLineageInfoResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetLineageInfo",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/meta/v2/lineage",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetLineageInfoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getLineageInfo(_ request: GetLineageInfoRequest) async throws -> GetLineageInfoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetLineageInfoHeaders = GetLineageInfoHeaders([:])
        return try await getLineageInfoWithOptions(request as! GetLineageInfoRequest, headers as! GetLineageInfoHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getMemberWithOptions(_ namespace: String, _ member: String, _ headers: GetMemberHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetMemberResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetMember",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/members/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(member)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetMemberResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getMember(_ namespace: String, _ member: String) async throws -> GetMemberResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetMemberHeaders = GetMemberHeaders([:])
        return try await getMemberWithOptions(namespace as! String, member as! String, headers as! GetMemberHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPatrolConfigWithOptions(_ namespace: String, _ request: GetPatrolConfigRequest, _ headers: GetPatrolConfigHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetPatrolConfigResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetPatrolConfig",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/autopilot/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/patrol-config",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetPatrolConfigResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPatrolConfig(_ namespace: String, _ request: GetPatrolConfigRequest) async throws -> GetPatrolConfigResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetPatrolConfigHeaders = GetPatrolConfigHeaders([:])
        return try await getPatrolConfigWithOptions(namespace as! String, request as! GetPatrolConfigRequest, headers as! GetPatrolConfigHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPatrolReportDetailWithOptions(_ namespace: String, _ request: GetPatrolReportDetailRequest, _ headers: GetPatrolReportDetailHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetPatrolReportDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.date)) {
            query["date"] = request.date ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reportId)) {
            query["reportId"] = request.reportId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.timezone)) {
            query["timezone"] = request.timezone ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetPatrolReportDetail",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/autopilot/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/patrol-reports/details",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetPatrolReportDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPatrolReportDetail(_ namespace: String, _ request: GetPatrolReportDetailRequest) async throws -> GetPatrolReportDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetPatrolReportDetailHeaders = GetPatrolReportDetailHeaders([:])
        return try await getPatrolReportDetailWithOptions(namespace as! String, request as! GetPatrolReportDetailRequest, headers as! GetPatrolReportDetailHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPreSignedUrlForPutObjectWithOptions(_ namespace: String, _ request: GetPreSignedUrlForPutObjectRequest, _ headers: GetPreSignedUrlForPutObjectHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetPreSignedUrlForPutObjectResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            query["fileName"] = request.fileName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetPreSignedUrlForPutObject",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/artifacts/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/getPreSignedUrlForPutObject",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetPreSignedUrlForPutObjectResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPreSignedUrlForPutObject(_ namespace: String, _ request: GetPreSignedUrlForPutObjectRequest) async throws -> GetPreSignedUrlForPutObjectResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetPreSignedUrlForPutObjectHeaders = GetPreSignedUrlForPutObjectHeaders([:])
        return try await getPreSignedUrlForPutObjectWithOptions(namespace as! String, request as! GetPreSignedUrlForPutObjectRequest, headers as! GetPreSignedUrlForPutObjectHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPullGitResultWithOptions(_ namespace: String, _ ticketId: String, _ request: GetPullGitResultRequest, _ headers: GetPullGitResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetPullGitResultResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetPullGitResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/async-pull/tickets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(ticketId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetPullGitResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPullGitResult(_ namespace: String, _ ticketId: String, _ request: GetPullGitResultRequest) async throws -> GetPullGitResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetPullGitResultHeaders = GetPullGitResultHeaders([:])
        return try await getPullGitResultWithOptions(namespace as! String, ticketId as! String, request as! GetPullGitResultRequest, headers as! GetPullGitResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPushGitResultWithOptions(_ namespace: String, _ ticketId: String, _ request: GetPushGitResultRequest, _ headers: GetPushGitResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetPushGitResultResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetPushGitResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/async-push/tickets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(ticketId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetPushGitResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getPushGitResult(_ namespace: String, _ ticketId: String, _ request: GetPushGitResultRequest) async throws -> GetPushGitResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetPushGitResultHeaders = GetPushGitResultHeaders([:])
        return try await getPushGitResultWithOptions(namespace as! String, ticketId as! String, request as! GetPushGitResultRequest, headers as! GetPushGitResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getResolveGitConflictResultWithOptions(_ namespace: String, _ ticketId: String, _ request: GetResolveGitConflictResultRequest, _ headers: GetResolveGitConflictResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetResolveGitConflictResultResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetResolveGitConflictResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/async-resolve-conflict/tickets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(ticketId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetResolveGitConflictResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getResolveGitConflictResult(_ namespace: String, _ ticketId: String, _ request: GetResolveGitConflictResultRequest) async throws -> GetResolveGitConflictResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetResolveGitConflictResultHeaders = GetResolveGitConflictResultHeaders([:])
        return try await getResolveGitConflictResultWithOptions(namespace as! String, ticketId as! String, request as! GetResolveGitConflictResultRequest, headers as! GetResolveGitConflictResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSavepointWithOptions(_ namespace: String, _ savepointId: String, _ headers: GetSavepointHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSavepointResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSavepoint",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/savepoints/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(savepointId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSavepointResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSavepoint(_ namespace: String, _ savepointId: String) async throws -> GetSavepointResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetSavepointHeaders = GetSavepointHeaders([:])
        return try await getSavepointWithOptions(namespace as! String, savepointId as! String, headers as! GetSavepointHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSessionClusterWithOptions(_ namespace: String, _ sessionClusterName: String, _ headers: GetSessionClusterHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSessionClusterResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSessionCluster",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sessionclusters/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sessionClusterName)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSessionClusterResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSessionCluster(_ namespace: String, _ sessionClusterName: String) async throws -> GetSessionClusterResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetSessionClusterHeaders = GetSessionClusterHeaders([:])
        return try await getSessionClusterWithOptions(namespace as! String, sessionClusterName as! String, headers as! GetSessionClusterHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSqlFileWithOptions(_ namespace: String, _ sqlFileId: String, _ request: GetSqlFileRequest, _ headers: GetSqlFileHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSqlFileResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSqlFile",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-file/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sqlFileId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSqlFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSqlFile(_ namespace: String, _ sqlFileId: String, _ request: GetSqlFileRequest) async throws -> GetSqlFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetSqlFileHeaders = GetSqlFileHeaders([:])
        return try await getSqlFileWithOptions(namespace as! String, sqlFileId as! String, request as! GetSqlFileRequest, headers as! GetSqlFileHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTablesWithOptions(_ namespace: String, _ catalogName: String, _ databaseName: String, _ request: GetTablesRequest, _ headers: GetTablesHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetTablesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.tableName)) {
            query["tableName"] = request.tableName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetTables",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/catalogs/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(catalogName)) + "/databases/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(databaseName)) + "/tables",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetTablesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTables(_ namespace: String, _ catalogName: String, _ databaseName: String, _ request: GetTablesRequest) async throws -> GetTablesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetTablesHeaders = GetTablesHeaders([:])
        return try await getTablesWithOptions(namespace as! String, catalogName as! String, databaseName as! String, request as! GetTablesRequest, headers as! GetTablesHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUdfArtifactsWithOptions(_ namespace: String, _ request: GetUdfArtifactsRequest, _ headers: GetUdfArtifactsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetUdfArtifactsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.udfArtifactName)) {
            query["udfArtifactName"] = request.udfArtifactName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetUdfArtifacts",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/udfartifacts",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetUdfArtifactsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUdfArtifacts(_ namespace: String, _ request: GetUdfArtifactsRequest) async throws -> GetUdfArtifactsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetUdfArtifactsHeaders = GetUdfArtifactsHeaders([:])
        return try await getUdfArtifactsWithOptions(namespace as! String, request as! GetUdfArtifactsRequest, headers as! GetUdfArtifactsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getValidateDeploymentDraftResultWithOptions(_ namespace: String, _ ticketId: String, _ headers: GetValidateDeploymentDraftResultHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetValidateDeploymentDraftResultResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetValidateDeploymentDraftResult",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts/tickets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(ticketId)) + "/async-validate",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetValidateDeploymentDraftResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getValidateDeploymentDraftResult(_ namespace: String, _ ticketId: String) async throws -> GetValidateDeploymentDraftResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: GetValidateDeploymentDraftResultHeaders = GetValidateDeploymentDraftResultHeaders([:])
        return try await getValidateDeploymentDraftResultWithOptions(namespace as! String, ticketId as! String, headers as! GetValidateDeploymentDraftResultHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func hotUpdateJobWithOptions(_ namespace: String, _ jobId: String, _ headers: HotUpdateJobHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> HotUpdateJobResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "HotUpdateJob",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/jobs/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(jobId)) + "%3AhotUpdate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(HotUpdateJobResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func hotUpdateJob(_ namespace: String, _ jobId: String) async throws -> HotUpdateJobResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: HotUpdateJobHeaders = HotUpdateJobHeaders([:])
        return try await hotUpdateJobWithOptions(namespace as! String, jobId as! String, headers as! HotUpdateJobHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func invokeAiFunctionAsyncWithOptions(_ namespace: String, _ functionName: String, _ request: InvokeAiFunctionAsyncRequest, _ headers: InvokeAiFunctionAsyncHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> InvokeAiFunctionAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.functionVersion)) {
            body["functionVersion"] = request.functionVersion ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.inputs)) {
            body["inputs"] = request.inputs ?? [:];
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "InvokeAiFunctionAsync",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/aifunction/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(functionName)) + "/async-invoke",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(InvokeAiFunctionAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func invokeAiFunctionAsync(_ namespace: String, _ functionName: String, _ request: InvokeAiFunctionAsyncRequest) async throws -> InvokeAiFunctionAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: InvokeAiFunctionAsyncHeaders = InvokeAiFunctionAsyncHeaders([:])
        return try await invokeAiFunctionAsyncWithOptions(namespace as! String, functionName as! String, request as! InvokeAiFunctionAsyncRequest, headers as! InvokeAiFunctionAsyncHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAutopilotTuningHistoriesWithOptions(_ namespace: String, _ deploymentId: String, _ request: ListAutopilotTuningHistoriesRequest, _ headers: ListAutopilotTuningHistoriesHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAutopilotTuningHistoriesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.endTime)) {
            query["endTime"] = request.endTime!;
        }
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["pageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.startTime)) {
            query["startTime"] = request.startTime!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.acceptLanguage)) {
            realHeaders["Accept-Language"] = TeaUtils.Client.toJSONString(headers.acceptLanguage);
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAutopilotTuningHistories",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/autopilot/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/tuninghistories",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAutopilotTuningHistoriesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAutopilotTuningHistories(_ namespace: String, _ deploymentId: String, _ request: ListAutopilotTuningHistoriesRequest) async throws -> ListAutopilotTuningHistoriesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListAutopilotTuningHistoriesHeaders = ListAutopilotTuningHistoriesHeaders([:])
        return try await listAutopilotTuningHistoriesWithOptions(namespace as! String, deploymentId as! String, request as! ListAutopilotTuningHistoriesRequest, headers as! ListAutopilotTuningHistoriesHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listCustomConnectorsWithOptions(_ namespace: String, _ headers: ListCustomConnectorsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListCustomConnectorsResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListCustomConnectors",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/connectors",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListCustomConnectorsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listCustomConnectors(_ namespace: String) async throws -> ListCustomConnectorsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListCustomConnectorsHeaders = ListCustomConnectorsHeaders([:])
        return try await listCustomConnectorsWithOptions(namespace as! String, headers as! ListCustomConnectorsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listCustomRolesWithOptions(_ namespace: String, _ request: ListCustomRolesRequest, _ headers: ListCustomRolesHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListCustomRolesResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListCustomRoles",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/rbac/custom-role",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListCustomRolesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listCustomRoles(_ namespace: String, _ request: ListCustomRolesRequest) async throws -> ListCustomRolesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListCustomRolesHeaders = ListCustomRolesHeaders([:])
        return try await listCustomRolesWithOptions(namespace as! String, request as! ListCustomRolesRequest, headers as! ListCustomRolesHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listDeploymentDraftsWithOptions(_ namespace: String, _ request: ListDeploymentDraftsRequest, _ headers: ListDeploymentDraftsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListDeploymentDraftsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListDeploymentDrafts",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListDeploymentDraftsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listDeploymentDrafts(_ namespace: String, _ request: ListDeploymentDraftsRequest) async throws -> ListDeploymentDraftsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListDeploymentDraftsHeaders = ListDeploymentDraftsHeaders([:])
        return try await listDeploymentDraftsWithOptions(namespace as! String, request as! ListDeploymentDraftsRequest, headers as! ListDeploymentDraftsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listDeploymentTargetsWithOptions(_ namespace: String, _ request: ListDeploymentTargetsRequest, _ headers: ListDeploymentTargetsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListDeploymentTargetsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListDeploymentTargets",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-targets",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListDeploymentTargetsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listDeploymentTargets(_ namespace: String, _ request: ListDeploymentTargetsRequest) async throws -> ListDeploymentTargetsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListDeploymentTargetsHeaders = ListDeploymentTargetsHeaders([:])
        return try await listDeploymentTargetsWithOptions(namespace as! String, request as! ListDeploymentTargetsRequest, headers as! ListDeploymentTargetsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listDeploymentsWithOptions(_ namespace: String, _ request: ListDeploymentsRequest, _ headers: ListDeploymentsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListDeploymentsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.creator)) {
            query["creator"] = request.creator ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.executionMode)) {
            query["executionMode"] = request.executionMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.labelKey)) {
            query["labelKey"] = request.labelKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.labelValueArray)) {
            query["labelValueArray"] = request.labelValueArray ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.modifier)) {
            query["modifier"] = request.modifier ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            query["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortName)) {
            query["sortName"] = request.sortName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.status)) {
            query["status"] = request.status ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListDeployments",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListDeploymentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listDeployments(_ namespace: String, _ request: ListDeploymentsRequest) async throws -> ListDeploymentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListDeploymentsHeaders = ListDeploymentsHeaders([:])
        return try await listDeploymentsWithOptions(namespace as! String, request as! ListDeploymentsRequest, headers as! ListDeploymentsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listEditableNamespaceWithOptions(_ request: ListEditableNamespaceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListEditableNamespaceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.namespace)) {
            query["namespace"] = request.namespace ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.regionId)) {
            query["regionId"] = request.regionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workspaceId)) {
            query["workspaceId"] = request.workspaceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListEditableNamespace",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/editable",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListEditableNamespaceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listEditableNamespace(_ request: ListEditableNamespaceRequest) async throws -> ListEditableNamespaceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listEditableNamespaceWithOptions(request as! ListEditableNamespaceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listEngineVersionMetadataWithOptions(_ headers: ListEngineVersionMetadataHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListEngineVersionMetadataResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListEngineVersionMetadata",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/engine-version-meta.json",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListEngineVersionMetadataResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listEngineVersionMetadata() async throws -> ListEngineVersionMetadataResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListEngineVersionMetadataHeaders = ListEngineVersionMetadataHeaders([:])
        return try await listEngineVersionMetadataWithOptions(headers as! ListEngineVersionMetadataHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listJobsWithOptions(_ namespace: String, _ request: ListJobsRequest, _ headers: ListJobsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListJobsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentId)) {
            query["deploymentId"] = request.deploymentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortName)) {
            query["sortName"] = request.sortName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            query["sortOrder"] = request.sortOrder ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListJobs",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/jobs",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListJobsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listJobs(_ namespace: String, _ request: ListJobsRequest) async throws -> ListJobsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListJobsHeaders = ListJobsHeaders([:])
        return try await listJobsWithOptions(namespace as! String, request as! ListJobsRequest, headers as! ListJobsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listMembersWithOptions(_ namespace: String, _ request: ListMembersRequest, _ headers: ListMembersHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListMembersResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListMembers",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/members",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListMembersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listMembers(_ namespace: String, _ request: ListMembersRequest) async throws -> ListMembersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListMembersHeaders = ListMembersHeaders([:])
        return try await listMembersWithOptions(namespace as! String, request as! ListMembersRequest, headers as! ListMembersHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listPatrolReportsWithOptions(_ namespace: String, _ request: ListPatrolReportsRequest, _ headers: ListPatrolReportsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListPatrolReportsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.endDate)) {
            query["endDate"] = request.endDate!;
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            query["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.scopeType)) {
            query["scopeType"] = request.scopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.size)) {
            query["size"] = request.size!;
        }
        if (!TeaUtils.Client.isUnset(request.startDate)) {
            query["startDate"] = request.startDate!;
        }
        if (!TeaUtils.Client.isUnset(request.status)) {
            query["status"] = request.status ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.triggerType)) {
            query["triggerType"] = request.triggerType ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListPatrolReports",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/autopilot/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/patrol-reports",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListPatrolReportsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listPatrolReports(_ namespace: String, _ request: ListPatrolReportsRequest) async throws -> ListPatrolReportsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListPatrolReportsHeaders = ListPatrolReportsHeaders([:])
        return try await listPatrolReportsWithOptions(namespace as! String, request as! ListPatrolReportsRequest, headers as! ListPatrolReportsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listPoliciesWithOptions(_ request: ListPoliciesRequest, _ headers: ListPoliciesHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListPoliciesResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListPolicies",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/rbac/policies",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListPoliciesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listPolicies(_ request: ListPoliciesRequest) async throws -> ListPoliciesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListPoliciesHeaders = ListPoliciesHeaders([:])
        return try await listPoliciesWithOptions(request as! ListPoliciesRequest, headers as! ListPoliciesHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSavepointsWithOptions(_ namespace: String, _ request: ListSavepointsRequest, _ headers: ListSavepointsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListSavepointsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentId)) {
            query["deploymentId"] = request.deploymentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.jobId)) {
            query["jobId"] = request.jobId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListSavepoints",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/savepoints",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListSavepointsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSavepoints(_ namespace: String, _ request: ListSavepointsRequest) async throws -> ListSavepointsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListSavepointsHeaders = ListSavepointsHeaders([:])
        return try await listSavepointsWithOptions(namespace as! String, request as! ListSavepointsRequest, headers as! ListSavepointsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listScheduledPlanWithOptions(_ namespace: String, _ request: ListScheduledPlanRequest, _ headers: ListScheduledPlanHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListScheduledPlanResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentId)) {
            query["deploymentId"] = request.deploymentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListScheduledPlan",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/scheduled-plans",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListScheduledPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listScheduledPlan(_ namespace: String, _ request: ListScheduledPlanRequest) async throws -> ListScheduledPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListScheduledPlanHeaders = ListScheduledPlanHeaders([:])
        return try await listScheduledPlanWithOptions(namespace as! String, request as! ListScheduledPlanRequest, headers as! ListScheduledPlanHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listScheduledPlanExecutedHistoryWithOptions(_ namespace: String, _ request: ListScheduledPlanExecutedHistoryRequest, _ headers: ListScheduledPlanExecutedHistoryHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListScheduledPlanExecutedHistoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentId)) {
            query["deploymentId"] = request.deploymentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.origin)) {
            query["origin"] = request.origin ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListScheduledPlanExecutedHistory",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/job-resource-upgradings",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListScheduledPlanExecutedHistoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listScheduledPlanExecutedHistory(_ namespace: String, _ request: ListScheduledPlanExecutedHistoryRequest) async throws -> ListScheduledPlanExecutedHistoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListScheduledPlanExecutedHistoryHeaders = ListScheduledPlanExecutedHistoryHeaders([:])
        return try await listScheduledPlanExecutedHistoryWithOptions(namespace as! String, request as! ListScheduledPlanExecutedHistoryRequest, headers as! ListScheduledPlanExecutedHistoryHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSessionClustersWithOptions(_ namespace: String, _ headers: ListSessionClustersHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListSessionClustersResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListSessionClusters",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sessionclusters",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListSessionClustersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSessionClusters(_ namespace: String) async throws -> ListSessionClustersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListSessionClustersHeaders = ListSessionClustersHeaders([:])
        return try await listSessionClustersWithOptions(namespace as! String, headers as! ListSessionClustersHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSqlFilesWithOptions(_ namespace: String, _ request: ListSqlFilesRequest, _ headers: ListSqlFilesHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListSqlFilesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.fuzzySqlFileName)) {
            query["fuzzySqlFileName"] = request.fuzzySqlFileName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentId)) {
            query["parentId"] = request.parentId ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListSqlFiles",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-file",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListSqlFilesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSqlFiles(_ namespace: String, _ request: ListSqlFilesRequest) async throws -> ListSqlFilesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListSqlFilesHeaders = ListSqlFilesHeaders([:])
        return try await listSqlFilesWithOptions(namespace as! String, request as! ListSqlFilesRequest, headers as! ListSqlFilesHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUploadedArtifactsWithOptions(_ namespace: String, _ request: ListUploadedArtifactsRequest, _ headers: ListUploadedArtifactsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListUploadedArtifactsResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListUploadedArtifacts",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/artifacts/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/artifacts",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListUploadedArtifactsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUploadedArtifacts(_ namespace: String, _ request: ListUploadedArtifactsRequest) async throws -> ListUploadedArtifactsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListUploadedArtifactsHeaders = ListUploadedArtifactsHeaders([:])
        return try await listUploadedArtifactsWithOptions(namespace as! String, request as! ListUploadedArtifactsRequest, headers as! ListUploadedArtifactsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listVariablesWithOptions(_ namespace: String, _ request: ListVariablesRequest, _ headers: ListVariablesHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListVariablesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageIndex)) {
            query["pageIndex"] = request.pageIndex!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListVariables",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/variables",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListVariablesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listVariables(_ namespace: String, _ request: ListVariablesRequest) async throws -> ListVariablesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListVariablesHeaders = ListVariablesHeaders([:])
        return try await listVariablesWithOptions(namespace as! String, request as! ListVariablesRequest, headers as! ListVariablesHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func pullGitAsyncWithOptions(_ namespace: String, _ request: PullGitAsyncRequest, _ headers: PullGitAsyncHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> PullGitAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PullGitAsync",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/async-pull",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PullGitAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func pullGitAsync(_ namespace: String, _ request: PullGitAsyncRequest) async throws -> PullGitAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: PullGitAsyncHeaders = PullGitAsyncHeaders([:])
        return try await pullGitAsyncWithOptions(namespace as! String, request as! PullGitAsyncRequest, headers as! PullGitAsyncHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func pushGitAsyncWithOptions(_ namespace: String, _ request: PushGitAsyncRequest, _ headers: PushGitAsyncHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> PushGitAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.commitMessage)) {
            body["commitMessage"] = request.commitMessage ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PushGitAsync",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/async-push",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PushGitAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func pushGitAsync(_ namespace: String, _ request: PushGitAsyncRequest) async throws -> PushGitAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: PushGitAsyncHeaders = PushGitAsyncHeaders([:])
        return try await pushGitAsyncWithOptions(namespace as! String, request as! PushGitAsyncRequest, headers as! PushGitAsyncHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func registerCustomConnectorWithOptions(_ namespace: String, _ request: RegisterCustomConnectorRequest, _ headers: RegisterCustomConnectorHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> RegisterCustomConnectorResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.jarUrl)) {
            query["jarUrl"] = request.jarUrl ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RegisterCustomConnector",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/connectors%3Aregister",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RegisterCustomConnectorResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func registerCustomConnector(_ namespace: String, _ request: RegisterCustomConnectorRequest) async throws -> RegisterCustomConnectorResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: RegisterCustomConnectorHeaders = RegisterCustomConnectorHeaders([:])
        return try await registerCustomConnectorWithOptions(namespace as! String, request as! RegisterCustomConnectorRequest, headers as! RegisterCustomConnectorHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func registerUdfFunctionWithOptions(_ namespace: String, _ request: RegisterUdfFunctionRequest, _ headers: RegisterUdfFunctionHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> RegisterUdfFunctionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.className)) {
            query["className"] = request.className ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.functionName)) {
            query["functionName"] = request.functionName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.udfArtifactName)) {
            query["udfArtifactName"] = request.udfArtifactName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RegisterUdfFunction",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/udfartifacts/function%3AregisterUdfFunction",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RegisterUdfFunctionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func registerUdfFunction(_ namespace: String, _ request: RegisterUdfFunctionRequest) async throws -> RegisterUdfFunctionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: RegisterUdfFunctionHeaders = RegisterUdfFunctionHeaders([:])
        return try await registerUdfFunctionWithOptions(namespace as! String, request as! RegisterUdfFunctionRequest, headers as! RegisterUdfFunctionHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resolveGitConflictAsyncWithOptions(_ namespace: String, _ request: ResolveGitConflictAsyncRequest, _ headers: ResolveGitConflictAsyncHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ResolveGitConflictAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.conflicts)) {
            body["conflicts"] = request.conflicts ?? [];
        }
        if (!TeaUtils.Client.isUnset(request.latestCommitId)) {
            body["latestCommitId"] = request.latestCommitId ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ResolveGitConflictAsync",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/git-operations/async-resolve-conflict",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ResolveGitConflictAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resolveGitConflictAsync(_ namespace: String, _ request: ResolveGitConflictAsyncRequest) async throws -> ResolveGitConflictAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ResolveGitConflictAsyncHeaders = ResolveGitConflictAsyncHeaders([:])
        return try await resolveGitConflictAsyncWithOptions(namespace as! String, request as! ResolveGitConflictAsyncRequest, headers as! ResolveGitConflictAsyncHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func startJobWithOptions(_ namespace: String, _ request: StartJobRequest, _ headers: StartJobHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StartJobResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StartJob",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/jobs",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StartJobResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func startJob(_ namespace: String, _ request: StartJobRequest) async throws -> StartJobResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StartJobHeaders = StartJobHeaders([:])
        return try await startJobWithOptions(namespace as! String, request as! StartJobRequest, headers as! StartJobHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func startJobWithParamsWithOptions(_ namespace: String, _ request: StartJobWithParamsRequest, _ headers: StartJobWithParamsHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StartJobWithParamsResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StartJobWithParams",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/jobs%3Astart",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StartJobWithParamsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func startJobWithParams(_ namespace: String, _ request: StartJobWithParamsRequest) async throws -> StartJobWithParamsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StartJobWithParamsHeaders = StartJobWithParamsHeaders([:])
        return try await startJobWithParamsWithOptions(namespace as! String, request as! StartJobWithParamsRequest, headers as! StartJobWithParamsHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func startSessionClusterWithOptions(_ namespace: String, _ sessionClusterName: String, _ headers: StartSessionClusterHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StartSessionClusterResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StartSessionCluster",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sessionclusters/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sessionClusterName)) + "%3Astart",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StartSessionClusterResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func startSessionCluster(_ namespace: String, _ sessionClusterName: String) async throws -> StartSessionClusterResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StartSessionClusterHeaders = StartSessionClusterHeaders([:])
        return try await startSessionClusterWithOptions(namespace as! String, sessionClusterName as! String, headers as! StartSessionClusterHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func startSqlExecutionWithOptions(_ namespace: String, _ request: StartSqlExecutionRequest, _ headers: StartSqlExecutionHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StartSqlExecutionResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StartSqlExecution",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-execution",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StartSqlExecutionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func startSqlExecution(_ namespace: String, _ request: StartSqlExecutionRequest) async throws -> StartSqlExecutionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StartSqlExecutionHeaders = StartSqlExecutionHeaders([:])
        return try await startSqlExecutionWithOptions(namespace as! String, request as! StartSqlExecutionRequest, headers as! StartSqlExecutionHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopApplyScheduledPlanWithOptions(_ namespace: String, _ scheduledPlanId: String, _ headers: StopApplyScheduledPlanHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StopApplyScheduledPlanResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StopApplyScheduledPlan",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/scheduled-plans/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(scheduledPlanId)) + "%3Astop",
            "method": "PATCH",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StopApplyScheduledPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopApplyScheduledPlan(_ namespace: String, _ scheduledPlanId: String) async throws -> StopApplyScheduledPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StopApplyScheduledPlanHeaders = StopApplyScheduledPlanHeaders([:])
        return try await stopApplyScheduledPlanWithOptions(namespace as! String, scheduledPlanId as! String, headers as! StopApplyScheduledPlanHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopJobWithOptions(_ namespace: String, _ jobId: String, _ request: StopJobRequest, _ headers: StopJobHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StopJobResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StopJob",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/jobs/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(jobId)) + "%3Astop",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StopJobResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopJob(_ namespace: String, _ jobId: String, _ request: StopJobRequest) async throws -> StopJobResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StopJobHeaders = StopJobHeaders([:])
        return try await stopJobWithOptions(namespace as! String, jobId as! String, request as! StopJobRequest, headers as! StopJobHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopLatestJobWithOptions(_ namespace: String, _ deploymentId: String, _ request: StopLatestJobRequest, _ headers: StopLatestJobHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StopLatestJobResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StopLatestJob",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/latest-job/stop",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StopLatestJobResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopLatestJob(_ namespace: String, _ deploymentId: String, _ request: StopLatestJobRequest) async throws -> StopLatestJobResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StopLatestJobHeaders = StopLatestJobHeaders([:])
        return try await stopLatestJobWithOptions(namespace as! String, deploymentId as! String, request as! StopLatestJobRequest, headers as! StopLatestJobHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopSessionClusterWithOptions(_ namespace: String, _ sessionClusterName: String, _ headers: StopSessionClusterHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StopSessionClusterResponse {
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StopSessionCluster",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sessionclusters/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sessionClusterName)) + "%3Astop",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StopSessionClusterResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopSessionCluster(_ namespace: String, _ sessionClusterName: String) async throws -> StopSessionClusterResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StopSessionClusterHeaders = StopSessionClusterHeaders([:])
        return try await stopSessionClusterWithOptions(namespace as! String, sessionClusterName as! String, headers as! StopSessionClusterHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopSqlExecutionWithOptions(_ namespace: String, _ sqlExecutionId: String, _ request: StopSqlExecutionRequest, _ headers: StopSqlExecutionHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> StopSqlExecutionResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StopSqlExecution",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-execution/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sqlExecutionId)) + "%3Astop",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StopSqlExecutionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopSqlExecution(_ namespace: String, _ sqlExecutionId: String, _ request: StopSqlExecutionRequest) async throws -> StopSqlExecutionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: StopSqlExecutionHeaders = StopSqlExecutionHeaders([:])
        return try await stopSqlExecutionWithOptions(namespace as! String, sqlExecutionId as! String, request as! StopSqlExecutionRequest, headers as! StopSqlExecutionHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func submitSqlPreviewWithOptions(_ namespace: String, _ request: SubmitSqlPreviewRequest, _ headers: SubmitSqlPreviewHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> SubmitSqlPreviewResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sessionClusterName)) {
            query["sessionClusterName"] = request.sessionClusterName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SubmitSqlPreview",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-preview/submit",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SubmitSqlPreviewResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func submitSqlPreview(_ namespace: String, _ request: SubmitSqlPreviewRequest) async throws -> SubmitSqlPreviewResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: SubmitSqlPreviewHeaders = SubmitSqlPreviewHeaders([:])
        return try await submitSqlPreviewWithOptions(namespace as! String, request as! SubmitSqlPreviewRequest, headers as! SubmitSqlPreviewHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func triggerPatrolWithOptions(_ namespace: String, _ request: TriggerPatrolRequest, _ headers: TriggerPatrolHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> TriggerPatrolResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.scopeConfig)) {
            body["scopeConfig"] = request.scopeConfig!;
        }
        if (!TeaUtils.Client.isUnset(request.scopeType)) {
            body["scopeType"] = request.scopeType ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TriggerPatrol",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/autopilot/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/patrol-reports/trigger",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TriggerPatrolResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func triggerPatrol(_ namespace: String, _ request: TriggerPatrolRequest) async throws -> TriggerPatrolResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: TriggerPatrolHeaders = TriggerPatrolHeaders([:])
        return try await triggerPatrolWithOptions(namespace as! String, request as! TriggerPatrolRequest, headers as! TriggerPatrolHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateAutopilotPolicyWithOptions(_ namespace: String, _ deploymentId: String, _ request: UpdateAutopilotPolicyRequest, _ headers: UpdateAutopilotPolicyHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateAutopilotPolicyResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.enabled)) {
            body["enabled"] = request.enabled!;
        }
        if (!TeaUtils.Client.isUnset(request.policyConfig)) {
            body["policyConfig"] = request.policyConfig!;
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateAutopilotPolicy",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/autopilot/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)) + "/autopilotpolicy-update",
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateAutopilotPolicyResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateAutopilotPolicy(_ namespace: String, _ deploymentId: String, _ request: UpdateAutopilotPolicyRequest) async throws -> UpdateAutopilotPolicyResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateAutopilotPolicyHeaders = UpdateAutopilotPolicyHeaders([:])
        return try await updateAutopilotPolicyWithOptions(namespace as! String, deploymentId as! String, request as! UpdateAutopilotPolicyRequest, headers as! UpdateAutopilotPolicyHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateCustomRoleWithOptions(_ namespace: String, _ roleId: String, _ request: UpdateCustomRoleRequest, _ headers: UpdateCustomRoleHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateCustomRoleResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deniedPolicyIds)) {
            body["deniedPolicyIds"] = request.deniedPolicyIds ?? [];
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.policyIds)) {
            body["policyIds"] = request.policyIds ?? [];
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateCustomRole",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/rbac/custom-role/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(roleId)) + "/full",
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateCustomRoleResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateCustomRole(_ namespace: String, _ roleId: String, _ request: UpdateCustomRoleRequest) async throws -> UpdateCustomRoleResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateCustomRoleHeaders = UpdateCustomRoleHeaders([:])
        return try await updateCustomRoleWithOptions(namespace as! String, roleId as! String, request as! UpdateCustomRoleRequest, headers as! UpdateCustomRoleHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentWithOptions(_ namespace: String, _ deploymentId: String, _ request: UpdateDeploymentRequest, _ headers: UpdateDeploymentHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateDeploymentResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateDeployment",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentId)),
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateDeploymentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeployment(_ namespace: String, _ deploymentId: String, _ request: UpdateDeploymentRequest) async throws -> UpdateDeploymentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateDeploymentHeaders = UpdateDeploymentHeaders([:])
        return try await updateDeploymentWithOptions(namespace as! String, deploymentId as! String, request as! UpdateDeploymentRequest, headers as! UpdateDeploymentHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentByNameWithOptions(_ namespace: String, _ request: UpdateDeploymentByNameRequest, _ headers: UpdateDeploymentByNameHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateDeploymentByNameResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deploymentName)) {
            query["deploymentName"] = request.deploymentName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateDeploymentByName",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployments/updateDeployment/byName",
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateDeploymentByNameResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentByName(_ namespace: String, _ request: UpdateDeploymentByNameRequest) async throws -> UpdateDeploymentByNameResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateDeploymentByNameHeaders = UpdateDeploymentByNameHeaders([:])
        return try await updateDeploymentByNameWithOptions(namespace as! String, request as! UpdateDeploymentByNameRequest, headers as! UpdateDeploymentByNameHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentDraftWithOptions(_ namespace: String, _ deploymentDraftId: String, _ request: UpdateDeploymentDraftRequest, _ headers: UpdateDeploymentDraftHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateDeploymentDraftResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateDeploymentDraft",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentDraftId)),
            "method": "PATCH",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateDeploymentDraftResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentDraft(_ namespace: String, _ deploymentDraftId: String, _ request: UpdateDeploymentDraftRequest) async throws -> UpdateDeploymentDraftResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateDeploymentDraftHeaders = UpdateDeploymentDraftHeaders([:])
        return try await updateDeploymentDraftWithOptions(namespace as! String, deploymentDraftId as! String, request as! UpdateDeploymentDraftRequest, headers as! UpdateDeploymentDraftHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentTargetWithOptions(_ namespace: String, _ deploymentTargetName: String, _ request: UpdateDeploymentTargetRequest, _ headers: UpdateDeploymentTargetHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateDeploymentTargetResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateDeploymentTarget",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-targets/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentTargetName)),
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateDeploymentTargetResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentTarget(_ namespace: String, _ deploymentTargetName: String, _ request: UpdateDeploymentTargetRequest) async throws -> UpdateDeploymentTargetResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateDeploymentTargetHeaders = UpdateDeploymentTargetHeaders([:])
        return try await updateDeploymentTargetWithOptions(namespace as! String, deploymentTargetName as! String, request as! UpdateDeploymentTargetRequest, headers as! UpdateDeploymentTargetHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentTargetV2WithOptions(_ namespace: String, _ deploymentTargetName: String, _ request: UpdateDeploymentTargetV2Request, _ headers: UpdateDeploymentTargetV2Headers, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateDeploymentTargetV2Response {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateDeploymentTargetV2",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-targets/support-elastic/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(deploymentTargetName)),
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateDeploymentTargetV2Response(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDeploymentTargetV2(_ namespace: String, _ deploymentTargetName: String, _ request: UpdateDeploymentTargetV2Request) async throws -> UpdateDeploymentTargetV2Response {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateDeploymentTargetV2Headers = UpdateDeploymentTargetV2Headers([:])
        return try await updateDeploymentTargetV2WithOptions(namespace as! String, deploymentTargetName as! String, request as! UpdateDeploymentTargetV2Request, headers as! UpdateDeploymentTargetV2Headers, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateFolderWithOptions(_ namespace: String, _ folderId: String, _ request: UpdateFolderRequest, _ headers: UpdateFolderHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateFolderResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateFolder",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/folder/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(folderId)),
            "method": "PATCH",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateFolderResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateFolder(_ namespace: String, _ folderId: String, _ request: UpdateFolderRequest) async throws -> UpdateFolderResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateFolderHeaders = UpdateFolderHeaders([:])
        return try await updateFolderWithOptions(namespace as! String, folderId as! String, request as! UpdateFolderRequest, headers as! UpdateFolderHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateMemberWithOptions(_ namespace: String, _ request: UpdateMemberRequest, _ headers: UpdateMemberHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateMemberResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateMember",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/gateway/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/members",
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateMemberResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateMember(_ namespace: String, _ request: UpdateMemberRequest) async throws -> UpdateMemberResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateMemberHeaders = UpdateMemberHeaders([:])
        return try await updateMemberWithOptions(namespace as! String, request as! UpdateMemberRequest, headers as! UpdateMemberHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updatePatrolConfigWithOptions(_ namespace: String, _ request: UpdatePatrolConfigRequest, _ headers: UpdatePatrolConfigHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdatePatrolConfigResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.cron)) {
            body["cron"] = request.cron ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.enabled)) {
            body["enabled"] = request.enabled!;
        }
        if (!TeaUtils.Client.isUnset(request.scopeConfig)) {
            body["scopeConfig"] = request.scopeConfig!;
        }
        if (!TeaUtils.Client.isUnset(request.scopeType)) {
            body["scopeType"] = request.scopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.timezone)) {
            body["timezone"] = request.timezone ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdatePatrolConfig",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/autopilot/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/patrol-config",
            "method": "PATCH",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdatePatrolConfigResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updatePatrolConfig(_ namespace: String, _ request: UpdatePatrolConfigRequest) async throws -> UpdatePatrolConfigResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdatePatrolConfigHeaders = UpdatePatrolConfigHeaders([:])
        return try await updatePatrolConfigWithOptions(namespace as! String, request as! UpdatePatrolConfigRequest, headers as! UpdatePatrolConfigHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateScheduledPlanWithOptions(_ namespace: String, _ scheduledPlanId: String, _ request: UpdateScheduledPlanRequest, _ headers: UpdateScheduledPlanHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateScheduledPlanResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateScheduledPlan",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/scheduled-plans/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(scheduledPlanId)),
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateScheduledPlanResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateScheduledPlan(_ namespace: String, _ scheduledPlanId: String, _ request: UpdateScheduledPlanRequest) async throws -> UpdateScheduledPlanResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateScheduledPlanHeaders = UpdateScheduledPlanHeaders([:])
        return try await updateScheduledPlanWithOptions(namespace as! String, scheduledPlanId as! String, request as! UpdateScheduledPlanRequest, headers as! UpdateScheduledPlanHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSessionClusterWithOptions(_ namespace: String, _ sessionClusterName: String, _ request: UpdateSessionClusterRequest, _ headers: UpdateSessionClusterHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateSessionClusterResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateSessionCluster",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sessionclusters/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sessionClusterName)),
            "method": "PATCH",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateSessionClusterResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSessionCluster(_ namespace: String, _ sessionClusterName: String, _ request: UpdateSessionClusterRequest) async throws -> UpdateSessionClusterResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateSessionClusterHeaders = UpdateSessionClusterHeaders([:])
        return try await updateSessionClusterWithOptions(namespace as! String, sessionClusterName as! String, request as! UpdateSessionClusterRequest, headers as! UpdateSessionClusterHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSqlFileWithOptions(_ namespace: String, _ sqlFileId: String, _ request: UpdateSqlFileRequest, _ headers: UpdateSqlFileHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateSqlFileResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateSqlFile",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-file/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(sqlFileId)),
            "method": "PATCH",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateSqlFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSqlFile(_ namespace: String, _ sqlFileId: String, _ request: UpdateSqlFileRequest) async throws -> UpdateSqlFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateSqlFileHeaders = UpdateSqlFileHeaders([:])
        return try await updateSqlFileWithOptions(namespace as! String, sqlFileId as! String, request as! UpdateSqlFileRequest, headers as! UpdateSqlFileHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateUdfArtifactWithOptions(_ namespace: String, _ udfArtifactName: String, _ request: UpdateUdfArtifactRequest, _ headers: UpdateUdfArtifactHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateUdfArtifactResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateUdfArtifact",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/udfartifacts/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(udfArtifactName)),
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateUdfArtifactResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateUdfArtifact(_ namespace: String, _ udfArtifactName: String, _ request: UpdateUdfArtifactRequest) async throws -> UpdateUdfArtifactResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateUdfArtifactHeaders = UpdateUdfArtifactHeaders([:])
        return try await updateUdfArtifactWithOptions(namespace as! String, udfArtifactName as! String, request as! UpdateUdfArtifactRequest, headers as! UpdateUdfArtifactHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateVariableWithOptions(_ namespace: String, _ name: String, _ request: UpdateVariableRequest, _ headers: UpdateVariableHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateVariableResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateVariable",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/variables/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(name)),
            "method": "PATCH",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateVariableResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateVariable(_ namespace: String, _ name: String, _ request: UpdateVariableRequest) async throws -> UpdateVariableResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: UpdateVariableHeaders = UpdateVariableHeaders([:])
        return try await updateVariableWithOptions(namespace as! String, name as! String, request as! UpdateVariableRequest, headers as! UpdateVariableHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func validateDeploymentDraftAsyncWithOptions(_ namespace: String, _ request: ValidateDeploymentDraftAsyncRequest, _ headers: ValidateDeploymentDraftAsyncHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ValidateDeploymentDraftAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ValidateDeploymentDraftAsync",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/deployment-drafts/async-validate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ValidateDeploymentDraftAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func validateDeploymentDraftAsync(_ namespace: String, _ request: ValidateDeploymentDraftAsyncRequest) async throws -> ValidateDeploymentDraftAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ValidateDeploymentDraftAsyncHeaders = ValidateDeploymentDraftAsyncHeaders([:])
        return try await validateDeploymentDraftAsyncWithOptions(namespace as! String, request as! ValidateDeploymentDraftAsyncRequest, headers as! ValidateDeploymentDraftAsyncHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func validateSqlStatementWithOptions(_ namespace: String, _ request: ValidateSqlStatementRequest, _ headers: ValidateSqlStatementHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ValidateSqlStatementResponse {
        try TeaUtils.Client.validateModel(request)
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.workspace)) {
            realHeaders["workspace"] = TeaUtils.Client.toJSONString(headers.workspace);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(request.body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ValidateSqlStatement",
            "version": "2022-07-18",
            "protocol": "HTTPS",
            "pathname": "/api/v2/namespaces/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(namespace)) + "/sql-statement/validate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ValidateSqlStatementResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func validateSqlStatement(_ namespace: String, _ request: ValidateSqlStatementRequest) async throws -> ValidateSqlStatementResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ValidateSqlStatementHeaders = ValidateSqlStatementHeaders([:])
        return try await validateSqlStatementWithOptions(namespace as! String, request as! ValidateSqlStatementRequest, headers as! ValidateSqlStatementHeaders, runtime as! TeaUtils.RuntimeOptions)
    }
}
