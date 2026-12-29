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
        self._productId = "ThirdswAicall"
        var gatewayClient: AlibabacloudGatewayPOP.Client = try AlibabacloudGatewayPOP.Client()
        self._spi = gatewayClient
        self._endpointRule = ""
        try checkConfig(config as! AlibabacloudOpenApi.Config)
        self._endpoint = try getEndpoint("thirdswaicall", self._regionId ?? "", self._endpointRule ?? "", self._network ?? "", self._suffix ?? "", self._endpointMap ?? [:], self._endpoint ?? "")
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
    public func createCallOutboundInstantWithOptions(_ request: CreateCallOutboundInstantRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateCallOutboundInstantResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.calledNumber)) {
            body["CalledNumber"] = request.calledNumber ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.callerNumber)) {
            body["CallerNumber"] = request.callerNumber ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.callerUacAccountId)) {
            body["CallerUacAccountId"] = request.callerUacAccountId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.currentWorkspaceCode)) {
            body["CurrentWorkspaceCode"] = request.currentWorkspaceCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.currentWorkspaceId)) {
            body["CurrentWorkspaceId"] = request.currentWorkspaceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerLineCode)) {
            body["CustomerLineCode"] = request.customerLineCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerName)) {
            body["CustomerName"] = request.customerName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.encryptCall)) {
            body["EncryptCall"] = request.encryptCall!;
        }
        if (!TeaUtils.Client.isUnset(request.outBizId)) {
            body["OutBizId"] = request.outBizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.promptVariables)) {
            body["PromptVariables"] = request.promptVariables ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            body["TaskId"] = request.taskId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateCallOutboundInstant",
            "version": "2025-11-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateCallOutboundInstantResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createCallOutboundInstant(_ request: CreateCallOutboundInstantRequest) async throws -> CreateCallOutboundInstantResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await createCallOutboundInstantWithOptions(request as! CreateCallOutboundInstantRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryTaskConcurrencyWithOptions(_ request: QueryTaskConcurrencyRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> QueryTaskConcurrencyResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.applicationCode)) {
            body["ApplicationCode"] = request.applicationCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.callerUacAccountId)) {
            body["CallerUacAccountId"] = request.callerUacAccountId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.currentWorkspaceCode)) {
            body["CurrentWorkspaceCode"] = request.currentWorkspaceCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.currentWorkspaceId)) {
            body["CurrentWorkspaceId"] = request.currentWorkspaceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            body["TaskId"] = request.taskId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QueryTaskConcurrency",
            "version": "2025-11-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QueryTaskConcurrencyResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryTaskConcurrency(_ request: QueryTaskConcurrencyRequest) async throws -> QueryTaskConcurrencyResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await queryTaskConcurrencyWithOptions(request as! QueryTaskConcurrencyRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func readOutboundTaskCallListWithOptions(_ tmpReq: ReadOutboundTaskCallListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ReadOutboundTaskCallListResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ReadOutboundTaskCallListShrinkRequest = ReadOutboundTaskCallListShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.displayStatusList)) {
            request.displayStatusListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.displayStatusList, "DisplayStatusList", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.durationRangeList)) {
            request.durationRangeListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.durationRangeList, "DurationRangeList", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.labelTags)) {
            request.labelTagsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.labelTags, "LabelTags", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.structuredLabelTags)) {
            request.structuredLabelTagsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.structuredLabelTags, "StructuredLabelTags", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.unconnectedReasonList)) {
            request.unconnectedReasonListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.unconnectedReasonList, "UnconnectedReasonList", "json")
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.callEndTimeBegin)) {
            body["CallEndTimeBegin"] = request.callEndTimeBegin!;
        }
        if (!TeaUtils.Client.isUnset(request.callEndTimeEnd)) {
            body["CallEndTimeEnd"] = request.callEndTimeEnd!;
        }
        if (!TeaUtils.Client.isUnset(request.callId)) {
            body["CallId"] = request.callId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.callStartTimeBegin)) {
            body["CallStartTimeBegin"] = request.callStartTimeBegin!;
        }
        if (!TeaUtils.Client.isUnset(request.callStartTimeEnd)) {
            body["CallStartTimeEnd"] = request.callStartTimeEnd!;
        }
        if (!TeaUtils.Client.isUnset(request.callerUacAccountId)) {
            body["CallerUacAccountId"] = request.callerUacAccountId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.current)) {
            body["Current"] = request.current!;
        }
        if (!TeaUtils.Client.isUnset(request.currentWorkspaceCode)) {
            body["CurrentWorkspaceCode"] = request.currentWorkspaceCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.currentWorkspaceId)) {
            body["CurrentWorkspaceId"] = request.currentWorkspaceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerNameOrPhone)) {
            body["CustomerNameOrPhone"] = request.customerNameOrPhone ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.displayStatusListShrink)) {
            body["DisplayStatusList"] = request.displayStatusListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.durationRangeListShrink)) {
            body["DurationRangeList"] = request.durationRangeListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.labelTagsShrink)) {
            body["LabelTags"] = request.labelTagsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.maxResults)) {
            body["MaxResults"] = request.maxResults!;
        }
        if (!TeaUtils.Client.isUnset(request.nextToken)) {
            body["NextToken"] = request.nextToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.size)) {
            body["Size"] = request.size!;
        }
        if (!TeaUtils.Client.isUnset(request.structuredLabelTagsShrink)) {
            body["StructuredLabelTags"] = request.structuredLabelTagsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            body["TaskId"] = request.taskId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.unconnectedReasonListShrink)) {
            body["UnconnectedReasonList"] = request.unconnectedReasonListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userId)) {
            body["UserId"] = request.userId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReadOutboundTaskCallList",
            "version": "2025-11-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReadOutboundTaskCallListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func readOutboundTaskCallList(_ request: ReadOutboundTaskCallListRequest) async throws -> ReadOutboundTaskCallListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await readOutboundTaskCallListWithOptions(request as! ReadOutboundTaskCallListRequest, runtime as! TeaUtils.RuntimeOptions)
    }
}
