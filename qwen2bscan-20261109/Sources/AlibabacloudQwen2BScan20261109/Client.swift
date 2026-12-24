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
        self._productId = "Qwen2BScan"
        var gatewayClient: AlibabacloudGatewayPOP.Client = try AlibabacloudGatewayPOP.Client()
        self._spi = gatewayClient
        self._endpointRule = ""
        try checkConfig(config as! AlibabacloudOpenApi.Config)
        self._endpoint = try getEndpoint("qwen2bscan", self._regionId ?? "", self._endpointRule ?? "", self._network ?? "", self._suffix ?? "", self._endpointMap ?? [:], self._endpoint ?? "")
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
    public func openQwenScanServiceWithOptions(_ request: OpenQwenScanServiceRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> OpenQwenScanServiceResponse {
        try TeaUtils.Client.validateModel(request)
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String]
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "OpenQwenScanService",
            "version": "2026-11-09",
            "protocol": "HTTPS",
            "pathname": "/qwenscan/open",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "json",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(OpenQwenScanServiceResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func openQwenScanService(_ request: OpenQwenScanServiceRequest) async throws -> OpenQwenScanServiceResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await openQwenScanServiceWithOptions(request as! OpenQwenScanServiceRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func qwenScanDocWithOptions(_ request: QwenScanDocRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> QwenScanDocResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.dataBase64)) {
            body["dataBase64"] = request.dataBase64 ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.dataType)) {
            body["dataType"] = request.dataType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.dataUrl)) {
            body["dataUrl"] = request.dataUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.inputConfigs)) {
            body["inputConfigs"] = request.inputConfigs ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serviceOption)) {
            body["serviceOption"] = request.serviceOption ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QwenScanDoc",
            "version": "2026-11-09",
            "protocol": "HTTPS",
            "pathname": "/qwenscan/doc",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QwenScanDocResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func qwenScanDoc(_ request: QwenScanDocRequest) async throws -> QwenScanDocResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await qwenScanDocWithOptions(request as! QwenScanDocRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func qwenScanOcrWithOptions(_ request: QwenScanOcrRequest, _ headers: [String: String], _ runtime: TeaUtils.RuntimeOptions) async throws -> QwenScanOcrResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.dataBase64)) {
            body["dataBase64"] = request.dataBase64 ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.dataType)) {
            body["dataType"] = request.dataType ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.dataUrl)) {
            body["dataUrl"] = request.dataUrl ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.inputConfigs)) {
            body["inputConfigs"] = request.inputConfigs ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.serviceOption)) {
            body["serviceOption"] = request.serviceOption ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "headers": headers as! [String: String],
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "QwenScanOcr",
            "version": "2026-11-09",
            "protocol": "HTTPS",
            "pathname": "/qwenscan/ocr",
            "method": "POST",
            "authType": "AK",
            "style": "ROA",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(QwenScanOcrResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func qwenScanOcr(_ request: QwenScanOcrRequest) async throws -> QwenScanOcrResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        var headers: [String: String] = [:]
        return try await qwenScanOcrWithOptions(request as! QwenScanOcrRequest, headers as! [String: String], runtime as! TeaUtils.RuntimeOptions)
    }
}
