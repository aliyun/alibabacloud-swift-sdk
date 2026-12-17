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
        self._productId = "Agency"
        var gatewayClient: AlibabacloudGatewayPOP.Client = try AlibabacloudGatewayPOP.Client()
        self._spi = gatewayClient
        self._endpointRule = "regional"
        self._endpointMap = [
            "ap-northeast-1": "agency.aliyuncs.com",
            "ap-northeast-2-pop": "agency.aliyuncs.com",
            "ap-south-1": "agency.aliyuncs.com",
            "ap-southeast-2": "agency.aliyuncs.com",
            "ap-southeast-3": "agency.aliyuncs.com",
            "ap-southeast-5": "agency.aliyuncs.com",
            "cn-beijing": "agency.aliyuncs.com",
            "cn-beijing-finance-1": "agency.aliyuncs.com",
            "cn-beijing-finance-pop": "agency.aliyuncs.com",
            "cn-beijing-gov-1": "agency.aliyuncs.com",
            "cn-beijing-nu16-b01": "agency.aliyuncs.com",
            "cn-chengdu": "agency.aliyuncs.com",
            "cn-edge-1": "agency.aliyuncs.com",
            "cn-fujian": "agency.aliyuncs.com",
            "cn-haidian-cm12-c01": "agency.aliyuncs.com",
            "cn-hangzhou": "agency.aliyuncs.com",
            "cn-hangzhou-bj-b01": "agency.aliyuncs.com",
            "cn-hangzhou-finance": "agency.aliyuncs.com",
            "cn-hangzhou-internal-prod-1": "agency.aliyuncs.com",
            "cn-hangzhou-internal-test-1": "agency.aliyuncs.com",
            "cn-hangzhou-internal-test-2": "agency.aliyuncs.com",
            "cn-hangzhou-internal-test-3": "agency.aliyuncs.com",
            "cn-hangzhou-test-306": "agency.aliyuncs.com",
            "cn-hongkong": "agency.aliyuncs.com",
            "cn-hongkong-finance-pop": "agency.aliyuncs.com",
            "cn-huhehaote": "agency.aliyuncs.com",
            "cn-huhehaote-nebula-1": "agency.aliyuncs.com",
            "cn-north-2-gov-1": "agency.aliyuncs.com",
            "cn-qingdao": "agency.aliyuncs.com",
            "cn-qingdao-nebula": "agency.aliyuncs.com",
            "cn-shanghai": "agency.aliyuncs.com",
            "cn-shanghai-et15-b01": "agency.aliyuncs.com",
            "cn-shanghai-et2-b01": "agency.aliyuncs.com",
            "cn-shanghai-finance-1": "agency.aliyuncs.com",
            "cn-shanghai-inner": "agency.aliyuncs.com",
            "cn-shanghai-internal-test-1": "agency.aliyuncs.com",
            "cn-shenzhen": "agency.aliyuncs.com",
            "cn-shenzhen-finance-1": "agency.aliyuncs.com",
            "cn-shenzhen-inner": "agency.aliyuncs.com",
            "cn-shenzhen-st4-d01": "agency.aliyuncs.com",
            "cn-shenzhen-su18-b01": "agency.aliyuncs.com",
            "cn-wuhan": "agency.aliyuncs.com",
            "cn-wulanchabu": "agency.aliyuncs.com",
            "cn-yushanfang": "agency.aliyuncs.com",
            "cn-zhangbei": "agency.aliyuncs.com",
            "cn-zhangbei-na61-b01": "agency.aliyuncs.com",
            "cn-zhangjiakou": "agency.aliyuncs.com",
            "cn-zhangjiakou-na62-a01": "agency.aliyuncs.com",
            "cn-zhengzhou-nebula-1": "agency.aliyuncs.com",
            "eu-central-1": "agency.aliyuncs.com",
            "eu-west-1": "agency.aliyuncs.com",
            "eu-west-1-oxs": "agency.aliyuncs.com",
            "me-east-1": "agency.aliyuncs.com",
            "rus-west-1-pop": "agency.aliyuncs.com",
            "us-east-1": "agency.aliyuncs.com",
            "us-west-1": "agency.aliyuncs.com"
        ]
        try checkConfig(config as! AlibabacloudOpenApi.Config)
        self._endpoint = try getEndpoint("agency", self._regionId ?? "", self._endpointRule ?? "", self._network ?? "", self._suffix ?? "", self._endpointMap ?? [:], self._endpoint ?? "")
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
    public func customerNoteCreateWithOptions(_ request: CustomerNoteCreateRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CustomerNoteCreateResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.contactInformation)) {
            body["ContactInformation"] = request.contactInformation ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.contactName)) {
            body["ContactName"] = request.contactName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerName)) {
            body["CustomerName"] = request.customerName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerUid)) {
            body["CustomerUid"] = request.customerUid ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.noteContent)) {
            body["NoteContent"] = request.noteContent ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.touchDate)) {
            body["TouchDate"] = request.touchDate!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CustomerNoteCreate",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CustomerNoteCreateResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func customerNoteCreate(_ request: CustomerNoteCreateRequest) async throws -> CustomerNoteCreateResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await customerNoteCreateWithOptions(request as! CustomerNoteCreateRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func customerNoteEditWithOptions(_ request: CustomerNoteEditRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CustomerNoteEditResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.contactInformation)) {
            body["ContactInformation"] = request.contactInformation ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.contactName)) {
            body["ContactName"] = request.contactName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.noteContent)) {
            body["NoteContent"] = request.noteContent ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.noteId)) {
            body["NoteId"] = request.noteId!;
        }
        if (!TeaUtils.Client.isUnset(request.touchDate)) {
            body["TouchDate"] = request.touchDate!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CustomerNoteEdit",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CustomerNoteEditResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func customerNoteEdit(_ request: CustomerNoteEditRequest) async throws -> CustomerNoteEditResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await customerNoteEditWithOptions(request as! CustomerNoteEditRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func customerNoteListWithOptions(_ request: CustomerNoteListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CustomerNoteListResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.customerUid)) {
            body["CustomerUid"] = request.customerUid ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNum)) {
            body["PageNum"] = request.pageNum!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["PageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CustomerNoteList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CustomerNoteListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func customerNoteList(_ request: CustomerNoteListRequest) async throws -> CustomerNoteListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await customerNoteListWithOptions(request as! CustomerNoteListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func customerNoteListDetailWithOptions(_ request: CustomerNoteListDetailRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> CustomerNoteListDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.noteId)) {
            body["NoteId"] = request.noteId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "CustomerNoteListDetail",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(CustomerNoteListDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func customerNoteListDetail(_ request: CustomerNoteListDetailRequest) async throws -> CustomerNoteListDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await customerNoteListDetailWithOptions(request as! CustomerNoteListDetailRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getBillDetailFileListWithOptions(_ request: GetBillDetailFileListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetBillDetailFileListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.billMonth)) {
            query["BillMonth"] = request.billMonth ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossAccessKeyId)) {
            query["OssAccessKeyId"] = request.ossAccessKeyId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossAccessKeySecret)) {
            query["OssAccessKeySecret"] = request.ossAccessKeySecret ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossBucketName)) {
            query["OssBucketName"] = request.ossBucketName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossEndpoint)) {
            query["OssEndpoint"] = request.ossEndpoint ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossRegion)) {
            query["OssRegion"] = request.ossRegion ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossSecurityToken)) {
            query["OssSecurityToken"] = request.ossSecurityToken ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetBillDetailFileList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetBillDetailFileListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getBillDetailFileList(_ request: GetBillDetailFileListRequest) async throws -> GetBillDetailFileListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getBillDetailFileListWithOptions(request as! GetBillDetailFileListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCommissionDetailFileListWithOptions(_ request: GetCommissionDetailFileListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCommissionDetailFileListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.billMonth)) {
            query["BillMonth"] = request.billMonth ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossAccessKeyId)) {
            query["OssAccessKeyId"] = request.ossAccessKeyId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossAccessKeySecret)) {
            query["OssAccessKeySecret"] = request.ossAccessKeySecret ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossBucketName)) {
            query["OssBucketName"] = request.ossBucketName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossEndpoint)) {
            query["OssEndpoint"] = request.ossEndpoint ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossRegion)) {
            query["OssRegion"] = request.ossRegion ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossSecurityToken)) {
            query["OssSecurityToken"] = request.ossSecurityToken ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCommissionDetailFileList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCommissionDetailFileListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCommissionDetailFileList(_ request: GetCommissionDetailFileListRequest) async throws -> GetCommissionDetailFileListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getCommissionDetailFileListWithOptions(request as! GetCommissionDetailFileListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerBasicDetailWithOptions(_ request: GetCustomerBasicDetailRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCustomerBasicDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.businessRelationType)) {
            query["BusinessRelationType"] = request.businessRelationType!;
        }
        if (!TeaUtils.Client.isUnset(request.customerPk)) {
            query["CustomerPk"] = request.customerPk!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCustomerBasicDetail",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCustomerBasicDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerBasicDetail(_ request: GetCustomerBasicDetailRequest) async throws -> GetCustomerBasicDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getCustomerBasicDetailWithOptions(request as! GetCustomerBasicDetailRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerInvitationListWithOptions(_ request: GetCustomerInvitationListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCustomerInvitationListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.recordId)) {
            query["RecordId"] = request.recordId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCustomerInvitationList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCustomerInvitationListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerInvitationList(_ request: GetCustomerInvitationListRequest) async throws -> GetCustomerInvitationListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getCustomerInvitationListWithOptions(request as! GetCustomerInvitationListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerListWithOptions(_ tmpReq: GetCustomerListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCustomerListResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: GetCustomerListShrinkRequest = GetCustomerListShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.globalConsumptionTag)) {
            request.globalConsumptionTagShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.globalConsumptionTag, "GlobalConsumptionTag", "json")
        }
        if (!TeaUtils.Client.isUnset(tmpReq.maasConsumptionTag)) {
            request.maasConsumptionTagShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.maasConsumptionTag, "MaasConsumptionTag", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.businessRelationType)) {
            query["BusinessRelationType"] = request.businessRelationType!;
        }
        if (!TeaUtils.Client.isUnset(request.cashBalanceMax)) {
            query["CashBalanceMax"] = request.cashBalanceMax!;
        }
        if (!TeaUtils.Client.isUnset(request.cashBalanceMin)) {
            query["CashBalanceMin"] = request.cashBalanceMin!;
        }
        if (!TeaUtils.Client.isUnset(request.customerAccount)) {
            query["CustomerAccount"] = request.customerAccount ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerClassification)) {
            query["CustomerClassification"] = request.customerClassification ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerPk)) {
            query["CustomerPk"] = request.customerPk!;
        }
        if (!TeaUtils.Client.isUnset(request.customerRebateType)) {
            query["CustomerRebateType"] = request.customerRebateType!;
        }
        if (!TeaUtils.Client.isUnset(request.globalConsumptionTagShrink)) {
            query["GlobalConsumptionTag"] = request.globalConsumptionTagShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.isNewCustomer)) {
            query["IsNewCustomer"] = request.isNewCustomer!;
        }
        if (!TeaUtils.Client.isUnset(request.maasConsumptionTagShrink)) {
            query["MaasConsumptionTag"] = request.maasConsumptionTagShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.maasLibraryType)) {
            query["MaasLibraryType"] = request.maasLibraryType!;
        }
        if (!TeaUtils.Client.isUnset(request.pageNum)) {
            query["PageNum"] = request.pageNum!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.paymentNotificationStatus)) {
            query["PaymentNotificationStatus"] = request.paymentNotificationStatus!;
        }
        if (!TeaUtils.Client.isUnset(request.pendingInvoiceAmountMax)) {
            query["PendingInvoiceAmountMax"] = request.pendingInvoiceAmountMax!;
        }
        if (!TeaUtils.Client.isUnset(request.pendingInvoiceAmountMin)) {
            query["PendingInvoiceAmountMin"] = request.pendingInvoiceAmountMin!;
        }
        if (!TeaUtils.Client.isUnset(request.planReleaseDateEnd)) {
            query["PlanReleaseDateEnd"] = request.planReleaseDateEnd!;
        }
        if (!TeaUtils.Client.isUnset(request.planReleaseDateStart)) {
            query["PlanReleaseDateStart"] = request.planReleaseDateStart!;
        }
        if (!TeaUtils.Client.isUnset(request.planReleaseReason)) {
            query["PlanReleaseReason"] = request.planReleaseReason!;
        }
        if (!TeaUtils.Client.isUnset(request.realName)) {
            query["RealName"] = request.realName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reportType)) {
            query["ReportType"] = request.reportType!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCustomerList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCustomerListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerList(_ request: GetCustomerListRequest) async throws -> GetCustomerListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getCustomerListWithOptions(request as! GetCustomerListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerOrderListWithOptions(_ tmpReq: GetCustomerOrderListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCustomerOrderListResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: GetCustomerOrderListShrinkRequest = GetCustomerOrderListShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.orderTypeList)) {
            request.orderTypeListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.orderTypeList, "OrderTypeList", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.customerAccount)) {
            query["CustomerAccount"] = request.customerAccount ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerUid)) {
            query["CustomerUid"] = request.customerUid!;
        }
        if (!TeaUtils.Client.isUnset(request.orderCreateAfter)) {
            query["OrderCreateAfter"] = request.orderCreateAfter!;
        }
        if (!TeaUtils.Client.isUnset(request.orderCreateBefore)) {
            query["OrderCreateBefore"] = request.orderCreateBefore!;
        }
        if (!TeaUtils.Client.isUnset(request.orderId)) {
            query["OrderId"] = request.orderId!;
        }
        if (!TeaUtils.Client.isUnset(request.orderPayAfter)) {
            query["OrderPayAfter"] = request.orderPayAfter!;
        }
        if (!TeaUtils.Client.isUnset(request.orderPayBefore)) {
            query["OrderPayBefore"] = request.orderPayBefore!;
        }
        if (!TeaUtils.Client.isUnset(request.orderStatus)) {
            query["OrderStatus"] = request.orderStatus!;
        }
        if (!TeaUtils.Client.isUnset(request.orderTypeListShrink)) {
            query["OrderTypeList"] = request.orderTypeListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNo)) {
            query["PageNo"] = request.pageNo!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.payAmountAfter)) {
            query["PayAmountAfter"] = request.payAmountAfter!;
        }
        if (!TeaUtils.Client.isUnset(request.payAmountBefore)) {
            query["PayAmountBefore"] = request.payAmountBefore!;
        }
        if (!TeaUtils.Client.isUnset(request.payType)) {
            query["PayType"] = request.payType!;
        }
        if (!TeaUtils.Client.isUnset(request.productCode)) {
            query["ProductCode"] = request.productCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productName)) {
            query["ProductName"] = request.productName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.projectId)) {
            query["ProjectId"] = request.projectId!;
        }
        if (!TeaUtils.Client.isUnset(request.ramAccountForCustomerManager)) {
            query["RamAccountForCustomerManager"] = request.ramAccountForCustomerManager ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.rebateType)) {
            query["RebateType"] = request.rebateType!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCustomerOrderList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCustomerOrderListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerOrderList(_ request: GetCustomerOrderListRequest) async throws -> GetCustomerOrderListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getCustomerOrderListWithOptions(request as! GetCustomerOrderListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerReportListWithOptions(_ request: GetCustomerReportListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetCustomerReportListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.applyType)) {
            query["ApplyType"] = request.applyType!;
        }
        if (!TeaUtils.Client.isUnset(request.businessRelationType)) {
            query["BusinessRelationType"] = request.businessRelationType!;
        }
        if (!TeaUtils.Client.isUnset(request.customerAccount)) {
            query["CustomerAccount"] = request.customerAccount ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerPk)) {
            query["CustomerPk"] = request.customerPk!;
        }
        if (!TeaUtils.Client.isUnset(request.pageNum)) {
            query["PageNum"] = request.pageNum!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.reportInvalidTimeEnd)) {
            query["ReportInvalidTimeEnd"] = request.reportInvalidTimeEnd!;
        }
        if (!TeaUtils.Client.isUnset(request.reportInvalidTimeStart)) {
            query["ReportInvalidTimeStart"] = request.reportInvalidTimeStart!;
        }
        if (!TeaUtils.Client.isUnset(request.reportName)) {
            query["ReportName"] = request.reportName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reportStatus)) {
            query["ReportStatus"] = request.reportStatus!;
        }
        if (!TeaUtils.Client.isUnset(request.reportTimeEnd)) {
            query["ReportTimeEnd"] = request.reportTimeEnd!;
        }
        if (!TeaUtils.Client.isUnset(request.reportTimeStart)) {
            query["ReportTimeStart"] = request.reportTimeStart!;
        }
        if (!TeaUtils.Client.isUnset(request.sceneType)) {
            query["SceneType"] = request.sceneType!;
        }
        if (!TeaUtils.Client.isUnset(request.submittedByAccount)) {
            query["SubmittedByAccount"] = request.submittedByAccount ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.submittedByName)) {
            query["SubmittedByName"] = request.submittedByName ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetCustomerReportList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetCustomerReportListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getCustomerReportList(_ request: GetCustomerReportListRequest) async throws -> GetCustomerReportListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getCustomerReportListWithOptions(request as! GetCustomerReportListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getIntlCommissionDetailFileListWithOptions(_ request: GetIntlCommissionDetailFileListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetIntlCommissionDetailFileListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.billMonth)) {
            query["BillMonth"] = request.billMonth ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossAccessKeyId)) {
            query["OssAccessKeyId"] = request.ossAccessKeyId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossAccessKeySecret)) {
            query["OssAccessKeySecret"] = request.ossAccessKeySecret ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossBucketName)) {
            query["OssBucketName"] = request.ossBucketName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossEndpoint)) {
            query["OssEndpoint"] = request.ossEndpoint ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossRegion)) {
            query["OssRegion"] = request.ossRegion ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.ossSecurityToken)) {
            query["OssSecurityToken"] = request.ossSecurityToken ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetIntlCommissionDetailFileList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetIntlCommissionDetailFileListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getIntlCommissionDetailFileList(_ request: GetIntlCommissionDetailFileListRequest) async throws -> GetIntlCommissionDetailFileListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getIntlCommissionDetailFileListWithOptions(request as! GetIntlCommissionDetailFileListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getReleasedCustomerListWithOptions(_ request: GetReleasedCustomerListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetReleasedCustomerListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.actualReleaseDateEnd)) {
            query["ActualReleaseDateEnd"] = request.actualReleaseDateEnd!;
        }
        if (!TeaUtils.Client.isUnset(request.actualReleaseDateStart)) {
            query["ActualReleaseDateStart"] = request.actualReleaseDateStart!;
        }
        if (!TeaUtils.Client.isUnset(request.actualReleaseReason)) {
            query["ActualReleaseReason"] = request.actualReleaseReason!;
        }
        if (!TeaUtils.Client.isUnset(request.businessRelationType)) {
            query["BusinessRelationType"] = request.businessRelationType!;
        }
        if (!TeaUtils.Client.isUnset(request.cashBalanceMax)) {
            query["CashBalanceMax"] = request.cashBalanceMax!;
        }
        if (!TeaUtils.Client.isUnset(request.cashBalanceMin)) {
            query["CashBalanceMin"] = request.cashBalanceMin!;
        }
        if (!TeaUtils.Client.isUnset(request.customerAccount)) {
            query["CustomerAccount"] = request.customerAccount ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerClassification)) {
            query["CustomerClassification"] = request.customerClassification ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerPk)) {
            query["CustomerPk"] = request.customerPk!;
        }
        if (!TeaUtils.Client.isUnset(request.customerRebateType)) {
            query["CustomerRebateType"] = request.customerRebateType!;
        }
        if (!TeaUtils.Client.isUnset(request.pageNum)) {
            query["PageNum"] = request.pageNum!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.paymentNotificationStatus)) {
            query["PaymentNotificationStatus"] = request.paymentNotificationStatus!;
        }
        if (!TeaUtils.Client.isUnset(request.pendingInvoiceAmountMax)) {
            query["PendingInvoiceAmountMax"] = request.pendingInvoiceAmountMax!;
        }
        if (!TeaUtils.Client.isUnset(request.pendingInvoiceAmountMin)) {
            query["PendingInvoiceAmountMin"] = request.pendingInvoiceAmountMin!;
        }
        if (!TeaUtils.Client.isUnset(request.realName)) {
            query["RealName"] = request.realName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.reportType)) {
            query["ReportType"] = request.reportType!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetReleasedCustomerList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetReleasedCustomerListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getReleasedCustomerList(_ request: GetReleasedCustomerListRequest) async throws -> GetReleasedCustomerListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getReleasedCustomerListWithOptions(request as! GetReleasedCustomerListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getRenewalRateListWithOptions(_ request: GetRenewalRateListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetRenewalRateListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.fiscalYearAndQuarter)) {
            query["FiscalYearAndQuarter"] = request.fiscalYearAndQuarter ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetRenewalRateList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetRenewalRateListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getRenewalRateList(_ request: GetRenewalRateListRequest) async throws -> GetRenewalRateListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getRenewalRateListWithOptions(request as! GetRenewalRateListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSubPartnerListWithOptions(_ request: GetSubPartnerListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSubPartnerListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.pageNo)) {
            query["PageNo"] = request.pageNo!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.subPartnerCompanyName)) {
            query["SubPartnerCompanyName"] = request.subPartnerCompanyName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.subPartnerPid)) {
            query["SubPartnerPid"] = request.subPartnerPid ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSubPartnerList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSubPartnerListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSubPartnerList(_ request: GetSubPartnerListRequest) async throws -> GetSubPartnerListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getSubPartnerListWithOptions(request as! GetSubPartnerListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSubPartnerOrderListWithOptions(_ tmpReq: GetSubPartnerOrderListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> GetSubPartnerOrderListResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: GetSubPartnerOrderListShrinkRequest = GetSubPartnerOrderListShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.orderTypeList)) {
            request.orderTypeListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.orderTypeList, "OrderTypeList", "json")
        }
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.orderCreateAfter)) {
            query["OrderCreateAfter"] = request.orderCreateAfter!;
        }
        if (!TeaUtils.Client.isUnset(request.orderCreateBefore)) {
            query["OrderCreateBefore"] = request.orderCreateBefore!;
        }
        if (!TeaUtils.Client.isUnset(request.orderId)) {
            query["OrderId"] = request.orderId!;
        }
        if (!TeaUtils.Client.isUnset(request.orderPayAfter)) {
            query["OrderPayAfter"] = request.orderPayAfter!;
        }
        if (!TeaUtils.Client.isUnset(request.orderPayBefore)) {
            query["OrderPayBefore"] = request.orderPayBefore!;
        }
        if (!TeaUtils.Client.isUnset(request.orderStatus)) {
            query["OrderStatus"] = request.orderStatus!;
        }
        if (!TeaUtils.Client.isUnset(request.orderTypeListShrink)) {
            query["OrderTypeList"] = request.orderTypeListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNo)) {
            query["PageNo"] = request.pageNo!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.payAmountAfter)) {
            query["PayAmountAfter"] = request.payAmountAfter!;
        }
        if (!TeaUtils.Client.isUnset(request.payAmountBefore)) {
            query["PayAmountBefore"] = request.payAmountBefore!;
        }
        if (!TeaUtils.Client.isUnset(request.payType)) {
            query["PayType"] = request.payType!;
        }
        if (!TeaUtils.Client.isUnset(request.productCode)) {
            query["ProductCode"] = request.productCode ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.productName)) {
            query["ProductName"] = request.productName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.projectId)) {
            query["ProjectId"] = request.projectId!;
        }
        if (!TeaUtils.Client.isUnset(request.subPartnerName)) {
            query["SubPartnerName"] = request.subPartnerName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.subPartnerUid)) {
            query["SubPartnerUid"] = request.subPartnerUid!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "GetSubPartnerOrderList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(GetSubPartnerOrderListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func getSubPartnerOrderList(_ request: GetSubPartnerOrderListRequest) async throws -> GetSubPartnerOrderListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await getSubPartnerOrderListWithOptions(request as! GetSubPartnerOrderListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func intelligenceDetailWithOptions(_ request: IntelligenceDetailRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> IntelligenceDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "IntelligenceDetail",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(IntelligenceDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func intelligenceDetail(_ request: IntelligenceDetailRequest) async throws -> IntelligenceDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await intelligenceDetailWithOptions(request as! IntelligenceDetailRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func intelligenceFeedbackWithOptions(_ request: IntelligenceFeedbackRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> IntelligenceFeedbackResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.feedbackInfo)) {
            body["FeedbackInfo"] = request.feedbackInfo ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.feedbackJson)) {
            body["FeedbackJson"] = request.feedbackJson ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId!;
        }
        if (!TeaUtils.Client.isUnset(request.opportunityId)) {
            body["OpportunityId"] = request.opportunityId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.opportunityName)) {
            body["OpportunityName"] = request.opportunityName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.targetStatus)) {
            body["TargetStatus"] = request.targetStatus!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "IntelligenceFeedback",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(IntelligenceFeedbackResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func intelligenceFeedback(_ request: IntelligenceFeedbackRequest) async throws -> IntelligenceFeedbackResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await intelligenceFeedbackWithOptions(request as! IntelligenceFeedbackRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func intelligenceListWithOptions(_ tmpReq: IntelligenceListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> IntelligenceListResponse {
        try TeaUtils.Client.validateModel(tmpReq)
        var request: IntelligenceListShrinkRequest = IntelligenceListShrinkRequest([:])
        AlibabaCloudOpenApiUtil.Client.convert(tmpReq, request)
        if (!TeaUtils.Client.isUnset(tmpReq.intelligenceStatusList)) {
            request.intelligenceStatusListShrink = AlibabaCloudOpenApiUtil.Client.arrayToStringWithSpecifiedStyle(tmpReq.intelligenceStatusList, "IntelligenceStatusList", "json")
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.accountName)) {
            body["AccountName"] = request.accountName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.businessRelationType)) {
            body["BusinessRelationType"] = request.businessRelationType!;
        }
        if (!TeaUtils.Client.isUnset(request.customerName)) {
            body["CustomerName"] = request.customerName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.employeeAccountName)) {
            body["EmployeeAccountName"] = request.employeeAccountName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.followDaysMax)) {
            body["FollowDaysMax"] = request.followDaysMax!;
        }
        if (!TeaUtils.Client.isUnset(request.followDaysMin)) {
            body["FollowDaysMin"] = request.followDaysMin!;
        }
        if (!TeaUtils.Client.isUnset(request.gmtCreateEnd)) {
            body["GmtCreateEnd"] = request.gmtCreateEnd ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.gmtCreateStart)) {
            body["GmtCreateStart"] = request.gmtCreateStart ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.intelligenceName)) {
            body["IntelligenceName"] = request.intelligenceName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.intelligenceStatusListShrink)) {
            body["IntelligenceStatusList"] = request.intelligenceStatusListShrink ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.orderDirection)) {
            body["OrderDirection"] = request.orderDirection ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.orderField)) {
            body["OrderField"] = request.orderField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNo)) {
            body["PageNo"] = request.pageNo!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["PageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "IntelligenceList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(IntelligenceListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func intelligenceList(_ request: IntelligenceListRequest) async throws -> IntelligenceListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await intelligenceListWithOptions(request as! IntelligenceListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func intelligenceProcessRecordsWithOptions(_ request: IntelligenceProcessRecordsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> IntelligenceProcessRecordsResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.groupId)) {
            body["GroupId"] = request.groupId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "IntelligenceProcessRecords",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(IntelligenceProcessRecordsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func intelligenceProcessRecords(_ request: IntelligenceProcessRecordsRequest) async throws -> IntelligenceProcessRecordsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await intelligenceProcessRecordsWithOptions(request as! IntelligenceProcessRecordsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsDetailWithOptions(_ request: LeadsDetailRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> LeadsDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.leadsId)) {
            body["LeadsId"] = request.leadsId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "LeadsDetail",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(LeadsDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsDetail(_ request: LeadsDetailRequest) async throws -> LeadsDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await leadsDetailWithOptions(request as! LeadsDetailRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsListWithOptions(_ request: LeadsListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> LeadsListResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.assignedEmpId)) {
            body["AssignedEmpId"] = request.assignedEmpId ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.businessRelationType)) {
            body["BusinessRelationType"] = request.businessRelationType!;
        }
        if (!TeaUtils.Client.isUnset(request.customerName)) {
            body["CustomerName"] = request.customerName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.gmtCreateEnd)) {
            body["GmtCreateEnd"] = request.gmtCreateEnd!;
        }
        if (!TeaUtils.Client.isUnset(request.gmtCreateStart)) {
            body["GmtCreateStart"] = request.gmtCreateStart!;
        }
        if (!TeaUtils.Client.isUnset(request.gmtProtectionEndEnd)) {
            body["GmtProtectionEndEnd"] = request.gmtProtectionEndEnd!;
        }
        if (!TeaUtils.Client.isUnset(request.gmtProtectionEndStart)) {
            body["GmtProtectionEndStart"] = request.gmtProtectionEndStart!;
        }
        if (!TeaUtils.Client.isUnset(request.leadsName)) {
            body["LeadsName"] = request.leadsName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.leadsStatus)) {
            body["LeadsStatus"] = request.leadsStatus!;
        }
        if (!TeaUtils.Client.isUnset(request.leadsTag)) {
            body["LeadsTag"] = request.leadsTag ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.orderDirection)) {
            body["OrderDirection"] = request.orderDirection ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.orderField)) {
            body["OrderField"] = request.orderField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNo)) {
            body["PageNo"] = request.pageNo!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["PageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "LeadsList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(LeadsListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsList(_ request: LeadsListRequest) async throws -> LeadsListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await leadsListWithOptions(request as! LeadsListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsProcessRecordsWithOptions(_ request: LeadsProcessRecordsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> LeadsProcessRecordsResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.leadsId)) {
            body["LeadsId"] = request.leadsId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "LeadsProcessRecords",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(LeadsProcessRecordsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsProcessRecords(_ request: LeadsProcessRecordsRequest) async throws -> LeadsProcessRecordsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await leadsProcessRecordsWithOptions(request as! LeadsProcessRecordsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsReportRecordsWithOptions(_ request: LeadsReportRecordsRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> LeadsReportRecordsResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.leadsId)) {
            body["LeadsId"] = request.leadsId!;
        }
        if (!TeaUtils.Client.isUnset(request.pageNo)) {
            body["PageNo"] = request.pageNo!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["PageSize"] = request.pageSize!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "LeadsReportRecords",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(LeadsReportRecordsResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsReportRecords(_ request: LeadsReportRecordsRequest) async throws -> LeadsReportRecordsResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await leadsReportRecordsWithOptions(request as! LeadsReportRecordsRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsSubmitFeedbackWithOptions(_ request: LeadsSubmitFeedbackRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> LeadsSubmitFeedbackResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.feedbackInfo)) {
            body["FeedbackInfo"] = request.feedbackInfo ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.feedbackJson)) {
            body["FeedbackJson"] = request.feedbackJson ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.leadsId)) {
            body["LeadsId"] = request.leadsId!;
        }
        if (!TeaUtils.Client.isUnset(request.leadsStatus)) {
            body["LeadsStatus"] = request.leadsStatus!;
        }
        if (!TeaUtils.Client.isUnset(request.noIntentionReason)) {
            body["NoIntentionReason"] = request.noIntentionReason ?? "";
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "LeadsSubmitFeedback",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(LeadsSubmitFeedbackResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func leadsSubmitFeedback(_ request: LeadsSubmitFeedbackRequest) async throws -> LeadsSubmitFeedbackResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await leadsSubmitFeedbackWithOptions(request as! LeadsSubmitFeedbackRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func outboundQueryRecordListWithOptions(_ request: OutboundQueryRecordListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> OutboundQueryRecordListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.callStatus)) {
            query["CallStatus"] = request.callStatus!;
        }
        if (!TeaUtils.Client.isUnset(request.callTimeEnd)) {
            query["CallTimeEnd"] = request.callTimeEnd ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.callTimeStart)) {
            query["CallTimeStart"] = request.callTimeStart ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.callerName)) {
            query["CallerName"] = request.callerName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerName)) {
            query["CustomerName"] = request.customerName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.language)) {
            query["Language"] = request.language ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.leadName)) {
            query["LeadName"] = request.leadName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.pageNum)) {
            query["PageNum"] = request.pageNum!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            query["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.phoneLast4)) {
            query["PhoneLast4"] = request.phoneLast4 ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortField)) {
            query["SortField"] = request.sortField ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.sortOrder)) {
            query["SortOrder"] = request.sortOrder ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.viewPartnerUid)) {
            body["ViewPartnerUid"] = request.viewPartnerUid!;
        }
        if (!TeaUtils.Client.isUnset(request.viewRamUid)) {
            body["ViewRamUid"] = request.viewRamUid!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "OutboundQueryRecordList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(OutboundQueryRecordListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func outboundQueryRecordList(_ request: OutboundQueryRecordListRequest) async throws -> OutboundQueryRecordListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await outboundQueryRecordListWithOptions(request as! OutboundQueryRecordListRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func visitDetailWithOptions(_ request: VisitDetailRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> VisitDetailResponse {
        try TeaUtils.Client.validateModel(request)
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.visitId)) {
            body["VisitId"] = request.visitId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "VisitDetail",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(VisitDetailResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func visitDetail(_ request: VisitDetailRequest) async throws -> VisitDetailResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await visitDetailWithOptions(request as! VisitDetailRequest, runtime as! TeaUtils.RuntimeOptions)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func visitListWithOptions(_ request: VisitListRequest, _ runtime: TeaUtils.RuntimeOptions) async throws -> VisitListResponse {
        try TeaUtils.Client.validateModel(request)
        var query: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.creatorName)) {
            query["CreatorName"] = request.creatorName ?? "";
        }
        var body: [String: Any] = [:]
        if (!TeaUtils.Client.isUnset(request.customerName)) {
            body["CustomerName"] = request.customerName ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.customerUid)) {
            body["CustomerUid"] = request.customerUid!;
        }
        if (!TeaUtils.Client.isUnset(request.pageNum)) {
            body["PageNum"] = request.pageNum!;
        }
        if (!TeaUtils.Client.isUnset(request.pageSize)) {
            body["PageSize"] = request.pageSize!;
        }
        if (!TeaUtils.Client.isUnset(request.status)) {
            body["Status"] = request.status!;
        }
        if (!TeaUtils.Client.isUnset(request.visitBeginDate)) {
            body["VisitBeginDate"] = request.visitBeginDate ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visitEndDate)) {
            body["VisitEndDate"] = request.visitEndDate ?? "";
        }
        if (!TeaUtils.Client.isUnset(request.visitId)) {
            body["VisitId"] = request.visitId!;
        }
        var req: AlibabacloudOpenApi.OpenApiRequest = AlibabacloudOpenApi.OpenApiRequest([
            "query": AlibabaCloudOpenApiUtil.Client.query(query),
            "body": AlibabaCloudOpenApiUtil.Client.parseToMap(body)
        ])
        var params: AlibabacloudOpenApi.Params = AlibabacloudOpenApi.Params([
            "action": "VisitList",
            "version": "2025-02-27",
            "protocol": "HTTPS",
            "pathname": "/",
            "method": "POST",
            "authType": "AK",
            "style": "RPC",
            "reqBodyType": "formData",
            "bodyType": "json"
        ])
        var tmp: [String: Any] = try await callApi(params as! AlibabacloudOpenApi.Params, req as! AlibabacloudOpenApi.OpenApiRequest, runtime as! TeaUtils.RuntimeOptions)
        return Tea.TeaConverter.fromMap(VisitListResponse(), tmp)
    }

    @available(macOS 10.15, iOS 13, tvOS 13, watchOS 6, *)
    public func visitList(_ request: VisitListRequest) async throws -> VisitListResponse {
        var runtime: TeaUtils.RuntimeOptions = TeaUtils.RuntimeOptions([:])
        return try await visitListWithOptions(request as! VisitListRequest, runtime as! TeaUtils.RuntimeOptions)
    }
}
