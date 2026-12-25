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
        self._productId = "Aidge"
        var gatewayClient: AlibabacloudGatewayPOP.Client = try AlibabacloudGatewayPOP.Client()
        self._spi = gatewayClient
        self._endpointRule = "regional"
        try checkConfig(config as! AlibabacloudOpenApi.Config)
        self._endpoint = try getEndpoint("aidge", self._regionId ?? "", self._endpointRule ?? "", self._network ?? "", self._suffix ?? "", self._endpointMap ?? [:], self._endpoint ?? "")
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
    public func addDisplayKnowledgeWithOptions(_ tmpReq: AddDisplayKnowledgeRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> AddDisplayKnowledgeResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: AddDisplayKnowledgeShrinkRequest = AddDisplayKnowledgeShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.records)) {
            request.recordsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.records, "Records", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.ragId)) {
            query["RagId"] = request.ragId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recordsShrink)) {
            query["Records"] = request.recordsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AddDisplayKnowledge",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(AddDisplayKnowledgeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func addDisplayKnowledge(_ request: AddDisplayKnowledgeRequest) async throws -> AddDisplayKnowledgeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await addDisplayKnowledgeWithOptions(request as! AddDisplayKnowledgeRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func aiTryOnWithOptions(_ request: AiTryOnRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> AiTryOnResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.clothImageUrl)) {
            query["ClothImageUrl"] = request.clothImageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.clothType)) {
            query["ClothType"] = request.clothType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mode)) {
            query["Mode"] = request.mode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.modelImageUrl)) {
            query["ModelImageUrl"] = request.modelImageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.modelTemplateUrl)) {
            query["ModelTemplateUrl"] = request.modelTemplateUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.poseTemplateUrl)) {
            query["PoseTemplateUrl"] = request.poseTemplateUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.quality)) {
            query["Quality"] = request.quality ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ratio)) {
            query["Ratio"] = request.ratio ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resolution)) {
            query["Resolution"] = request.resolution ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.tryonType)) {
            query["TryonType"] = request.tryonType ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AiTryOn",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(AiTryOnResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func aiTryOn(_ request: AiTryOnRequest) async throws -> AiTryOnResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await aiTryOnWithOptions(request as! AiTryOnRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func assetOptimizeLiteWithOptions(_ request: AssetOptimizeLiteRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> AssetOptimizeLiteResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            query["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.needTrans)) {
            query["NeedTrans"] = request.needTrans!;
        }
        if (!TeaUtils.Client.isUnset(request.productUrl)) {
            query["ProductUrl"] = request.productUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourcePlatform)) {
            query["SourcePlatform"] = request.sourcePlatform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetPlatform)) {
            query["TargetPlatform"] = request.targetPlatform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            query["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AssetOptimizeLite",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(AssetOptimizeLiteResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func assetOptimizeLite(_ request: AssetOptimizeLiteRequest) async throws -> AssetOptimizeLiteResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await assetOptimizeLiteWithOptions(request as! AssetOptimizeLiteRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func assetOptimizeProWithOptions(_ tmpReq: AssetOptimizeProRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> AssetOptimizeProResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: AssetOptimizeProShrinkRequest = AssetOptimizeProShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.columnNameList)) {
            request.columnNameListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.columnNameList, "ColumnNameList", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.columnNameListShrink)) {
            query["ColumnNameList"] = request.columnNameListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            query["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.languageModel)) {
            query["LanguageModel"] = request.languageModel ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.needTrans)) {
            query["NeedTrans"] = request.needTrans!;
        }
        if (!TeaUtils.Client.isUnset(request.productUrl)) {
            query["ProductUrl"] = request.productUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourcePlatform)) {
            query["SourcePlatform"] = request.sourcePlatform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetPlatform)) {
            query["TargetPlatform"] = request.targetPlatform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.threshold)) {
            query["Threshold"] = request.threshold!;
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            query["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "AssetOptimizePro",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(AssetOptimizeProResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func assetOptimizePro(_ request: AssetOptimizeProRequest) async throws -> AssetOptimizeProResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await assetOptimizeProWithOptions(request as! AssetOptimizeProRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func categoryAttributeMatchWithOptions(_ tmpReq: CategoryAttributeMatchRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CategoryAttributeMatchResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: CategoryAttributeMatchShrinkRequest = CategoryAttributeMatchShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.imageUrl)) {
            request.imageUrlShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.imageUrl, "ImageUrl", "json")
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            body["Description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrlShrink)) {
            body["ImageUrl"] = request.imageUrlShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemSpec)) {
            body["ItemSpec"] = request.itemSpec ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sku)) {
            body["Sku"] = request.sku ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceCategory)) {
            body["SourceCategory"] = request.sourceCategory ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourcePlatform)) {
            body["SourcePlatform"] = request.sourcePlatform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetPlatform)) {
            body["TargetPlatform"] = request.targetPlatform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            body["Title"] = request.title ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CategoryAttributeMatch",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CategoryAttributeMatchResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func categoryAttributeMatch(_ request: CategoryAttributeMatchRequest) async throws -> CategoryAttributeMatchResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await categoryAttributeMatchWithOptions(request as! CategoryAttributeMatchRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func categoryMatchWithOptions(_ request: CategoryMatchRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CategoryMatchResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.description_)) {
            query["Description"] = request.description_ ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemSpec)) {
            query["ItemSpec"] = request.itemSpec ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sku)) {
            query["Sku"] = request.sku ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceCategory)) {
            query["SourceCategory"] = request.sourceCategory ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourcePlatform)) {
            query["SourcePlatform"] = request.sourcePlatform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetPlatform)) {
            query["TargetPlatform"] = request.targetPlatform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            query["Title"] = request.title ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CategoryMatch",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CategoryMatchResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func categoryMatch(_ request: CategoryMatchRequest) async throws -> CategoryMatchResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await categoryMatchWithOptions(request as! CategoryMatchRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDisplayKnowledgeWithOptions(_ tmpReq: DeleteDisplayKnowledgeRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DeleteDisplayKnowledgeResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: DeleteDisplayKnowledgeShrinkRequest = DeleteDisplayKnowledgeShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.recordIds)) {
            request.recordIdsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.recordIds, "RecordIds", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.ragId)) {
            query["RagId"] = request.ragId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recordIdsShrink)) {
            query["RecordIds"] = request.recordIdsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DeleteDisplayKnowledge",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DeleteDisplayKnowledgeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func deleteDisplayKnowledge(_ request: DeleteDisplayKnowledgeRequest) async throws -> DeleteDisplayKnowledgeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await deleteDisplayKnowledgeWithOptions(request as! DeleteDisplayKnowledgeRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func diduiAreaDeductionWithOptions(_ tmpReq: DiduiAreaDeductionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DiduiAreaDeductionResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: DiduiAreaDeductionShrinkRequest = DiduiAreaDeductionShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.products)) {
            request.productsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.products, "Products", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.productsShrink)) {
            query["Products"] = request.productsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ragId)) {
            query["RagId"] = request.ragId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reqId)) {
            query["ReqId"] = request.reqId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetImageUrl)) {
            query["TargetImageUrl"] = request.targetImageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DiduiAreaDeduction",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DiduiAreaDeductionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func diduiAreaDeduction(_ request: DiduiAreaDeductionRequest) async throws -> DiduiAreaDeductionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await diduiAreaDeductionWithOptions(request as! DiduiAreaDeductionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func diduiAreaDeductionProWithOptions(_ request: DiduiAreaDeductionProRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DiduiAreaDeductionProResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ragId)) {
            query["RagId"] = request.ragId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DiduiAreaDeductionPro",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DiduiAreaDeductionProResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func diduiAreaDeductionPro(_ request: DiduiAreaDeductionProRequest) async throws -> DiduiAreaDeductionProResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await diduiAreaDeductionProWithOptions(request as! DiduiAreaDeductionProRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func documentTranslateWithOptions(_ request: DocumentTranslateRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> DocumentTranslateResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.fileType)) {
            query["FileType"] = request.fileType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.url)) {
            query["Url"] = request.url ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "DocumentTranslate",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(DocumentTranslateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func documentTranslate(_ request: DocumentTranslateRequest) async throws -> DocumentTranslateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await documentTranslateWithOptions(request as! DocumentTranslateRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func ecomVideoRecreationWithOptions(_ tmpReq: EcomVideoRecreationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> EcomVideoRecreationResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: EcomVideoRecreationShrinkRequest = EcomVideoRecreationShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.input)) {
            request.inputShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.input, "Input", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.output)) {
            request.outputShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.output, "Output", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.inputShrink)) {
            query["Input"] = request.inputShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.outputShrink)) {
            query["Output"] = request.outputShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "EcomVideoRecreation",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(EcomVideoRecreationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func ecomVideoRecreation(_ request: EcomVideoRecreationRequest) async throws -> EcomVideoRecreationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await ecomVideoRecreationWithOptions(request as! EcomVideoRecreationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generalImageGenerationWithOptions(_ tmpReq: GeneralImageGenerationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GeneralImageGenerationResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: GeneralImageGenerationShrinkRequest = GeneralImageGenerationShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.referenceUrl)) {
            request.referenceUrlShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.referenceUrl, "ReferenceUrl", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.jobType)) {
            query["JobType"] = request.jobType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mode)) {
            query["Mode"] = request.mode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.n)) {
            query["N"] = request.n!;
        }
        if (!TeaUtils.Client.isUnset(request.operation)) {
            query["Operation"] = request.operation ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.prompt)) {
            query["Prompt"] = request.prompt ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.promptExtend)) {
            query["PromptExtend"] = request.promptExtend!;
        }
        if (!TeaUtils.Client.isUnset(request.ratio)) {
            query["Ratio"] = request.ratio ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.referenceUrlShrink)) {
            query["ReferenceUrl"] = request.referenceUrlShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resolution)) {
            query["Resolution"] = request.resolution ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.scene)) {
            query["Scene"] = request.scene ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.watermark)) {
            query["Watermark"] = request.watermark!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GeneralImageGeneration",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GeneralImageGenerationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generalImageGeneration(_ request: GeneralImageGenerationRequest) async throws -> GeneralImageGenerationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await generalImageGenerationWithOptions(request as! GeneralImageGenerationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generalRephotographyDetectionWithOptions(_ request: GeneralRephotographyDetectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GeneralRephotographyDetectionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GeneralRephotographyDetection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GeneralRephotographyDetectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generalRephotographyDetection(_ request: GeneralRephotographyDetectionRequest) async throws -> GeneralRephotographyDetectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await generalRephotographyDetectionWithOptions(request as! GeneralRephotographyDetectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generateProductContentWithOptions(_ request: GenerateProductContentRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GenerateProductContentResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bulletPointCount)) {
            query["BulletPointCount"] = request.bulletPointCount!;
        }
        if (!TeaUtils.Client.isUnset(request.contentType)) {
            query["ContentType"] = request.contentType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.enableTranslation)) {
            query["EnableTranslation"] = request.enableTranslation!;
        }
        if (!TeaUtils.Client.isUnset(request.maxLength)) {
            query["MaxLength"] = request.maxLength!;
        }
        if (!TeaUtils.Client.isUnset(request.minLength)) {
            query["MinLength"] = request.minLength!;
        }
        if (!TeaUtils.Client.isUnset(request.operation)) {
            query["Operation"] = request.operation ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.platform)) {
            query["Platform"] = request.platform ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productAttributes)) {
            query["ProductAttributes"] = request.productAttributes ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productCategory)) {
            query["ProductCategory"] = request.productCategory ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.prompt)) {
            query["Prompt"] = request.prompt ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceText)) {
            query["SourceText"] = request.sourceText ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GenerateProductContent",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GenerateProductContentResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func generateProductContent(_ request: GenerateProductContentRequest) async throws -> GenerateProductContentResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await generateProductContentWithOptions(request as! GenerateProductContentRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageCroppingWithOptions(_ request: ImageCroppingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageCroppingResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetHeight)) {
            query["TargetHeight"] = request.targetHeight!;
        }
        if (!TeaUtils.Client.isUnset(request.targetWidth)) {
            query["TargetWidth"] = request.targetWidth!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageCropping",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageCroppingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageCropping(_ request: ImageCroppingRequest) async throws -> ImageCroppingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageCroppingWithOptions(request as! ImageCroppingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageMattingWithOptions(_ request: ImageMattingRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageMattingResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.backGroundType)) {
            query["BackGroundType"] = request.backGroundType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.bgColor)) {
            query["BgColor"] = request.bgColor ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetHeight)) {
            query["TargetHeight"] = request.targetHeight!;
        }
        if (!TeaUtils.Client.isUnset(request.targetWidth)) {
            query["TargetWidth"] = request.targetWidth!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageMatting",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageMattingResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageMatting(_ request: ImageMattingRequest) async throws -> ImageMattingResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageMattingWithOptions(request as! ImageMattingRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageMattingAsyncWithOptions(_ request: ImageMattingAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageMattingAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.backGroundType)) {
            query["BackGroundType"] = request.backGroundType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.bgColor)) {
            query["BgColor"] = request.bgColor ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetHeight)) {
            query["TargetHeight"] = request.targetHeight!;
        }
        if (!TeaUtils.Client.isUnset(request.targetWidth)) {
            query["TargetWidth"] = request.targetWidth!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageMattingAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageMattingAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageMattingAsync(_ request: ImageMattingAsyncRequest) async throws -> ImageMattingAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageMattingAsyncWithOptions(request as! ImageMattingAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRecognitionWithOptions(_ tmpReq: ImageRecognitionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageRecognitionResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ImageRecognitionShrinkRequest = ImageRecognitionShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.nonObjectDetectElements)) {
            request.nonObjectDetectElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.nonObjectDetectElements, "NonObjectDetectElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.objectDetectElements)) {
            request.objectDetectElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectDetectElements, "ObjectDetectElements", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nonObjectDetectElementsShrink)) {
            query["NonObjectDetectElements"] = request.nonObjectDetectElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectDetectElementsShrink)) {
            query["ObjectDetectElements"] = request.objectDetectElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.returnBorderPixel)) {
            query["ReturnBorderPixel"] = request.returnBorderPixel!;
        }
        if (!TeaUtils.Client.isUnset(request.returnCharacter)) {
            query["ReturnCharacter"] = request.returnCharacter!;
        }
        if (!TeaUtils.Client.isUnset(request.returnCharacterProp)) {
            query["ReturnCharacterProp"] = request.returnCharacterProp!;
        }
        if (!TeaUtils.Client.isUnset(request.returnProductNum)) {
            query["ReturnProductNum"] = request.returnProductNum!;
        }
        if (!TeaUtils.Client.isUnset(request.returnProductProp)) {
            query["ReturnProductProp"] = request.returnProductProp!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageRecognition",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageRecognitionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRecognition(_ request: ImageRecognitionRequest) async throws -> ImageRecognitionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageRecognitionWithOptions(request as! ImageRecognitionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRecognitionAsyncWithOptions(_ tmpReq: ImageRecognitionAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageRecognitionAsyncResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ImageRecognitionAsyncShrinkRequest = ImageRecognitionAsyncShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.nonObjectDetectElements)) {
            request.nonObjectDetectElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.nonObjectDetectElements, "NonObjectDetectElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.objectDetectElements)) {
            request.objectDetectElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectDetectElements, "ObjectDetectElements", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nonObjectDetectElementsShrink)) {
            query["NonObjectDetectElements"] = request.nonObjectDetectElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectDetectElementsShrink)) {
            query["ObjectDetectElements"] = request.objectDetectElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.returnBorderPixel)) {
            query["ReturnBorderPixel"] = request.returnBorderPixel!;
        }
        if (!TeaUtils.Client.isUnset(request.returnCharacter)) {
            query["ReturnCharacter"] = request.returnCharacter!;
        }
        if (!TeaUtils.Client.isUnset(request.returnCharacterProp)) {
            query["ReturnCharacterProp"] = request.returnCharacterProp!;
        }
        if (!TeaUtils.Client.isUnset(request.returnProductNum)) {
            query["ReturnProductNum"] = request.returnProductNum!;
        }
        if (!TeaUtils.Client.isUnset(request.returnProductProp)) {
            query["ReturnProductProp"] = request.returnProductProp!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageRecognitionAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageRecognitionAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRecognitionAsync(_ request: ImageRecognitionAsyncRequest) async throws -> ImageRecognitionAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageRecognitionAsyncWithOptions(request as! ImageRecognitionAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRemovalProWithOptions(_ request: ImageRemovalProRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageRemovalProResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.async)) {
            query["Async"] = request.async!;
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mode)) {
            query["Mode"] = request.mode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.prompt)) {
            query["Prompt"] = request.prompt ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageRemovalPro",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageRemovalProResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRemovalPro(_ request: ImageRemovalProRequest) async throws -> ImageRemovalProResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageRemovalProWithOptions(request as! ImageRemovalProRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRemovalProAsyncWithOptions(_ request: ImageRemovalProAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageRemovalProAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mode)) {
            query["Mode"] = request.mode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.prompt)) {
            query["Prompt"] = request.prompt ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageRemovalProAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageRemovalProAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRemovalProAsync(_ request: ImageRemovalProAsyncRequest) async throws -> ImageRemovalProAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageRemovalProAsyncWithOptions(request as! ImageRemovalProAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRemoveWithOptions(_ tmpReq: ImageRemoveRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageRemoveResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ImageRemoveShrinkRequest = ImageRemoveShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.nonObjectRemoveElements)) {
            request.nonObjectRemoveElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.nonObjectRemoveElements, "NonObjectRemoveElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.objectRemoveElements)) {
            request.objectRemoveElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectRemoveElements, "ObjectRemoveElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userImage)) {
            request.userImageShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userImage, "UserImage", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userText)) {
            request.userTextShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userText, "UserText", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mask)) {
            query["Mask"] = request.mask ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nonObjectRemoveElementsShrink)) {
            query["NonObjectRemoveElements"] = request.nonObjectRemoveElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectRemoveElementsShrink)) {
            query["ObjectRemoveElements"] = request.objectRemoveElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.position)) {
            query["Position"] = request.position ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userImageShrink)) {
            query["UserImage"] = request.userImageShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userTextShrink)) {
            query["UserText"] = request.userTextShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageRemove",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageRemoveResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRemove(_ request: ImageRemoveRequest) async throws -> ImageRemoveResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageRemoveWithOptions(request as! ImageRemoveRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRemoveAsyncWithOptions(_ tmpReq: ImageRemoveAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageRemoveAsyncResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ImageRemoveAsyncShrinkRequest = ImageRemoveAsyncShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.nonObjectRemoveElements)) {
            request.nonObjectRemoveElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.nonObjectRemoveElements, "NonObjectRemoveElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.objectRemoveElements)) {
            request.objectRemoveElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectRemoveElements, "ObjectRemoveElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userImage)) {
            request.userImageShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userImage, "UserImage", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.userText)) {
            request.userTextShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.userText, "UserText", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mask)) {
            query["Mask"] = request.mask ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nonObjectRemoveElementsShrink)) {
            query["NonObjectRemoveElements"] = request.nonObjectRemoveElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectRemoveElementsShrink)) {
            query["ObjectRemoveElements"] = request.objectRemoveElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.position)) {
            query["Position"] = request.position ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userImageShrink)) {
            query["UserImage"] = request.userImageShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userTextShrink)) {
            query["UserText"] = request.userTextShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageRemoveAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageRemoveAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageRemoveAsync(_ request: ImageRemoveAsyncRequest) async throws -> ImageRemoveAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageRemoveAsyncWithOptions(request as! ImageRemoveAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationGenerativeAsyncWithOptions(_ request: ImageTranslationGenerativeAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageTranslationGenerativeAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.domainHint)) {
            query["DomainHint"] = request.domainHint ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            query["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            query["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageTranslationGenerativeAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageTranslationGenerativeAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationGenerativeAsync(_ request: ImageTranslationGenerativeAsyncRequest) async throws -> ImageTranslationGenerativeAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageTranslationGenerativeAsyncWithOptions(request as! ImageTranslationGenerativeAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationPlusWithOptions(_ request: ImageTranslationPlusRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageTranslationPlusResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.domainHint)) {
            body["DomainHint"] = request.domainHint ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            body["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            body["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            body["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            body["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            body["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            body["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        if (!TeaUtils.Client.isUnset(request.useImageEditor)) {
            body["UseImageEditor"] = request.useImageEditor!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageTranslationPlus",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageTranslationPlusResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationPlus(_ request: ImageTranslationPlusRequest) async throws -> ImageTranslationPlusResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageTranslationPlusWithOptions(request as! ImageTranslationPlusRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationPlusAsyncWithOptions(_ request: ImageTranslationPlusAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageTranslationPlusAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.domainHint)) {
            query["DomainHint"] = request.domainHint ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            query["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            query["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        if (!TeaUtils.Client.isUnset(request.useImageEditor)) {
            query["UseImageEditor"] = request.useImageEditor!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageTranslationPlusAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageTranslationPlusAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationPlusAsync(_ request: ImageTranslationPlusAsyncRequest) async throws -> ImageTranslationPlusAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageTranslationPlusAsyncWithOptions(request as! ImageTranslationPlusAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationProWithOptions(_ request: ImageTranslationProRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageTranslationProResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.async)) {
            body["Async"] = request.async!;
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            body["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            body["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            body["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            body["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            body["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            body["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        if (!TeaUtils.Client.isUnset(request.useImageEditor)) {
            body["UseImageEditor"] = request.useImageEditor!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageTranslationPro",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageTranslationProResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationPro(_ request: ImageTranslationProRequest) async throws -> ImageTranslationProResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageTranslationProWithOptions(request as! ImageTranslationProRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationProAsyncWithOptions(_ request: ImageTranslationProAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageTranslationProAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            query["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            query["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        if (!TeaUtils.Client.isUnset(request.useImageEditor)) {
            query["UseImageEditor"] = request.useImageEditor!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageTranslationProAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageTranslationProAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationProAsync(_ request: ImageTranslationProAsyncRequest) async throws -> ImageTranslationProAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageTranslationProAsyncWithOptions(request as! ImageTranslationProAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationStandardWithOptions(_ request: ImageTranslationStandardRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageTranslationStandardResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            query["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            query["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        if (!TeaUtils.Client.isUnset(request.useImageEditor)) {
            query["UseImageEditor"] = request.useImageEditor!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageTranslationStandard",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageTranslationStandardResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationStandard(_ request: ImageTranslationStandardRequest) async throws -> ImageTranslationStandardResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageTranslationStandardWithOptions(request as! ImageTranslationStandardRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationStandardAsyncWithOptions(_ request: ImageTranslationStandardAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageTranslationStandardAsyncResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            query["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            query["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        if (!TeaUtils.Client.isUnset(request.useImageEditor)) {
            query["UseImageEditor"] = request.useImageEditor!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageTranslationStandardAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageTranslationStandardAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageTranslationStandardAsync(_ request: ImageTranslationStandardAsyncRequest) async throws -> ImageTranslationStandardAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageTranslationStandardAsyncWithOptions(request as! ImageTranslationStandardAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageUpscaleWithOptions(_ request: ImageUpscaleRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ImageUpscaleResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.upscaleFactor)) {
            query["UpscaleFactor"] = request.upscaleFactor!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ImageUpscale",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ImageUpscaleResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func imageUpscale(_ request: ImageUpscaleRequest) async throws -> ImageUpscaleResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await imageUpscaleWithOptions(request as! ImageUpscaleRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func languageDetectWithOptions(_ request: LanguageDetectRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> LanguageDetectResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.scene)) {
            query["Scene"] = request.scene ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceText)) {
            query["SourceText"] = request.sourceText ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "LanguageDetect",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(LanguageDetectResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func languageDetect(_ request: LanguageDetectRequest) async throws -> LanguageDetectResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await languageDetectWithOptions(request as! LanguageDetectRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listingImagesGenerationWithOptions(_ tmpReq: ListingImagesGenerationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ListingImagesGenerationResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ListingImagesGenerationShrinkRequest = ListingImagesGenerationShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.imageUrl)) {
            request.imageUrlShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.imageUrl, "ImageUrl", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.referenceImageUrl)) {
            request.referenceImageUrlShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.referenceImageUrl, "ReferenceImageUrl", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.firstImageWhiteBackground)) {
            query["FirstImageWhiteBackground"] = request.firstImageWhiteBackground!;
        }
        if (!TeaUtils.Client.isUnset(request.imageUrlShrink)) {
            query["ImageUrl"] = request.imageUrlShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.mode)) {
            query["Mode"] = request.mode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productDescription)) {
            query["ProductDescription"] = request.productDescription ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productTitle)) {
            query["ProductTitle"] = request.productTitle ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ratio)) {
            query["Ratio"] = request.ratio ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.referenceImageUrlShrink)) {
            query["ReferenceImageUrl"] = request.referenceImageUrlShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.requestedImageCount)) {
            query["RequestedImageCount"] = request.requestedImageCount!;
        }
        if (!TeaUtils.Client.isUnset(request.resolution)) {
            query["Resolution"] = request.resolution ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.suiteType)) {
            query["SuiteType"] = request.suiteType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ListingImagesGeneration",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ListingImagesGenerationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func listingImagesGeneration(_ request: ListingImagesGenerationRequest) async throws -> ListingImagesGenerationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await listingImagesGenerationWithOptions(request as! ListingImagesGenerationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func materialInspectionWithOptions(_ request: MaterialInspectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> MaterialInspectionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.apiId)) {
            query["ApiId"] = request.apiId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageRefer)) {
            query["ImageRefer"] = request.imageRefer ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reqId)) {
            query["ReqId"] = request.reqId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.rules)) {
            query["Rules"] = request.rules ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MaterialInspection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MaterialInspectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func materialInspection(_ request: MaterialInspectionRequest) async throws -> MaterialInspectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await materialInspectionWithOptions(request as! MaterialInspectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandisePlacementDetectionWithOptions(_ request: MerchandisePlacementDetectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> MerchandisePlacementDetectionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.apiId)) {
            query["ApiId"] = request.apiId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ragId)) {
            query["RagId"] = request.ragId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.rule)) {
            query["Rule"] = request.rule ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.type)) {
            query["Type"] = request.type ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MerchandisePlacementDetection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MerchandisePlacementDetectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandisePlacementDetection(_ request: MerchandisePlacementDetectionRequest) async throws -> MerchandisePlacementDetectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await merchandisePlacementDetectionWithOptions(request as! MerchandisePlacementDetectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandisePlacementDetectionLiteWithOptions(_ request: MerchandisePlacementDetectionLiteRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> MerchandisePlacementDetectionLiteResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MerchandisePlacementDetectionLite",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MerchandisePlacementDetectionLiteResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandisePlacementDetectionLite(_ request: MerchandisePlacementDetectionLiteRequest) async throws -> MerchandisePlacementDetectionLiteResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await merchandisePlacementDetectionLiteWithOptions(request as! MerchandisePlacementDetectionLiteRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandisePlacementDetectionProWithOptions(_ request: MerchandisePlacementDetectionProRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> MerchandisePlacementDetectionProResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ragId)) {
            query["RagId"] = request.ragId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.rule)) {
            query["Rule"] = request.rule ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.topK)) {
            query["TopK"] = request.topK!;
        }
        if (!TeaUtils.Client.isUnset(request.type)) {
            query["Type"] = request.type ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MerchandisePlacementDetectionPro",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MerchandisePlacementDetectionProResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandisePlacementDetectionPro(_ request: MerchandisePlacementDetectionProRequest) async throws -> MerchandisePlacementDetectionProResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await merchandisePlacementDetectionProWithOptions(request as! MerchandisePlacementDetectionProRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandisePriceTagDetectionWithOptions(_ request: MerchandisePriceTagDetectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> MerchandisePriceTagDetectionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MerchandisePriceTagDetection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MerchandisePriceTagDetectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandisePriceTagDetection(_ request: MerchandisePriceTagDetectionRequest) async throws -> MerchandisePriceTagDetectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await merchandisePriceTagDetectionWithOptions(request as! MerchandisePriceTagDetectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandiseSceneDetectionWithOptions(_ request: MerchandiseSceneDetectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> MerchandiseSceneDetectionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MerchandiseSceneDetection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MerchandiseSceneDetectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func merchandiseSceneDetection(_ request: MerchandiseSceneDetectionRequest) async throws -> MerchandiseSceneDetectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await merchandiseSceneDetectionWithOptions(request as! MerchandiseSceneDetectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func milkPowderCanBottomCodeRephotographyDetectionWithOptions(_ request: MilkPowderCanBottomCodeRephotographyDetectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> MilkPowderCanBottomCodeRephotographyDetectionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MilkPowderCanBottomCodeRephotographyDetection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MilkPowderCanBottomCodeRephotographyDetectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func milkPowderCanBottomCodeRephotographyDetection(_ request: MilkPowderCanBottomCodeRephotographyDetectionRequest) async throws -> MilkPowderCanBottomCodeRephotographyDetectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await milkPowderCanBottomCodeRephotographyDetectionWithOptions(request as! MilkPowderCanBottomCodeRephotographyDetectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func milkPowderCartonCodeRephotographyDetectionWithOptions(_ request: MilkPowderCartonCodeRephotographyDetectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> MilkPowderCartonCodeRephotographyDetectionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "MilkPowderCartonCodeRephotographyDetection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(MilkPowderCartonCodeRephotographyDetectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func milkPowderCartonCodeRephotographyDetection(_ request: MilkPowderCartonCodeRephotographyDetectionRequest) async throws -> MilkPowderCartonCodeRephotographyDetectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await milkPowderCartonCodeRephotographyDetectionWithOptions(request as! MilkPowderCartonCodeRephotographyDetectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func packageWeightSizeCheckWithOptions(_ request: PackageWeightSizeCheckRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> PackageWeightSizeCheckResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.annotatedImageUrl)) {
            query["AnnotatedImageUrl"] = request.annotatedImageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.rawImageUrl)) {
            query["RawImageUrl"] = request.rawImageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PackageWeightSizeCheck",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PackageWeightSizeCheckResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func packageWeightSizeCheck(_ request: PackageWeightSizeCheckRequest) async throws -> PackageWeightSizeCheckResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await packageWeightSizeCheckWithOptions(request as! PackageWeightSizeCheckRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func petHealthAnalysisWithOptions(_ tmpReq: PetHealthAnalysisRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> PetHealthAnalysisResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: PetHealthAnalysisShrinkRequest = PetHealthAnalysisShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.imageUrl)) {
            request.imageUrlShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.imageUrl, "ImageUrl", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrlShrink)) {
            query["ImageUrl"] = request.imageUrlShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.systemPrompt)) {
            query["SystemPrompt"] = request.systemPrompt ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userPrompt)) {
            query["UserPrompt"] = request.userPrompt ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PetHealthAnalysis",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PetHealthAnalysisResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func petHealthAnalysis(_ request: PetHealthAnalysisRequest) async throws -> PetHealthAnalysisResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await petHealthAnalysisWithOptions(request as! PetHealthAnalysisRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func prepaidTextTranslateWithOptions(_ tmpReq: PrepaidTextTranslateRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> PrepaidTextTranslateResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: PrepaidTextTranslateShrinkRequest = PrepaidTextTranslateShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.sourceTextList)) {
            request.sourceTextListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceTextList, "SourceTextList", "json")
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizName)) {
            body["BizName"] = request.bizName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.formatType)) {
            body["FormatType"] = request.formatType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            body["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            body["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTextListShrink)) {
            body["SourceTextList"] = request.sourceTextListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            body["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translateScene)) {
            body["TranslateScene"] = request.translateScene ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "PrepaidTextTranslate",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(PrepaidTextTranslateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func prepaidTextTranslate(_ request: PrepaidTextTranslateRequest) async throws -> PrepaidTextTranslateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await prepaidTextTranslateWithOptions(request as! PrepaidTextTranslateRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func productHotspotDetectionWithOptions(_ tmpReq: ProductHotspotDetectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ProductHotspotDetectionResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ProductHotspotDetectionShrinkRequest = ProductHotspotDetectionShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.referenceImageUrls)) {
            request.referenceImageUrlsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.referenceImageUrls, "ReferenceImageUrls", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.referenceImageUrlsShrink)) {
            query["ReferenceImageUrls"] = request.referenceImageUrlsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reqId)) {
            query["ReqId"] = request.reqId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetImageUrl)) {
            query["TargetImageUrl"] = request.targetImageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ProductHotspotDetection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ProductHotspotDetectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func productHotspotDetection(_ request: ProductHotspotDetectionRequest) async throws -> ProductHotspotDetectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await productHotspotDetectionWithOptions(request as! ProductHotspotDetectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func productVideoGenerationWithOptions(_ tmpReq: ProductVideoGenerationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> ProductVideoGenerationResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: ProductVideoGenerationShrinkRequest = ProductVideoGenerationShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.productImages)) {
            request.productImagesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.productImages, "product_images", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.aspectRatio)) {
            query["aspect_ratio"] = request.aspectRatio ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.audioMode)) {
            query["audio_mode"] = request.audioMode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.duration)) {
            query["duration"] = request.duration!;
        }
        if (!TeaUtils.Client.isUnset(request.model)) {
            query["model"] = request.model ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productImagesShrink)) {
            query["product_images"] = request.productImagesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productTitle)) {
            query["product_title"] = request.productTitle ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resolution)) {
            query["resolution"] = request.resolution ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.script)) {
            query["script"] = request.script ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "ProductVideoGeneration",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(ProductVideoGenerationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func productVideoGeneration(_ request: ProductVideoGenerationRequest) async throws -> ProductVideoGenerationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await productVideoGenerationWithOptions(request as! ProductVideoGenerationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryAsyncTaskResultWithOptions(_ request: QueryAsyncTaskResultRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> QueryAsyncTaskResultResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.taskId)) {
            query["TaskId"] = request.taskId ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QueryAsyncTaskResult",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QueryAsyncTaskResultResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryAsyncTaskResult(_ request: QueryAsyncTaskResultRequest) async throws -> QueryAsyncTaskResultResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await queryAsyncTaskResultWithOptions(request as! QueryAsyncTaskResultRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryDisplayKnowledgeWithOptions(_ tmpReq: QueryDisplayKnowledgeRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> QueryDisplayKnowledgeResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: QueryDisplayKnowledgeShrinkRequest = QueryDisplayKnowledgeShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.statuses)) {
            request.statusesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.statuses, "Statuses", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNum)) {
            query["PageNum"] = request.pageNum!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.ragId)) {
            query["RagId"] = request.ragId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.skuId)) {
            query["SkuId"] = request.skuId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.skuName)) {
            query["SkuName"] = request.skuName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.statusesShrink)) {
            query["Statuses"] = request.statusesShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QueryDisplayKnowledge",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QueryDisplayKnowledgeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func queryDisplayKnowledge(_ request: QueryDisplayKnowledgeRequest) async throws -> QueryDisplayKnowledgeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await queryDisplayKnowledgeWithOptions(request as! QueryDisplayKnowledgeRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func realtimeSpeechTranslationWithOptions(_ request: RealtimeSpeechTranslationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> RealtimeSpeechTranslationResponse {
        try TeaUtils.Client.validateModel(request)
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([:])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "RealtimeSpeechTranslation",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "GET",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(RealtimeSpeechTranslationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func realtimeSpeechTranslation(_ request: RealtimeSpeechTranslationRequest) async throws -> RealtimeSpeechTranslationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await realtimeSpeechTranslationWithOptions(request as! RealtimeSpeechTranslationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sizeChartDetectWithOptions(_ request: SizeChartDetectRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> SizeChartDetectResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.threshold)) {
            query["Threshold"] = request.threshold!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SizeChartDetect",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SizeChartDetectResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sizeChartDetect(_ request: SizeChartDetectRequest) async throws -> SizeChartDetectResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await sizeChartDetectWithOptions(request as! SizeChartDetectRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sizeChartExtractWithOptions(_ tmpReq: SizeChartExtractRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> SizeChartExtractResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SizeChartExtractShrinkRequest = SizeChartExtractShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.columnNameList)) {
            request.columnNameListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.columnNameList, "ColumnNameList", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.columnNameListShrink)) {
            query["ColumnNameList"] = request.columnNameListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.languageModel)) {
            query["LanguageModel"] = request.languageModel ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SizeChartExtract",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SizeChartExtractResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sizeChartExtract(_ request: SizeChartExtractRequest) async throws -> SizeChartExtractResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await sizeChartExtractWithOptions(request as! SizeChartExtractRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sizeChartExtractAsyncWithOptions(_ tmpReq: SizeChartExtractAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> SizeChartExtractAsyncResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: SizeChartExtractAsyncShrinkRequest = SizeChartExtractAsyncShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.columnNameList)) {
            request.columnNameListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.columnNameList, "ColumnNameList", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.columnNameListShrink)) {
            query["ColumnNameList"] = request.columnNameListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.languageModel)) {
            query["LanguageModel"] = request.languageModel ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SizeChartExtractAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SizeChartExtractAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func sizeChartExtractAsync(_ request: SizeChartExtractAsyncRequest) async throws -> SizeChartExtractAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await sizeChartExtractAsyncWithOptions(request as! SizeChartExtractAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func storefrontSceneRecognitionWithOptions(_ request: StorefrontSceneRecognitionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> StorefrontSceneRecognitionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "StorefrontSceneRecognition",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(StorefrontSceneRecognitionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func storefrontSceneRecognition(_ request: StorefrontSceneRecognitionRequest) async throws -> StorefrontSceneRecognitionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await storefrontSceneRecognitionWithOptions(request as! StorefrontSceneRecognitionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func submitProductMatchWithOptions(_ request: SubmitProductMatchRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> SubmitProductMatchResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.brandName)) {
            query["BrandName"] = request.brandName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.category)) {
            query["Category"] = request.category ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.itemId)) {
            query["ItemId"] = request.itemId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productUrl)) {
            query["ProductUrl"] = request.productUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.shopName)) {
            query["ShopName"] = request.shopName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.title)) {
            query["Title"] = request.title ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "SubmitProductMatch",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(SubmitProductMatchResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func submitProductMatch(_ request: SubmitProductMatchRequest) async throws -> SubmitProductMatchResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await submitProductMatchWithOptions(request as! SubmitProductMatchRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func textCorrectWithOptions(_ request: TextCorrectRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> TextCorrectResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceText)) {
            query["SourceText"] = request.sourceText ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TextCorrect",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TextCorrectResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func textCorrect(_ request: TextCorrectRequest) async throws -> TextCorrectResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await textCorrectWithOptions(request as! TextCorrectRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func textTranslateWithOptions(_ tmpReq: TextTranslateRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> TextTranslateResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: TextTranslateShrinkRequest = TextTranslateShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.sourceTextList)) {
            request.sourceTextListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceTextList, "SourceTextList", "json")
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizName)) {
            body["BizName"] = request.bizName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.formatType)) {
            body["FormatType"] = request.formatType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            body["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            body["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTextListShrink)) {
            body["SourceTextList"] = request.sourceTextListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            body["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translateScene)) {
            body["TranslateScene"] = request.translateScene ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TextTranslate",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TextTranslateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func textTranslate(_ request: TextTranslateRequest) async throws -> TextTranslateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await textTranslateWithOptions(request as! TextTranslateRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func textTranslateAsyncWithOptions(_ tmpReq: TextTranslateAsyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> TextTranslateAsyncResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: TextTranslateAsyncShrinkRequest = TextTranslateAsyncShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.sourceTextList)) {
            request.sourceTextListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.sourceTextList, "SourceTextList", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizId)) {
            query["BizId"] = request.bizId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.bizName)) {
            query["BizName"] = request.bizName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.formatType)) {
            query["FormatType"] = request.formatType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceTextListShrink)) {
            query["SourceTextList"] = request.sourceTextListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.translateScene)) {
            query["TranslateScene"] = request.translateScene ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "TextTranslateAsync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(TextTranslateAsyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func textTranslateAsync(_ request: TextTranslateAsyncRequest) async throws -> TextTranslateAsyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await textTranslateAsyncWithOptions(request as! TextTranslateAsyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDisplayKnowledgeWithOptions(_ tmpReq: UpdateDisplayKnowledgeRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> UpdateDisplayKnowledgeResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: UpdateDisplayKnowledgeShrinkRequest = UpdateDisplayKnowledgeShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.records)) {
            request.recordsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.records, "Records", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.ragId)) {
            query["RagId"] = request.ragId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.recordsShrink)) {
            query["Records"] = request.recordsShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "UpdateDisplayKnowledge",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(UpdateDisplayKnowledgeResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func updateDisplayKnowledge(_ request: UpdateDisplayKnowledgeRequest) async throws -> UpdateDisplayKnowledgeResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await updateDisplayKnowledgeWithOptions(request as! UpdateDisplayKnowledgeRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func vacancyDetectionWithOptions(_ request: VacancyDetectionRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> VacancyDetectionResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.systemPrompt)) {
            query["SystemPrompt"] = request.systemPrompt ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.userPrompt)) {
            query["UserPrompt"] = request.userPrompt ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "VacancyDetection",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(VacancyDetectionResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func vacancyDetection(_ request: VacancyDetectionRequest) async throws -> VacancyDetectionResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await vacancyDetectionWithOptions(request as! VacancyDetectionRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func vacancyDetectionSyncWithOptions(_ request: VacancyDetectionSyncRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> VacancyDetectionSyncResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.image)) {
            body["Image"] = request.image ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.type)) {
            body["Type"] = request.type ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "VacancyDetectionSync",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(VacancyDetectionSyncResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func vacancyDetectionSync(_ request: VacancyDetectionSyncRequest) async throws -> VacancyDetectionSyncResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await vacancyDetectionSyncWithOptions(request as! VacancyDetectionSyncRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func videoGenerationWithOptions(_ tmpReq: VideoGenerationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> VideoGenerationResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: VideoGenerationShrinkRequest = VideoGenerationShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.input)) {
            request.inputShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.input, "Input", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.intent)) {
            request.intentShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.intent, "Intent", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.output)) {
            request.outputShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.output, "Output", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.inputShrink)) {
            query["Input"] = request.inputShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.intentShrink)) {
            query["Intent"] = request.intentShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.outputShrink)) {
            query["Output"] = request.outputShrink ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "VideoGeneration",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(VideoGenerationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func videoGeneration(_ request: VideoGenerationRequest) async throws -> VideoGenerationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await videoGenerationWithOptions(request as! VideoGenerationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func videoTranslationWithOptions(_ tmpReq: VideoTranslationRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> VideoTranslationResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: VideoTranslationShrinkRequest = VideoTranslationShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.capabilities)) {
            request.capabilitiesShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.capabilities, "Capabilities", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.bizCode)) {
            query["BizCode"] = request.bizCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.enableLipSync)) {
            query["EnableLipSync"] = request.enableLipSync!;
        }
        if (!TeaUtils.Client.isUnset(request.enhanceSpeechClarity)) {
            query["EnhanceSpeechClarity"] = request.enhanceSpeechClarity!;
        }
        if (!TeaUtils.Client.isUnset(request.eraseOnly)) {
            query["EraseOnly"] = request.eraseOnly!;
        }
        if (!TeaUtils.Client.isUnset(request.removeLogo)) {
            query["RemoveLogo"] = request.removeLogo!;
        }
        if (!TeaUtils.Client.isUnset(request.subtitleMode)) {
            query["SubtitleMode"] = request.subtitleMode ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.capabilitiesShrink)) {
            body["Capabilities"] = request.capabilitiesShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.enableQualityCheck)) {
            body["EnableQualityCheck"] = request.enableQualityCheck!;
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            body["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            body["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.videoUrl)) {
            body["VideoUrl"] = request.videoUrl ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "VideoTranslation",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(VideoTranslationResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func videoTranslation(_ request: VideoTranslationRequest) async throws -> VideoTranslationResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await videoTranslationWithOptions(request as! VideoTranslationRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func virtualTryOnWithOptions(_ request: VirtualTryOnRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> VirtualTryOnResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.clothImageUrl)) {
            query["ClothImageUrl"] = request.clothImageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.clothType)) {
            query["ClothType"] = request.clothType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.modelImageUrl)) {
            query["ModelImageUrl"] = request.modelImageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.resolution)) {
            query["Resolution"] = request.resolution ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "VirtualTryOn",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(VirtualTryOnResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func virtualTryOn(_ request: VirtualTryOnRequest) async throws -> VirtualTryOnResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await virtualTryOnWithOptions(request as! VirtualTryOnRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func visionFlowWithOptions(_ tmpReq: VisionFlowRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> VisionFlowResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: VisionFlowShrinkRequest = VisionFlowShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.ability)) {
            request.abilityShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.ability, "Ability", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.nonobjectDetectElements)) {
            request.nonobjectDetectElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.nonobjectDetectElements, "NonobjectDetectElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.nonobjectRemoveElements)) {
            request.nonobjectRemoveElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.nonobjectRemoveElements, "NonobjectRemoveElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.objectDetectElements)) {
            request.objectDetectElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectDetectElements, "ObjectDetectElements", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.objectRemoveElements)) {
            request.objectRemoveElementsShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.objectRemoveElements, "ObjectRemoveElements", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.abilityShrink)) {
            query["Ability"] = request.abilityShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.backGroundType)) {
            query["BackGroundType"] = request.backGroundType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.glossary)) {
            query["Glossary"] = request.glossary ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.imageUrl)) {
            query["ImageUrl"] = request.imageUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.includingProductArea)) {
            query["IncludingProductArea"] = request.includingProductArea!;
        }
        if (!TeaUtils.Client.isUnset(request.isFilter)) {
            query["IsFilter"] = request.isFilter!;
        }
        if (!TeaUtils.Client.isUnset(request.mask)) {
            query["Mask"] = request.mask ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nonobjectDetectElementsShrink)) {
            query["NonobjectDetectElements"] = request.nonobjectDetectElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.nonobjectRemoveElementsShrink)) {
            query["NonobjectRemoveElements"] = request.nonobjectRemoveElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectDetectElementsShrink)) {
            query["ObjectDetectElements"] = request.objectDetectElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.objectRemoveElementsShrink)) {
            query["ObjectRemoveElements"] = request.objectRemoveElementsShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sourceLanguage)) {
            query["SourceLanguage"] = request.sourceLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetHeight)) {
            query["TargetHeight"] = request.targetHeight!;
        }
        if (!TeaUtils.Client.isUnset(request.targetLanguage)) {
            query["TargetLanguage"] = request.targetLanguage ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetWidth)) {
            query["TargetWidth"] = request.targetWidth!;
        }
        if (!TeaUtils.Client.isUnset(request.translatingBrandInTheProduct)) {
            query["TranslatingBrandInTheProduct"] = request.translatingBrandInTheProduct!;
        }
        if (!TeaUtils.Client.isUnset(request.upscaleFactor)) {
            query["UpscaleFactor"] = request.upscaleFactor!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "VisionFlow",
            "version": "2026-04-28",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(VisionFlowResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func visionFlow(_ request: VisionFlowRequest) async throws -> VisionFlowResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await visionFlowWithOptions(request as! VisionFlowRequest, runtime as! TeaUtils.RuntimeOptions)
    }
}
