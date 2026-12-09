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
        self._productId = "Drds"
        var gatewayClient: AlibabacloudGatewayPOP.Client = try AlibabacloudGatewayPOP.Client()
        self._spi = gatewayClient
        self._endpointRule = "regional"
        self._endpointMap = [
            "ap-northeast-1": "drds.ap-southeast-1.aliyuncs.com",
            "ap-northeast-2-pop": "drds.ap-southeast-1.aliyuncs.com",
            "ap-south-1": "drds.ap-southeast-1.aliyuncs.com",
            "ap-southeast-2": "drds.ap-southeast-1.aliyuncs.com",
            "ap-southeast-3": "drds.ap-southeast-1.aliyuncs.com",
            "ap-southeast-5": "drds.ap-southeast-1.aliyuncs.com",
            "cn-beijing-finance-1": "drds.aliyuncs.com",
            "cn-beijing-finance-pop": "drds.aliyuncs.com",
            "cn-beijing-gov-1": "drds.aliyuncs.com",
            "cn-beijing-nu16-b01": "drds.aliyuncs.com",
            "cn-chengdu": "drds.aliyuncs.com",
            "cn-edge-1": "drds.aliyuncs.com",
            "cn-fujian": "drds.aliyuncs.com",
            "cn-haidian-cm12-c01": "drds.aliyuncs.com",
            "cn-hangzhou-bj-b01": "drds.aliyuncs.com",
            "cn-hangzhou-finance": "drds.aliyuncs.com",
            "cn-hangzhou-internal-prod-1": "drds.aliyuncs.com",
            "cn-hangzhou-internal-test-1": "drds.aliyuncs.com",
            "cn-hangzhou-internal-test-2": "drds.aliyuncs.com",
            "cn-hangzhou-internal-test-3": "drds.aliyuncs.com",
            "cn-hangzhou-test-306": "drds.aliyuncs.com",
            "cn-hongkong-finance-pop": "drds.aliyuncs.com",
            "cn-qingdao-nebula": "drds.aliyuncs.com",
            "cn-shanghai-et15-b01": "drds.aliyuncs.com",
            "cn-shanghai-et2-b01": "drds.aliyuncs.com",
            "cn-shanghai-inner": "drds.aliyuncs.com",
            "cn-shanghai-internal-test-1": "drds.aliyuncs.com",
            "cn-shenzhen-inner": "drds.aliyuncs.com",
            "cn-shenzhen-st4-d01": "drds.aliyuncs.com",
            "cn-shenzhen-su18-b01": "drds.aliyuncs.com",
            "cn-wuhan": "drds.aliyuncs.com",
            "cn-yushanfang": "drds.aliyuncs.com",
            "cn-zhangbei-na61-b01": "drds.aliyuncs.com",
            "cn-zhangjiakou-na62-a01": "drds.aliyuncs.com",
            "cn-zhengzhou-nebula-1": "drds.aliyuncs.com",
            "eu-central-1": "drds.ap-southeast-1.aliyuncs.com",
            "eu-west-1": "drds.ap-southeast-1.aliyuncs.com",
            "eu-west-1-oxs": "drds.ap-southeast-1.aliyuncs.com",
            "me-east-1": "drds.ap-southeast-1.aliyuncs.com",
            "rus-west-1-pop": "drds.ap-southeast-1.aliyuncs.com",
            "us-west-1": "drds.ap-southeast-1.aliyuncs.com"
        ]
        try checkConfig(config as! AlibabacloudOpenApi.Config)
        self._endpoint = try getEndpoint("drds", self._regionId ?? "", self._endpointRule ?? "", self._network ?? "", self._suffix ?? "", self._endpointMap ?? [:], self._endpoint ?? "")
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
    public func orderRefundWithOptions(_ request: OrderRefundRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> OrderRefundResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.data)) {
            query["data"] = request.data ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "OrderRefund",
            "version": "2016-05-06",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(OrderRefundResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func orderRefund(_ request: OrderRefundRequest) async throws -> OrderRefundResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await orderRefundWithOptions(request as! OrderRefundRequest, runtime as! TeaUtils.RuntimeOptions)
    }
}
