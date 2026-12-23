import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import DarabonbaXML
import AlibabaCloudCredentials
import TeaFileForm
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

open class Client : AlibabacloudOpenApi.Client {
    public override init(_ config: AlibabacloudOpenApi.Config) throws {
        try super.init(config)
        self._productId = "WinNexo"
        var gatewayClient: AlibabacloudGatewayPOP.Client = try AlibabacloudGatewayPOP.Client()
        self._spi = gatewayClient
        self._endpointRule = "regional"
        try checkConfig(config as! AlibabacloudOpenApi.Config)
        self._endpoint = try getEndpoint("winnexo", self._regionId ?? "", self._endpointRule ?? "", self._network ?? "", self._suffix ?? "", self._endpointMap ?? [:], self._endpoint ?? "")
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func _postOSSObject(_ bucketName: String, _ data: [String: Any], _ runtime: TeaUtils.RuntimeOptions) async throws -> [String: Any] {
        try runtime.validate()
        var _runtime: [String: Any] = [
            "timeouted": "retry",
            "key": TeaUtils.Client.defaultString(runtime.key, self._key),
            "cert": TeaUtils.Client.defaultString(runtime.cert, self._cert),
            "ca": TeaUtils.Client.defaultString(runtime.ca, self._ca),
            "readTimeout": TeaUtils.Client.defaultNumber(runtime.readTimeout, self._readTimeout),
            "connectTimeout": TeaUtils.Client.defaultNumber(runtime.connectTimeout, self._connectTimeout),
            "httpProxy": TeaUtils.Client.defaultString(runtime.httpProxy, self._httpProxy),
            "httpsProxy": TeaUtils.Client.defaultString(runtime.httpsProxy, self._httpsProxy),
            "noProxy": TeaUtils.Client.defaultString(runtime.noProxy, self._noProxy),
            "socks5Proxy": TeaUtils.Client.defaultString(runtime.socks5Proxy, self._socks5Proxy),
            "socks5NetWork": TeaUtils.Client.defaultString(runtime.socks5NetWork, self._socks5NetWork),
            "maxIdleConns": TeaUtils.Client.defaultNumber(runtime.maxIdleConns, self._maxIdleConns),
            "retry": [
                "retryable": runtime.autoretry!,
                "maxAttempts": TeaUtils.Client.defaultNumber(runtime.maxAttempts, 3)
            ],
            "backoff": [
                "policy": TeaUtils.Client.defaultString(runtime.backoffPolicy, "no"),
                "period": TeaUtils.Client.defaultNumber(runtime.backoffPeriod, 1)
            ],
            "ignoreSSL": AlibabacloudOpenApi.Client.defaultAny(runtime.ignoreSSL, false),
            "tlsMinVersion": self._tlsMinVersion ?? ""
        ]
        var _lastRequest: Tea.TeaRequest? = nil
        var _lastException: Tea.TeaError? = nil
        var _now: Int32 = Tea.TeaCore.timeNow()
        var _retryTimes: Int32 = 0
        while (Tea.TeaCore.allowRetry(_runtime["retry"], _retryTimes, _now)) {
            if (_retryTimes > 0) {
                var _backoffTime: Int32 = Tea.TeaCore.getBackoffTime(_runtime["backoff"], _retryTimes)
                if (_backoffTime > 0) {
                    Tea.TeaCore.sleep(_backoffTime)
                }
            }
            _retryTimes = _retryTimes + 1
            do {
                var _request: Tea.TeaRequest = Tea.TeaRequest()
                var form: [String: Any] = try TeaUtils.Client.assertAsMap(data)
                var boundary: String = TeaFileForm.Client.getBoundary()
                var tmp: String = try TeaUtils.Client.assertAsString(form["host"])
                var host: String = (bucketName as! String) + "." + (tmp as! String)
                _request.protocol_ = "HTTPS"
                _request.method = "POST"
                _request.pathname = "/"
                _request.headers = [
                    "host": host as! String,
                    "date": TeaUtils.Client.getDateUTCString(),
                    "user-agent": TeaUtils.Client.getUserAgent("")
                ]
                _request.headers["content-type"] = "multipart/form-data; boundary=" + (boundary as! String);
                _request.body = TeaFileForm.Client.toFileForm(form, boundary)
                _lastRequest = _request
                var _response: Tea.TeaResponse = try await Tea.TeaCore.doAction(_request, _runtime)
                var respMap: [String: Any]? = nil
                var bodyStr: String = try await TeaUtils.Client.readAsString(_response.body)
                if (TeaUtils.Client.is4xx(_response.statusCode) || TeaUtils.Client.is5xx(_response.statusCode)) {
                    respMap = DarabonbaXML.Client.parseXml(bodyStr, nil)
                    var err: [String: Any] = try TeaUtils.Client.assertAsMap(respMap["Error"])
                    throw Tea.ReuqestError([
                        "code": err["Code"]!,
                        "message": err["Message"]!,
                        "data": [
                            "httpCode": _response.statusCode,
                            "requestId": err["RequestId"]!,
                            "hostId": err["HostId"]!
                        ]
                    ])
                }
                respMap = DarabonbaXML.Client.parseXml(bodyStr, nil)
                return Tea.TeaConverter.merge([:], respMap)
            }
            catch {
                if (Tea.TeaCore.isRetryable(error)) {
                    _lastException = error as! Tea.RetryableError
                    continue
                }
                throw error
            }
        }
        throw Tea.UnretryableError(_lastRequest, _lastException)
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
    public func addCollaborationGroupAgentsWithOptions(_ tmpReq: AddCollaborationGroupAgentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> AddCollaborationGroupAgentsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: AddCollaborationGroupAgentsShrinkRequest = AddCollaborationGroupAgentsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.agentNames)) {
            request.agentNamesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.agentNames, "agentNames", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentNamesShrink)) {
            body["agentNames"] = request.agentNamesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AddCollaborationGroupAgents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/addCollaborationGroupAgents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(AddCollaborationGroupAgentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func addCollaborationGroupAgents(_ request: AddCollaborationGroupAgentsRequest) async throws -> AddCollaborationGroupAgentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await addCollaborationGroupAgentsWithOptions(request as! AddCollaborationGroupAgentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func addCollaborationGroupMembersWithOptions(_ tmpReq: AddCollaborationGroupMembersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> AddCollaborationGroupMembersResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: AddCollaborationGroupMembersShrinkRequest = AddCollaborationGroupMembersShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.memberUserIds)) {
            request.memberUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.memberUserIds, "memberUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.memberUserIdsShrink)) {
            body["memberUserIds"] = request.memberUserIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AddCollaborationGroupMembers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/addCollaborationGroupMembers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(AddCollaborationGroupMembersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func addCollaborationGroupMembers(_ request: AddCollaborationGroupMembersRequest) async throws -> AddCollaborationGroupMembersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await addCollaborationGroupMembersWithOptions(request as! AddCollaborationGroupMembersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func addUserGroupMembersWithOptions(_ tmpReq: AddUserGroupMembersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> AddUserGroupMembersResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: AddUserGroupMembersShrinkRequest = AddUserGroupMembersShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.userIds)) {
            request.userIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userIds, "userIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.userGroupId)) {
            body["userGroupId"] = request.userGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userIdsShrink)) {
            body["userIds"] = request.userIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AddUserGroupMembers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/addUserGroupMembers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(AddUserGroupMembersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func addUserGroupMembers(_ request: AddUserGroupMembersRequest) async throws -> AddUserGroupMembersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await addUserGroupMembersWithOptions(request as! AddUserGroupMembersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func batchCancelTodosWithOptions(_ tmpReq: BatchCancelTodosRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> BatchCancelTodosResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: BatchCancelTodosShrinkRequest = BatchCancelTodosShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.todoIds)) {
            request.todoIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.todoIds, "todoIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.todoIdsShrink)) {
            body["todoIds"] = request.todoIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "BatchCancelTodos",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/batchCancelTodos",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(BatchCancelTodosResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func batchCancelTodos(_ request: BatchCancelTodosRequest) async throws -> BatchCancelTodosResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await batchCancelTodosWithOptions(request as! BatchCancelTodosRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func batchOperateWorkItemsWithOptions(_ tmpReq: BatchOperateWorkItemsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> BatchOperateWorkItemsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: BatchOperateWorkItemsShrinkRequest = BatchOperateWorkItemsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.workItemIds)) {
            request.workItemIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.workItemIds, "workItemIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.action)) {
            body["action"] = request.action ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.idempotencyKey)) {
            body["idempotencyKey"] = request.idempotencyKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemIdsShrink)) {
            body["workItemIds"] = request.workItemIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "BatchOperateWorkItems",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/batchOperateWorkItems",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(BatchOperateWorkItemsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func batchOperateWorkItems(_ request: BatchOperateWorkItemsRequest) async throws -> BatchOperateWorkItemsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await batchOperateWorkItemsWithOptions(request as! BatchOperateWorkItemsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func batchRemoveOperatingObjectFavoritesWithOptions(_ tmpReq: BatchRemoveOperatingObjectFavoritesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> BatchRemoveOperatingObjectFavoritesResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: BatchRemoveOperatingObjectFavoritesShrinkRequest = BatchRemoveOperatingObjectFavoritesShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectIds)) {
            request.objectIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectIds, "objectIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectIdsShrink)) {
            body["objectIds"] = request.objectIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectType)) {
            body["objectType"] = request.objectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "BatchRemoveOperatingObjectFavorites",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/batchRemoveOperatingObjectFavorites",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(BatchRemoveOperatingObjectFavoritesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func batchRemoveOperatingObjectFavorites(_ request: BatchRemoveOperatingObjectFavoritesRequest) async throws -> BatchRemoveOperatingObjectFavoritesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await batchRemoveOperatingObjectFavoritesWithOptions(request as! BatchRemoveOperatingObjectFavoritesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func cancelTodoWithOptions(_ request: CancelTodoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CancelTodoResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.todoId)) {
            body["todoId"] = request.todoId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CancelTodo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/cancelTodo",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CancelTodoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func cancelTodo(_ request: CancelTodoRequest) async throws -> CancelTodoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await cancelTodoWithOptions(request as! CancelTodoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func checkAppResourcePermissionWithOptions(_ request: CheckAppResourcePermissionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CheckAppResourcePermissionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.permission)) {
            body["permission"] = request.permission ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceKey)) {
            body["resourceKey"] = request.resourceKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceTenantId)) {
            body["resourceTenantId"] = request.resourceTenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceType)) {
            body["resourceType"] = request.resourceType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetUserId)) {
            body["targetUserId"] = request.targetUserId!;
        }
        if (!TeaUtils.Client.isUnset(request.targetUserTenantId)) {
            body["targetUserTenantId"] = request.targetUserTenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CheckAppResourcePermission",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/checkAppResourcePermission",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CheckAppResourcePermissionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func checkAppResourcePermission(_ request: CheckAppResourcePermissionRequest) async throws -> CheckAppResourcePermissionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await checkAppResourcePermissionWithOptions(request as! CheckAppResourcePermissionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func checkAppResourcePermissionsBatchWithOptions(_ tmpReq: CheckAppResourcePermissionsBatchRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CheckAppResourcePermissionsBatchResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CheckAppResourcePermissionsBatchShrinkRequest = CheckAppResourcePermissionsBatchShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.checks)) {
            request.checksShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.checks, "checks", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.checksShrink)) {
            body["checks"] = request.checksShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceTenantId)) {
            body["resourceTenantId"] = request.resourceTenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetUserId)) {
            body["targetUserId"] = request.targetUserId!;
        }
        if (!TeaUtils.Client.isUnset(request.targetUserTenantId)) {
            body["targetUserTenantId"] = request.targetUserTenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CheckAppResourcePermissionsBatch",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/checkAppResourcePermissionsBatch",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CheckAppResourcePermissionsBatchResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func checkAppResourcePermissionsBatch(_ request: CheckAppResourcePermissionsBatchRequest) async throws -> CheckAppResourcePermissionsBatchResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await checkAppResourcePermissionsBatchWithOptions(request as! CheckAppResourcePermissionsBatchRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func checkHealthWithOptions(_ request: CheckHealthRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CheckHealthResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CheckHealth",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/checkHealth",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CheckHealthResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func checkHealth(_ request: CheckHealthRequest) async throws -> CheckHealthResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await checkHealthWithOptions(request as! CheckHealthRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func clearAutoMemoryWithOptions(_ request: ClearAutoMemoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ClearAutoMemoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ownerType)) {
            body["ownerType"] = request.ownerType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.type)) {
            body["type"] = request.type ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ClearAutoMemory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/clearAutoMemory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ClearAutoMemoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func clearAutoMemory(_ request: ClearAutoMemoryRequest) async throws -> ClearAutoMemoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await clearAutoMemoryWithOptions(request as! ClearAutoMemoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func clearOperatingObjectFavoritesWithOptions(_ request: ClearOperatingObjectFavoritesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ClearOperatingObjectFavoritesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectType)) {
            body["objectType"] = request.objectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ClearOperatingObjectFavorites",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/clearOperatingObjectFavorites",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ClearOperatingObjectFavoritesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func clearOperatingObjectFavorites(_ request: ClearOperatingObjectFavoritesRequest) async throws -> ClearOperatingObjectFavoritesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await clearOperatingObjectFavoritesWithOptions(request as! ClearOperatingObjectFavoritesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func closeWorkflowTodosWithOptions(_ request: CloseWorkflowTodosRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CloseWorkflowTodosResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceWorkflowId)) {
            body["sourceWorkflowId"] = request.sourceWorkflowId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CloseWorkflowTodos",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/closeWorkflowTodos",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CloseWorkflowTodosResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func closeWorkflowTodos(_ request: CloseWorkflowTodosRequest) async throws -> CloseWorkflowTodosResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await closeWorkflowTodosWithOptions(request as! CloseWorkflowTodosRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func convertDirectConversationToWorkWithOptions(_ request: ConvertDirectConversationToWorkRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ConvertDirectConversationToWorkResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ConvertDirectConversationToWork",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/convertDirectConversationToWork",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ConvertDirectConversationToWorkResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func convertDirectConversationToWork(_ request: ConvertDirectConversationToWorkRequest) async throws -> ConvertDirectConversationToWorkResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await convertDirectConversationToWorkWithOptions(request as! ConvertDirectConversationToWorkRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func countTodosWithOptions(_ request: CountTodosRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CountTodosResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CountTodos",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/countTodos",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CountTodosResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func countTodos(_ request: CountTodosRequest) async throws -> CountTodosResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await countTodosWithOptions(request as! CountTodosRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createAgentWithOptions(_ tmpReq: CreateAgentRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateAgentResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateAgentShrinkRequest = CreateAgentShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.businessAnalysis)) {
            request.businessAnalysisShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.businessAnalysis, "businessAnalysis", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.businessLogics)) {
            request.businessLogicsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.businessLogics, "businessLogics", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.connectionCodes)) {
            request.connectionCodesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.connectionCodes, "connectionCodes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.linkedDirectories)) {
            request.linkedDirectoriesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.linkedDirectories, "linkedDirectories", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.recommendedSkills)) {
            request.recommendedSkillsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.recommendedSkills, "recommendedSkills", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.relationObjectTypes)) {
            request.relationObjectTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.relationObjectTypes, "relationObjectTypes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.skills)) {
            request.skillsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.skills, "skills", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.avatarUrl)) {
            body["avatarUrl"] = request.avatarUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.businessAnalysisShrink)) {
            body["businessAnalysis"] = request.businessAnalysisShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.businessLogicsShrink)) {
            body["businessLogics"] = request.businessLogicsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.connectionCodesShrink)) {
            body["connectionCodes"] = request.connectionCodesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.departmentId)) {
            body["departmentId"] = request.departmentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.displayName)) {
            body["displayName"] = request.displayName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.jobDescription)) {
            body["jobDescription"] = request.jobDescription ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.linkedDirectoriesShrink)) {
            body["linkedDirectories"] = request.linkedDirectoriesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primaryObjectType)) {
            body["primaryObjectType"] = request.primaryObjectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recommendedSkillsShrink)) {
            body["recommendedSkills"] = request.recommendedSkillsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.relationObjectTypesShrink)) {
            body["relationObjectTypes"] = request.relationObjectTypesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.skillsShrink)) {
            body["skills"] = request.skillsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateAgent",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createAgent",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateAgentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createAgent(_ request: CreateAgentRequest) async throws -> CreateAgentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createAgentWithOptions(request as! CreateAgentRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createAnnouncementWithOptions(_ tmpReq: CreateAnnouncementRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateAnnouncementResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateAnnouncementShrinkRequest = CreateAnnouncementShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.targetRoleCodes)) {
            request.targetRoleCodesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.targetRoleCodes, "targetRoleCodes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.targetTenantIds)) {
            request.targetTenantIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.targetTenantIds, "targetTenantIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.displayPage)) {
            body["displayPage"] = request.displayPage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.displayType)) {
            body["displayType"] = request.displayType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.effectiveEnd)) {
            body["effectiveEnd"] = request.effectiveEnd ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.effectiveStart)) {
            body["effectiveStart"] = request.effectiveStart ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.priority)) {
            body["priority"] = request.priority ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.publishNow)) {
            body["publishNow"] = request.publishNow!;
        }
        if (!TeaUtils.Client.isUnset(request.targetRoleCodesShrink)) {
            body["targetRoleCodes"] = request.targetRoleCodesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetRoleMode)) {
            body["targetRoleMode"] = request.targetRoleMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetTenantIdsShrink)) {
            body["targetTenantIds"] = request.targetTenantIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetTenantMode)) {
            body["targetTenantMode"] = request.targetTenantMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            body["title"] = request.title ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateAnnouncement",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createAnnouncement",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateAnnouncementResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createAnnouncement(_ request: CreateAnnouncementRequest) async throws -> CreateAnnouncementResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createAnnouncementWithOptions(request as! CreateAnnouncementRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createCollaborationGroupWithOptions(_ tmpReq: CreateCollaborationGroupRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateCollaborationGroupResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateCollaborationGroupShrinkRequest = CreateCollaborationGroupShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.agentNames)) {
            request.agentNamesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.agentNames, "agentNames", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.memberUserIds)) {
            request.memberUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.memberUserIds, "memberUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentNamesShrink)) {
            body["agentNames"] = request.agentNamesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.goal)) {
            body["goal"] = request.goal ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.memberUserIdsShrink)) {
            body["memberUserIds"] = request.memberUserIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateCollaborationGroup",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createCollaborationGroup",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateCollaborationGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createCollaborationGroup(_ request: CreateCollaborationGroupRequest) async throws -> CreateCollaborationGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createCollaborationGroupWithOptions(request as! CreateCollaborationGroupRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createConversationWithOptions(_ tmpReq: CreateConversationRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateConversationResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateConversationShrinkRequest = CreateConversationShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.operatingObjectName)) {
            request.operatingObjectNameShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.operatingObjectName, "operatingObjectName", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.metadata)) {
            body["metadata"] = request.metadata ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectId)) {
            body["objectId"] = request.objectId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectNameShrink)) {
            body["operatingObjectName"] = request.operatingObjectNameShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateConversation",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createConversation",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateConversationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createConversation(_ request: CreateConversationRequest) async throws -> CreateConversationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createConversationWithOptions(request as! CreateConversationRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createCustomOrgWithOptions(_ request: CreateCustomOrgRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateCustomOrgResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.corpId)) {
            body["corpId"] = request.corpId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.corpName)) {
            body["corpName"] = request.corpName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateCustomOrg",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createCustomOrg",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateCustomOrgResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createCustomOrg(_ request: CreateCustomOrgRequest) async throws -> CreateCustomOrgResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createCustomOrgWithOptions(request as! CreateCustomOrgRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createFreeExplorationWorkItemWithOptions(_ tmpReq: CreateFreeExplorationWorkItemRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateFreeExplorationWorkItemResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateFreeExplorationWorkItemShrinkRequest = CreateFreeExplorationWorkItemShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.agentNames)) {
            request.agentNamesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.agentNames, "agentNames", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.memberUserIds)) {
            request.memberUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.memberUserIds, "memberUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentNamesShrink)) {
            body["agentNames"] = request.agentNamesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.memberUserIdsShrink)) {
            body["memberUserIds"] = request.memberUserIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            body["title"] = request.title ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visibility)) {
            body["visibility"] = request.visibility ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateFreeExplorationWorkItem",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createFreeExplorationWorkItem",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateFreeExplorationWorkItemResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createFreeExplorationWorkItem(_ request: CreateFreeExplorationWorkItemRequest) async throws -> CreateFreeExplorationWorkItemResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createFreeExplorationWorkItemWithOptions(request as! CreateFreeExplorationWorkItemRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGraphWithOptions(_ request: CreateGraphRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGraphResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.businessProfile)) {
            body["businessProfile"] = request.businessProfile ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.dataSourceId)) {
            body["dataSourceId"] = request.dataSourceId!;
        }
        if (!TeaUtils.Client.isUnset(request.displayName)) {
            body["displayName"] = request.displayName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGraph",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGraph",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGraphResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGraph(_ request: CreateGraphRequest) async throws -> CreateGraphResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGraphWithOptions(request as! CreateGraphRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupAliDingChatWithOptions(_ tmpReq: CreateGroupAliDingChatRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupAliDingChatResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateGroupAliDingChatShrinkRequest = CreateGroupAliDingChatShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.updateFrequency)) {
            request.updateFrequencyShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.updateFrequency, "updateFrequency", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.chatId)) {
            body["chatId"] = request.chatId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.chatName)) {
            body["chatName"] = request.chatName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.historyStartTime)) {
            body["historyStartTime"] = request.historyStartTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.updateFrequencyShrink)) {
            body["updateFrequency"] = request.updateFrequencyShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupAliDingChat",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupAliDingChat",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupAliDingChatResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupAliDingChat(_ request: CreateGroupAliDingChatRequest) async throws -> CreateGroupAliDingChatResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupAliDingChatWithOptions(request as! CreateGroupAliDingChatRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupAliDingDocWithOptions(_ request: CreateGroupAliDingDocRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupAliDingDocResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePublicUrl)) {
            body["filePublicUrl"] = request.filePublicUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupAliDingDoc",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupAliDingDoc",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupAliDingDocResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupAliDingDoc(_ request: CreateGroupAliDingDocRequest) async throws -> CreateGroupAliDingDocResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupAliDingDocWithOptions(request as! CreateGroupAliDingDocRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupDingtalkChatWithOptions(_ tmpReq: CreateGroupDingtalkChatRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupDingtalkChatResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateGroupDingtalkChatShrinkRequest = CreateGroupDingtalkChatShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.updateFrequency)) {
            request.updateFrequencyShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.updateFrequency, "updateFrequency", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.chatId)) {
            body["chatId"] = request.chatId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.chatName)) {
            body["chatName"] = request.chatName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.historyStartTime)) {
            body["historyStartTime"] = request.historyStartTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.updateFrequencyShrink)) {
            body["updateFrequency"] = request.updateFrequencyShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupDingtalkChat",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupDingtalkChat",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupDingtalkChatResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupDingtalkChat(_ request: CreateGroupDingtalkChatRequest) async throws -> CreateGroupDingtalkChatResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupDingtalkChatWithOptions(request as! CreateGroupDingtalkChatRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupDirectoryWithOptions(_ request: CreateGroupDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupDirectoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentDirectoryId)) {
            body["parentDirectoryId"] = request.parentDirectoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupDirectory(_ request: CreateGroupDirectoryRequest) async throws -> CreateGroupDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupDirectoryWithOptions(request as! CreateGroupDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupFeishuChatWithOptions(_ tmpReq: CreateGroupFeishuChatRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupFeishuChatResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateGroupFeishuChatShrinkRequest = CreateGroupFeishuChatShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.updateFrequency)) {
            request.updateFrequencyShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.updateFrequency, "updateFrequency", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.chatId)) {
            body["chatId"] = request.chatId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.historyStartTime)) {
            body["historyStartTime"] = request.historyStartTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.updateFrequencyShrink)) {
            body["updateFrequency"] = request.updateFrequencyShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupFeishuChat",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupFeishuChat",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupFeishuChatResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupFeishuChat(_ request: CreateGroupFeishuChatRequest) async throws -> CreateGroupFeishuChatResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupFeishuChatWithOptions(request as! CreateGroupFeishuChatRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupFeishuDocWithOptions(_ tmpReq: CreateGroupFeishuDocRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupFeishuDocResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateGroupFeishuDocShrinkRequest = CreateGroupFeishuDocShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectBindings)) {
            request.objectBindingsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectBindings, "objectBindings", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.syncConfig)) {
            request.syncConfigShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.syncConfig, "syncConfig", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.docUrl)) {
            body["docUrl"] = request.docUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectBindingsShrink)) {
            body["objectBindings"] = request.objectBindingsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.syncConfigShrink)) {
            body["syncConfig"] = request.syncConfigShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupFeishuDoc",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupFeishuDoc",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupFeishuDocResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupFeishuDoc(_ request: CreateGroupFeishuDocRequest) async throws -> CreateGroupFeishuDocResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupFeishuDocWithOptions(request as! CreateGroupFeishuDocRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupFileWithOptions(_ request: CreateGroupFileRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupFileResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileRecordId)) {
            body["fileRecordId"] = request.fileRecordId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupFile",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupFile",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupFile(_ request: CreateGroupFileRequest) async throws -> CreateGroupFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupFileWithOptions(request as! CreateGroupFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupPublicUrlWithOptions(_ request: CreateGroupPublicUrlRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupPublicUrlResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.originalUrl)) {
            body["originalUrl"] = request.originalUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupPublicUrl",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupPublicUrl",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupPublicUrlResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupPublicUrl(_ request: CreateGroupPublicUrlRequest) async throws -> CreateGroupPublicUrlResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupPublicUrlWithOptions(request as! CreateGroupPublicUrlRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupTextWithOptions(_ request: CreateGroupTextRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateGroupTextResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.textContent)) {
            body["textContent"] = request.textContent ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateGroupText",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createGroupText",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateGroupTextResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createGroupText(_ request: CreateGroupTextRequest) async throws -> CreateGroupTextResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createGroupTextWithOptions(request as! CreateGroupTextRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseAliDingDocWithOptions(_ request: CreateKnowledgeBaseAliDingDocRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateKnowledgeBaseAliDingDocResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePublicUrl)) {
            body["filePublicUrl"] = request.filePublicUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.knowledgeId)) {
            body["knowledgeId"] = request.knowledgeId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateKnowledgeBaseAliDingDoc",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createKnowledgeBaseAlidingDoc",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateKnowledgeBaseAliDingDocResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseAliDingDoc(_ request: CreateKnowledgeBaseAliDingDocRequest) async throws -> CreateKnowledgeBaseAliDingDocResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createKnowledgeBaseAliDingDocWithOptions(request as! CreateKnowledgeBaseAliDingDocRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseDirectoryWithOptions(_ request: CreateKnowledgeBaseDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateKnowledgeBaseDirectoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentDirectoryId)) {
            body["parentDirectoryId"] = request.parentDirectoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateKnowledgeBaseDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createKnowledgeBaseDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateKnowledgeBaseDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseDirectory(_ request: CreateKnowledgeBaseDirectoryRequest) async throws -> CreateKnowledgeBaseDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createKnowledgeBaseDirectoryWithOptions(request as! CreateKnowledgeBaseDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseFeishuDocWithOptions(_ tmpReq: CreateKnowledgeBaseFeishuDocRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateKnowledgeBaseFeishuDocResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateKnowledgeBaseFeishuDocShrinkRequest = CreateKnowledgeBaseFeishuDocShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectBindings)) {
            request.objectBindingsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectBindings, "objectBindings", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.syncConfig)) {
            request.syncConfigShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.syncConfig, "syncConfig", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.docUrl)) {
            body["docUrl"] = request.docUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectBindingsShrink)) {
            body["objectBindings"] = request.objectBindingsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.syncConfigShrink)) {
            body["syncConfig"] = request.syncConfigShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateKnowledgeBaseFeishuDoc",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createKnowledgeBaseFeishuDoc",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateKnowledgeBaseFeishuDocResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseFeishuDoc(_ request: CreateKnowledgeBaseFeishuDocRequest) async throws -> CreateKnowledgeBaseFeishuDocResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createKnowledgeBaseFeishuDocWithOptions(request as! CreateKnowledgeBaseFeishuDocRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseFileWithOptions(_ request: CreateKnowledgeBaseFileRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateKnowledgeBaseFileResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileExt)) {
            body["fileExt"] = request.fileExt ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            body["fileName"] = request.fileName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePath)) {
            body["filePath"] = request.filePath ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePublicUrl)) {
            body["filePublicUrl"] = request.filePublicUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileRecordId)) {
            body["fileRecordId"] = request.fileRecordId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.knowledgeId)) {
            body["knowledgeId"] = request.knowledgeId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateKnowledgeBaseFile",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createKnowledgeBaseFile",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateKnowledgeBaseFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseFile(_ request: CreateKnowledgeBaseFileRequest) async throws -> CreateKnowledgeBaseFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createKnowledgeBaseFileWithOptions(request as! CreateKnowledgeBaseFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBasePublicUrlWithOptions(_ request: CreateKnowledgeBasePublicUrlRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateKnowledgeBasePublicUrlResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.originalUrl)) {
            body["originalUrl"] = request.originalUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateKnowledgeBasePublicUrl",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createKnowledgeBasePublicUrl",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateKnowledgeBasePublicUrlResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBasePublicUrl(_ request: CreateKnowledgeBasePublicUrlRequest) async throws -> CreateKnowledgeBasePublicUrlResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createKnowledgeBasePublicUrlWithOptions(request as! CreateKnowledgeBasePublicUrlRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseTextWithOptions(_ request: CreateKnowledgeBaseTextRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateKnowledgeBaseTextResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.knowledgeId)) {
            body["knowledgeId"] = request.knowledgeId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.textContent)) {
            body["textContent"] = request.textContent ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateKnowledgeBaseText",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createKnowledgeBaseText",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateKnowledgeBaseTextResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseText(_ request: CreateKnowledgeBaseTextRequest) async throws -> CreateKnowledgeBaseTextResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createKnowledgeBaseTextWithOptions(request as! CreateKnowledgeBaseTextRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseVoiceMeetingWithOptions(_ request: CreateKnowledgeBaseVoiceMeetingRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateKnowledgeBaseVoiceMeetingResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileUrl)) {
            body["fileUrl"] = request.fileUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateKnowledgeBaseVoiceMeeting",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createKnowledgeBaseVoiceMeeting",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateKnowledgeBaseVoiceMeetingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createKnowledgeBaseVoiceMeeting(_ request: CreateKnowledgeBaseVoiceMeetingRequest) async throws -> CreateKnowledgeBaseVoiceMeetingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createKnowledgeBaseVoiceMeetingWithOptions(request as! CreateKnowledgeBaseVoiceMeetingRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalAliDingChatWithOptions(_ tmpReq: CreatePersonalAliDingChatRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalAliDingChatResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreatePersonalAliDingChatShrinkRequest = CreatePersonalAliDingChatShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.updateFrequency)) {
            request.updateFrequencyShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.updateFrequency, "updateFrequency", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.chatId)) {
            body["chatId"] = request.chatId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.chatName)) {
            body["chatName"] = request.chatName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.historyStartTime)) {
            body["historyStartTime"] = request.historyStartTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.updateFrequencyShrink)) {
            body["updateFrequency"] = request.updateFrequencyShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalAliDingChat",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalAliDingChat",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalAliDingChatResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalAliDingChat(_ request: CreatePersonalAliDingChatRequest) async throws -> CreatePersonalAliDingChatResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalAliDingChatWithOptions(request as! CreatePersonalAliDingChatRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalAliDingMeetingWithOptions(_ request: CreatePersonalAliDingMeetingRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalAliDingMeetingResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shanjiUrl)) {
            body["shanjiUrl"] = request.shanjiUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalAliDingMeeting",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalAliDingMeeting",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalAliDingMeetingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalAliDingMeeting(_ request: CreatePersonalAliDingMeetingRequest) async throws -> CreatePersonalAliDingMeetingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalAliDingMeetingWithOptions(request as! CreatePersonalAliDingMeetingRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalAlidingDocWithOptions(_ request: CreatePersonalAlidingDocRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalAlidingDocResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePublicUrl)) {
            body["filePublicUrl"] = request.filePublicUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalAlidingDoc",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalAliDingDoc",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalAlidingDocResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalAlidingDoc(_ request: CreatePersonalAlidingDocRequest) async throws -> CreatePersonalAlidingDocResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalAlidingDocWithOptions(request as! CreatePersonalAlidingDocRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalAlidingKnowledgeBaseWithOptions(_ tmpReq: CreatePersonalAlidingKnowledgeBaseRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalAlidingKnowledgeBaseResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreatePersonalAlidingKnowledgeBaseShrinkRequest = CreatePersonalAlidingKnowledgeBaseShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectBindings)) {
            request.objectBindingsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectBindings, "objectBindings", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.syncConfig)) {
            request.syncConfigShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.syncConfig, "syncConfig", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.kbName)) {
            body["kbName"] = request.kbName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.kbUrl)) {
            body["kbUrl"] = request.kbUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectBindingsShrink)) {
            body["objectBindings"] = request.objectBindingsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.syncConfigShrink)) {
            body["syncConfig"] = request.syncConfigShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalAlidingKnowledgeBase",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalAliDingKnowledgeBase",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalAlidingKnowledgeBaseResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalAlidingKnowledgeBase(_ request: CreatePersonalAlidingKnowledgeBaseRequest) async throws -> CreatePersonalAlidingKnowledgeBaseResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalAlidingKnowledgeBaseWithOptions(request as! CreatePersonalAlidingKnowledgeBaseRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalDingtalkChatWithOptions(_ tmpReq: CreatePersonalDingtalkChatRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalDingtalkChatResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreatePersonalDingtalkChatShrinkRequest = CreatePersonalDingtalkChatShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.updateFrequency)) {
            request.updateFrequencyShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.updateFrequency, "updateFrequency", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.chatId)) {
            body["chatId"] = request.chatId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.chatName)) {
            body["chatName"] = request.chatName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.historyStartTime)) {
            body["historyStartTime"] = request.historyStartTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.updateFrequencyShrink)) {
            body["updateFrequency"] = request.updateFrequencyShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalDingtalkChat",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalDingtalkChat",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalDingtalkChatResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalDingtalkChat(_ request: CreatePersonalDingtalkChatRequest) async throws -> CreatePersonalDingtalkChatResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalDingtalkChatWithOptions(request as! CreatePersonalDingtalkChatRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalDingtalkMeetingWithOptions(_ request: CreatePersonalDingtalkMeetingRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalDingtalkMeetingResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.credentialId)) {
            body["credentialId"] = request.credentialId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.roomCode)) {
            body["roomCode"] = request.roomCode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalDingtalkMeeting",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalDingtalkMeeting",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalDingtalkMeetingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalDingtalkMeeting(_ request: CreatePersonalDingtalkMeetingRequest) async throws -> CreatePersonalDingtalkMeetingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalDingtalkMeetingWithOptions(request as! CreatePersonalDingtalkMeetingRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalDingtalkMinutesWithOptions(_ request: CreatePersonalDingtalkMinutesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalDingtalkMinutesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shanjiUrl)) {
            body["shanjiUrl"] = request.shanjiUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalDingtalkMinutes",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalDingtalkMinutes",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalDingtalkMinutesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalDingtalkMinutes(_ request: CreatePersonalDingtalkMinutesRequest) async throws -> CreatePersonalDingtalkMinutesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalDingtalkMinutesWithOptions(request as! CreatePersonalDingtalkMinutesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalDirectoryWithOptions(_ request: CreatePersonalDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalDirectoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentDirectoryId)) {
            body["parentDirectoryId"] = request.parentDirectoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalDirectory(_ request: CreatePersonalDirectoryRequest) async throws -> CreatePersonalDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalDirectoryWithOptions(request as! CreatePersonalDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalFeishuChatWithOptions(_ tmpReq: CreatePersonalFeishuChatRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalFeishuChatResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreatePersonalFeishuChatShrinkRequest = CreatePersonalFeishuChatShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.updateFrequency)) {
            request.updateFrequencyShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.updateFrequency, "updateFrequency", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.chatId)) {
            body["chatId"] = request.chatId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.historyStartTime)) {
            body["historyStartTime"] = request.historyStartTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.updateFrequencyShrink)) {
            body["updateFrequency"] = request.updateFrequencyShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalFeishuChat",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalFeishuChat",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalFeishuChatResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalFeishuChat(_ request: CreatePersonalFeishuChatRequest) async throws -> CreatePersonalFeishuChatResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalFeishuChatWithOptions(request as! CreatePersonalFeishuChatRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalFeishuDocWithOptions(_ tmpReq: CreatePersonalFeishuDocRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalFeishuDocResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreatePersonalFeishuDocShrinkRequest = CreatePersonalFeishuDocShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectBindings)) {
            request.objectBindingsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectBindings, "objectBindings", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.syncConfig)) {
            request.syncConfigShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.syncConfig, "syncConfig", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.docUrl)) {
            body["docUrl"] = request.docUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectBindingsShrink)) {
            body["objectBindings"] = request.objectBindingsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.syncConfigShrink)) {
            body["syncConfig"] = request.syncConfigShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalFeishuDoc",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalFeishuDoc",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalFeishuDocResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalFeishuDoc(_ request: CreatePersonalFeishuDocRequest) async throws -> CreatePersonalFeishuDocResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalFeishuDocWithOptions(request as! CreatePersonalFeishuDocRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalFeishuMinuteWithOptions(_ request: CreatePersonalFeishuMinuteRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalFeishuMinuteResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.credentialId)) {
            body["credentialId"] = request.credentialId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.minuteToken)) {
            body["minuteToken"] = request.minuteToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalFeishuMinute",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalFeishuMinute",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalFeishuMinuteResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalFeishuMinute(_ request: CreatePersonalFeishuMinuteRequest) async throws -> CreatePersonalFeishuMinuteResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalFeishuMinuteWithOptions(request as! CreatePersonalFeishuMinuteRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalFileWithOptions(_ request: CreatePersonalFileRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalFileResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileExt)) {
            body["fileExt"] = request.fileExt ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            body["fileName"] = request.fileName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePath)) {
            body["filePath"] = request.filePath ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePublicUrl)) {
            body["filePublicUrl"] = request.filePublicUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileRecordId)) {
            body["fileRecordId"] = request.fileRecordId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalFile",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalFile",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalFile(_ request: CreatePersonalFileRequest) async throws -> CreatePersonalFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalFileWithOptions(request as! CreatePersonalFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalPublicUrlWithOptions(_ request: CreatePersonalPublicUrlRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalPublicUrlResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.notes)) {
            body["notes"] = request.notes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.originalUrl)) {
            body["originalUrl"] = request.originalUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalPublicUrl",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalPublicUrl",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalPublicUrlResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalPublicUrl(_ request: CreatePersonalPublicUrlRequest) async throws -> CreatePersonalPublicUrlResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalPublicUrlWithOptions(request as! CreatePersonalPublicUrlRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalTextWithOptions(_ request: CreatePersonalTextRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalTextResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.textContent)) {
            body["textContent"] = request.textContent ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalText",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalText",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalTextResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalText(_ request: CreatePersonalTextRequest) async throws -> CreatePersonalTextResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createPersonalTextWithOptions(request as! CreatePersonalTextRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalVoiceMeetingWithOptions(_ request: CreatePersonalVoiceMeetingRequest, _ headers: CreatePersonalVoiceMeetingHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> CreatePersonalVoiceMeetingResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileUrl)) {
            body["fileUrl"] = request.fileUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.requestId)) {
            realHeaders["requestId"] = TeaUtils.Client.toJSONString(headers.requestId);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreatePersonalVoiceMeeting",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createPersonalVoiceMeeting",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreatePersonalVoiceMeetingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createPersonalVoiceMeeting(_ request: CreatePersonalVoiceMeetingRequest) async throws -> CreatePersonalVoiceMeetingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: CreatePersonalVoiceMeetingHeaders = CreatePersonalVoiceMeetingHeaders([:])
        return try await createPersonalVoiceMeetingWithOptions(request as! CreatePersonalVoiceMeetingRequest, headers as! CreatePersonalVoiceMeetingHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createScheduledTaskWithOptions(_ tmpReq: CreateScheduledTaskRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateScheduledTaskResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateScheduledTaskShrinkRequest = CreateScheduledTaskShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.description_)) {
            request.descriptionShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.description_, "description", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.digitalEmployeeName)) {
            request.digitalEmployeeNameShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.digitalEmployeeName, "digitalEmployeeName", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.segments)) {
            request.segmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.segments, "segments", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.taskDetail)) {
            request.taskDetailShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.taskDetail, "taskDetail", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.triggerConfig)) {
            request.triggerConfigShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.triggerConfig, "triggerConfig", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.visibleMemberUserIds)) {
            request.visibleMemberUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.visibleMemberUserIds, "visibleMemberUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.autoPreference)) {
            body["autoPreference"] = request.autoPreference ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.descriptionShrink)) {
            body["description"] = request.descriptionShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.digitalEmployeeNameShrink)) {
            body["digitalEmployeeName"] = request.digitalEmployeeNameShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.isOpen)) {
            body["isOpen"] = request.isOpen!;
        }
        if (!TeaUtils.Client.isUnset(request.model)) {
            body["model"] = request.model ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.outputMode)) {
            body["outputMode"] = request.outputMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.segmentsShrink)) {
            body["segments"] = request.segmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskDetailShrink)) {
            body["taskDetail"] = request.taskDetailShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.triggerConfigShrink)) {
            body["triggerConfig"] = request.triggerConfigShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visibility)) {
            body["visibility"] = request.visibility ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visibleMemberUserIdsShrink)) {
            body["visibleMemberUserIds"] = request.visibleMemberUserIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateScheduledTask",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createScheduledTask",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateScheduledTaskResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createScheduledTask(_ request: CreateScheduledTaskRequest) async throws -> CreateScheduledTaskResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createScheduledTaskWithOptions(request as! CreateScheduledTaskRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSessionScanMessageWithOptions(_ tmpReq: CreateSessionScanMessageRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateSessionScanMessageResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateSessionScanMessageShrinkRequest = CreateSessionScanMessageShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.referenceFileIds)) {
            request.referenceFileIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.referenceFileIds, "referenceFileIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.segments)) {
            request.segmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.segments, "segments", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.skillCodes)) {
            request.skillCodesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.skillCodes, "skillCodes", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.confirmationTurnId)) {
            body["confirmationTurnId"] = request.confirmationTurnId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.referenceFileIdsShrink)) {
            body["referenceFileIds"] = request.referenceFileIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.requestKey)) {
            body["requestKey"] = request.requestKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.segmentsShrink)) {
            body["segments"] = request.segmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.skillCodesShrink)) {
            body["skillCodes"] = request.skillCodesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetSkillCode)) {
            body["targetSkillCode"] = request.targetSkillCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskKey)) {
            body["taskKey"] = request.taskKey ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateSessionScanMessage",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createSessionScanMessage",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateSessionScanMessageResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSessionScanMessage(_ request: CreateSessionScanMessageRequest) async throws -> CreateSessionScanMessageResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createSessionScanMessageWithOptions(request as! CreateSessionScanMessageRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSessionScanTaskWithOptions(_ tmpReq: CreateSessionScanTaskRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateSessionScanTaskResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateSessionScanTaskShrinkRequest = CreateSessionScanTaskShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.agents)) {
            request.agentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.agents, "agents", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.analysis)) {
            request.analysisShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.analysis, "analysis", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.fixedWindow)) {
            request.fixedWindowShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.fixedWindow, "fixedWindow", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.schedule)) {
            request.scheduleShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.schedule, "schedule", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.scope)) {
            request.scopeShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.scope, "scope", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentsShrink)) {
            body["agents"] = request.agentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.allPositions)) {
            body["allPositions"] = request.allPositions!;
        }
        if (!TeaUtils.Client.isUnset(request.analysisShrink)) {
            body["analysis"] = request.analysisShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.analysisType)) {
            body["analysisType"] = request.analysisType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.executionMode)) {
            body["executionMode"] = request.executionMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fixedWindowShrink)) {
            body["fixedWindow"] = request.fixedWindowShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includeCollaboration)) {
            body["includeCollaboration"] = request.includeCollaboration!;
        }
        if (!TeaUtils.Client.isUnset(request.maxRetryCount)) {
            body["maxRetryCount"] = request.maxRetryCount!;
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.requestKey)) {
            body["requestKey"] = request.requestKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scheduleShrink)) {
            body["schedule"] = request.scheduleShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scopeShrink)) {
            body["scope"] = request.scopeShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.startImmediately)) {
            body["startImmediately"] = request.startImmediately!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateSessionScanTask",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createSessionScanTask",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateSessionScanTaskResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createSessionScanTask(_ request: CreateSessionScanTaskRequest) async throws -> CreateSessionScanTaskResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createSessionScanTaskWithOptions(request as! CreateSessionScanTaskRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createTenantDirectoryWithOptions(_ tmpReq: CreateTenantDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateTenantDirectoryResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateTenantDirectoryShrinkRequest = CreateTenantDirectoryShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.operatingObjectNames)) {
            request.operatingObjectNamesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.operatingObjectNames, "operatingObjectNames", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.changeRecordEnabled)) {
            body["changeRecordEnabled"] = request.changeRecordEnabled!;
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ooVisibilityMode)) {
            body["ooVisibilityMode"] = request.ooVisibilityMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectNamesShrink)) {
            body["operatingObjectNames"] = request.operatingObjectNamesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentId)) {
            body["parentId"] = request.parentId!;
        }
        if (!TeaUtils.Client.isUnset(request.path)) {
            body["path"] = request.path ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateTenantDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createTenantDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateTenantDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createTenantDirectory(_ request: CreateTenantDirectoryRequest) async throws -> CreateTenantDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createTenantDirectoryWithOptions(request as! CreateTenantDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createTodoWithOptions(_ tmpReq: CreateTodoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateTodoResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateTodoShrinkRequest = CreateTodoShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.assigneeUserIds)) {
            request.assigneeUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.assigneeUserIds, "assigneeUserIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.questions)) {
            request.questionsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.questions, "questions", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.sourceContext)) {
            request.sourceContextShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceContext, "sourceContext", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.assigneeUserIdsShrink)) {
            body["assigneeUserIds"] = request.assigneeUserIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.priority)) {
            body["priority"] = request.priority ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.questionsShrink)) {
            body["questions"] = request.questionsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceContextShrink)) {
            body["sourceContext"] = request.sourceContextShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceType)) {
            body["sourceType"] = request.sourceType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            body["title"] = request.title ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateTodo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createTodo",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateTodoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createTodo(_ request: CreateTodoRequest) async throws -> CreateTodoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createTodoWithOptions(request as! CreateTodoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createUserWithOptions(_ tmpReq: CreateUserRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateUserResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateUserShrinkRequest = CreateUserShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.roleCodes)) {
            request.roleCodesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.roleCodes, "roleCodes", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.displayName)) {
            body["displayName"] = request.displayName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.passwordEncrypted)) {
            body["passwordEncrypted"] = request.passwordEncrypted ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.roleCodesShrink)) {
            body["roleCodes"] = request.roleCodesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ssoProvider)) {
            body["ssoProvider"] = request.ssoProvider ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.wnAccountId)) {
            body["wnAccountId"] = request.wnAccountId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateUser",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createUser",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateUserResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createUser(_ request: CreateUserRequest) async throws -> CreateUserResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createUserWithOptions(request as! CreateUserRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createUserGroupWithOptions(_ request: CreateUserGroupRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateUserGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentId)) {
            body["parentId"] = request.parentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupName)) {
            body["userGroupName"] = request.userGroupName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateUserGroup",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createUserGroup",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateUserGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createUserGroup(_ request: CreateUserGroupRequest) async throws -> CreateUserGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createUserGroupWithOptions(request as! CreateUserGroupRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createUserWithGroupsWithOptions(_ tmpReq: CreateUserWithGroupsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateUserWithGroupsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateUserWithGroupsShrinkRequest = CreateUserWithGroupsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.roleCodes)) {
            request.roleCodesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.roleCodes, "roleCodes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userGroupIds)) {
            request.userGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userGroupIds, "userGroupIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.displayName)) {
            body["displayName"] = request.displayName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.passwordEncrypted)) {
            body["passwordEncrypted"] = request.passwordEncrypted ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.roleCodesShrink)) {
            body["roleCodes"] = request.roleCodesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupIdsShrink)) {
            body["userGroupIds"] = request.userGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.wnAccountId)) {
            body["wnAccountId"] = request.wnAccountId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateUserWithGroups",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createUserWithGroups",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateUserWithGroupsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createUserWithGroups(_ request: CreateUserWithGroupsRequest) async throws -> CreateUserWithGroupsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createUserWithGroupsWithOptions(request as! CreateUserWithGroupsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createWorkItemWithOptions(_ tmpReq: CreateWorkItemRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateWorkItemResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateWorkItemShrinkRequest = CreateWorkItemShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.attachments)) {
            request.attachmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.attachments, "attachments", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.collaboratorUserIds)) {
            request.collaboratorUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.collaboratorUserIds, "collaboratorUserIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.workflowTemplateIds)) {
            request.workflowTemplateIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.workflowTemplateIds, "workflowTemplateIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.acceptanceCriteria)) {
            body["acceptanceCriteria"] = request.acceptanceCriteria ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.attachmentsShrink)) {
            body["attachments"] = request.attachmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaboratorUserIdsShrink)) {
            body["collaboratorUserIds"] = request.collaboratorUserIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.conversationId)) {
            body["conversationId"] = request.conversationId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemType)) {
            body["itemType"] = request.itemType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ownerUserId)) {
            body["ownerUserId"] = request.ownerUserId!;
        }
        if (!TeaUtils.Client.isUnset(request.priority)) {
            body["priority"] = request.priority ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            body["title"] = request.title ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workflowTemplateIdsShrink)) {
            body["workflowTemplateIds"] = request.workflowTemplateIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateWorkItem",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createWorkItem",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateWorkItemResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createWorkItem(_ request: CreateWorkItemRequest) async throws -> CreateWorkItemResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createWorkItemWithOptions(request as! CreateWorkItemRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createWorkflowInstanceWithOptions(_ tmpReq: CreateWorkflowInstanceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateWorkflowInstanceResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateWorkflowInstanceShrinkRequest = CreateWorkflowInstanceShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.variables)) {
            request.variablesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.variables, "variables", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.acceptanceCriteria)) {
            body["acceptanceCriteria"] = request.acceptanceCriteria ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.businessId)) {
            body["businessId"] = request.businessId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.initiator)) {
            body["initiator"] = request.initiator ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.priority)) {
            body["priority"] = request.priority ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            body["title"] = request.title ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.variablesShrink)) {
            body["variables"] = request.variablesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateWorkflowInstance",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createWorkflowInstance",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateWorkflowInstanceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createWorkflowInstance(_ request: CreateWorkflowInstanceRequest) async throws -> CreateWorkflowInstanceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createWorkflowInstanceWithOptions(request as! CreateWorkflowInstanceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createWorkflowTemplateWithOptions(_ tmpReq: CreateWorkflowTemplateRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateWorkflowTemplateResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CreateWorkflowTemplateShrinkRequest = CreateWorkflowTemplateShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.definition)) {
            request.definitionShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.definition, "definition", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.action)) {
            body["action"] = request.action ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.definitionShrink)) {
            body["definition"] = request.definitionShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateWorkflowTemplate",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createWorkflowTemplate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateWorkflowTemplateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createWorkflowTemplate(_ request: CreateWorkflowTemplateRequest) async throws -> CreateWorkflowTemplateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createWorkflowTemplateWithOptions(request as! CreateWorkflowTemplateRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createWorkflowTemplateDraftVersionWithOptions(_ request: CreateWorkflowTemplateDraftVersionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> CreateWorkflowTemplateDraftVersionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.version)) {
            body["version"] = request.version ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CreateWorkflowTemplateDraftVersion",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/createWorkflowTemplateDraftVersion",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CreateWorkflowTemplateDraftVersionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func createWorkflowTemplateDraftVersion(_ request: CreateWorkflowTemplateDraftVersionRequest) async throws -> CreateWorkflowTemplateDraftVersionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await createWorkflowTemplateDraftVersionWithOptions(request as! CreateWorkflowTemplateDraftVersionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteAgentWithOptions(_ request: DeleteAgentRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteAgentResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentId)) {
            body["agentId"] = request.agentId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteAgent",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteAgent",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteAgentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteAgent(_ request: DeleteAgentRequest) async throws -> DeleteAgentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteAgentWithOptions(request as! DeleteAgentRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteAgentSessionWithOptions(_ request: DeleteAgentSessionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteAgentSessionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appId)) {
            body["appId"] = request.appId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.env)) {
            body["env"] = request.env ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteAgentSession",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteAgentSession",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteAgentSessionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteAgentSession(_ request: DeleteAgentSessionRequest) async throws -> DeleteAgentSessionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteAgentSessionWithOptions(request as! DeleteAgentSessionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteAppResourcePermissionsWithOptions(_ tmpReq: DeleteAppResourcePermissionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteAppResourcePermissionsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: DeleteAppResourcePermissionsShrinkRequest = DeleteAppResourcePermissionsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.items)) {
            request.itemsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.items, "items", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.itemsShrink)) {
            body["items"] = request.itemsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceTenantId)) {
            body["resourceTenantId"] = request.resourceTenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteAppResourcePermissions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteAppResourcePermissions",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteAppResourcePermissionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteAppResourcePermissions(_ request: DeleteAppResourcePermissionsRequest) async throws -> DeleteAppResourcePermissionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteAppResourcePermissionsWithOptions(request as! DeleteAppResourcePermissionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteChatSessionWithOptions(_ request: DeleteChatSessionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteChatSessionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            query["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteChatSession",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteChatSession",
            "method": "DELETE",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteChatSessionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteChatSession(_ request: DeleteChatSessionRequest) async throws -> DeleteChatSessionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteChatSessionWithOptions(request as! DeleteChatSessionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSourceWithOptions(_ request: DeleteSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteSource(_ request: DeleteSourceRequest) async throws -> DeleteSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteSourceWithOptions(request as! DeleteSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteTenantDirectoryWithOptions(_ request: DeleteTenantDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteTenantDirectoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.deleteMode)) {
            body["deleteMode"] = request.deleteMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteTenantDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteTenantDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteTenantDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteTenantDirectory(_ request: DeleteTenantDirectoryRequest) async throws -> DeleteTenantDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteTenantDirectoryWithOptions(request as! DeleteTenantDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteWorkItemWithOptions(_ request: DeleteWorkItemRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteWorkItemResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteWorkItem",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteWorkItem",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteWorkItemResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteWorkItem(_ request: DeleteWorkItemRequest) async throws -> DeleteWorkItemResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteWorkItemWithOptions(request as! DeleteWorkItemRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteWorkflowTemplateWithOptions(_ request: DeleteWorkflowTemplateRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteWorkflowTemplateResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteWorkflowTemplate",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteWorkflowTemplate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteWorkflowTemplateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteWorkflowTemplate(_ request: DeleteWorkflowTemplateRequest) async throws -> DeleteWorkflowTemplateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteWorkflowTemplateWithOptions(request as! DeleteWorkflowTemplateRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteWorkflowTemplateVersionWithOptions(_ request: DeleteWorkflowTemplateVersionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteWorkflowTemplateVersionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.version)) {
            body["version"] = request.version ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteWorkflowTemplateVersion",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/deleteWorkflowTemplateVersion",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteWorkflowTemplateVersionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteWorkflowTemplateVersion(_ request: DeleteWorkflowTemplateVersionRequest) async throws -> DeleteWorkflowTemplateVersionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await deleteWorkflowTemplateVersionWithOptions(request as! DeleteWorkflowTemplateVersionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func disableConversationShareWithOptions(_ request: DisableConversationShareRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DisableConversationShareResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DisableConversationShare",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/disableConversationShare",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DisableConversationShareResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func disableConversationShare(_ request: DisableConversationShareRequest) async throws -> DisableConversationShareResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await disableConversationShareWithOptions(request as! DisableConversationShareRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func disableOutputItemShareWithOptions(_ request: DisableOutputItemShareRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DisableOutputItemShareResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.outputItemId)) {
            body["outputItemId"] = request.outputItemId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.outputItemName)) {
            body["outputItemName"] = request.outputItemName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DisableOutputItemShare",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/disableOutputItemShare",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DisableOutputItemShareResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func disableOutputItemShare(_ request: DisableOutputItemShareRequest) async throws -> DisableOutputItemShareResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await disableOutputItemShareWithOptions(request as! DisableOutputItemShareRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func disableTokenWithOptions(_ request: DisableTokenRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> DisableTokenResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            body["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DisableToken",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/disableToken",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DisableTokenResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func disableToken(_ request: DisableTokenRequest) async throws -> DisableTokenResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await disableTokenWithOptions(request as! DisableTokenRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func enableConversationShareWithOptions(_ tmpReq: EnableConversationShareRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> EnableConversationShareResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: EnableConversationShareShrinkRequest = EnableConversationShareShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.shareUserGroupIds)) {
            request.shareUserGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.shareUserGroupIds, "shareUserGroupIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.shareUserIds)) {
            request.shareUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.shareUserIds, "shareUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareAccessType)) {
            body["shareAccessType"] = request.shareAccessType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareUserGroupIdsShrink)) {
            body["shareUserGroupIds"] = request.shareUserGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareUserIdsShrink)) {
            body["shareUserIds"] = request.shareUserIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "EnableConversationShare",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/enableConversationShare",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(EnableConversationShareResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func enableConversationShare(_ request: EnableConversationShareRequest) async throws -> EnableConversationShareResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await enableConversationShareWithOptions(request as! EnableConversationShareRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func enableOutputItemShareWithOptions(_ tmpReq: EnableOutputItemShareRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> EnableOutputItemShareResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: EnableOutputItemShareShrinkRequest = EnableOutputItemShareShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.shareUserGroupIds)) {
            request.shareUserGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.shareUserGroupIds, "shareUserGroupIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.shareUserIds)) {
            request.shareUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.shareUserIds, "shareUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.outputItemId)) {
            body["outputItemId"] = request.outputItemId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.outputItemName)) {
            body["outputItemName"] = request.outputItemName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareAccessType)) {
            body["shareAccessType"] = request.shareAccessType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareUserGroupIdsShrink)) {
            body["shareUserGroupIds"] = request.shareUserGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareUserIdsShrink)) {
            body["shareUserIds"] = request.shareUserIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "EnableOutputItemShare",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/enableOutputItemShare",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(EnableOutputItemShareResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func enableOutputItemShare(_ request: EnableOutputItemShareRequest) async throws -> EnableOutputItemShareResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await enableOutputItemShareWithOptions(request as! EnableOutputItemShareRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func enableTokenWithOptions(_ request: EnableTokenRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> EnableTokenResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            body["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "EnableToken",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/enableToken",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(EnableTokenResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func enableToken(_ request: EnableTokenRequest) async throws -> EnableTokenResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await enableTokenWithOptions(request as! EnableTokenRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func executeScheduledTaskWithOptions(_ request: ExecuteScheduledTaskRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ExecuteScheduledTaskResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            body["taskId"] = request.taskId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ExecuteScheduledTask",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/executeScheduledTask",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ExecuteScheduledTaskResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func executeScheduledTask(_ request: ExecuteScheduledTaskRequest) async throws -> ExecuteScheduledTaskResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await executeScheduledTaskWithOptions(request as! ExecuteScheduledTaskRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func exportWorkflowTemplateWithOptions(_ request: ExportWorkflowTemplateRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ExportWorkflowTemplateResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.version)) {
            body["version"] = request.version ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ExportWorkflowTemplate",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/exportWorkflowTemplate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ExportWorkflowTemplateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func exportWorkflowTemplate(_ request: ExportWorkflowTemplateRequest) async throws -> ExportWorkflowTemplateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await exportWorkflowTemplateWithOptions(request as! ExportWorkflowTemplateRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generateWorkflowTemplateDraftWithOptions(_ tmpReq: GenerateWorkflowTemplateDraftRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GenerateWorkflowTemplateDraftResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: GenerateWorkflowTemplateDraftShrinkRequest = GenerateWorkflowTemplateDraftShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.previousDraft)) {
            request.previousDraftShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.previousDraft, "previousDraft", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.previousDraftShrink)) {
            body["previousDraft"] = request.previousDraftShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.requirement)) {
            body["requirement"] = request.requirement ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GenerateWorkflowTemplateDraft",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/generateWorkflowTemplateDraft",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GenerateWorkflowTemplateDraftResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generateWorkflowTemplateDraft(_ request: GenerateWorkflowTemplateDraftRequest) async throws -> GenerateWorkflowTemplateDraftResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await generateWorkflowTemplateDraftWithOptions(request as! GenerateWorkflowTemplateDraftRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAgentWithOptions(_ request: GetAgentRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetAgentResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentId)) {
            body["agentId"] = request.agentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetAgent",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getAgent",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetAgentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAgent(_ request: GetAgentRequest) async throws -> GetAgentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getAgentWithOptions(request as! GetAgentRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAgentWorkLogWithOptions(_ request: GetAgentWorkLogRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetAgentWorkLogResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.nodeId)) {
            body["nodeId"] = request.nodeId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetAgentWorkLog",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getAgentWorkLog",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetAgentWorkLogResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAgentWorkLog(_ request: GetAgentWorkLogRequest) async throws -> GetAgentWorkLogResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getAgentWorkLogWithOptions(request as! GetAgentWorkLogRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAliDingMinutesContentWithOptions(_ request: GetAliDingMinutesContentRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetAliDingMinutesContentResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.minutesId)) {
            body["minutesId"] = request.minutesId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetAliDingMinutesContent",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getAliDingMinutesContent",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetAliDingMinutesContentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getAliDingMinutesContent(_ request: GetAliDingMinutesContentRequest) async throws -> GetAliDingMinutesContentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getAliDingMinutesContentWithOptions(request as! GetAliDingMinutesContentRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getChatSessionWithOptions(_ request: GetChatSessionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetChatSessionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.limit)) {
            query["limit"] = request.limit!;
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            query["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetChatSession",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getChatSession",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetChatSessionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getChatSession(_ request: GetChatSessionRequest) async throws -> GetChatSessionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getChatSessionWithOptions(request as! GetChatSessionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCollaborationGroupWithOptions(_ request: GetCollaborationGroupRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCollaborationGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCollaborationGroup",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getCollaborationGroup",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCollaborationGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCollaborationGroup(_ request: GetCollaborationGroupRequest) async throws -> GetCollaborationGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getCollaborationGroupWithOptions(request as! GetCollaborationGroupRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCollaborationGroupBusinessScopeOptionsWithOptions(_ tmpReq: GetCollaborationGroupBusinessScopeOptionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCollaborationGroupBusinessScopeOptionsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: GetCollaborationGroupBusinessScopeOptionsShrinkRequest = GetCollaborationGroupBusinessScopeOptionsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.directRelations)) {
            request.directRelationsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.directRelations, "directRelations", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.coreObjectType)) {
            body["coreObjectType"] = request.coreObjectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directRelationsShrink)) {
            body["directRelations"] = request.directRelationsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includeAttributeOptions)) {
            body["includeAttributeOptions"] = request.includeAttributeOptions!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCollaborationGroupBusinessScopeOptions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getCollaborationGroupBusinessScopeOptions",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCollaborationGroupBusinessScopeOptionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCollaborationGroupBusinessScopeOptions(_ request: GetCollaborationGroupBusinessScopeOptionsRequest) async throws -> GetCollaborationGroupBusinessScopeOptionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getCollaborationGroupBusinessScopeOptionsWithOptions(request as! GetCollaborationGroupBusinessScopeOptionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCollaborationGroupOutputItemPreviewWithOptions(_ request: GetCollaborationGroupOutputItemPreviewRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCollaborationGroupOutputItemPreviewResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemId)) {
            body["itemId"] = request.itemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCollaborationGroupOutputItemPreview",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getCollaborationGroupOutputItemPreview",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCollaborationGroupOutputItemPreviewResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCollaborationGroupOutputItemPreview(_ request: GetCollaborationGroupOutputItemPreviewRequest) async throws -> GetCollaborationGroupOutputItemPreviewResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getCollaborationGroupOutputItemPreviewWithOptions(request as! GetCollaborationGroupOutputItemPreviewRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGraphDraftAssembledWithOptions(_ request: GetGraphDraftAssembledRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetGraphDraftAssembledResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetGraphDraftAssembled",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getGraphDraftAssembled",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetGraphDraftAssembledResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGraphDraftAssembled(_ request: GetGraphDraftAssembledRequest) async throws -> GetGraphDraftAssembledResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getGraphDraftAssembledWithOptions(request as! GetGraphDraftAssembledRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGraphSchemaWithOptions(_ request: GetGraphSchemaRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetGraphSchemaResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetGraphSchema",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getGraphSchema",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetGraphSchemaResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGraphSchema(_ request: GetGraphSchemaRequest) async throws -> GetGraphSchemaResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getGraphSchemaWithOptions(request as! GetGraphSchemaRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGraphSchemaDetailWithOptions(_ request: GetGraphSchemaDetailRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetGraphSchemaDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetGraphSchemaDetail",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getGraphSchemaDetail",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetGraphSchemaDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGraphSchemaDetail(_ request: GetGraphSchemaDetailRequest) async throws -> GetGraphSchemaDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getGraphSchemaDetailWithOptions(request as! GetGraphSchemaDetailRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGroupSourceWithOptions(_ request: GetGroupSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetGroupSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetGroupSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getGroupSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetGroupSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getGroupSource(_ request: GetGroupSourceRequest) async throws -> GetGroupSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getGroupSourceWithOptions(request as! GetGroupSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getInstanceExpireTimeWithOptions(_ request: GetInstanceExpireTimeRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetInstanceExpireTimeResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetInstanceExpireTime",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getInstanceExpireTime",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetInstanceExpireTimeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getInstanceExpireTime(_ request: GetInstanceExpireTimeRequest) async throws -> GetInstanceExpireTimeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getInstanceExpireTimeWithOptions(request as! GetInstanceExpireTimeRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getKnowledgeBaseConfigurationWithOptions(_ request: GetKnowledgeBaseConfigurationRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetKnowledgeBaseConfigurationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetKnowledgeBaseConfiguration",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getKnowledgeBaseConfiguration",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetKnowledgeBaseConfigurationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getKnowledgeBaseConfiguration(_ request: GetKnowledgeBaseConfigurationRequest) async throws -> GetKnowledgeBaseConfigurationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getKnowledgeBaseConfigurationWithOptions(request as! GetKnowledgeBaseConfigurationRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getKnowledgeBaseSmartIndexConfigurationWithOptions(_ request: GetKnowledgeBaseSmartIndexConfigurationRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetKnowledgeBaseSmartIndexConfigurationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetKnowledgeBaseSmartIndexConfiguration",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getKnowledgeBaseSmartIndexConfiguration",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetKnowledgeBaseSmartIndexConfigurationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getKnowledgeBaseSmartIndexConfiguration(_ request: GetKnowledgeBaseSmartIndexConfigurationRequest) async throws -> GetKnowledgeBaseSmartIndexConfigurationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getKnowledgeBaseSmartIndexConfigurationWithOptions(request as! GetKnowledgeBaseSmartIndexConfigurationRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getKnowledgeBaseSourceWithOptions(_ request: GetKnowledgeBaseSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetKnowledgeBaseSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetKnowledgeBaseSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getKnowledgeBaseSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetKnowledgeBaseSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getKnowledgeBaseSource(_ request: GetKnowledgeBaseSourceRequest) async throws -> GetKnowledgeBaseSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getKnowledgeBaseSourceWithOptions(request as! GetKnowledgeBaseSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getMemoryAutoExtractionSwitchWithOptions(_ request: GetMemoryAutoExtractionSwitchRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetMemoryAutoExtractionSwitchResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ownerType)) {
            body["ownerType"] = request.ownerType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetMemoryAutoExtractionSwitch",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getMemoryAutoExtractionSwitch",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetMemoryAutoExtractionSwitchResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getMemoryAutoExtractionSwitch(_ request: GetMemoryAutoExtractionSwitchRequest) async throws -> GetMemoryAutoExtractionSwitchResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getMemoryAutoExtractionSwitchWithOptions(request as! GetMemoryAutoExtractionSwitchRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getMemoryDetailWithOptions(_ request: GetMemoryDetailRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetMemoryDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ownerType)) {
            body["ownerType"] = request.ownerType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetMemoryDetail",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getMemoryDetail",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetMemoryDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getMemoryDetail(_ request: GetMemoryDetailRequest) async throws -> GetMemoryDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getMemoryDetailWithOptions(request as! GetMemoryDetailRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getNodeDetailWithOptions(_ request: GetNodeDetailRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetNodeDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nodeId)) {
            body["nodeId"] = request.nodeId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetNodeDetail",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getNodeDetail",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetNodeDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getNodeDetail(_ request: GetNodeDetailRequest) async throws -> GetNodeDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getNodeDetailWithOptions(request as! GetNodeDetailRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskConversationRecordsWithOptions(_ request: GetScheduledTaskConversationRecordsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetScheduledTaskConversationRecordsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.initiatorUserId)) {
            query["initiatorUserId"] = request.initiatorUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            query["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.status)) {
            query["status"] = request.status ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            query["taskId"] = request.taskId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetScheduledTaskConversationRecords",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getScheduledTaskConversationRecords",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetScheduledTaskConversationRecordsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskConversationRecords(_ request: GetScheduledTaskConversationRecordsRequest) async throws -> GetScheduledTaskConversationRecordsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getScheduledTaskConversationRecordsWithOptions(request as! GetScheduledTaskConversationRecordsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskExecutionDetailWithOptions(_ request: GetScheduledTaskExecutionDetailRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetScheduledTaskExecutionDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.executionId)) {
            query["executionId"] = request.executionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetScheduledTaskExecutionDetail",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getScheduledTaskExecutionDetail",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetScheduledTaskExecutionDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskExecutionDetail(_ request: GetScheduledTaskExecutionDetailRequest) async throws -> GetScheduledTaskExecutionDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getScheduledTaskExecutionDetailWithOptions(request as! GetScheduledTaskExecutionDetailRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskExecutionRecordsWithOptions(_ request: GetScheduledTaskExecutionRecordsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetScheduledTaskExecutionRecordsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            query["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.initiatorUserId)) {
            query["initiatorUserId"] = request.initiatorUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            query["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.status)) {
            query["status"] = request.status ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            query["taskId"] = request.taskId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetScheduledTaskExecutionRecords",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getScheduledTaskExecutionRecords",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetScheduledTaskExecutionRecordsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskExecutionRecords(_ request: GetScheduledTaskExecutionRecordsRequest) async throws -> GetScheduledTaskExecutionRecordsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getScheduledTaskExecutionRecordsWithOptions(request as! GetScheduledTaskExecutionRecordsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskPushOptionsWithOptions(_ request: GetScheduledTaskPushOptionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetScheduledTaskPushOptionsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.digitalEmployeeName)) {
            body["digitalEmployeeName"] = request.digitalEmployeeName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetScheduledTaskPushOptions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getScheduledTaskPushOptions",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetScheduledTaskPushOptionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskPushOptions(_ request: GetScheduledTaskPushOptionsRequest) async throws -> GetScheduledTaskPushOptionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getScheduledTaskPushOptionsWithOptions(request as! GetScheduledTaskPushOptionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskUnderstandDetailWithOptions(_ tmpReq: GetScheduledTaskUnderstandDetailRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetScheduledTaskUnderstandDetailResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: GetScheduledTaskUnderstandDetailShrinkRequest = GetScheduledTaskUnderstandDetailShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.digitalEmployeeName)) {
            request.digitalEmployeeNameShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.digitalEmployeeName, "digitalEmployeeName", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.segments)) {
            request.segmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.segments, "segments", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            query["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.digitalEmployeeNameShrink)) {
            query["digitalEmployeeName"] = request.digitalEmployeeNameShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.segmentsShrink)) {
            query["segments"] = request.segmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userInput)) {
            query["userInput"] = request.userInput ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetScheduledTaskUnderstandDetail",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getScheduledTaskUnderstandDetail",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetScheduledTaskUnderstandDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getScheduledTaskUnderstandDetail(_ request: GetScheduledTaskUnderstandDetailRequest) async throws -> GetScheduledTaskUnderstandDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getScheduledTaskUnderstandDetailWithOptions(request as! GetScheduledTaskUnderstandDetailRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSessionScanExecutionWithOptions(_ request: GetSessionScanExecutionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSessionScanExecutionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskKey)) {
            query["taskKey"] = request.taskKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSessionScanExecution",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getSessionScanExecution",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSessionScanExecutionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSessionScanExecution(_ request: GetSessionScanExecutionRequest) async throws -> GetSessionScanExecutionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getSessionScanExecutionWithOptions(request as! GetSessionScanExecutionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSessionScanResultWithOptions(_ request: GetSessionScanResultRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSessionScanResultResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.generationId)) {
            query["generationId"] = request.generationId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["pageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.taskKey)) {
            query["taskKey"] = request.taskKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSessionScanResult",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getSessionScanResult",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSessionScanResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSessionScanResult(_ request: GetSessionScanResultRequest) async throws -> GetSessionScanResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getSessionScanResultWithOptions(request as! GetSessionScanResultRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSessionScanTaskWithOptions(_ request: GetSessionScanTaskRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSessionScanTaskResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.definitionId)) {
            query["definitionId"] = request.definitionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSessionScanTask",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getSessionScanTask",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSessionScanTaskResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSessionScanTask(_ request: GetSessionScanTaskRequest) async throws -> GetSessionScanTaskResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getSessionScanTaskWithOptions(request as! GetSessionScanTaskRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSkillWithOptions(_ request: GetSkillRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSkillResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.includeSkillFiles)) {
            body["includeSkillFiles"] = request.includeSkillFiles!;
        }
        if (!TeaUtils.Client.isUnset(request.skillCode)) {
            body["skillCode"] = request.skillCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.skillName)) {
            body["skillName"] = request.skillName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.viewMode)) {
            body["viewMode"] = request.viewMode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSkill",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getSkill",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSkillResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSkill(_ request: GetSkillRequest) async throws -> GetSkillResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getSkillWithOptions(request as! GetSkillRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSkillRunWithOptions(_ request: GetSkillRunRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSkillRunResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.includeLogs)) {
            body["includeLogs"] = request.includeLogs!;
        }
        if (!TeaUtils.Client.isUnset(request.runId)) {
            body["runId"] = request.runId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSkillRun",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getSkillRun",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSkillRunResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSkillRun(_ request: GetSkillRunRequest) async throws -> GetSkillRunResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getSkillRunWithOptions(request as! GetSkillRunRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSourceWithOptions(_ request: GetSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.includeDetails)) {
            body["includeDetails"] = request.includeDetails!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSource(_ request: GetSourceRequest) async throws -> GetSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getSourceWithOptions(request as! GetSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSourceUploadSignatureWithOptions(_ request: GetSourceUploadSignatureRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSourceUploadSignatureResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.contentType)) {
            body["contentType"] = request.contentType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.expires)) {
            body["expires"] = request.expires!;
        }
        if (!TeaUtils.Client.isUnset(request.filename)) {
            body["filename"] = request.filename ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scope)) {
            body["scope"] = request.scope ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSourceUploadSignature",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getSourceUploadSignature",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSourceUploadSignatureResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSourceUploadSignature(_ request: GetSourceUploadSignatureRequest) async throws -> GetSourceUploadSignatureResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getSourceUploadSignatureWithOptions(request as! GetSourceUploadSignatureRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTodoWithOptions(_ request: GetTodoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetTodoResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.messageId)) {
            body["messageId"] = request.messageId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.todoId)) {
            body["todoId"] = request.todoId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetTodo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getTodo",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetTodoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTodo(_ request: GetTodoRequest) async throws -> GetTodoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getTodoWithOptions(request as! GetTodoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTodoDetailWithOptions(_ request: GetTodoDetailRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetTodoDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.todoId)) {
            body["todoId"] = request.todoId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetTodoDetail",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getTodoDetail",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetTodoDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTodoDetail(_ request: GetTodoDetailRequest) async throws -> GetTodoDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getTodoDetailWithOptions(request as! GetTodoDetailRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTokenEnsureEnableWithOptions(_ request: GetTokenEnsureEnableRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetTokenEnsureEnableResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            body["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetTokenEnsureEnable",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getTokenEnsureEnable",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetTokenEnsureEnableResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTokenEnsureEnable(_ request: GetTokenEnsureEnableRequest) async throws -> GetTokenEnsureEnableResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getTokenEnsureEnableWithOptions(request as! GetTokenEnsureEnableRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTokenInfoWithOptions(_ request: GetTokenInfoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetTokenInfoResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            body["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetTokenInfo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getTokenInfo",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetTokenInfoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getTokenInfo(_ request: GetTokenInfoRequest) async throws -> GetTokenInfoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getTokenInfoWithOptions(request as! GetTokenInfoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUserWithOptions(_ request: GetUserRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetUserResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.wnAccountId)) {
            query["wnAccountId"] = request.wnAccountId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            query["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetUser",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getUser",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetUserResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUser(_ request: GetUserRequest) async throws -> GetUserResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getUserWithOptions(request as! GetUserRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUserCreditUsageWithOptions(_ request: GetUserCreditUsageRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetUserCreditUsageResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetUserCreditUsage",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getUserCreditUsage",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetUserCreditUsageResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUserCreditUsage(_ request: GetUserCreditUsageRequest) async throws -> GetUserCreditUsageResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getUserCreditUsageWithOptions(request as! GetUserCreditUsageRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUserGroupWithOptions(_ request: GetUserGroupRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetUserGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.userGroupId)) {
            body["userGroupId"] = request.userGroupId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetUserGroup",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getUserGroup",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetUserGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUserGroup(_ request: GetUserGroupRequest) async throws -> GetUserGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getUserGroupWithOptions(request as! GetUserGroupRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUserInfoWithOptions(_ request: GetUserInfoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetUserInfoResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetUserInfo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getUserInfo",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetUserInfoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getUserInfo(_ request: GetUserInfoRequest) async throws -> GetUserInfoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getUserInfoWithOptions(request as! GetUserInfoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemWithOptions(_ request: GetWorkItemRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetWorkItemResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetWorkItem",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getWorkItem",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetWorkItemResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItem(_ request: GetWorkItemRequest) async throws -> GetWorkItemResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getWorkItemWithOptions(request as! GetWorkItemRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemArtifactAccessWithOptions(_ request: GetWorkItemArtifactAccessRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetWorkItemArtifactAccessResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.artifactId)) {
            query["artifactId"] = request.artifactId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            query["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            query["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetWorkItemArtifactAccess",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getWorkItemArtifactAccess",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetWorkItemArtifactAccessResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemArtifactAccess(_ request: GetWorkItemArtifactAccessRequest) async throws -> GetWorkItemArtifactAccessResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getWorkItemArtifactAccessWithOptions(request as! GetWorkItemArtifactAccessRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemAttachmentAccessWithOptions(_ request: GetWorkItemAttachmentAccessRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetWorkItemAttachmentAccessResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.attachmentId)) {
            query["attachmentId"] = request.attachmentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            query["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            query["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetWorkItemAttachmentAccess",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getWorkItemAttachmentAccess",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetWorkItemAttachmentAccessResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemAttachmentAccess(_ request: GetWorkItemAttachmentAccessRequest) async throws -> GetWorkItemAttachmentAccessResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getWorkItemAttachmentAccessWithOptions(request as! GetWorkItemAttachmentAccessRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemAuditWithOptions(_ request: GetWorkItemAuditRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetWorkItemAuditResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetWorkItemAudit",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getWorkItemAudit",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetWorkItemAuditResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemAudit(_ request: GetWorkItemAuditRequest) async throws -> GetWorkItemAuditResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getWorkItemAuditWithOptions(request as! GetWorkItemAuditRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemRunSummariesWithOptions(_ request: GetWorkItemRunSummariesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetWorkItemRunSummariesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nodeKey)) {
            body["nodeKey"] = request.nodeKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetWorkItemRunSummaries",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getWorkItemRunSummaries",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetWorkItemRunSummariesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkItemRunSummaries(_ request: GetWorkItemRunSummariesRequest) async throws -> GetWorkItemRunSummariesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getWorkItemRunSummariesWithOptions(request as! GetWorkItemRunSummariesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkflowInstanceWithOptions(_ request: GetWorkflowInstanceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetWorkflowInstanceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetWorkflowInstance",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getWorkflowInstance",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetWorkflowInstanceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkflowInstance(_ request: GetWorkflowInstanceRequest) async throws -> GetWorkflowInstanceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getWorkflowInstanceWithOptions(request as! GetWorkflowInstanceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkflowNodeConfigurationWithOptions(_ request: GetWorkflowNodeConfigurationRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetWorkflowNodeConfigurationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nodeId)) {
            body["nodeId"] = request.nodeId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetWorkflowNodeConfiguration",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getWorkflowNodeConfiguration",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetWorkflowNodeConfigurationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkflowNodeConfiguration(_ request: GetWorkflowNodeConfigurationRequest) async throws -> GetWorkflowNodeConfigurationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getWorkflowNodeConfigurationWithOptions(request as! GetWorkflowNodeConfigurationRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkflowTemplateWithOptions(_ request: GetWorkflowTemplateRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GetWorkflowTemplateResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.version)) {
            body["version"] = request.version ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetWorkflowTemplate",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/getWorkflowTemplate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetWorkflowTemplateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getWorkflowTemplate(_ request: GetWorkflowTemplateRequest) async throws -> GetWorkflowTemplateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await getWorkflowTemplateWithOptions(request as! GetWorkflowTemplateRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func grantAgentUsersWithOptions(_ tmpReq: GrantAgentUsersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> GrantAgentUsersResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: GrantAgentUsersShrinkRequest = GrantAgentUsersShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.permissions)) {
            request.permissionsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.permissions, "permissions", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userGroupIds)) {
            request.userGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userGroupIds, "userGroupIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userIds)) {
            request.userIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userIds, "userIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.expireDate)) {
            body["expireDate"] = request.expireDate!;
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.permissionsShrink)) {
            body["permissions"] = request.permissionsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupIdsShrink)) {
            body["userGroupIds"] = request.userGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userIdsShrink)) {
            body["userIds"] = request.userIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GrantAgentUsers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/grantAgentUsers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GrantAgentUsersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func grantAgentUsers(_ request: GrantAgentUsersRequest) async throws -> GrantAgentUsersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await grantAgentUsersWithOptions(request as! GrantAgentUsersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func importWorkflowTemplateWithOptions(_ tmpReq: ImportWorkflowTemplateRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ImportWorkflowTemplateResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ImportWorkflowTemplateShrinkRequest = ImportWorkflowTemplateShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.template)) {
            request.templateShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.template, "template", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateShrink)) {
            body["template"] = request.templateShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImportWorkflowTemplate",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/importWorkflowTemplate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImportWorkflowTemplateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func importWorkflowTemplate(_ request: ImportWorkflowTemplateRequest) async throws -> ImportWorkflowTemplateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await importWorkflowTemplateWithOptions(request as! ImportWorkflowTemplateRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listActiveAnnouncementsWithOptions(_ request: ListActiveAnnouncementsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListActiveAnnouncementsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            body["pageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListActiveAnnouncements",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listActiveAnnouncements",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListActiveAnnouncementsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listActiveAnnouncements(_ request: ListActiveAnnouncementsRequest) async throws -> ListActiveAnnouncementsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listActiveAnnouncementsWithOptions(request as! ListActiveAnnouncementsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAdminKnowledgeBasesWithOptions(_ tmpReq: ListAdminKnowledgeBasesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAdminKnowledgeBasesResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListAdminKnowledgeBasesShrinkRequest = ListAdminKnowledgeBasesShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.sourceTypes)) {
            request.sourceTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceTypes, "sourceTypes", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            body["sortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTypesShrink)) {
            body["sourceTypes"] = request.sourceTypesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAdminKnowledgeBases",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAdminKnowledgeBases",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAdminKnowledgeBasesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAdminKnowledgeBases(_ request: ListAdminKnowledgeBasesRequest) async throws -> ListAdminKnowledgeBasesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAdminKnowledgeBasesWithOptions(request as! ListAdminKnowledgeBasesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAgentConnectionsWithOptions(_ request: ListAgentConnectionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAgentConnectionsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.status)) {
            body["status"] = request.status ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAgentConnections",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAgentConnections",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAgentConnectionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAgentConnections(_ request: ListAgentConnectionsRequest) async throws -> ListAgentConnectionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAgentConnectionsWithOptions(request as! ListAgentConnectionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAgentsWithOptions(_ request: ListAgentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAgentsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAgents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAgents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAgentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAgents(_ request: ListAgentsRequest) async throws -> ListAgentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAgentsWithOptions(request as! ListAgentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAliDingGroupMessagesWithOptions(_ request: ListAliDingGroupMessagesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAliDingGroupMessagesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.chatId)) {
            body["chatId"] = request.chatId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.direction)) {
            body["direction"] = request.direction ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.time)) {
            body["time"] = request.time ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAliDingGroupMessages",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAliDingGroupMessages",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAliDingGroupMessagesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAliDingGroupMessages(_ request: ListAliDingGroupMessagesRequest) async throws -> ListAliDingGroupMessagesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAliDingGroupMessagesWithOptions(request as! ListAliDingGroupMessagesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAliDingMinutesWithOptions(_ request: ListAliDingMinutesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAliDingMinutesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.cursor)) {
            body["cursor"] = request.cursor ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.endTime)) {
            body["endTime"] = request.endTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.startTime)) {
            body["startTime"] = request.startTime ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAliDingMinutes",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAliDingMinutes",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAliDingMinutesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAliDingMinutes(_ request: ListAliDingMinutesRequest) async throws -> ListAliDingMinutesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAliDingMinutesWithOptions(request as! ListAliDingMinutesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAppResourcePermissionRecordsWithOptions(_ tmpReq: ListAppResourcePermissionRecordsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAppResourcePermissionRecordsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListAppResourcePermissionRecordsShrinkRequest = ListAppResourcePermissionRecordsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.permissions)) {
            request.permissionsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.permissions, "permissions", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.granteeId)) {
            body["granteeId"] = request.granteeId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.granteeTenantId)) {
            body["granteeTenantId"] = request.granteeTenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.granteeType)) {
            body["granteeType"] = request.granteeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.permissionsShrink)) {
            body["permissions"] = request.permissionsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceKeyPrefix)) {
            body["resourceKeyPrefix"] = request.resourceKeyPrefix ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceTenantId)) {
            body["resourceTenantId"] = request.resourceTenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceType)) {
            body["resourceType"] = request.resourceType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAppResourcePermissionRecords",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAppResourcePermissionRecords",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAppResourcePermissionRecordsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAppResourcePermissionRecords(_ request: ListAppResourcePermissionRecordsRequest) async throws -> ListAppResourcePermissionRecordsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAppResourcePermissionRecordsWithOptions(request as! ListAppResourcePermissionRecordsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAppResourceUserPermissionsWithOptions(_ tmpReq: ListAppResourceUserPermissionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAppResourceUserPermissionsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListAppResourceUserPermissionsShrinkRequest = ListAppResourceUserPermissionsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.permissions)) {
            request.permissionsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.permissions, "permissions", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.permissionsShrink)) {
            body["permissions"] = request.permissionsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceKeyPrefix)) {
            body["resourceKeyPrefix"] = request.resourceKeyPrefix ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceTenantId)) {
            body["resourceTenantId"] = request.resourceTenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceType)) {
            body["resourceType"] = request.resourceType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetUserId)) {
            body["targetUserId"] = request.targetUserId!;
        }
        if (!TeaUtils.Client.isUnset(request.targetUserTenantId)) {
            body["targetUserTenantId"] = request.targetUserTenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAppResourceUserPermissions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAppResourceUserPermissions",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAppResourceUserPermissionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAppResourceUserPermissions(_ request: ListAppResourceUserPermissionsRequest) async throws -> ListAppResourceUserPermissionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAppResourceUserPermissionsWithOptions(request as! ListAppResourceUserPermissionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAuthorizedAgentsWithOptions(_ request: ListAuthorizedAgentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAuthorizedAgentsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.permission)) {
            body["permission"] = request.permission ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetUserId)) {
            body["targetUserId"] = request.targetUserId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAuthorizedAgents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAuthorizedAgents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAuthorizedAgentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAuthorizedAgents(_ request: ListAuthorizedAgentsRequest) async throws -> ListAuthorizedAgentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAuthorizedAgentsWithOptions(request as! ListAuthorizedAgentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAuthorizedUsersWithOptions(_ request: ListAuthorizedUsersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAuthorizedUsersResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.granteeType)) {
            body["granteeType"] = request.granteeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.permission)) {
            body["permission"] = request.permission ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAuthorizedUsers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAuthorizedUsers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAuthorizedUsersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAuthorizedUsers(_ request: ListAuthorizedUsersRequest) async throws -> ListAuthorizedUsersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAuthorizedUsersWithOptions(request as! ListAuthorizedUsersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAvailableBusinessActionsWithOptions(_ tmpReq: ListAvailableBusinessActionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAvailableBusinessActionsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListAvailableBusinessActionsShrinkRequest = ListAvailableBusinessActionsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.employeeRefs)) {
            request.employeeRefsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.employeeRefs, "employeeRefs", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.employeeRefsShrink)) {
            body["employeeRefs"] = request.employeeRefsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.search)) {
            body["search"] = request.search ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAvailableBusinessActions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAvailableBusinessActions",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAvailableBusinessActionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAvailableBusinessActions(_ request: ListAvailableBusinessActionsRequest) async throws -> ListAvailableBusinessActionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAvailableBusinessActionsWithOptions(request as! ListAvailableBusinessActionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAvailableConfigsWithOptions(_ request: ListAvailableConfigsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListAvailableConfigsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListAvailableConfigs",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listAvailableConfigs",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListAvailableConfigsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listAvailableConfigs(_ request: ListAvailableConfigsRequest) async throws -> ListAvailableConfigsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listAvailableConfigsWithOptions(request as! ListAvailableConfigsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listBillingWithOptions(_ request: ListBillingRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListBillingResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            body["bizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.bizType)) {
            body["bizType"] = request.bizType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.endTime)) {
            body["endTime"] = request.endTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ignoreZero)) {
            body["ignoreZero"] = request.ignoreZero!;
        }
        if (!TeaUtils.Client.isUnset(request.operation)) {
            body["operation"] = request.operation ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.startTime)) {
            body["startTime"] = request.startTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.status)) {
            body["status"] = request.status ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            body["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListBilling",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listBilling",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListBillingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listBilling(_ request: ListBillingRequest) async throws -> ListBillingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listBillingWithOptions(request as! ListBillingRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listChatMessageContentsWithOptions(_ request: ListChatMessageContentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListChatMessageContentsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.maxCharsPerAttachment)) {
            body["maxCharsPerAttachment"] = request.maxCharsPerAttachment!;
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListChatMessageContents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listChatMessageContents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListChatMessageContentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listChatMessageContents(_ request: ListChatMessageContentsRequest) async throws -> ListChatMessageContentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listChatMessageContentsWithOptions(request as! ListChatMessageContentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listChatSessionsWithOptions(_ request: ListChatSessionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListChatSessionsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.digitalEmployeeName)) {
            query["digitalEmployeeName"] = request.digitalEmployeeName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            query["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            query["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListChatSessions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listChatSessions",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListChatSessionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listChatSessions(_ request: ListChatSessionsRequest) async throws -> ListChatSessionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listChatSessionsWithOptions(request as! ListChatSessionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listCollaborationGroupMembersWithOptions(_ request: ListCollaborationGroupMembersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListCollaborationGroupMembersResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListCollaborationGroupMembers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listCollaborationGroupMembers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListCollaborationGroupMembersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listCollaborationGroupMembers(_ request: ListCollaborationGroupMembersRequest) async throws -> ListCollaborationGroupMembersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listCollaborationGroupMembersWithOptions(request as! ListCollaborationGroupMembersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listCollaborationGroupsWithOptions(_ request: ListCollaborationGroupsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListCollaborationGroupsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListCollaborationGroups",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listCollaborationGroups",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListCollaborationGroupsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listCollaborationGroups(_ request: ListCollaborationGroupsRequest) async throws -> ListCollaborationGroupsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listCollaborationGroupsWithOptions(request as! ListCollaborationGroupsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGraphDraftResourcesWithOptions(_ request: ListGraphDraftResourcesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListGraphDraftResourcesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListGraphDraftResources",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listGraphDraftResources",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListGraphDraftResourcesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGraphDraftResources(_ request: ListGraphDraftResourcesRequest) async throws -> ListGraphDraftResourcesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listGraphDraftResourcesWithOptions(request as! ListGraphDraftResourcesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGraphSchemasWithOptions(_ tmpReq: ListGraphSchemasRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListGraphSchemasResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListGraphSchemasShrinkRequest = ListGraphSchemasShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.semanticTags)) {
            request.semanticTagsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.semanticTags, "semanticTags", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.semanticTagsShrink)) {
            body["semanticTags"] = request.semanticTagsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListGraphSchemas",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listGraphSchemas",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListGraphSchemasResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGraphSchemas(_ request: ListGraphSchemasRequest) async throws -> ListGraphSchemasResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listGraphSchemasWithOptions(request as! ListGraphSchemasRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGraphsWithOptions(_ request: ListGraphsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListGraphsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListGraphs",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listGraphs",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListGraphsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGraphs(_ request: ListGraphsRequest) async throws -> ListGraphsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listGraphsWithOptions(request as! ListGraphsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGroupDirectoriesWithOptions(_ request: ListGroupDirectoriesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListGroupDirectoriesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            body["sortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListGroupDirectories",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listGroupDirectories",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListGroupDirectoriesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGroupDirectories(_ request: ListGroupDirectoriesRequest) async throws -> ListGroupDirectoriesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listGroupDirectoriesWithOptions(request as! ListGroupDirectoriesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGroupDirectoryWithOptions(_ tmpReq: ListGroupDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListGroupDirectoryResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListGroupDirectoryShrinkRequest = ListGroupDirectoryShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.sourceTypes)) {
            request.sourceTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceTypes, "sourceTypes", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            body["sortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceStatus)) {
            body["sourceStatus"] = request.sourceStatus ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTypesShrink)) {
            body["sourceTypes"] = request.sourceTypesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListGroupDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listGroupDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListGroupDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listGroupDirectory(_ request: ListGroupDirectoryRequest) async throws -> ListGroupDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listGroupDirectoryWithOptions(request as! ListGroupDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listImGroupConversationMessagesWithOptions(_ request: ListImGroupConversationMessagesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListImGroupConversationMessagesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.conversationId)) {
            query["conversationId"] = request.conversationId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.cursor)) {
            query["cursor"] = request.cursor ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.limit)) {
            query["limit"] = request.limit!;
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListImGroupConversationMessages",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listImGroupConversationMessages",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListImGroupConversationMessagesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listImGroupConversationMessages(_ request: ListImGroupConversationMessagesRequest) async throws -> ListImGroupConversationMessagesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listImGroupConversationMessagesWithOptions(request as! ListImGroupConversationMessagesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listInstanceNodesWithOptions(_ request: ListInstanceNodesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListInstanceNodesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListInstanceNodes",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listInstanceNodes",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListInstanceNodesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listInstanceNodes(_ request: ListInstanceNodesRequest) async throws -> ListInstanceNodesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listInstanceNodesWithOptions(request as! ListInstanceNodesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listKnowledgeBaseDirectoriesWithOptions(_ request: ListKnowledgeBaseDirectoriesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListKnowledgeBaseDirectoriesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            body["sortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListKnowledgeBaseDirectories",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listKnowledgeBaseDirectories",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListKnowledgeBaseDirectoriesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listKnowledgeBaseDirectories(_ request: ListKnowledgeBaseDirectoriesRequest) async throws -> ListKnowledgeBaseDirectoriesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listKnowledgeBaseDirectoriesWithOptions(request as! ListKnowledgeBaseDirectoriesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listKnowledgeBaseSourcesByObjectWithOptions(_ request: ListKnowledgeBaseSourcesByObjectRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListKnowledgeBaseSourcesByObjectResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectId)) {
            body["objectId"] = request.objectId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectType)) {
            body["objectType"] = request.objectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListKnowledgeBaseSourcesByObject",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listKnowledgeBaseSourcesByObject",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListKnowledgeBaseSourcesByObjectResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listKnowledgeBaseSourcesByObject(_ request: ListKnowledgeBaseSourcesByObjectRequest) async throws -> ListKnowledgeBaseSourcesByObjectResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listKnowledgeBaseSourcesByObjectWithOptions(request as! ListKnowledgeBaseSourcesByObjectRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listManagedAgentsWithOptions(_ request: ListManagedAgentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListManagedAgentsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.isActive)) {
            body["isActive"] = request.isActive!;
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListManagedAgents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listManagedAgents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListManagedAgentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listManagedAgents(_ request: ListManagedAgentsRequest) async throws -> ListManagedAgentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listManagedAgentsWithOptions(request as! ListManagedAgentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listOperatingObjectFavoritesWithOptions(_ request: ListOperatingObjectFavoritesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListOperatingObjectFavoritesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nextToken)) {
            body["nextToken"] = request.nextToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectType)) {
            body["objectType"] = request.objectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListOperatingObjectFavorites",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listOperatingObjectFavorites",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListOperatingObjectFavoritesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listOperatingObjectFavorites(_ request: ListOperatingObjectFavoritesRequest) async throws -> ListOperatingObjectFavoritesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listOperatingObjectFavoritesWithOptions(request as! ListOperatingObjectFavoritesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listOutputFilesWithOptions(_ tmpReq: ListOutputFilesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListOutputFilesResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListOutputFilesShrinkRequest = ListOutputFilesShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.tags)) {
            request.tagsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.tags, "tags", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            body["bizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemType)) {
            body["itemType"] = request.itemType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sharedOnly)) {
            body["sharedOnly"] = request.sharedOnly!;
        }
        if (!TeaUtils.Client.isUnset(request.tagsShrink)) {
            body["tags"] = request.tagsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskExecutionId)) {
            body["taskExecutionId"] = request.taskExecutionId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListOutputFiles",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listOutputFiles",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListOutputFilesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listOutputFiles(_ request: ListOutputFilesRequest) async throws -> ListOutputFilesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listOutputFilesWithOptions(request as! ListOutputFilesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listPersonalDirectoryContentsWithOptions(_ tmpReq: ListPersonalDirectoryContentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListPersonalDirectoryContentsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListPersonalDirectoryContentsShrinkRequest = ListPersonalDirectoryContentsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.sourceTypes)) {
            request.sourceTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceTypes, "sourceTypes", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            body["sortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTypesShrink)) {
            body["sourceTypes"] = request.sourceTypesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListPersonalDirectoryContents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listPersonalDirectoryContents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListPersonalDirectoryContentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listPersonalDirectoryContents(_ request: ListPersonalDirectoryContentsRequest) async throws -> ListPersonalDirectoryContentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listPersonalDirectoryContentsWithOptions(request as! ListPersonalDirectoryContentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listPersonalSourcesByObjectWithOptions(_ request: ListPersonalSourcesByObjectRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListPersonalSourcesByObjectResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectId)) {
            body["objectId"] = request.objectId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectType)) {
            body["objectType"] = request.objectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListPersonalSourcesByObject",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listPersonalSourcesByObject",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListPersonalSourcesByObjectResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listPersonalSourcesByObject(_ request: ListPersonalSourcesByObjectRequest) async throws -> ListPersonalSourcesByObjectResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listPersonalSourcesByObjectWithOptions(request as! ListPersonalSourcesByObjectRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listRolesWithOptions(_ request: ListRolesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListRolesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListRoles",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listRoles",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListRolesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listRoles(_ request: ListRolesRequest) async throws -> ListRolesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listRolesWithOptions(request as! ListRolesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listScheduledTasksWithOptions(_ tmpReq: ListScheduledTasksRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListScheduledTasksResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListScheduledTasksShrinkRequest = ListScheduledTasksShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.visibilities)) {
            request.visibilitiesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.visibilities, "visibilities", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            query["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.creatorOnly)) {
            query["creatorOnly"] = request.creatorOnly!;
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            query["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.maxResults)) {
            query["maxResults"] = request.maxResults!;
        }
        if (!TeaUtils.Client.isUnset(request.nextToken)) {
            query["nextToken"] = request.nextToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            query["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visibilitiesShrink)) {
            query["visibilities"] = request.visibilitiesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListScheduledTasks",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listScheduledTasks",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListScheduledTasksResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listScheduledTasks(_ request: ListScheduledTasksRequest) async throws -> ListScheduledTasksResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listScheduledTasksWithOptions(request as! ListScheduledTasksRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSessionScanExecutionsWithOptions(_ request: ListSessionScanExecutionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListSessionScanExecutionsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.definitionId)) {
            query["definitionId"] = request.definitionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["pageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListSessionScanExecutions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listSessionScanExecutions",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListSessionScanExecutionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSessionScanExecutions(_ request: ListSessionScanExecutionsRequest) async throws -> ListSessionScanExecutionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listSessionScanExecutionsWithOptions(request as! ListSessionScanExecutionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSessionScanMessagesWithOptions(_ request: ListSessionScanMessagesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListSessionScanMessagesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.beforeFailedGenerationId)) {
            query["beforeFailedGenerationId"] = request.beforeFailedGenerationId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.beforeMessageId)) {
            query["beforeMessageId"] = request.beforeMessageId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.taskKey)) {
            query["taskKey"] = request.taskKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListSessionScanMessages",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listSessionScanMessages",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListSessionScanMessagesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSessionScanMessages(_ request: ListSessionScanMessagesRequest) async throws -> ListSessionScanMessagesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listSessionScanMessagesWithOptions(request as! ListSessionScanMessagesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSessionScanTasksWithOptions(_ request: ListSessionScanTasksRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListSessionScanTasksResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.executionMode)) {
            query["executionMode"] = request.executionMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNumber)) {
            query["pageNumber"] = request.pageNumber!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListSessionScanTasks",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listSessionScanTasks",
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListSessionScanTasksResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSessionScanTasks(_ request: ListSessionScanTasksRequest) async throws -> ListSessionScanTasksResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listSessionScanTasksWithOptions(request as! ListSessionScanTasksRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSkillsWithOptions(_ tmpReq: ListSkillsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListSkillsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListSkillsShrinkRequest = ListSkillsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.tags)) {
            request.tagsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.tags, "tags", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bindStatus)) {
            body["bindStatus"] = request.bindStatus ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filterType)) {
            body["filterType"] = request.filterType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.tagsShrink)) {
            body["tags"] = request.tagsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListSkills",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listSkills",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListSkillsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSkills(_ request: ListSkillsRequest) async throws -> ListSkillsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listSkillsWithOptions(request as! ListSkillsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSourceUsageStatisticsWithOptions(_ tmpReq: ListSourceUsageStatisticsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListSourceUsageStatisticsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListSourceUsageStatisticsShrinkRequest = ListSourceUsageStatisticsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.knowledgeBaseIds)) {
            request.knowledgeBaseIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.knowledgeBaseIds, "knowledgeBaseIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.sourceIds)) {
            request.sourceIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceIds, "sourceIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.endTime)) {
            body["endTime"] = request.endTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.eventType)) {
            body["eventType"] = request.eventType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.knowledgeBaseIdsShrink)) {
            body["knowledgeBaseIds"] = request.knowledgeBaseIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.scopeType)) {
            body["scopeType"] = request.scopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortBy)) {
            body["sortBy"] = request.sortBy ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceIdsShrink)) {
            body["sourceIds"] = request.sourceIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceName)) {
            body["sourceName"] = request.sourceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.startTime)) {
            body["startTime"] = request.startTime ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListSourceUsageStatistics",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listSourceUsageStatistics",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListSourceUsageStatisticsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listSourceUsageStatistics(_ request: ListSourceUsageStatisticsRequest) async throws -> ListSourceUsageStatisticsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listSourceUsageStatisticsWithOptions(request as! ListSourceUsageStatisticsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listTenantDirectoryWithOptions(_ request: ListTenantDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListTenantDirectoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            body["sortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTypes)) {
            body["sourceTypes"] = request.sourceTypes ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListTenantDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listTenantDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListTenantDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listTenantDirectory(_ request: ListTenantDirectoryRequest) async throws -> ListTenantDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listTenantDirectoryWithOptions(request as! ListTenantDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listTodosWithOptions(_ tmpReq: ListTodosRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListTodosResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListTodosShrinkRequest = ListTodosShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.priorities)) {
            request.prioritiesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.priorities, "priorities", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.readStatus)) {
            request.readStatusShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.readStatus, "readStatus", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.sourceTypes)) {
            request.sourceTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceTypes, "sourceTypes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.statuses)) {
            request.statusesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.statuses, "statuses", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.maxResults)) {
            body["maxResults"] = request.maxResults!;
        }
        if (!TeaUtils.Client.isUnset(request.nextToken)) {
            body["nextToken"] = request.nextToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.prioritiesShrink)) {
            body["priorities"] = request.prioritiesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.readStatusShrink)) {
            body["readStatus"] = request.readStatusShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortBy)) {
            body["sortBy"] = request.sortBy ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTypesShrink)) {
            body["sourceTypes"] = request.sourceTypesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.statusesShrink)) {
            body["statuses"] = request.statusesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListTodos",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listTodos",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListTodosResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listTodos(_ request: ListTodosRequest) async throws -> ListTodosResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listTodosWithOptions(request as! ListTodosRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUserGroupsWithOptions(_ request: ListUserGroupsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListUserGroupsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListUserGroups",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listUserGroups",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListUserGroupsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUserGroups(_ request: ListUserGroupsRequest) async throws -> ListUserGroupsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listUserGroupsWithOptions(request as! ListUserGroupsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUserVisibleKnowledgeBaseContentsWithOptions(_ request: ListUserVisibleKnowledgeBaseContentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListUserVisibleKnowledgeBaseContentsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            body["sortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTypes)) {
            body["sourceTypes"] = request.sourceTypes ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListUserVisibleKnowledgeBaseContents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listUserVisibleKnowledgeBaseContents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListUserVisibleKnowledgeBaseContentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUserVisibleKnowledgeBaseContents(_ request: ListUserVisibleKnowledgeBaseContentsRequest) async throws -> ListUserVisibleKnowledgeBaseContentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listUserVisibleKnowledgeBaseContentsWithOptions(request as! ListUserVisibleKnowledgeBaseContentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUserVisibleKnowledgeBasesWithOptions(_ request: ListUserVisibleKnowledgeBasesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListUserVisibleKnowledgeBasesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListUserVisibleKnowledgeBases",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listUserVisibleKnowledgeBases",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListUserVisibleKnowledgeBasesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUserVisibleKnowledgeBases(_ request: ListUserVisibleKnowledgeBasesRequest) async throws -> ListUserVisibleKnowledgeBasesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listUserVisibleKnowledgeBasesWithOptions(request as! ListUserVisibleKnowledgeBasesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUsersWithOptions(_ tmpReq: ListUsersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListUsersResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListUsersShrinkRequest = ListUsersShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.accountIds)) {
            request.accountIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.accountIds, "accountIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.roleCodes)) {
            request.roleCodesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.roleCodes, "roleCodes", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.accountIdsShrink)) {
            body["accountIds"] = request.accountIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.isActive)) {
            body["isActive"] = request.isActive!;
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.roleCodesShrink)) {
            body["roleCodes"] = request.roleCodesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListUsers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listUsers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListUsersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listUsers(_ request: ListUsersRequest) async throws -> ListUsersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listUsersWithOptions(request as! ListUsersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listVisibleKnowledgeBaseContentsWithOptions(_ tmpReq: ListVisibleKnowledgeBaseContentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListVisibleKnowledgeBaseContentsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListVisibleKnowledgeBaseContentsShrinkRequest = ListVisibleKnowledgeBaseContentsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.sourceTypes)) {
            request.sourceTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceTypes, "sourceTypes", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            body["sortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTypesShrink)) {
            body["sourceTypes"] = request.sourceTypesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListVisibleKnowledgeBaseContents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listVisibleKnowledgeBaseContents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListVisibleKnowledgeBaseContentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listVisibleKnowledgeBaseContents(_ request: ListVisibleKnowledgeBaseContentsRequest) async throws -> ListVisibleKnowledgeBaseContentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listVisibleKnowledgeBaseContentsWithOptions(request as! ListVisibleKnowledgeBaseContentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listVisibleKnowledgeBasesWithOptions(_ request: ListVisibleKnowledgeBasesRequest, _ headers: ListVisibleKnowledgeBasesHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListVisibleKnowledgeBasesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.requestId)) {
            realHeaders["requestId"] = TeaUtils.Client.toJSONString(headers.requestId);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListVisibleKnowledgeBases",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listVisibleKnowledgeBases",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListVisibleKnowledgeBasesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listVisibleKnowledgeBases(_ request: ListVisibleKnowledgeBasesRequest) async throws -> ListVisibleKnowledgeBasesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: ListVisibleKnowledgeBasesHeaders = ListVisibleKnowledgeBasesHeaders([:])
        return try await listVisibleKnowledgeBasesWithOptions(request as! ListVisibleKnowledgeBasesRequest, headers as! ListVisibleKnowledgeBasesHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkItemArtifactsWithOptions(_ request: ListWorkItemArtifactsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListWorkItemArtifactsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListWorkItemArtifacts",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listWorkItemArtifacts",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListWorkItemArtifactsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkItemArtifacts(_ request: ListWorkItemArtifactsRequest) async throws -> ListWorkItemArtifactsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listWorkItemArtifactsWithOptions(request as! ListWorkItemArtifactsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkItemsWithOptions(_ tmpReq: ListWorkItemsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListWorkItemsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListWorkItemsShrinkRequest = ListWorkItemsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.businessStatuses)) {
            request.businessStatusesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.businessStatuses, "businessStatuses", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.itemTypes)) {
            request.itemTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.itemTypes, "itemTypes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.priorities)) {
            request.prioritiesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.priorities, "priorities", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.businessStatusesShrink)) {
            body["businessStatuses"] = request.businessStatusesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemTypesShrink)) {
            body["itemTypes"] = request.itemTypesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.maxResults)) {
            body["maxResults"] = request.maxResults!;
        }
        if (!TeaUtils.Client.isUnset(request.nextToken)) {
            body["nextToken"] = request.nextToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.prioritiesShrink)) {
            body["priorities"] = request.prioritiesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scope)) {
            body["scope"] = request.scope ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListWorkItems",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listWorkItems",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListWorkItemsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkItems(_ request: ListWorkItemsRequest) async throws -> ListWorkItemsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listWorkItemsWithOptions(request as! ListWorkItemsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkflowInstancesWithOptions(_ request: ListWorkflowInstancesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListWorkflowInstancesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.businessId)) {
            body["businessId"] = request.businessId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.initiator)) {
            body["initiator"] = request.initiator ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.sortBy)) {
            body["sortBy"] = request.sortBy ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            body["sortOrder"] = request.sortOrder ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.status)) {
            body["status"] = request.status ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListWorkflowInstances",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listWorkflowInstances",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListWorkflowInstancesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkflowInstances(_ request: ListWorkflowInstancesRequest) async throws -> ListWorkflowInstancesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listWorkflowInstancesWithOptions(request as! ListWorkflowInstancesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkflowTemplateVersionsWithOptions(_ request: ListWorkflowTemplateVersionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListWorkflowTemplateVersionsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListWorkflowTemplateVersions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listWorkflowTemplateVersions",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListWorkflowTemplateVersionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkflowTemplateVersions(_ request: ListWorkflowTemplateVersionsRequest) async throws -> ListWorkflowTemplateVersionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listWorkflowTemplateVersionsWithOptions(request as! ListWorkflowTemplateVersionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkflowTemplatesWithOptions(_ request: ListWorkflowTemplatesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ListWorkflowTemplatesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.maxResults)) {
            body["maxResults"] = request.maxResults!;
        }
        if (!TeaUtils.Client.isUnset(request.nextToken)) {
            body["nextToken"] = request.nextToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListWorkflowTemplates",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/listWorkflowTemplates",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListWorkflowTemplatesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listWorkflowTemplates(_ request: ListWorkflowTemplatesRequest) async throws -> ListWorkflowTemplatesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await listWorkflowTemplatesWithOptions(request as! ListWorkflowTemplatesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func markTodosReadWithOptions(_ tmpReq: MarkTodosReadRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> MarkTodosReadResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: MarkTodosReadShrinkRequest = MarkTodosReadShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.todoIds)) {
            request.todoIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.todoIds, "todoIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.markAllRead)) {
            body["markAllRead"] = request.markAllRead!;
        }
        if (!TeaUtils.Client.isUnset(request.todoIdsShrink)) {
            body["todoIds"] = request.todoIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MarkTodosRead",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/markTodosRead",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MarkTodosReadResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func markTodosRead(_ request: MarkTodosReadRequest) async throws -> MarkTodosReadResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await markTodosReadWithOptions(request as! MarkTodosReadRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func moveGroupResourceWithOptions(_ request: MoveGroupResourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> MoveGroupResourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceDirectoryId)) {
            body["sourceDirectoryId"] = request.sourceDirectoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetDirectoryId)) {
            body["targetDirectoryId"] = request.targetDirectoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MoveGroupResource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/moveGroupResource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MoveGroupResourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func moveGroupResource(_ request: MoveGroupResourceRequest) async throws -> MoveGroupResourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await moveGroupResourceWithOptions(request as! MoveGroupResourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func moveKnowledgeBaseResourceWithOptions(_ request: MoveKnowledgeBaseResourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> MoveKnowledgeBaseResourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.knowledgeId)) {
            body["knowledgeId"] = request.knowledgeId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceDirectoryId)) {
            body["sourceDirectoryId"] = request.sourceDirectoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetDirectoryId)) {
            body["targetDirectoryId"] = request.targetDirectoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MoveKnowledgeBaseResource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/moveKnowledgeBaseResource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MoveKnowledgeBaseResourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func moveKnowledgeBaseResource(_ request: MoveKnowledgeBaseResourceRequest) async throws -> MoveKnowledgeBaseResourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await moveKnowledgeBaseResourceWithOptions(request as! MoveKnowledgeBaseResourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func moveResourceWithOptions(_ request: MoveResourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> MoveResourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sourceDirectoryId)) {
            body["sourceDirectoryId"] = request.sourceDirectoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetDirectoryId)) {
            body["targetDirectoryId"] = request.targetDirectoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MoveResource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/moveResource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MoveResourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func moveResource(_ request: MoveResourceRequest) async throws -> MoveResourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await moveResourceWithOptions(request as! MoveResourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func offlineAnnouncementWithOptions(_ request: OfflineAnnouncementRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> OfflineAnnouncementResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.announcementId)) {
            body["announcementId"] = request.announcementId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "OfflineAnnouncement",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/offlineAnnouncement",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(OfflineAnnouncementResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func offlineAnnouncement(_ request: OfflineAnnouncementRequest) async throws -> OfflineAnnouncementResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await offlineAnnouncementWithOptions(request as! OfflineAnnouncementRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func pauseWorkItemWithOptions(_ request: PauseWorkItemRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> PauseWorkItemResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PauseWorkItem",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/pauseWorkItem",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PauseWorkItemResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func pauseWorkItem(_ request: PauseWorkItemRequest) async throws -> PauseWorkItemResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await pauseWorkItemWithOptions(request as! PauseWorkItemRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func previewGroupSourceWithOptions(_ request: PreviewGroupSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> PreviewGroupSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PreviewGroupSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/previewGroupSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PreviewGroupSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func previewGroupSource(_ request: PreviewGroupSourceRequest) async throws -> PreviewGroupSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await previewGroupSourceWithOptions(request as! PreviewGroupSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func previewKnowledgeBaseSourceWithOptions(_ request: PreviewKnowledgeBaseSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> PreviewKnowledgeBaseSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PreviewKnowledgeBaseSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/previewKnowledgeBaseSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PreviewKnowledgeBaseSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func previewKnowledgeBaseSource(_ request: PreviewKnowledgeBaseSourceRequest) async throws -> PreviewKnowledgeBaseSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await previewKnowledgeBaseSourceWithOptions(request as! PreviewKnowledgeBaseSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func previewOutputFileWithOptions(_ request: PreviewOutputFileRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> PreviewOutputFileResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.outputItemId)) {
            body["outputItemId"] = request.outputItemId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.versionId)) {
            body["versionId"] = request.versionId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PreviewOutputFile",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/previewOutputFile",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PreviewOutputFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func previewOutputFile(_ request: PreviewOutputFileRequest) async throws -> PreviewOutputFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await previewOutputFileWithOptions(request as! PreviewOutputFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func previewPersonalSourceWithOptions(_ request: PreviewPersonalSourceRequest, _ headers: PreviewPersonalSourceHeaders, _ runtime: TeaUtils.RuntimeOptions) async throws -> PreviewPersonalSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var realHeaders: [String: String] = [:]
        if (!TeaUtils.Client.isUnset(headers.commonHeaders)) {
            realHeaders = headers.commonHeaders ?? [:]
        }
        if (!TeaUtils.Client.isUnset(headers.requestId)) {
            realHeaders["requestId"] = TeaUtils.Client.toJSONString(headers.requestId);
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": realHeaders as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PreviewPersonalSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/previewPersonalSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PreviewPersonalSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func previewPersonalSource(_ request: PreviewPersonalSourceRequest) async throws -> PreviewPersonalSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: PreviewPersonalSourceHeaders = PreviewPersonalSourceHeaders([:])
        return try await previewPersonalSourceWithOptions(request as! PreviewPersonalSourceRequest, headers as! PreviewPersonalSourceHeaders, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryPrimaryObjectDataWithOptions(_ request: QueryPrimaryObjectDataRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> QueryPrimaryObjectDataResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.onlyFavorites)) {
            body["onlyFavorites"] = request.onlyFavorites!;
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.page)) {
            body["page"] = request.page!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QueryPrimaryObjectData",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/queryPrimaryObjectData",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QueryPrimaryObjectDataResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryPrimaryObjectData(_ request: QueryPrimaryObjectDataRequest) async throws -> QueryPrimaryObjectDataResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await queryPrimaryObjectDataWithOptions(request as! QueryPrimaryObjectDataRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func querySemanticKnowledgeWithOptions(_ request: QuerySemanticKnowledgeRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> QuerySemanticKnowledgeResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentName)) {
            body["agentName"] = request.agentName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.query)) {
            body["query"] = request.query ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QuerySemanticKnowledge",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/querySemanticKnowledge",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QuerySemanticKnowledgeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func querySemanticKnowledge(_ request: QuerySemanticKnowledgeRequest) async throws -> QuerySemanticKnowledgeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await querySemanticKnowledgeWithOptions(request as! QuerySemanticKnowledgeRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func querySourceUsageSummaryWithOptions(_ tmpReq: QuerySourceUsageSummaryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> QuerySourceUsageSummaryResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: QuerySourceUsageSummaryShrinkRequest = QuerySourceUsageSummaryShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.knowledgeBaseIds)) {
            request.knowledgeBaseIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.knowledgeBaseIds, "knowledgeBaseIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.sourceIds)) {
            request.sourceIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceIds, "sourceIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.endTime)) {
            body["endTime"] = request.endTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.eventType)) {
            body["eventType"] = request.eventType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.knowledgeBaseIdsShrink)) {
            body["knowledgeBaseIds"] = request.knowledgeBaseIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scopeType)) {
            body["scopeType"] = request.scopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceIdsShrink)) {
            body["sourceIds"] = request.sourceIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceName)) {
            body["sourceName"] = request.sourceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.startTime)) {
            body["startTime"] = request.startTime ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QuerySourceUsageSummary",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/querySourceUsageSummary",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QuerySourceUsageSummaryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func querySourceUsageSummary(_ request: QuerySourceUsageSummaryRequest) async throws -> QuerySourceUsageSummaryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await querySourceUsageSummaryWithOptions(request as! QuerySourceUsageSummaryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func querySourceUsageTrendWithOptions(_ tmpReq: QuerySourceUsageTrendRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> QuerySourceUsageTrendResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: QuerySourceUsageTrendShrinkRequest = QuerySourceUsageTrendShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.knowledgeBaseIds)) {
            request.knowledgeBaseIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.knowledgeBaseIds, "knowledgeBaseIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.sourceIds)) {
            request.sourceIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceIds, "sourceIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.endTime)) {
            body["endTime"] = request.endTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.eventType)) {
            body["eventType"] = request.eventType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.granularity)) {
            body["granularity"] = request.granularity ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.knowledgeBaseIdsShrink)) {
            body["knowledgeBaseIds"] = request.knowledgeBaseIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scopeType)) {
            body["scopeType"] = request.scopeType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceIdsShrink)) {
            body["sourceIds"] = request.sourceIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceName)) {
            body["sourceName"] = request.sourceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.startTime)) {
            body["startTime"] = request.startTime ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.timeZone)) {
            body["timeZone"] = request.timeZone ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QuerySourceUsageTrend",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/querySourceUsageTrend",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QuerySourceUsageTrendResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func querySourceUsageTrend(_ request: QuerySourceUsageTrendRequest) async throws -> QuerySourceUsageTrendResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await querySourceUsageTrendWithOptions(request as! QuerySourceUsageTrendRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func querySyncResultWithOptions(_ request: QuerySyncResultRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> QuerySyncResultResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            body["taskId"] = request.taskId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QuerySyncResult",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/querySyncResult",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QuerySyncResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func querySyncResult(_ request: QuerySyncResultRequest) async throws -> QuerySyncResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await querySyncResultWithOptions(request as! QuerySyncResultRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryWorkItemFeedWithOptions(_ tmpReq: QueryWorkItemFeedRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> QueryWorkItemFeedResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: QueryWorkItemFeedShrinkRequest = QueryWorkItemFeedShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.businessStatuses)) {
            request.businessStatusesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.businessStatuses, "businessStatuses", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.itemTypes)) {
            request.itemTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.itemTypes, "itemTypes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.priorities)) {
            request.prioritiesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.priorities, "priorities", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.businessStatusesShrink)) {
            body["businessStatuses"] = request.businessStatusesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.cursor)) {
            body["cursor"] = request.cursor ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemTypesShrink)) {
            body["itemTypes"] = request.itemTypesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.prioritiesShrink)) {
            body["priorities"] = request.prioritiesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scope)) {
            body["scope"] = request.scope ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTaskId)) {
            body["sourceTaskId"] = request.sourceTaskId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.view)) {
            body["view"] = request.view ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QueryWorkItemFeed",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/queryWorkItemFeed",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QueryWorkItemFeedResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryWorkItemFeed(_ request: QueryWorkItemFeedRequest) async throws -> QueryWorkItemFeedResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await queryWorkItemFeedWithOptions(request as! QueryWorkItemFeedRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func recommendNextActionsWithOptions(_ request: RecommendNextActionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RecommendNextActionsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.customPrompt)) {
            body["customPrompt"] = request.customPrompt ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.outputType)) {
            body["outputType"] = request.outputType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recentMessageCount)) {
            body["recentMessageCount"] = request.recentMessageCount!;
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RecommendNextActions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/recommendNextActions",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RecommendNextActionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func recommendNextActions(_ request: RecommendNextActionsRequest) async throws -> RecommendNextActionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await recommendNextActionsWithOptions(request as! RecommendNextActionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func registerAppResourcePermissionsWithOptions(_ tmpReq: RegisterAppResourcePermissionsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RegisterAppResourcePermissionsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: RegisterAppResourcePermissionsShrinkRequest = RegisterAppResourcePermissionsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.items)) {
            request.itemsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.items, "items", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.itemsShrink)) {
            body["items"] = request.itemsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceTenantId)) {
            body["resourceTenantId"] = request.resourceTenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RegisterAppResourcePermissions",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/registerAppResourcePermissions",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RegisterAppResourcePermissionsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func registerAppResourcePermissions(_ request: RegisterAppResourcePermissionsRequest) async throws -> RegisterAppResourcePermissionsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await registerAppResourcePermissionsWithOptions(request as! RegisterAppResourcePermissionsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeCollaborationGroupAgentsWithOptions(_ tmpReq: RemoveCollaborationGroupAgentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RemoveCollaborationGroupAgentsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: RemoveCollaborationGroupAgentsShrinkRequest = RemoveCollaborationGroupAgentsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.agentNames)) {
            request.agentNamesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.agentNames, "agentNames", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentNamesShrink)) {
            body["agentNames"] = request.agentNamesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RemoveCollaborationGroupAgents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/removeCollaborationGroupAgents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RemoveCollaborationGroupAgentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeCollaborationGroupAgents(_ request: RemoveCollaborationGroupAgentsRequest) async throws -> RemoveCollaborationGroupAgentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await removeCollaborationGroupAgentsWithOptions(request as! RemoveCollaborationGroupAgentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeCollaborationGroupMembersWithOptions(_ tmpReq: RemoveCollaborationGroupMembersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RemoveCollaborationGroupMembersResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: RemoveCollaborationGroupMembersShrinkRequest = RemoveCollaborationGroupMembersShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.memberUserIds)) {
            request.memberUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.memberUserIds, "memberUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.memberUserIdsShrink)) {
            body["memberUserIds"] = request.memberUserIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RemoveCollaborationGroupMembers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/removeCollaborationGroupMembers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RemoveCollaborationGroupMembersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeCollaborationGroupMembers(_ request: RemoveCollaborationGroupMembersRequest) async throws -> RemoveCollaborationGroupMembersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await removeCollaborationGroupMembersWithOptions(request as! RemoveCollaborationGroupMembersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeUserWithOptions(_ request: RemoveUserRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RemoveUserResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            query["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RemoveUser",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/removeUser",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RemoveUserResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeUser(_ request: RemoveUserRequest) async throws -> RemoveUserResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await removeUserWithOptions(request as! RemoveUserRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeUserGroupMembersWithOptions(_ tmpReq: RemoveUserGroupMembersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RemoveUserGroupMembersResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: RemoveUserGroupMembersShrinkRequest = RemoveUserGroupMembersShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.userIds)) {
            request.userIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userIds, "userIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.userGroupId)) {
            body["userGroupId"] = request.userGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userIdsShrink)) {
            body["userIds"] = request.userIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RemoveUserGroupMembers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/removeUserGroupMembers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RemoveUserGroupMembersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func removeUserGroupMembers(_ request: RemoveUserGroupMembersRequest) async throws -> RemoveUserGroupMembersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await removeUserGroupMembersWithOptions(request as! RemoveUserGroupMembersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func renameKnowledgeBaseSourceWithOptions(_ request: RenameKnowledgeBaseSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RenameKnowledgeBaseSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.newName)) {
            body["newName"] = request.newName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RenameKnowledgeBaseSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/renameKnowledgeBaseSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RenameKnowledgeBaseSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func renameKnowledgeBaseSource(_ request: RenameKnowledgeBaseSourceRequest) async throws -> RenameKnowledgeBaseSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await renameKnowledgeBaseSourceWithOptions(request as! RenameKnowledgeBaseSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func renameSourceWithOptions(_ request: RenameSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RenameSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.newName)) {
            body["newName"] = request.newName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RenameSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/renameSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RenameSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func renameSource(_ request: RenameSourceRequest) async throws -> RenameSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await renameSourceWithOptions(request as! RenameSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reparseGroupSourceWithOptions(_ request: ReparseGroupSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReparseGroupSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.forceSync)) {
            body["forceSync"] = request.forceSync!;
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReparseGroupSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/reparseGroupSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReparseGroupSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reparseGroupSource(_ request: ReparseGroupSourceRequest) async throws -> ReparseGroupSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await reparseGroupSourceWithOptions(request as! ReparseGroupSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reparseSourceWithOptions(_ request: ReparseSourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReparseSourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.forceSync)) {
            body["forceSync"] = request.forceSync!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReparseSource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/reparseSource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReparseSourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func reparseSource(_ request: ReparseSourceRequest) async throws -> ReparseSourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await reparseSourceWithOptions(request as! ReparseSourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceGroupSourceFileWithOptions(_ request: ReplaceGroupSourceFileRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReplaceGroupSourceFileResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            body["fileName"] = request.fileName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePath)) {
            body["filePath"] = request.filePath ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePublicUrl)) {
            body["filePublicUrl"] = request.filePublicUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileRecordId)) {
            body["fileRecordId"] = request.fileRecordId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.forceSync)) {
            body["forceSync"] = request.forceSync!;
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReplaceGroupSourceFile",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/replaceGroupSourceFile",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReplaceGroupSourceFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceGroupSourceFile(_ request: ReplaceGroupSourceFileRequest) async throws -> ReplaceGroupSourceFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await replaceGroupSourceFileWithOptions(request as! ReplaceGroupSourceFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceKnowledgeBaseAdminsWithOptions(_ tmpReq: ReplaceKnowledgeBaseAdminsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReplaceKnowledgeBaseAdminsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ReplaceKnowledgeBaseAdminsShrinkRequest = ReplaceKnowledgeBaseAdminsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.userGroupIds)) {
            request.userGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userGroupIds, "userGroupIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userIds)) {
            request.userIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userIds, "userIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupIdsShrink)) {
            body["userGroupIds"] = request.userGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userIdsShrink)) {
            body["userIds"] = request.userIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReplaceKnowledgeBaseAdmins",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/replaceKnowledgeBaseAdmins",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReplaceKnowledgeBaseAdminsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceKnowledgeBaseAdmins(_ request: ReplaceKnowledgeBaseAdminsRequest) async throws -> ReplaceKnowledgeBaseAdminsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await replaceKnowledgeBaseAdminsWithOptions(request as! ReplaceKnowledgeBaseAdminsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceKnowledgeBaseSourceFileWithOptions(_ request: ReplaceKnowledgeBaseSourceFileRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReplaceKnowledgeBaseSourceFileResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            body["fileName"] = request.fileName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePath)) {
            body["filePath"] = request.filePath ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePublicUrl)) {
            body["filePublicUrl"] = request.filePublicUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileRecordId)) {
            body["fileRecordId"] = request.fileRecordId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.forceSync)) {
            body["forceSync"] = request.forceSync!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReplaceKnowledgeBaseSourceFile",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/replaceKnowledgeBaseSourceFile",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReplaceKnowledgeBaseSourceFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceKnowledgeBaseSourceFile(_ request: ReplaceKnowledgeBaseSourceFileRequest) async throws -> ReplaceKnowledgeBaseSourceFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await replaceKnowledgeBaseSourceFileWithOptions(request as! ReplaceKnowledgeBaseSourceFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceKnowledgeBaseSourceObjectBindingsWithOptions(_ tmpReq: ReplaceKnowledgeBaseSourceObjectBindingsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReplaceKnowledgeBaseSourceObjectBindingsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ReplaceKnowledgeBaseSourceObjectBindingsShrinkRequest = ReplaceKnowledgeBaseSourceObjectBindingsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectBindings)) {
            request.objectBindingsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectBindings, "objectBindings", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.objectBindingsShrink)) {
            body["objectBindings"] = request.objectBindingsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReplaceKnowledgeBaseSourceObjectBindings",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/replaceKnowledgeBaseSourceObjectBindings",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReplaceKnowledgeBaseSourceObjectBindingsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceKnowledgeBaseSourceObjectBindings(_ request: ReplaceKnowledgeBaseSourceObjectBindingsRequest) async throws -> ReplaceKnowledgeBaseSourceObjectBindingsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await replaceKnowledgeBaseSourceObjectBindingsWithOptions(request as! ReplaceKnowledgeBaseSourceObjectBindingsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceManualMemoryWithOptions(_ request: ReplaceManualMemoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReplaceManualMemoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ownerType)) {
            body["ownerType"] = request.ownerType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReplaceManualMemory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/replaceManualMemory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReplaceManualMemoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceManualMemory(_ request: ReplaceManualMemoryRequest) async throws -> ReplaceManualMemoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await replaceManualMemoryWithOptions(request as! ReplaceManualMemoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceObjectBindingsWithOptions(_ tmpReq: ReplaceObjectBindingsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReplaceObjectBindingsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ReplaceObjectBindingsShrinkRequest = ReplaceObjectBindingsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectBindings)) {
            request.objectBindingsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectBindings, "objectBindings", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.objectBindingsShrink)) {
            body["objectBindings"] = request.objectBindingsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReplaceObjectBindings",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/replaceObjectBindings",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReplaceObjectBindingsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceObjectBindings(_ request: ReplaceObjectBindingsRequest) async throws -> ReplaceObjectBindingsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await replaceObjectBindingsWithOptions(request as! ReplaceObjectBindingsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replacePersonalSourceObjectBindingsWithOptions(_ tmpReq: ReplacePersonalSourceObjectBindingsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReplacePersonalSourceObjectBindingsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ReplacePersonalSourceObjectBindingsShrinkRequest = ReplacePersonalSourceObjectBindingsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectBindings)) {
            request.objectBindingsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectBindings, "objectBindings", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.objectBindingsShrink)) {
            body["objectBindings"] = request.objectBindingsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReplacePersonalSourceObjectBindings",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/replacePersonalSourceObjectBindings",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReplacePersonalSourceObjectBindingsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replacePersonalSourceObjectBindings(_ request: ReplacePersonalSourceObjectBindingsRequest) async throws -> ReplacePersonalSourceObjectBindingsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await replacePersonalSourceObjectBindingsWithOptions(request as! ReplacePersonalSourceObjectBindingsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceSourceFileWithOptions(_ request: ReplaceSourceFileRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ReplaceSourceFileResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            body["fileName"] = request.fileName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePath)) {
            body["filePath"] = request.filePath ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.filePublicUrl)) {
            body["filePublicUrl"] = request.filePublicUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileRecordId)) {
            body["fileRecordId"] = request.fileRecordId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.forceSync)) {
            body["forceSync"] = request.forceSync!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ReplaceSourceFile",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/replaceSourceFile",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ReplaceSourceFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func replaceSourceFile(_ request: ReplaceSourceFileRequest) async throws -> ReplaceSourceFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await replaceSourceFileWithOptions(request as! ReplaceSourceFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func rerunNodeAIWithOptions(_ request: RerunNodeAIRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RerunNodeAIResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nodeId)) {
            body["nodeId"] = request.nodeId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RerunNodeAI",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/rerunNodeAI",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RerunNodeAIResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func rerunNodeAI(_ request: RerunNodeAIRequest) async throws -> RerunNodeAIResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await rerunNodeAIWithOptions(request as! RerunNodeAIRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func rerunWorkflowNodeWithOptions(_ request: RerunWorkflowNodeRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RerunWorkflowNodeResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nodeKey)) {
            body["nodeKey"] = request.nodeKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.planId)) {
            body["planId"] = request.planId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RerunWorkflowNode",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/rerunWorkflowNode",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RerunWorkflowNodeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func rerunWorkflowNode(_ request: RerunWorkflowNodeRequest) async throws -> RerunWorkflowNodeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await rerunWorkflowNodeWithOptions(request as! RerunWorkflowNodeRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resetPasswordWithOptions(_ request: ResetPasswordRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ResetPasswordResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.passwordEncrypted)) {
            body["passwordEncrypted"] = request.passwordEncrypted ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            body["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ResetPassword",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/resetPassword",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ResetPasswordResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resetPassword(_ request: ResetPasswordRequest) async throws -> ResetPasswordResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await resetPasswordWithOptions(request as! ResetPasswordRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resetTokenWithOptions(_ request: ResetTokenRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ResetTokenResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            body["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ResetToken",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/resetToken",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ResetTokenResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resetToken(_ request: ResetTokenRequest) async throws -> ResetTokenResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await resetTokenWithOptions(request as! ResetTokenRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resetWorkflowNodeConfigurationWithOptions(_ request: ResetWorkflowNodeConfigurationRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ResetWorkflowNodeConfigurationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.expectedVersion)) {
            body["expectedVersion"] = request.expectedVersion!;
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nodeId)) {
            body["nodeId"] = request.nodeId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ResetWorkflowNodeConfiguration",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/resetWorkflowNodeConfiguration",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ResetWorkflowNodeConfigurationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resetWorkflowNodeConfiguration(_ request: ResetWorkflowNodeConfigurationRequest) async throws -> ResetWorkflowNodeConfigurationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await resetWorkflowNodeConfigurationWithOptions(request as! ResetWorkflowNodeConfigurationRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resolveWorkItemArtifactAccessWithOptions(_ request: ResolveWorkItemArtifactAccessRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ResolveWorkItemArtifactAccessResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.artifactId)) {
            body["artifactId"] = request.artifactId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ResolveWorkItemArtifactAccess",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/resolveWorkItemArtifactAccess",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ResolveWorkItemArtifactAccessResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resolveWorkItemArtifactAccess(_ request: ResolveWorkItemArtifactAccessRequest) async throws -> ResolveWorkItemArtifactAccessResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await resolveWorkItemArtifactAccessWithOptions(request as! ResolveWorkItemArtifactAccessRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resolveWorkItemAttachmentAccessWithOptions(_ request: ResolveWorkItemAttachmentAccessRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ResolveWorkItemAttachmentAccessResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.attachmentId)) {
            body["attachmentId"] = request.attachmentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ResolveWorkItemAttachmentAccess",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/resolveWorkItemAttachmentAccess",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ResolveWorkItemAttachmentAccessResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resolveWorkItemAttachmentAccess(_ request: ResolveWorkItemAttachmentAccessRequest) async throws -> ResolveWorkItemAttachmentAccessResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await resolveWorkItemAttachmentAccessWithOptions(request as! ResolveWorkItemAttachmentAccessRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resumeWorkItemWithOptions(_ request: ResumeWorkItemRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ResumeWorkItemResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ResumeWorkItem",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/resumeWorkItem",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ResumeWorkItemResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func resumeWorkItem(_ request: ResumeWorkItemRequest) async throws -> ResumeWorkItemResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await resumeWorkItemWithOptions(request as! ResumeWorkItemRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func retryDirectoryFailedSourcesWithOptions(_ request: RetryDirectoryFailedSourcesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RetryDirectoryFailedSourcesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RetryDirectoryFailedSources",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/retryDirectoryFailedSources",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RetryDirectoryFailedSourcesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func retryDirectoryFailedSources(_ request: RetryDirectoryFailedSourcesRequest) async throws -> RetryDirectoryFailedSourcesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await retryDirectoryFailedSourcesWithOptions(request as! RetryDirectoryFailedSourcesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func retryKnowledgeBaseFailedSourcesWithOptions(_ request: RetryKnowledgeBaseFailedSourcesRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RetryKnowledgeBaseFailedSourcesResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RetryKnowledgeBaseFailedSources",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/retryKnowledgeBaseFailedSources",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RetryKnowledgeBaseFailedSourcesResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func retryKnowledgeBaseFailedSources(_ request: RetryKnowledgeBaseFailedSourcesRequest) async throws -> RetryKnowledgeBaseFailedSourcesResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await retryKnowledgeBaseFailedSourcesWithOptions(request as! RetryKnowledgeBaseFailedSourcesRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func revertGraphDraftResourceWithOptions(_ request: RevertGraphDraftResourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RevertGraphDraftResourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.draftChangeId)) {
            body["draftChangeId"] = request.draftChangeId!;
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RevertGraphDraftResource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/revertGraphDraftResource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RevertGraphDraftResourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func revertGraphDraftResource(_ request: RevertGraphDraftResourceRequest) async throws -> RevertGraphDraftResourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await revertGraphDraftResourceWithOptions(request as! RevertGraphDraftResourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func revokeAgentUsersWithOptions(_ tmpReq: RevokeAgentUsersRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RevokeAgentUsersResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: RevokeAgentUsersShrinkRequest = RevokeAgentUsersShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.userGroupIds)) {
            request.userGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userGroupIds, "userGroupIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userIds)) {
            request.userIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userIds, "userIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupIdsShrink)) {
            body["userGroupIds"] = request.userGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userIdsShrink)) {
            body["userIds"] = request.userIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RevokeAgentUsers",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/revokeAgentUsers",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RevokeAgentUsersResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func revokeAgentUsers(_ request: RevokeAgentUsersRequest) async throws -> RevokeAgentUsersResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await revokeAgentUsersWithOptions(request as! RevokeAgentUsersRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func runSessionScanTaskWithOptions(_ request: RunSessionScanTaskRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RunSessionScanTaskResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.confirmScopeChange)) {
            body["confirmScopeChange"] = request.confirmScopeChange!;
        }
        if (!TeaUtils.Client.isUnset(request.definitionId)) {
            body["definitionId"] = request.definitionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.requestKey)) {
            body["requestKey"] = request.requestKey ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RunSessionScanTask",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/runSessionScanTask",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RunSessionScanTaskResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func runSessionScanTask(_ request: RunSessionScanTaskRequest) async throws -> RunSessionScanTaskResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await runSessionScanTaskWithOptions(request as! RunSessionScanTaskRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func runSkillWithOptions(_ tmpReq: RunSkillRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> RunSkillResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: RunSkillShrinkRequest = RunSkillShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.arguments)) {
            request.argumentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.arguments, "arguments", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.argumentsShrink)) {
            body["arguments"] = request.argumentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.clientToken)) {
            body["clientToken"] = request.clientToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.model)) {
            body["model"] = request.model ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.skillCode)) {
            body["skillCode"] = request.skillCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.skillName)) {
            body["skillName"] = request.skillName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RunSkill",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/runSkill",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RunSkillResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func runSkill(_ request: RunSkillRequest) async throws -> RunSkillResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await runSkillWithOptions(request as! RunSkillRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveGraphDraftBatchDefineWithOptions(_ tmpReq: SaveGraphDraftBatchDefineRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SaveGraphDraftBatchDefineResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SaveGraphDraftBatchDefineShrinkRequest = SaveGraphDraftBatchDefineShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.draftChangeIds)) {
            request.draftChangeIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.draftChangeIds, "draftChangeIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.draftChangeIdsShrink)) {
            body["draftChangeIds"] = request.draftChangeIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.saveMode)) {
            body["saveMode"] = request.saveMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.yamlEdit)) {
            body["yamlEdit"] = request.yamlEdit ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SaveGraphDraftBatchDefine",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/saveGraphDraftBatchDefine",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SaveGraphDraftBatchDefineResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveGraphDraftBatchDefine(_ request: SaveGraphDraftBatchDefineRequest) async throws -> SaveGraphDraftBatchDefineResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await saveGraphDraftBatchDefineWithOptions(request as! SaveGraphDraftBatchDefineRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveGraphDraftResourceWithOptions(_ request: SaveGraphDraftResourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SaveGraphDraftResourceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.elementType)) {
            body["elementType"] = request.elementType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceName)) {
            body["resourceName"] = request.resourceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resourceType)) {
            body["resourceType"] = request.resourceType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.yamlEdit)) {
            body["yamlEdit"] = request.yamlEdit ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SaveGraphDraftResource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/saveGraphDraftResource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SaveGraphDraftResourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveGraphDraftResource(_ request: SaveGraphDraftResourceRequest) async throws -> SaveGraphDraftResourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await saveGraphDraftResourceWithOptions(request as! SaveGraphDraftResourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveGroupOutputFileToGroupResourceWithOptions(_ tmpReq: SaveGroupOutputFileToGroupResourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SaveGroupOutputFileToGroupResourceResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SaveGroupOutputFileToGroupResourceShrinkRequest = SaveGroupOutputFileToGroupResourceShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.itemIds)) {
            request.itemIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.itemIds, "itemIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemIdsShrink)) {
            body["itemIds"] = request.itemIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mode)) {
            body["mode"] = request.mode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SaveGroupOutputFileToGroupResource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/saveGroupOutputFileToGroupResource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SaveGroupOutputFileToGroupResourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveGroupOutputFileToGroupResource(_ request: SaveGroupOutputFileToGroupResourceRequest) async throws -> SaveGroupOutputFileToGroupResourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await saveGroupOutputFileToGroupResourceWithOptions(request as! SaveGroupOutputFileToGroupResourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveGroupOutputFileToPersonalResourceWithOptions(_ tmpReq: SaveGroupOutputFileToPersonalResourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SaveGroupOutputFileToPersonalResourceResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SaveGroupOutputFileToPersonalResourceShrinkRequest = SaveGroupOutputFileToPersonalResourceShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.itemIds)) {
            request.itemIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.itemIds, "itemIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemIdsShrink)) {
            body["itemIds"] = request.itemIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mode)) {
            body["mode"] = request.mode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SaveGroupOutputFileToPersonalResource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/saveGroupOutputFileToPersonalResource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SaveGroupOutputFileToPersonalResourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveGroupOutputFileToPersonalResource(_ request: SaveGroupOutputFileToPersonalResourceRequest) async throws -> SaveGroupOutputFileToPersonalResourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await saveGroupOutputFileToPersonalResourceWithOptions(request as! SaveGroupOutputFileToPersonalResourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveOutputFileToResourceWithOptions(_ tmpReq: SaveOutputFileToResourceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SaveOutputFileToResourceResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SaveOutputFileToResourceShrinkRequest = SaveOutputFileToResourceShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.itemIds)) {
            request.itemIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.itemIds, "itemIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemIdsShrink)) {
            body["itemIds"] = request.itemIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mode)) {
            body["mode"] = request.mode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SaveOutputFileToResource",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/saveOutputFileToResource",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SaveOutputFileToResourceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func saveOutputFileToResource(_ request: SaveOutputFileToResourceRequest) async throws -> SaveOutputFileToResourceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await saveOutputFileToResourceWithOptions(request as! SaveOutputFileToResourceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func scheduleWorkItemWithOptions(_ request: ScheduleWorkItemRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> ScheduleWorkItemResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.idempotencyKey)) {
            body["idempotencyKey"] = request.idempotencyKey ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ScheduleWorkItem",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/scheduleWorkItem",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ScheduleWorkItemResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func scheduleWorkItem(_ request: ScheduleWorkItemRequest) async throws -> ScheduleWorkItemResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await scheduleWorkItemWithOptions(request as! ScheduleWorkItemRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func searchAliDingGroupChatsWithOptions(_ request: SearchAliDingGroupChatsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SearchAliDingGroupChatsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.cursor)) {
            body["cursor"] = request.cursor ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.excludeMuted)) {
            body["excludeMuted"] = request.excludeMuted!;
        }
        if (!TeaUtils.Client.isUnset(request.keyword)) {
            body["keyword"] = request.keyword ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["pageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SearchAliDingGroupChats",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/searchAliDingGroupChats",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SearchAliDingGroupChatsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func searchAliDingGroupChats(_ request: SearchAliDingGroupChatsRequest) async throws -> SearchAliDingGroupChatsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await searchAliDingGroupChatsWithOptions(request as! SearchAliDingGroupChatsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sendAsyncChatMessageWithOptions(_ tmpReq: SendAsyncChatMessageRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SendAsyncChatMessageResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SendAsyncChatMessageShrinkRequest = SendAsyncChatMessageShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.contextItems)) {
            request.contextItemsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.contextItems, "contextItems", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.digitalEmployeeName)) {
            request.digitalEmployeeNameShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.digitalEmployeeName, "digitalEmployeeName", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.files)) {
            request.filesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.files, "files", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.mcpCredentialParameters)) {
            request.mcpCredentialParametersShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.mcpCredentialParameters, "mcpCredentialParameters", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.segments)) {
            request.segmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.segments, "segments", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.taskExecution)) {
            request.taskExecutionShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.taskExecution, "taskExecution", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.autoPreference)) {
            body["autoPreference"] = request.autoPreference ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.contentType)) {
            body["contentType"] = request.contentType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.contextItemsShrink)) {
            body["contextItems"] = request.contextItemsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.digitalEmployeeNameShrink)) {
            body["digitalEmployeeName"] = request.digitalEmployeeNameShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directChat)) {
            body["directChat"] = request.directChat!;
        }
        if (!TeaUtils.Client.isUnset(request.directMaxHistoryRounds)) {
            body["directMaxHistoryRounds"] = request.directMaxHistoryRounds!;
        }
        if (!TeaUtils.Client.isUnset(request.enableWebSearch)) {
            body["enableWebSearch"] = request.enableWebSearch!;
        }
        if (!TeaUtils.Client.isUnset(request.filesShrink)) {
            body["files"] = request.filesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.locale)) {
            body["locale"] = request.locale ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mcpCredentialParametersShrink)) {
            body["mcpCredentialParameters"] = request.mcpCredentialParametersShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.model)) {
            body["model"] = request.model ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reuseLastSession)) {
            body["reuseLastSession"] = request.reuseLastSession!;
        }
        if (!TeaUtils.Client.isUnset(request.segmentsShrink)) {
            body["segments"] = request.segmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.stream)) {
            body["stream"] = request.stream!;
        }
        if (!TeaUtils.Client.isUnset(request.taskExecutionShrink)) {
            body["taskExecution"] = request.taskExecutionShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.thinkingEnabled)) {
            body["thinkingEnabled"] = request.thinkingEnabled!;
        }
        if (!TeaUtils.Client.isUnset(request.thinkingLevel)) {
            body["thinkingLevel"] = request.thinkingLevel ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workMode)) {
            body["workMode"] = request.workMode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SendAsyncChatMessage",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/sendAsyncChatMessage",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SendAsyncChatMessageResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sendAsyncChatMessage(_ request: SendAsyncChatMessageRequest) async throws -> SendAsyncChatMessageResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await sendAsyncChatMessageWithOptions(request as! SendAsyncChatMessageRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sendChatMessageWithOptions(_ tmpReq: SendChatMessageRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SendChatMessageResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SendChatMessageShrinkRequest = SendChatMessageShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.contextItems)) {
            request.contextItemsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.contextItems, "contextItems", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.digitalEmployeeName)) {
            request.digitalEmployeeNameShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.digitalEmployeeName, "digitalEmployeeName", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.files)) {
            request.filesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.files, "files", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.mcpCredentialParameters)) {
            request.mcpCredentialParametersShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.mcpCredentialParameters, "mcpCredentialParameters", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.segments)) {
            request.segmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.segments, "segments", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.taskExecution)) {
            request.taskExecutionShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.taskExecution, "taskExecution", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.autoPreference)) {
            body["autoPreference"] = request.autoPreference ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.contentType)) {
            body["contentType"] = request.contentType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.contextItemsShrink)) {
            body["contextItems"] = request.contextItemsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.digitalEmployeeNameShrink)) {
            body["digitalEmployeeName"] = request.digitalEmployeeNameShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directChat)) {
            body["directChat"] = request.directChat!;
        }
        if (!TeaUtils.Client.isUnset(request.directMaxHistoryRounds)) {
            body["directMaxHistoryRounds"] = request.directMaxHistoryRounds!;
        }
        if (!TeaUtils.Client.isUnset(request.enableWebSearch)) {
            body["enableWebSearch"] = request.enableWebSearch!;
        }
        if (!TeaUtils.Client.isUnset(request.filesShrink)) {
            body["files"] = request.filesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.locale)) {
            body["locale"] = request.locale ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mcpCredentialParametersShrink)) {
            body["mcpCredentialParameters"] = request.mcpCredentialParametersShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.model)) {
            body["model"] = request.model ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reuseLastSession)) {
            body["reuseLastSession"] = request.reuseLastSession!;
        }
        if (!TeaUtils.Client.isUnset(request.segmentsShrink)) {
            body["segments"] = request.segmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.stream)) {
            body["stream"] = request.stream!;
        }
        if (!TeaUtils.Client.isUnset(request.taskExecutionShrink)) {
            body["taskExecution"] = request.taskExecutionShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.thinkingEnabled)) {
            body["thinkingEnabled"] = request.thinkingEnabled!;
        }
        if (!TeaUtils.Client.isUnset(request.thinkingLevel)) {
            body["thinkingLevel"] = request.thinkingLevel ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workMode)) {
            body["workMode"] = request.workMode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SendChatMessage",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/sendChatMessage",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SendChatMessageResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sendChatMessage(_ request: SendChatMessageRequest) async throws -> SendChatMessageResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await sendChatMessageWithOptions(request as! SendChatMessageRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sendWorkItemMessageWithOptions(_ request: SendWorkItemMessageRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SendWorkItemMessageResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.conversationId)) {
            body["conversationId"] = request.conversationId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SendWorkItemMessage",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/sendWorkItemMessage",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SendWorkItemMessageResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sendWorkItemMessage(_ request: SendWorkItemMessageRequest) async throws -> SendWorkItemMessageResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await sendWorkItemMessageWithOptions(request as! SendWorkItemMessageRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func setCollaborationGroupBusinessScopeWithOptions(_ tmpReq: SetCollaborationGroupBusinessScopeRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SetCollaborationGroupBusinessScopeResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SetCollaborationGroupBusinessScopeShrinkRequest = SetCollaborationGroupBusinessScopeShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.coreAttributeNames)) {
            request.coreAttributeNamesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.coreAttributeNames, "coreAttributeNames", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.coreObjectIds)) {
            request.coreObjectIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.coreObjectIds, "coreObjectIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.directAnalysisViews)) {
            request.directAnalysisViewsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.directAnalysisViews, "directAnalysisViews", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.directRelations)) {
            request.directRelationsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.directRelations, "directRelations", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.indirectRelations)) {
            request.indirectRelationsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.indirectRelations, "indirectRelations", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.coreAttributeNamesShrink)) {
            body["coreAttributeNames"] = request.coreAttributeNamesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.coreObjectIdsShrink)) {
            body["coreObjectIds"] = request.coreObjectIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.coreObjectType)) {
            body["coreObjectType"] = request.coreObjectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directAnalysisViewsShrink)) {
            body["directAnalysisViews"] = request.directAnalysisViewsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directRelationsShrink)) {
            body["directRelations"] = request.directRelationsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.expectedScopeVersion)) {
            body["expectedScopeVersion"] = request.expectedScopeVersion!;
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.indirectRelationsShrink)) {
            body["indirectRelations"] = request.indirectRelationsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scopeMode)) {
            body["scopeMode"] = request.scopeMode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SetCollaborationGroupBusinessScope",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/setCollaborationGroupBusinessScope",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SetCollaborationGroupBusinessScopeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func setCollaborationGroupBusinessScope(_ request: SetCollaborationGroupBusinessScopeRequest) async throws -> SetCollaborationGroupBusinessScopeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await setCollaborationGroupBusinessScopeWithOptions(request as! SetCollaborationGroupBusinessScopeRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func setKnowledgeBaseVisibilityWithOptions(_ tmpReq: SetKnowledgeBaseVisibilityRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SetKnowledgeBaseVisibilityResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SetKnowledgeBaseVisibilityShrinkRequest = SetKnowledgeBaseVisibilityShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.userGroupIds)) {
            request.userGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userGroupIds, "userGroupIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userIds)) {
            request.userIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userIds, "userIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.cascadeMode)) {
            body["cascadeMode"] = request.cascadeMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetId)) {
            body["targetId"] = request.targetId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetType)) {
            body["targetType"] = request.targetType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupIdsShrink)) {
            body["userGroupIds"] = request.userGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userIdsShrink)) {
            body["userIds"] = request.userIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visibilityMode)) {
            body["visibilityMode"] = request.visibilityMode ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SetKnowledgeBaseVisibility",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/setKnowledgeBaseVisibility",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SetKnowledgeBaseVisibilityResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func setKnowledgeBaseVisibility(_ request: SetKnowledgeBaseVisibilityRequest) async throws -> SetKnowledgeBaseVisibilityResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await setKnowledgeBaseVisibilityWithOptions(request as! SetKnowledgeBaseVisibilityRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func setWorkItemPinnedWithOptions(_ request: SetWorkItemPinnedRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SetWorkItemPinnedResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pinned)) {
            body["pinned"] = request.pinned!;
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SetWorkItemPinned",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/setWorkItemPinned",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SetWorkItemPinnedResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func setWorkItemPinned(_ request: SetWorkItemPinnedRequest) async throws -> SetWorkItemPinnedResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await setWorkItemPinnedWithOptions(request as! SetWorkItemPinnedRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func setWorkflowTemplateEffectiveVersionWithOptions(_ request: SetWorkflowTemplateEffectiveVersionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SetWorkflowTemplateEffectiveVersionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.version)) {
            body["version"] = request.version ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SetWorkflowTemplateEffectiveVersion",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/setWorkflowTemplateEffectiveVersion",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SetWorkflowTemplateEffectiveVersionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func setWorkflowTemplateEffectiveVersion(_ request: SetWorkflowTemplateEffectiveVersionRequest) async throws -> SetWorkflowTemplateEffectiveVersionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await setWorkflowTemplateEffectiveVersionWithOptions(request as! SetWorkflowTemplateEffectiveVersionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopChatMessageWithOptions(_ request: StopChatMessageRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> StopChatMessageResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            query["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StopChatMessage",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/stopChatMessage",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StopChatMessageResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func stopChatMessage(_ request: StopChatMessageRequest) async throws -> StopChatMessageResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await stopChatMessageWithOptions(request as! StopChatMessageRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func streamChatMessageWithOptions(_ messageId: String, _ request: StreamChatMessageRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> StreamChatMessageResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.lastEventId)) {
            query["lastEventId"] = request.lastEventId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StreamChatMessage",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/streamChatMessage/" + (AlibabaCloudOpenApiUtil.Client.getEncodeParam(messageId)),
            "method": "GET",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StreamChatMessageResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func streamChatMessage(_ messageId: String, _ request: StreamChatMessageRequest) async throws -> StreamChatMessageResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await streamChatMessageWithOptions(messageId as! String, request as! StreamChatMessageRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func submitTodoWithOptions(_ tmpReq: SubmitTodoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SubmitTodoResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SubmitTodoShrinkRequest = SubmitTodoShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.answers)) {
            request.answersShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.answers, "answers", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.answersShrink)) {
            body["answers"] = request.answersShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.todoId)) {
            body["todoId"] = request.todoId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SubmitTodo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/submitTodo",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SubmitTodoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func submitTodo(_ request: SubmitTodoRequest) async throws -> SubmitTodoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await submitTodoWithOptions(request as! SubmitTodoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func submitWorkflowNodeMessageWithOptions(_ request: SubmitWorkflowNodeMessageRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SubmitWorkflowNodeMessageResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nodeId)) {
            body["nodeId"] = request.nodeId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SubmitWorkflowNodeMessage",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/submitWorkflowNodeMessage",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SubmitWorkflowNodeMessageResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func submitWorkflowNodeMessage(_ request: SubmitWorkflowNodeMessageRequest) async throws -> SubmitWorkflowNodeMessageResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await submitWorkflowNodeMessageWithOptions(request as! SubmitWorkflowNodeMessageRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func syncOrgStructureWithOptions(_ tmpReq: SyncOrgStructureRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> SyncOrgStructureResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SyncOrgStructureShrinkRequest = SyncOrgStructureShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.departments)) {
            request.departmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.departments, "departments", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.members)) {
            request.membersShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.members, "members", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.corpId)) {
            body["corpId"] = request.corpId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.departmentsShrink)) {
            body["departments"] = request.departmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.membersShrink)) {
            body["members"] = request.membersShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.platformType)) {
            body["platformType"] = request.platformType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ssoSettingsId)) {
            body["ssoSettingsId"] = request.ssoSettingsId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.syncMembers)) {
            body["syncMembers"] = request.syncMembers!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SyncOrgStructure",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/syncOrgStructure",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SyncOrgStructureResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func syncOrgStructure(_ request: SyncOrgStructureRequest) async throws -> SyncOrgStructureResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await syncOrgStructureWithOptions(request as! SyncOrgStructureRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func terminateInstanceWithOptions(_ request: TerminateInstanceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> TerminateInstanceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reason)) {
            body["reason"] = request.reason ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TerminateInstance",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/terminateInstance",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TerminateInstanceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func terminateInstance(_ request: TerminateInstanceRequest) async throws -> TerminateInstanceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await terminateInstanceWithOptions(request as! TerminateInstanceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func togglePrimaryObjectFavoriteWithOptions(_ tmpReq: TogglePrimaryObjectFavoriteRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> TogglePrimaryObjectFavoriteResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: TogglePrimaryObjectFavoriteShrinkRequest = TogglePrimaryObjectFavoriteShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.objectIds)) {
            request.objectIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectIds, "objectIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.action)) {
            body["action"] = request.action ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectIdsShrink)) {
            body["objectIds"] = request.objectIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectType)) {
            body["objectType"] = request.objectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TogglePrimaryObjectFavorite",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/togglePrimaryObjectFavorite",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TogglePrimaryObjectFavoriteResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func togglePrimaryObjectFavorite(_ request: TogglePrimaryObjectFavoriteRequest) async throws -> TogglePrimaryObjectFavoriteResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await togglePrimaryObjectFavoriteWithOptions(request as! TogglePrimaryObjectFavoriteRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func transcribeChatVoiceWithOptions(_ request: TranscribeChatVoiceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> TranscribeChatVoiceResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.contentType)) {
            body["contentType"] = request.contentType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileContentBase64)) {
            body["fileContentBase64"] = request.fileContentBase64 ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            body["fileName"] = request.fileName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileUrl)) {
            body["fileUrl"] = request.fileUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TranscribeChatVoice",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/transcribeChatVoice",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TranscribeChatVoiceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func transcribeChatVoice(_ request: TranscribeChatVoiceRequest) async throws -> TranscribeChatVoiceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await transcribeChatVoiceWithOptions(request as! TranscribeChatVoiceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func transcribeChatVoiceAdvance(_ request: TranscribeChatVoiceAdvanceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> TranscribeChatVoiceResponse {
        var credentialModel: AlibabaCloudCredentials.CredentialModel? = nil
        if (TeaUtils.Client.isUnset(self._credential)) {
            throw Tea.ReuqestError([
                "code": "InvalidCredentials",
                "message": "Please set up the credentials correctly. If you are setting them through environment variables, please ensure that ALIBABA_CLOUD_ACCESS_KEY_ID and ALIBABA_CLOUD_ACCESS_KEY_SECRET are set correctly. See https://help.aliyun.com/zh/sdk/developer-reference/configure-the-alibaba-cloud-accesskey-environment-variable-on-linux-macos-and-windows-systems for more details."
            ])
        }
        credentialModel = try await self._credential!.getCredential()
        var accessKeyId: String = credentialModel.accessKeyId ?? ""
        var accessKeySecret: String = credentialModel.accessKeySecret ?? ""
        var securityToken: String = credentialModel.securityToken ?? ""
        var credentialType: String = credentialModel.type ?? ""
        var openPlatformEndpoint: String = self._openPlatformEndpoint ?? ""
        if (TeaUtils.Client.empty(openPlatformEndpoint)) {
            openPlatformEndpoint = "openplatform.aliyuncs.com"
        }
        if (TeaUtils.Client.isUnset(credentialType)) {
            credentialType = "access_key"
        }
        var authConfig: AlibabacloudOpenApi.Config = AlibabacloudOpenApi.Config([
            "accessKeyId": accessKeyId as! String,
            "accessKeySecret": accessKeySecret as! String,
            "securityToken": securityToken as! String,
            "type": credentialType as! String,
            "endpoint": openPlatformEndpoint as! String,
            "protocol": self._protocol ?? "",
            "regionId": self._regionId ?? ""
        ])
        var authClient: AlibabacloudOpenApi.Client = try AlibabacloudOpenApi.Client(authConfig)
        var authRequest: [String: String] = [
            "Product": "WinNexo",
            "RegionId": self._regionId ?? ""
        ]
        var authReq: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(authRequest)
        ])
        var authParams: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AuthorizeFileUpload",
            "version": "2019-12-19",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "GET",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var authResponse: [String: Any] = [:]
        var fileObj: TeaFileForm.FileField = TeaFileForm.FileField([:])
        var ossHeader: [String: Any] = [:]
        var tmpBody: [String: Any] = [:]
        var useAccelerate: Bool = false
        var authResponseBody: [String: String] = [:]
        var transcribeChatVoiceReq: TranscribeChatVoiceRequest = TranscribeChatVoiceRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(request, transcribeChatVoiceReq)
        if (!TeaUtils.Client.isUnset(request.fileUrlObject)) {
            var tmpResp0: Any = try await authClient.callApi(authParams as! AlibabacloudOpenApi.Params, authReq as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
            authResponse = try TeaUtils.Client.assertAsMap(tmpResp0)
            tmpBody = try TeaUtils.Client.assertAsMap(authResponse["body"])
            useAccelerate = try TeaUtils.Client.assertAsBoolean(tmpBody["UseAccelerate"])
            authResponseBody = TeaUtils.Client.stringifyMapValue(tmpBody)
            fileObj = TeaFileForm.FileField([
                "filename": authResponseBody["ObjectKey"] ?? "",
                "content": request.fileUrlObject!,
                "contentType": ""
            ])
            ossHeader = [
                "host": authResponseBody["Endpoint"] ?? "",
                "OSSAccessKeyId": authResponseBody["AccessKeyId"] ?? "",
                "policy": authResponseBody["EncodedPolicy"] ?? "",
                "Signature": authResponseBody["Signature"] ?? "",
                "key": authResponseBody["ObjectKey"] ?? "",
                "file": fileObj as! TeaFileForm.FileField,
                "success_action_status": "201"
            ]
            try await _uploadOSSObject(authResponseBody["Bucket"] ?? "", ossHeader as! [String: Any], useAccelerate as! Bool, runtime as! TeaUtils.RuntimeOptions)
            transcribeChatVoiceReq.fileUrl = "http://" + (authResponseBody["Bucket"] ?? "") + "." + (authResponseBody["Endpoint"] ?? "") + "/" + (authResponseBody["ObjectKey"] ?? "")
        }
        var transcribeChatVoiceResp: TranscribeChatVoiceResponse = try await transcribeChatVoiceWithOptions(transcribeChatVoiceReq as! TranscribeChatVoiceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
        return transcribeChatVoiceResp as! TranscribeChatVoiceResponse
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func transferTodoWithOptions(_ tmpReq: TransferTodoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> TransferTodoResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: TransferTodoShrinkRequest = TransferTodoShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.targetUserIds)) {
            request.targetUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.targetUserIds, "targetUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.comment)) {
            body["comment"] = request.comment ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetUserIdsShrink)) {
            body["targetUserIds"] = request.targetUserIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.todoId)) {
            body["todoId"] = request.todoId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TransferTodo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/transferTodo",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TransferTodoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func transferTodo(_ request: TransferTodoRequest) async throws -> TransferTodoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await transferTodoWithOptions(request as! TransferTodoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateAgentWithOptions(_ tmpReq: UpdateAgentRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateAgentResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateAgentShrinkRequest = UpdateAgentShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.businessAnalysis)) {
            request.businessAnalysisShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.businessAnalysis, "businessAnalysis", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.businessLogics)) {
            request.businessLogicsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.businessLogics, "businessLogics", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.connectionCodes)) {
            request.connectionCodesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.connectionCodes, "connectionCodes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.linkedDirectories)) {
            request.linkedDirectoriesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.linkedDirectories, "linkedDirectories", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.recommendedSkills)) {
            request.recommendedSkillsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.recommendedSkills, "recommendedSkills", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.relationObjectTypes)) {
            request.relationObjectTypesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.relationObjectTypes, "relationObjectTypes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.skills)) {
            request.skillsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.skills, "skills", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentId)) {
            body["agentId"] = request.agentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.avatarUrl)) {
            body["avatarUrl"] = request.avatarUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.businessAnalysisShrink)) {
            body["businessAnalysis"] = request.businessAnalysisShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.businessLogicsShrink)) {
            body["businessLogics"] = request.businessLogicsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.clearDepartment)) {
            body["clearDepartment"] = request.clearDepartment!;
        }
        if (!TeaUtils.Client.isUnset(request.connectionCodesShrink)) {
            body["connectionCodes"] = request.connectionCodesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.departmentId)) {
            body["departmentId"] = request.departmentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.displayName)) {
            body["displayName"] = request.displayName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.jobDescription)) {
            body["jobDescription"] = request.jobDescription ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.linkedDirectoriesShrink)) {
            body["linkedDirectories"] = request.linkedDirectoriesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.primaryObjectType)) {
            body["primaryObjectType"] = request.primaryObjectType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recommendedSkillsShrink)) {
            body["recommendedSkills"] = request.recommendedSkillsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.relationObjectTypesShrink)) {
            body["relationObjectTypes"] = request.relationObjectTypesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.skillsShrink)) {
            body["skills"] = request.skillsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateAgent",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateAgent",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateAgentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateAgent(_ request: UpdateAgentRequest) async throws -> UpdateAgentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateAgentWithOptions(request as! UpdateAgentRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateAgentAuthModeWithOptions(_ request: UpdateAgentAuthModeRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateAgentAuthModeResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.authMode)) {
            body["authMode"] = request.authMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateAgentAuthMode",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateAgentAuthMode",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateAgentAuthModeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateAgentAuthMode(_ request: UpdateAgentAuthModeRequest) async throws -> UpdateAgentAuthModeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateAgentAuthModeWithOptions(request as! UpdateAgentAuthModeRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateChatSessionWithOptions(_ request: UpdateChatSessionRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateChatSessionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.model)) {
            body["model"] = request.model ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            body["title"] = request.title ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateChatSession",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateChatSession",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateChatSessionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateChatSession(_ request: UpdateChatSessionRequest) async throws -> UpdateChatSessionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateChatSessionWithOptions(request as! UpdateChatSessionRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateCollaborationGroupWithOptions(_ request: UpdateCollaborationGroupRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateCollaborationGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.expectedVersion)) {
            body["expectedVersion"] = request.expectedVersion!;
        }
        if (!TeaUtils.Client.isUnset(request.goal)) {
            body["goal"] = request.goal ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateCollaborationGroup",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateCollaborationGroup",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateCollaborationGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateCollaborationGroup(_ request: UpdateCollaborationGroupRequest) async throws -> UpdateCollaborationGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateCollaborationGroupWithOptions(request as! UpdateCollaborationGroupRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateCollaborationGroupAgentsWithOptions(_ tmpReq: UpdateCollaborationGroupAgentsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateCollaborationGroupAgentsResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateCollaborationGroupAgentsShrinkRequest = UpdateCollaborationGroupAgentsShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.agentNames)) {
            request.agentNamesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.agentNames, "agentNames", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentNamesShrink)) {
            body["agentNames"] = request.agentNamesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.expectedVersion)) {
            body["expectedVersion"] = request.expectedVersion!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateCollaborationGroupAgents",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateCollaborationGroupAgents",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateCollaborationGroupAgentsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateCollaborationGroupAgents(_ request: UpdateCollaborationGroupAgentsRequest) async throws -> UpdateCollaborationGroupAgentsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateCollaborationGroupAgentsWithOptions(request as! UpdateCollaborationGroupAgentsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDirectoryWithOptions(_ request: UpdateDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateDirectoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentId)) {
            body["parentId"] = request.parentId!;
        }
        if (!TeaUtils.Client.isUnset(request.path)) {
            body["path"] = request.path ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDirectory(_ request: UpdateDirectoryRequest) async throws -> UpdateDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateDirectoryWithOptions(request as! UpdateDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateGraphInfoWithOptions(_ request: UpdateGraphInfoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateGraphInfoResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.businessProfile)) {
            body["businessProfile"] = request.businessProfile ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.displayName)) {
            body["displayName"] = request.displayName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateGraphInfo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateGraphInfo",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateGraphInfoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateGraphInfo(_ request: UpdateGraphInfoRequest) async throws -> UpdateGraphInfoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateGraphInfoWithOptions(request as! UpdateGraphInfoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateGroupDirectoryWithOptions(_ request: UpdateGroupDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateGroupDirectoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateGroupDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateGroupDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateGroupDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateGroupDirectory(_ request: UpdateGroupDirectoryRequest) async throws -> UpdateGroupDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateGroupDirectoryWithOptions(request as! UpdateGroupDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateGroupSourceContentWithOptions(_ request: UpdateGroupSourceContentRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateGroupSourceContentResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.forceSync)) {
            body["forceSync"] = request.forceSync!;
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateGroupSourceContent",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateGroupSourceContent",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateGroupSourceContentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateGroupSourceContent(_ request: UpdateGroupSourceContentRequest) async throws -> UpdateGroupSourceContentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateGroupSourceContentWithOptions(request as! UpdateGroupSourceContentRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateKnowledgeBaseDirectoryWithOptions(_ request: UpdateKnowledgeBaseDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateKnowledgeBaseDirectoryResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentDirectoryId)) {
            body["parentDirectoryId"] = request.parentDirectoryId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateKnowledgeBaseDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateKnowledgeBaseDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateKnowledgeBaseDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateKnowledgeBaseDirectory(_ request: UpdateKnowledgeBaseDirectoryRequest) async throws -> UpdateKnowledgeBaseDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateKnowledgeBaseDirectoryWithOptions(request as! UpdateKnowledgeBaseDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateKnowledgeBaseSmartIndexConfigurationWithOptions(_ request: UpdateKnowledgeBaseSmartIndexConfigurationRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateKnowledgeBaseSmartIndexConfigurationResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.cronExpression)) {
            body["cronExpression"] = request.cronExpression ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.enabled)) {
            body["enabled"] = request.enabled!;
        }
        if (!TeaUtils.Client.isUnset(request.expectedRevision)) {
            body["expectedRevision"] = request.expectedRevision!;
        }
        if (!TeaUtils.Client.isUnset(request.timezone)) {
            body["timezone"] = request.timezone ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateKnowledgeBaseSmartIndexConfiguration",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateKnowledgeBaseSmartIndexConfiguration",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateKnowledgeBaseSmartIndexConfigurationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateKnowledgeBaseSmartIndexConfiguration(_ request: UpdateKnowledgeBaseSmartIndexConfigurationRequest) async throws -> UpdateKnowledgeBaseSmartIndexConfigurationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateKnowledgeBaseSmartIndexConfigurationWithOptions(request as! UpdateKnowledgeBaseSmartIndexConfigurationRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateKnowledgeBaseSourceContentWithOptions(_ request: UpdateKnowledgeBaseSourceContentRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateKnowledgeBaseSourceContentResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.forceSync)) {
            body["forceSync"] = request.forceSync!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateKnowledgeBaseSourceContent",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateKnowledgeBaseSourceContent",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateKnowledgeBaseSourceContentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateKnowledgeBaseSourceContent(_ request: UpdateKnowledgeBaseSourceContentRequest) async throws -> UpdateKnowledgeBaseSourceContentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateKnowledgeBaseSourceContentWithOptions(request as! UpdateKnowledgeBaseSourceContentRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateKnowledgeBaseSourceTagsWithOptions(_ request: UpdateKnowledgeBaseSourceTagsRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateKnowledgeBaseSourceTagsResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTags)) {
            body["sourceTags"] = request.sourceTags ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateKnowledgeBaseSourceTags",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateKnowledgeBaseSourceTags",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateKnowledgeBaseSourceTagsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateKnowledgeBaseSourceTags(_ request: UpdateKnowledgeBaseSourceTagsRequest) async throws -> UpdateKnowledgeBaseSourceTagsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateKnowledgeBaseSourceTagsWithOptions(request as! UpdateKnowledgeBaseSourceTagsRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateMemoryAutoExtractionSwitchWithOptions(_ request: UpdateMemoryAutoExtractionSwitchRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateMemoryAutoExtractionSwitchResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.clearExisting)) {
            body["clearExisting"] = request.clearExisting!;
        }
        if (!TeaUtils.Client.isUnset(request.enabled)) {
            body["enabled"] = request.enabled!;
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["groupId"] = request.groupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ownerType)) {
            body["ownerType"] = request.ownerType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateMemoryAutoExtractionSwitch",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateMemoryAutoExtractionSwitch",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateMemoryAutoExtractionSwitchResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateMemoryAutoExtractionSwitch(_ request: UpdateMemoryAutoExtractionSwitchRequest) async throws -> UpdateMemoryAutoExtractionSwitchResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateMemoryAutoExtractionSwitchWithOptions(request as! UpdateMemoryAutoExtractionSwitchRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateScheduledTaskWithOptions(_ tmpReq: UpdateScheduledTaskRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateScheduledTaskResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateScheduledTaskShrinkRequest = UpdateScheduledTaskShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.description_)) {
            request.descriptionShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.description_, "description", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.digitalEmployeeName)) {
            request.digitalEmployeeNameShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.digitalEmployeeName, "digitalEmployeeName", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.segments)) {
            request.segmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.segments, "segments", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.taskDetail)) {
            request.taskDetailShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.taskDetail, "taskDetail", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.triggerConfig)) {
            request.triggerConfigShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.triggerConfig, "triggerConfig", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.visibleMemberUserIds)) {
            request.visibleMemberUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.visibleMemberUserIds, "visibleMemberUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.autoPreference)) {
            body["autoPreference"] = request.autoPreference ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.descriptionShrink)) {
            body["description"] = request.descriptionShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.digitalEmployeeNameShrink)) {
            body["digitalEmployeeName"] = request.digitalEmployeeNameShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.isOpen)) {
            body["isOpen"] = request.isOpen!;
        }
        if (!TeaUtils.Client.isUnset(request.model)) {
            body["model"] = request.model ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.outputMode)) {
            body["outputMode"] = request.outputMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.segmentsShrink)) {
            body["segments"] = request.segmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskDetailShrink)) {
            body["taskDetail"] = request.taskDetailShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            body["taskId"] = request.taskId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.triggerConfigShrink)) {
            body["triggerConfig"] = request.triggerConfigShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visibility)) {
            body["visibility"] = request.visibility ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visibleMemberUserIdsShrink)) {
            body["visibleMemberUserIds"] = request.visibleMemberUserIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateScheduledTask",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateScheduledTask",
            "method": "PUT",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateScheduledTaskResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateScheduledTask(_ request: UpdateScheduledTaskRequest) async throws -> UpdateScheduledTaskResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateScheduledTaskWithOptions(request as! UpdateScheduledTaskRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSessionScanTaskWithOptions(_ tmpReq: UpdateSessionScanTaskRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateSessionScanTaskResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateSessionScanTaskShrinkRequest = UpdateSessionScanTaskShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.agents)) {
            request.agentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.agents, "agents", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.analysis)) {
            request.analysisShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.analysis, "analysis", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.fixedWindow)) {
            request.fixedWindowShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.fixedWindow, "fixedWindow", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.scope)) {
            request.scopeShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.scope, "scope", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.agentsShrink)) {
            body["agents"] = request.agentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.allPositions)) {
            body["allPositions"] = request.allPositions!;
        }
        if (!TeaUtils.Client.isUnset(request.analysisShrink)) {
            body["analysis"] = request.analysisShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.analysisType)) {
            body["analysisType"] = request.analysisType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.confirmScopeChange)) {
            body["confirmScopeChange"] = request.confirmScopeChange!;
        }
        if (!TeaUtils.Client.isUnset(request.definitionId)) {
            body["definitionId"] = request.definitionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.executionMode)) {
            body["executionMode"] = request.executionMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fixedWindowShrink)) {
            body["fixedWindow"] = request.fixedWindowShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.graphName)) {
            body["graphName"] = request.graphName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includeCollaboration)) {
            body["includeCollaboration"] = request.includeCollaboration!;
        }
        if (!TeaUtils.Client.isUnset(request.maxRetryCount)) {
            body["maxRetryCount"] = request.maxRetryCount!;
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scopeShrink)) {
            body["scope"] = request.scopeShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.version)) {
            body["version"] = request.version!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateSessionScanTask",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateSessionScanTask",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateSessionScanTaskResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSessionScanTask(_ request: UpdateSessionScanTaskRequest) async throws -> UpdateSessionScanTaskResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateSessionScanTaskWithOptions(request as! UpdateSessionScanTaskRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateShareWithOptions(_ tmpReq: UpdateShareRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateShareResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateShareShrinkRequest = UpdateShareShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.shareUserGroupIds)) {
            request.shareUserGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.shareUserGroupIds, "shareUserGroupIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.shareUserIds)) {
            request.shareUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.shareUserIds, "shareUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.outputItemId)) {
            body["outputItemId"] = request.outputItemId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.outputItemName)) {
            body["outputItemName"] = request.outputItemName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.refreshShareLink)) {
            body["refreshShareLink"] = request.refreshShareLink!;
        }
        if (!TeaUtils.Client.isUnset(request.sessionId)) {
            body["sessionId"] = request.sessionId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareAccessType)) {
            body["shareAccessType"] = request.shareAccessType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareEnabled)) {
            body["shareEnabled"] = request.shareEnabled!;
        }
        if (!TeaUtils.Client.isUnset(request.shareUserGroupIdsShrink)) {
            body["shareUserGroupIds"] = request.shareUserGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shareUserIdsShrink)) {
            body["shareUserIds"] = request.shareUserIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetType)) {
            body["targetType"] = request.targetType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateShare",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateShare",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateShareResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateShare(_ request: UpdateShareRequest) async throws -> UpdateShareResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateShareWithOptions(request as! UpdateShareRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSourceContentWithOptions(_ request: UpdateSourceContentRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateSourceContentResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.content)) {
            body["content"] = request.content ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.forceSync)) {
            body["forceSync"] = request.forceSync!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceId)) {
            body["sourceId"] = request.sourceId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateSourceContent",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateSourceContent",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateSourceContentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateSourceContent(_ request: UpdateSourceContentRequest) async throws -> UpdateSourceContentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateSourceContentWithOptions(request as! UpdateSourceContentRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateTenantDirectoryWithOptions(_ tmpReq: UpdateTenantDirectoryRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateTenantDirectoryResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateTenantDirectoryShrinkRequest = UpdateTenantDirectoryShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.operatingObjectNames)) {
            request.operatingObjectNamesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.operatingObjectNames, "operatingObjectNames", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.changeRecordEnabled)) {
            body["changeRecordEnabled"] = request.changeRecordEnabled!;
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.directoryId)) {
            body["directoryId"] = request.directoryId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ooVisibilityMode)) {
            body["ooVisibilityMode"] = request.ooVisibilityMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectNamesShrink)) {
            body["operatingObjectNames"] = request.operatingObjectNamesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.parentId)) {
            body["parentId"] = request.parentId!;
        }
        if (!TeaUtils.Client.isUnset(request.path)) {
            body["path"] = request.path ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateTenantDirectory",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateTenantDirectory",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateTenantDirectoryResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateTenantDirectory(_ request: UpdateTenantDirectoryRequest) async throws -> UpdateTenantDirectoryResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateTenantDirectoryWithOptions(request as! UpdateTenantDirectoryRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateUserWithOptions(_ tmpReq: UpdateUserRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateUserResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateUserShrinkRequest = UpdateUserShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.roleCodes)) {
            request.roleCodesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.roleCodes, "roleCodes", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userGroupIds)) {
            request.userGroupIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userGroupIds, "userGroupIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.displayName)) {
            body["displayName"] = request.displayName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.isActive)) {
            body["isActive"] = request.isActive!;
        }
        if (!TeaUtils.Client.isUnset(request.roleCodesShrink)) {
            body["roleCodes"] = request.roleCodesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupIdsShrink)) {
            body["userGroupIds"] = request.userGroupIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.wnUserId)) {
            body["wnUserId"] = request.wnUserId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateUser",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateUser",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateUserResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateUser(_ request: UpdateUserRequest) async throws -> UpdateUserResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateUserWithOptions(request as! UpdateUserRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateUserGroupWithOptions(_ request: UpdateUserGroupRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateUserGroupResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.moveToRoot)) {
            body["moveToRoot"] = request.moveToRoot!;
        }
        if (!TeaUtils.Client.isUnset(request.parentId)) {
            body["parentId"] = request.parentId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupId)) {
            body["userGroupId"] = request.userGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userGroupName)) {
            body["userGroupName"] = request.userGroupName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateUserGroup",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateUserGroup",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateUserGroupResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateUserGroup(_ request: UpdateUserGroupRequest) async throws -> UpdateUserGroupResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateUserGroupWithOptions(request as! UpdateUserGroupRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateUserInfoWithOptions(_ request: UpdateUserInfoRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateUserInfoResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.avatar)) {
            body["avatar"] = request.avatar ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.languagePreference)) {
            body["languagePreference"] = request.languagePreference ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.name)) {
            body["name"] = request.name ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.offering)) {
            body["offering"] = request.offering ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.profileRoleInfo)) {
            body["profileRoleInfo"] = request.profileRoleInfo ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.selfIntroduction)) {
            body["selfIntroduction"] = request.selfIntroduction ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateUserInfo",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateUserInfo",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateUserInfoResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateUserInfo(_ request: UpdateUserInfoRequest) async throws -> UpdateUserInfoResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateUserInfoWithOptions(request as! UpdateUserInfoRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateWorkItemWithOptions(_ tmpReq: UpdateWorkItemRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateWorkItemResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateWorkItemShrinkRequest = UpdateWorkItemShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.attachments)) {
            request.attachmentsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.attachments, "attachments", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.collaboratorUserIds)) {
            request.collaboratorUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.collaboratorUserIds, "collaboratorUserIds", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.workflowTemplateIds)) {
            request.workflowTemplateIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.workflowTemplateIds, "workflowTemplateIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.acceptanceCriteria)) {
            body["acceptanceCriteria"] = request.acceptanceCriteria ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.attachmentsShrink)) {
            body["attachments"] = request.attachmentsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaboratorUserIdsShrink)) {
            body["collaboratorUserIds"] = request.collaboratorUserIdsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.conversationId)) {
            body["conversationId"] = request.conversationId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.expectedVersion)) {
            body["expectedVersion"] = request.expectedVersion!;
        }
        if (!TeaUtils.Client.isUnset(request.ownerUserId)) {
            body["ownerUserId"] = request.ownerUserId!;
        }
        if (!TeaUtils.Client.isUnset(request.priority)) {
            body["priority"] = request.priority ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            body["title"] = request.title ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workItemId)) {
            body["workItemId"] = request.workItemId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.workflowTemplateIdsShrink)) {
            body["workflowTemplateIds"] = request.workflowTemplateIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateWorkItem",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateWorkItem",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateWorkItemResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateWorkItem(_ request: UpdateWorkItemRequest) async throws -> UpdateWorkItemResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateWorkItemWithOptions(request as! UpdateWorkItemRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateWorkflowNodeConfigurationWithOptions(_ tmpReq: UpdateWorkflowNodeConfigurationRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateWorkflowNodeConfigurationResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateWorkflowNodeConfigurationShrinkRequest = UpdateWorkflowNodeConfigurationShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.executor)) {
            request.executorShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.executor, "executor", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.responsibleUserIds)) {
            request.responsibleUserIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.responsibleUserIds, "responsibleUserIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.executorShrink)) {
            body["executor"] = request.executorShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.expectedVersion)) {
            body["expectedVersion"] = request.expectedVersion!;
        }
        if (!TeaUtils.Client.isUnset(request.instanceId)) {
            body["instanceId"] = request.instanceId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.model)) {
            body["model"] = request.model ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nodeId)) {
            body["nodeId"] = request.nodeId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.responsibleUserIdsShrink)) {
            body["responsibleUserIds"] = request.responsibleUserIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateWorkflowNodeConfiguration",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateWorkflowNodeConfiguration",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateWorkflowNodeConfigurationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateWorkflowNodeConfiguration(_ request: UpdateWorkflowNodeConfigurationRequest) async throws -> UpdateWorkflowNodeConfigurationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateWorkflowNodeConfigurationWithOptions(request as! UpdateWorkflowNodeConfigurationRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateWorkflowTemplateWithOptions(_ tmpReq: UpdateWorkflowTemplateRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateWorkflowTemplateResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateWorkflowTemplateShrinkRequest = UpdateWorkflowTemplateShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.definition)) {
            request.definitionShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.definition, "definition", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.action)) {
            body["action"] = request.action ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.collaborationGroupId)) {
            body["collaborationGroupId"] = request.collaborationGroupId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.definitionShrink)) {
            body["definition"] = request.definitionShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceVersion)) {
            body["sourceVersion"] = request.sourceVersion ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.templateId)) {
            body["templateId"] = request.templateId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.version)) {
            body["version"] = request.version ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.versionDescription)) {
            body["versionDescription"] = request.versionDescription ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateWorkflowTemplate",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/updateWorkflowTemplate",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateWorkflowTemplateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateWorkflowTemplate(_ request: UpdateWorkflowTemplateRequest) async throws -> UpdateWorkflowTemplateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await updateWorkflowTemplateWithOptions(request as! UpdateWorkflowTemplateRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func uploadChatFileWithOptions(_ request: UploadChatFileRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UploadChatFileResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.contentType)) {
            body["contentType"] = request.contentType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            body["fileName"] = request.fileName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileUrl)) {
            body["fileUrl"] = request.fileUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.operatingObjectName)) {
            body["operatingObjectName"] = request.operatingObjectName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UploadChatFile",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/uploadChatFile",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UploadChatFileResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func uploadChatFile(_ request: UploadChatFileRequest) async throws -> UploadChatFileResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await uploadChatFileWithOptions(request as! UploadChatFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func uploadChatFileAdvance(_ request: UploadChatFileAdvanceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UploadChatFileResponse {
        var credentialModel: AlibabaCloudCredentials.CredentialModel? = nil
        if (TeaUtils.Client.isUnset(self._credential)) {
            throw Tea.ReuqestError([
                "code": "InvalidCredentials",
                "message": "Please set up the credentials correctly. If you are setting them through environment variables, please ensure that ALIBABA_CLOUD_ACCESS_KEY_ID and ALIBABA_CLOUD_ACCESS_KEY_SECRET are set correctly. See https://help.aliyun.com/zh/sdk/developer-reference/configure-the-alibaba-cloud-accesskey-environment-variable-on-linux-macos-and-windows-systems for more details."
            ])
        }
        credentialModel = try await self._credential!.getCredential()
        var accessKeyId: String = credentialModel.accessKeyId ?? ""
        var accessKeySecret: String = credentialModel.accessKeySecret ?? ""
        var securityToken: String = credentialModel.securityToken ?? ""
        var credentialType: String = credentialModel.type ?? ""
        var openPlatformEndpoint: String = self._openPlatformEndpoint ?? ""
        if (TeaUtils.Client.empty(openPlatformEndpoint)) {
            openPlatformEndpoint = "openplatform.aliyuncs.com"
        }
        if (TeaUtils.Client.isUnset(credentialType)) {
            credentialType = "access_key"
        }
        var authConfig: AlibabacloudOpenApi.Config = AlibabacloudOpenApi.Config([
            "accessKeyId": accessKeyId as! String,
            "accessKeySecret": accessKeySecret as! String,
            "securityToken": securityToken as! String,
            "type": credentialType as! String,
            "endpoint": openPlatformEndpoint as! String,
            "protocol": self._protocol ?? "",
            "regionId": self._regionId ?? ""
        ])
        var authClient: AlibabacloudOpenApi.Client = try AlibabacloudOpenApi.Client(authConfig)
        var authRequest: [String: String] = [
            "Product": "WinNexo",
            "RegionId": self._regionId ?? ""
        ]
        var authReq: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(authRequest)
        ])
        var authParams: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AuthorizeFileUpload",
            "version": "2019-12-19",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "GET",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var authResponse: [String: Any] = [:]
        var fileObj: TeaFileForm.FileField = TeaFileForm.FileField([:])
        var ossHeader: [String: Any] = [:]
        var tmpBody: [String: Any] = [:]
        var useAccelerate: Bool = false
        var authResponseBody: [String: String] = [:]
        var uploadChatFileReq: UploadChatFileRequest = UploadChatFileRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(request, uploadChatFileReq)
        if (!TeaUtils.Client.isUnset(request.fileUrlObject)) {
            var tmpResp0: Any = try await authClient.callApi(authParams as! AlibabacloudOpenApi.Params, authReq as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
            authResponse = try TeaUtils.Client.assertAsMap(tmpResp0)
            tmpBody = try TeaUtils.Client.assertAsMap(authResponse["body"])
            useAccelerate = try TeaUtils.Client.assertAsBoolean(tmpBody["UseAccelerate"])
            authResponseBody = TeaUtils.Client.stringifyMapValue(tmpBody)
            fileObj = TeaFileForm.FileField([
                "filename": authResponseBody["ObjectKey"] ?? "",
                "content": request.fileUrlObject!,
                "contentType": ""
            ])
            ossHeader = [
                "host": authResponseBody["Endpoint"] ?? "",
                "OSSAccessKeyId": authResponseBody["AccessKeyId"] ?? "",
                "policy": authResponseBody["EncodedPolicy"] ?? "",
                "Signature": authResponseBody["Signature"] ?? "",
                "key": authResponseBody["ObjectKey"] ?? "",
                "file": fileObj as! TeaFileForm.FileField,
                "success_action_status": "201"
            ]
            try await _uploadOSSObject(authResponseBody["Bucket"] ?? "", ossHeader as! [String: Any], useAccelerate as! Bool, runtime as! TeaUtils.RuntimeOptions)
            uploadChatFileReq.fileUrl = "http://" + (authResponseBody["Bucket"] ?? "") + "." + (authResponseBody["Endpoint"] ?? "") + "/" + (authResponseBody["ObjectKey"] ?? "")
        }
        var uploadChatFileResp: UploadChatFileResponse = try await uploadChatFileWithOptions(uploadChatFileReq as! UploadChatFileRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
        return uploadChatFileResp as! UploadChatFileResponse
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func uploadChatFileByBase64WithOptions(_ request: UploadChatFileByBase64Request, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> UploadChatFileByBase64Response {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.appToken)) {
            query["appToken"] = request.appToken ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserCode)) {
            query["opsUserCode"] = request.opsUserCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opsUserId)) {
            query["opsUserId"] = request.opsUserId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tenantId)) {
            query["tenantId"] = request.tenantId ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.contentType)) {
            body["contentType"] = request.contentType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileContentBase64)) {
            body["fileContentBase64"] = request.fileContentBase64 ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.fileName)) {
            body["fileName"] = request.fileName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UploadChatFileByBase64",
            "version": "2026-05-12",
            "protocol": "HTTPS",
            "pathname": "/openapi/uploadChatFileByBase64",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UploadChatFileByBase64Response(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func uploadChatFileByBase64(_ request: UploadChatFileByBase64Request) async throws -> UploadChatFileByBase64Response {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await uploadChatFileByBase64WithOptions(request as! UploadChatFileByBase64Request, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func _uploadOSSObject(_ bucketName: String, _ data: [String: Any], _ useAccelerate: Bool, _ runtime: TeaUtils.RuntimeOptions) async throws -> [String: Any] {
        var ossPrivateUrl: String = getOSSPrivateUrl(runtime as! TeaUtils.RuntimeOptions)
        if (!TeaUtils.Client.empty(ossPrivateUrl)) {
            return try await postOSSObjectWithURL(ossPrivateUrl as! String, bucketName as! String, data as! [String: Any], runtime as! TeaUtils.RuntimeOptions)
        }
        var form: [String: Any] = try TeaUtils.Client.assertAsMap(data)
        form["host"] = AlibabaCloudOpenApiUtil.Client.getEndpoint(try TeaUtils.Client.assertAsString(form["host"]), useAccelerate, self._endpointType)
        return try await _postOSSObject(bucketName as! String, form as! [String: Any], runtime as! TeaUtils.RuntimeOptions)
    }
}
