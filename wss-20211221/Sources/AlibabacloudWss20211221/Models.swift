import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class CreateMultiOrderRequest : Tea.TeaModel {
    public class OrderItems : Tea.TeaModel {
        public class Components : Tea.TeaModel {
            public var key: String?

            public var value: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.key != nil {
                    map["Key"] = self.key!
                }
                if self.value != nil {
                    map["Value"] = self.value!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Key"] as? String {
                    self.key = value
                }
                if let value = dict["Value"] as? String {
                    self.value = value
                }
            }
        }
        public var amount: Int32?

        public var autoPay: Bool?

        public var autoRenew: Bool?

        public var buyChange: Bool?

        public var components: [CreateMultiOrderRequest.OrderItems.Components]?

        public var instanceIds: [String]?

        public var paidCallBackUrl: String?

        public var period: Int32?

        public var periodUnit: String?

        public var promotionId: String?

        public var resourceIds: [String]?

        public var resourceType: String?

        public var unifiedExpireDay: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.amount != nil {
                map["Amount"] = self.amount!
            }
            if self.autoPay != nil {
                map["AutoPay"] = self.autoPay!
            }
            if self.autoRenew != nil {
                map["AutoRenew"] = self.autoRenew!
            }
            if self.buyChange != nil {
                map["BuyChange"] = self.buyChange!
            }
            if self.components != nil {
                var tmp : [Any] = []
                for k in self.components! {
                    tmp.append(k.toMap())
                }
                map["Components"] = tmp
            }
            if self.instanceIds != nil {
                map["InstanceIds"] = self.instanceIds!
            }
            if self.paidCallBackUrl != nil {
                map["PaidCallBackUrl"] = self.paidCallBackUrl!
            }
            if self.period != nil {
                map["Period"] = self.period!
            }
            if self.periodUnit != nil {
                map["PeriodUnit"] = self.periodUnit!
            }
            if self.promotionId != nil {
                map["PromotionId"] = self.promotionId!
            }
            if self.resourceIds != nil {
                map["ResourceIds"] = self.resourceIds!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.unifiedExpireDay != nil {
                map["UnifiedExpireDay"] = self.unifiedExpireDay!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Amount"] as? Int32 {
                self.amount = value
            }
            if let value = dict["AutoPay"] as? Bool {
                self.autoPay = value
            }
            if let value = dict["AutoRenew"] as? Bool {
                self.autoRenew = value
            }
            if let value = dict["BuyChange"] as? Bool {
                self.buyChange = value
            }
            if let value = dict["Components"] as? [Any?] {
                var tmp : [CreateMultiOrderRequest.OrderItems.Components] = []
                for v in value {
                    if v != nil {
                        var model = CreateMultiOrderRequest.OrderItems.Components()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.components = tmp
            }
            if let value = dict["InstanceIds"] as? [String] {
                self.instanceIds = value
            }
            if let value = dict["PaidCallBackUrl"] as? String {
                self.paidCallBackUrl = value
            }
            if let value = dict["Period"] as? Int32 {
                self.period = value
            }
            if let value = dict["PeriodUnit"] as? String {
                self.periodUnit = value
            }
            if let value = dict["PromotionId"] as? String {
                self.promotionId = value
            }
            if let value = dict["ResourceIds"] as? [String] {
                self.resourceIds = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["UnifiedExpireDay"] as? Int32 {
                self.unifiedExpireDay = value
            }
        }
    }
    public var channelCookie: String?

    public var orderItems: [CreateMultiOrderRequest.OrderItems]?

    public var orderType: String?

    public var properties: [String: String]?

    public var resellerOwnerUid: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.channelCookie != nil {
            map["ChannelCookie"] = self.channelCookie!
        }
        if self.orderItems != nil {
            var tmp : [Any] = []
            for k in self.orderItems! {
                tmp.append(k.toMap())
            }
            map["OrderItems"] = tmp
        }
        if self.orderType != nil {
            map["OrderType"] = self.orderType!
        }
        if self.properties != nil {
            map["Properties"] = self.properties!
        }
        if self.resellerOwnerUid != nil {
            map["ResellerOwnerUid"] = self.resellerOwnerUid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ChannelCookie"] as? String {
            self.channelCookie = value
        }
        if let value = dict["OrderItems"] as? [Any?] {
            var tmp : [CreateMultiOrderRequest.OrderItems] = []
            for v in value {
                if v != nil {
                    var model = CreateMultiOrderRequest.OrderItems()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.orderItems = tmp
        }
        if let value = dict["OrderType"] as? String {
            self.orderType = value
        }
        if let value = dict["Properties"] as? [String: String] {
            self.properties = value
        }
        if let value = dict["ResellerOwnerUid"] as? Int64 {
            self.resellerOwnerUid = value
        }
    }
}

public class CreateMultiOrderShrinkRequest : Tea.TeaModel {
    public class OrderItems : Tea.TeaModel {
        public class Components : Tea.TeaModel {
            public var key: String?

            public var value: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.key != nil {
                    map["Key"] = self.key!
                }
                if self.value != nil {
                    map["Value"] = self.value!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Key"] as? String {
                    self.key = value
                }
                if let value = dict["Value"] as? String {
                    self.value = value
                }
            }
        }
        public var amount: Int32?

        public var autoPay: Bool?

        public var autoRenew: Bool?

        public var buyChange: Bool?

        public var components: [CreateMultiOrderShrinkRequest.OrderItems.Components]?

        public var instanceIds: [String]?

        public var paidCallBackUrl: String?

        public var period: Int32?

        public var periodUnit: String?

        public var promotionId: String?

        public var resourceIds: [String]?

        public var resourceType: String?

        public var unifiedExpireDay: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.amount != nil {
                map["Amount"] = self.amount!
            }
            if self.autoPay != nil {
                map["AutoPay"] = self.autoPay!
            }
            if self.autoRenew != nil {
                map["AutoRenew"] = self.autoRenew!
            }
            if self.buyChange != nil {
                map["BuyChange"] = self.buyChange!
            }
            if self.components != nil {
                var tmp : [Any] = []
                for k in self.components! {
                    tmp.append(k.toMap())
                }
                map["Components"] = tmp
            }
            if self.instanceIds != nil {
                map["InstanceIds"] = self.instanceIds!
            }
            if self.paidCallBackUrl != nil {
                map["PaidCallBackUrl"] = self.paidCallBackUrl!
            }
            if self.period != nil {
                map["Period"] = self.period!
            }
            if self.periodUnit != nil {
                map["PeriodUnit"] = self.periodUnit!
            }
            if self.promotionId != nil {
                map["PromotionId"] = self.promotionId!
            }
            if self.resourceIds != nil {
                map["ResourceIds"] = self.resourceIds!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.unifiedExpireDay != nil {
                map["UnifiedExpireDay"] = self.unifiedExpireDay!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Amount"] as? Int32 {
                self.amount = value
            }
            if let value = dict["AutoPay"] as? Bool {
                self.autoPay = value
            }
            if let value = dict["AutoRenew"] as? Bool {
                self.autoRenew = value
            }
            if let value = dict["BuyChange"] as? Bool {
                self.buyChange = value
            }
            if let value = dict["Components"] as? [Any?] {
                var tmp : [CreateMultiOrderShrinkRequest.OrderItems.Components] = []
                for v in value {
                    if v != nil {
                        var model = CreateMultiOrderShrinkRequest.OrderItems.Components()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.components = tmp
            }
            if let value = dict["InstanceIds"] as? [String] {
                self.instanceIds = value
            }
            if let value = dict["PaidCallBackUrl"] as? String {
                self.paidCallBackUrl = value
            }
            if let value = dict["Period"] as? Int32 {
                self.period = value
            }
            if let value = dict["PeriodUnit"] as? String {
                self.periodUnit = value
            }
            if let value = dict["PromotionId"] as? String {
                self.promotionId = value
            }
            if let value = dict["ResourceIds"] as? [String] {
                self.resourceIds = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["UnifiedExpireDay"] as? Int32 {
                self.unifiedExpireDay = value
            }
        }
    }
    public var channelCookie: String?

    public var orderItems: [CreateMultiOrderShrinkRequest.OrderItems]?

    public var orderType: String?

    public var propertiesShrink: String?

    public var resellerOwnerUid: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.channelCookie != nil {
            map["ChannelCookie"] = self.channelCookie!
        }
        if self.orderItems != nil {
            var tmp : [Any] = []
            for k in self.orderItems! {
                tmp.append(k.toMap())
            }
            map["OrderItems"] = tmp
        }
        if self.orderType != nil {
            map["OrderType"] = self.orderType!
        }
        if self.propertiesShrink != nil {
            map["Properties"] = self.propertiesShrink!
        }
        if self.resellerOwnerUid != nil {
            map["ResellerOwnerUid"] = self.resellerOwnerUid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ChannelCookie"] as? String {
            self.channelCookie = value
        }
        if let value = dict["OrderItems"] as? [Any?] {
            var tmp : [CreateMultiOrderShrinkRequest.OrderItems] = []
            for v in value {
                if v != nil {
                    var model = CreateMultiOrderShrinkRequest.OrderItems()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.orderItems = tmp
        }
        if let value = dict["OrderType"] as? String {
            self.orderType = value
        }
        if let value = dict["Properties"] as? String {
            self.propertiesShrink = value
        }
        if let value = dict["ResellerOwnerUid"] as? Int64 {
            self.resellerOwnerUid = value
        }
    }
}

public class CreateMultiOrderResponseBody : Tea.TeaModel {
    public var orderIds: [Int64]?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.orderIds != nil {
            map["OrderIds"] = self.orderIds!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderIds"] as? [Int64] {
            self.orderIds = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateMultiOrderResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateMultiOrderResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateMultiOrderResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeAICallDetailsRequest : Tea.TeaModel {
    public var bizType: String?

    public var endTime: String?

    public var gatewayRegion: String?

    public var modelId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var searchRequestId: String?

    public var startTime: String?

    public var wyIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizType != nil {
            map["BizType"] = self.bizType!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.gatewayRegion != nil {
            map["GatewayRegion"] = self.gatewayRegion!
        }
        if self.modelId != nil {
            map["ModelId"] = self.modelId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.searchRequestId != nil {
            map["SearchRequestId"] = self.searchRequestId!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.wyIds != nil {
            map["WyIds"] = self.wyIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizType"] as? String {
            self.bizType = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["GatewayRegion"] as? String {
            self.gatewayRegion = value
        }
        if let value = dict["ModelId"] as? String {
            self.modelId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SearchRequestId"] as? String {
            self.searchRequestId = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["WyIds"] as? [String] {
            self.wyIds = value
        }
    }
}

public class DescribeAICallDetailsResponseBody : Tea.TeaModel {
    public class CallDetails : Tea.TeaModel {
        public class PointsBreakdown : Tea.TeaModel {
            public var explicitCacheCreation: String?

            public var explicitCacheHit: String?

            public var implicitCacheHit: String?

            public var normalInput: String?

            public var output: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.explicitCacheCreation != nil {
                    map["ExplicitCacheCreation"] = self.explicitCacheCreation!
                }
                if self.explicitCacheHit != nil {
                    map["ExplicitCacheHit"] = self.explicitCacheHit!
                }
                if self.implicitCacheHit != nil {
                    map["ImplicitCacheHit"] = self.implicitCacheHit!
                }
                if self.normalInput != nil {
                    map["NormalInput"] = self.normalInput!
                }
                if self.output != nil {
                    map["Output"] = self.output!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ExplicitCacheCreation"] as? String {
                    self.explicitCacheCreation = value
                }
                if let value = dict["ExplicitCacheHit"] as? String {
                    self.explicitCacheHit = value
                }
                if let value = dict["ImplicitCacheHit"] as? String {
                    self.implicitCacheHit = value
                }
                if let value = dict["NormalInput"] as? String {
                    self.normalInput = value
                }
                if let value = dict["Output"] as? String {
                    self.output = value
                }
            }
        }
        public var agentType: String?

        public var batchId: String?

        public var callStatus: String?

        public var callTime: String?

        public var callType: String?

        public var firstTokenLatencyMs: Int64?

        public var gatewayRegion: String?

        public var httpStatusCode: Int32?

        public var inputToken: Int64?

        public var instanceId: String?

        public var model: String?

        public var points: String?

        public var pointsBreakdown: DescribeAICallDetailsResponseBody.CallDetails.PointsBreakdown?

        public var requestId: String?

        public var upstreamRequestId: String?

        public var wyId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.pointsBreakdown?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.agentType != nil {
                map["AgentType"] = self.agentType!
            }
            if self.batchId != nil {
                map["BatchId"] = self.batchId!
            }
            if self.callStatus != nil {
                map["CallStatus"] = self.callStatus!
            }
            if self.callTime != nil {
                map["CallTime"] = self.callTime!
            }
            if self.callType != nil {
                map["CallType"] = self.callType!
            }
            if self.firstTokenLatencyMs != nil {
                map["FirstTokenLatencyMs"] = self.firstTokenLatencyMs!
            }
            if self.gatewayRegion != nil {
                map["GatewayRegion"] = self.gatewayRegion!
            }
            if self.httpStatusCode != nil {
                map["HttpStatusCode"] = self.httpStatusCode!
            }
            if self.inputToken != nil {
                map["InputToken"] = self.inputToken!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.model != nil {
                map["Model"] = self.model!
            }
            if self.points != nil {
                map["Points"] = self.points!
            }
            if self.pointsBreakdown != nil {
                map["PointsBreakdown"] = self.pointsBreakdown?.toMap()
            }
            if self.requestId != nil {
                map["RequestId"] = self.requestId!
            }
            if self.upstreamRequestId != nil {
                map["UpstreamRequestId"] = self.upstreamRequestId!
            }
            if self.wyId != nil {
                map["WyId"] = self.wyId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AgentType"] as? String {
                self.agentType = value
            }
            if let value = dict["BatchId"] as? String {
                self.batchId = value
            }
            if let value = dict["CallStatus"] as? String {
                self.callStatus = value
            }
            if let value = dict["CallTime"] as? String {
                self.callTime = value
            }
            if let value = dict["CallType"] as? String {
                self.callType = value
            }
            if let value = dict["FirstTokenLatencyMs"] as? Int64 {
                self.firstTokenLatencyMs = value
            }
            if let value = dict["GatewayRegion"] as? String {
                self.gatewayRegion = value
            }
            if let value = dict["HttpStatusCode"] as? Int32 {
                self.httpStatusCode = value
            }
            if let value = dict["InputToken"] as? Int64 {
                self.inputToken = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["Model"] as? String {
                self.model = value
            }
            if let value = dict["Points"] as? String {
                self.points = value
            }
            if let value = dict["PointsBreakdown"] as? [String: Any?] {
                var model = DescribeAICallDetailsResponseBody.CallDetails.PointsBreakdown()
                model.fromMap(value)
                self.pointsBreakdown = model
            }
            if let value = dict["RequestId"] as? String {
                self.requestId = value
            }
            if let value = dict["UpstreamRequestId"] as? String {
                self.upstreamRequestId = value
            }
            if let value = dict["WyId"] as? String {
                self.wyId = value
            }
        }
    }
    public var callDetails: [DescribeAICallDetailsResponseBody.CallDetails]?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var queryEndTime: String?

    public var queryStartTime: String?

    public var requestId: String?

    public var totalCount: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.callDetails != nil {
            var tmp : [Any] = []
            for k in self.callDetails! {
                tmp.append(k.toMap())
            }
            map["CallDetails"] = tmp
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.queryEndTime != nil {
            map["QueryEndTime"] = self.queryEndTime!
        }
        if self.queryStartTime != nil {
            map["QueryStartTime"] = self.queryStartTime!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CallDetails"] as? [Any?] {
            var tmp : [DescribeAICallDetailsResponseBody.CallDetails] = []
            for v in value {
                if v != nil {
                    var model = DescribeAICallDetailsResponseBody.CallDetails()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.callDetails = tmp
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["QueryEndTime"] as? String {
            self.queryEndTime = value
        }
        if let value = dict["QueryStartTime"] as? String {
            self.queryStartTime = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeAICallDetailsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeAICallDetailsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeAICallDetailsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeCreditPackageAgentsRequest : Tea.TeaModel {
    public var agentIds: [String]?

    public var agentType: String?

    public var bizType: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentIds != nil {
            map["AgentIds"] = self.agentIds!
        }
        if self.agentType != nil {
            map["AgentType"] = self.agentType!
        }
        if self.bizType != nil {
            map["BizType"] = self.bizType!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentIds"] as? [String] {
            self.agentIds = value
        }
        if let value = dict["AgentType"] as? String {
            self.agentType = value
        }
        if let value = dict["BizType"] as? String {
            self.bizType = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class DescribeCreditPackageAgentsResponseBody : Tea.TeaModel {
    public class Agents : Tea.TeaModel {
        public var agentId: String?

        public var createdTime: String?

        public var creditPackageId: String?

        public var expiredTime: String?

        public var instanceType: String?

        public var totalCredit: Int64?

        public var usedCredit: Int64?

        public var warnPercent: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.agentId != nil {
                map["AgentId"] = self.agentId!
            }
            if self.createdTime != nil {
                map["CreatedTime"] = self.createdTime!
            }
            if self.creditPackageId != nil {
                map["CreditPackageId"] = self.creditPackageId!
            }
            if self.expiredTime != nil {
                map["ExpiredTime"] = self.expiredTime!
            }
            if self.instanceType != nil {
                map["InstanceType"] = self.instanceType!
            }
            if self.totalCredit != nil {
                map["TotalCredit"] = self.totalCredit!
            }
            if self.usedCredit != nil {
                map["UsedCredit"] = self.usedCredit!
            }
            if self.warnPercent != nil {
                map["WarnPercent"] = self.warnPercent!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AgentId"] as? String {
                self.agentId = value
            }
            if let value = dict["CreatedTime"] as? String {
                self.createdTime = value
            }
            if let value = dict["CreditPackageId"] as? String {
                self.creditPackageId = value
            }
            if let value = dict["ExpiredTime"] as? String {
                self.expiredTime = value
            }
            if let value = dict["InstanceType"] as? String {
                self.instanceType = value
            }
            if let value = dict["TotalCredit"] as? Int64 {
                self.totalCredit = value
            }
            if let value = dict["UsedCredit"] as? Int64 {
                self.usedCredit = value
            }
            if let value = dict["WarnPercent"] as? Int32 {
                self.warnPercent = value
            }
        }
    }
    public var agents: [DescribeCreditPackageAgentsResponseBody.Agents]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agents != nil {
            var tmp : [Any] = []
            for k in self.agents! {
                tmp.append(k.toMap())
            }
            map["Agents"] = tmp
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Agents"] as? [Any?] {
            var tmp : [DescribeCreditPackageAgentsResponseBody.Agents] = []
            for v in value {
                if v != nil {
                    var model = DescribeCreditPackageAgentsResponseBody.Agents()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.agents = tmp
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeCreditPackageAgentsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeCreditPackageAgentsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeCreditPackageAgentsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeCreditUsageInfoRequest : Tea.TeaModel {
    public var bizType: String?

    public var instanceIds: [String]?

    public var sceneType: String?

    public var usageType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizType != nil {
            map["BizType"] = self.bizType!
        }
        if self.instanceIds != nil {
            map["InstanceIds"] = self.instanceIds!
        }
        if self.sceneType != nil {
            map["SceneType"] = self.sceneType!
        }
        if self.usageType != nil {
            map["UsageType"] = self.usageType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizType"] as? String {
            self.bizType = value
        }
        if let value = dict["InstanceIds"] as? [String] {
            self.instanceIds = value
        }
        if let value = dict["SceneType"] as? String {
            self.sceneType = value
        }
        if let value = dict["UsageType"] as? String {
            self.usageType = value
        }
    }
}

public class DescribeCreditUsageInfoResponseBody : Tea.TeaModel {
    public class UsageInfoList : Tea.TeaModel {
        public class UsageInfo : Tea.TeaModel {
            public class CreditTrendList : Tea.TeaModel {
                public var timePoint: String?

                public var usedCredit: Int64?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.timePoint != nil {
                        map["TimePoint"] = self.timePoint!
                    }
                    if self.usedCredit != nil {
                        map["UsedCredit"] = self.usedCredit!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["TimePoint"] as? String {
                        self.timePoint = value
                    }
                    if let value = dict["UsedCredit"] as? Int64 {
                        self.usedCredit = value
                    }
                }
            }
            public class RemainCreditInfo : Tea.TeaModel {
                public var deductingAmount: Int32?

                public var pendingAmount: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.deductingAmount != nil {
                        map["DeductingAmount"] = self.deductingAmount!
                    }
                    if self.pendingAmount != nil {
                        map["PendingAmount"] = self.pendingAmount!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["DeductingAmount"] as? Int32 {
                        self.deductingAmount = value
                    }
                    if let value = dict["PendingAmount"] as? Int32 {
                        self.pendingAmount = value
                    }
                }
            }
            public var availableAmount: Int32?

            public var contactGroupNames: [String]?

            public var creditTrendList: [DescribeCreditUsageInfoResponseBody.UsageInfoList.UsageInfo.CreditTrendList]?

            public var currentInstanceExpiredTime: String?

            public var currentInstanceId: String?

            public var currentRemainCredit: Int64?

            public var currentTotalCredit: Int64?

            public var currentUsedCredit: Int64?

            public var dayUsedCredit: Int64?

            public var lastTriggeredAt: String?

            public var periodCreditQuota: Int64?

            public var periodPayGoUsedCredit: Int64?

            public var periodSharedUsedCredit: Int64?

            public var periodTotalCredit: Int64?

            public var periodTotalUsedCredit: Int64?

            public var periodUsedCredit: Int64?

            public var remainCredit: Int64?

            public var remainCreditInfo: DescribeCreditUsageInfoResponseBody.UsageInfoList.UsageInfo.RemainCreditInfo?

            public var todayUsed: String?

            public var totalCredit: Int64?

            public var totalUsed: String?

            public var totalUsedCredit: Int64?

            public var warnPercent: Int32?

            public var weekUsedCredit: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.remainCreditInfo?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.availableAmount != nil {
                    map["AvailableAmount"] = self.availableAmount!
                }
                if self.contactGroupNames != nil {
                    map["ContactGroupNames"] = self.contactGroupNames!
                }
                if self.creditTrendList != nil {
                    var tmp : [Any] = []
                    for k in self.creditTrendList! {
                        tmp.append(k.toMap())
                    }
                    map["CreditTrendList"] = tmp
                }
                if self.currentInstanceExpiredTime != nil {
                    map["CurrentInstanceExpiredTime"] = self.currentInstanceExpiredTime!
                }
                if self.currentInstanceId != nil {
                    map["CurrentInstanceId"] = self.currentInstanceId!
                }
                if self.currentRemainCredit != nil {
                    map["CurrentRemainCredit"] = self.currentRemainCredit!
                }
                if self.currentTotalCredit != nil {
                    map["CurrentTotalCredit"] = self.currentTotalCredit!
                }
                if self.currentUsedCredit != nil {
                    map["CurrentUsedCredit"] = self.currentUsedCredit!
                }
                if self.dayUsedCredit != nil {
                    map["DayUsedCredit"] = self.dayUsedCredit!
                }
                if self.lastTriggeredAt != nil {
                    map["LastTriggeredAt"] = self.lastTriggeredAt!
                }
                if self.periodCreditQuota != nil {
                    map["PeriodCreditQuota"] = self.periodCreditQuota!
                }
                if self.periodPayGoUsedCredit != nil {
                    map["PeriodPayGoUsedCredit"] = self.periodPayGoUsedCredit!
                }
                if self.periodSharedUsedCredit != nil {
                    map["PeriodSharedUsedCredit"] = self.periodSharedUsedCredit!
                }
                if self.periodTotalCredit != nil {
                    map["PeriodTotalCredit"] = self.periodTotalCredit!
                }
                if self.periodTotalUsedCredit != nil {
                    map["PeriodTotalUsedCredit"] = self.periodTotalUsedCredit!
                }
                if self.periodUsedCredit != nil {
                    map["PeriodUsedCredit"] = self.periodUsedCredit!
                }
                if self.remainCredit != nil {
                    map["RemainCredit"] = self.remainCredit!
                }
                if self.remainCreditInfo != nil {
                    map["RemainCreditInfo"] = self.remainCreditInfo?.toMap()
                }
                if self.todayUsed != nil {
                    map["TodayUsed"] = self.todayUsed!
                }
                if self.totalCredit != nil {
                    map["TotalCredit"] = self.totalCredit!
                }
                if self.totalUsed != nil {
                    map["TotalUsed"] = self.totalUsed!
                }
                if self.totalUsedCredit != nil {
                    map["TotalUsedCredit"] = self.totalUsedCredit!
                }
                if self.warnPercent != nil {
                    map["WarnPercent"] = self.warnPercent!
                }
                if self.weekUsedCredit != nil {
                    map["WeekUsedCredit"] = self.weekUsedCredit!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AvailableAmount"] as? Int32 {
                    self.availableAmount = value
                }
                if let value = dict["ContactGroupNames"] as? [String] {
                    self.contactGroupNames = value
                }
                if let value = dict["CreditTrendList"] as? [Any?] {
                    var tmp : [DescribeCreditUsageInfoResponseBody.UsageInfoList.UsageInfo.CreditTrendList] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeCreditUsageInfoResponseBody.UsageInfoList.UsageInfo.CreditTrendList()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.creditTrendList = tmp
                }
                if let value = dict["CurrentInstanceExpiredTime"] as? String {
                    self.currentInstanceExpiredTime = value
                }
                if let value = dict["CurrentInstanceId"] as? String {
                    self.currentInstanceId = value
                }
                if let value = dict["CurrentRemainCredit"] as? Int64 {
                    self.currentRemainCredit = value
                }
                if let value = dict["CurrentTotalCredit"] as? Int64 {
                    self.currentTotalCredit = value
                }
                if let value = dict["CurrentUsedCredit"] as? Int64 {
                    self.currentUsedCredit = value
                }
                if let value = dict["DayUsedCredit"] as? Int64 {
                    self.dayUsedCredit = value
                }
                if let value = dict["LastTriggeredAt"] as? String {
                    self.lastTriggeredAt = value
                }
                if let value = dict["PeriodCreditQuota"] as? Int64 {
                    self.periodCreditQuota = value
                }
                if let value = dict["PeriodPayGoUsedCredit"] as? Int64 {
                    self.periodPayGoUsedCredit = value
                }
                if let value = dict["PeriodSharedUsedCredit"] as? Int64 {
                    self.periodSharedUsedCredit = value
                }
                if let value = dict["PeriodTotalCredit"] as? Int64 {
                    self.periodTotalCredit = value
                }
                if let value = dict["PeriodTotalUsedCredit"] as? Int64 {
                    self.periodTotalUsedCredit = value
                }
                if let value = dict["PeriodUsedCredit"] as? Int64 {
                    self.periodUsedCredit = value
                }
                if let value = dict["RemainCredit"] as? Int64 {
                    self.remainCredit = value
                }
                if let value = dict["RemainCreditInfo"] as? [String: Any?] {
                    var model = DescribeCreditUsageInfoResponseBody.UsageInfoList.UsageInfo.RemainCreditInfo()
                    model.fromMap(value)
                    self.remainCreditInfo = model
                }
                if let value = dict["TodayUsed"] as? String {
                    self.todayUsed = value
                }
                if let value = dict["TotalCredit"] as? Int64 {
                    self.totalCredit = value
                }
                if let value = dict["TotalUsed"] as? String {
                    self.totalUsed = value
                }
                if let value = dict["TotalUsedCredit"] as? Int64 {
                    self.totalUsedCredit = value
                }
                if let value = dict["WarnPercent"] as? Int32 {
                    self.warnPercent = value
                }
                if let value = dict["WeekUsedCredit"] as? Int64 {
                    self.weekUsedCredit = value
                }
            }
        }
        public var usageInfo: DescribeCreditUsageInfoResponseBody.UsageInfoList.UsageInfo?

        public var usageInfoKey: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.usageInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.usageInfo != nil {
                map["UsageInfo"] = self.usageInfo?.toMap()
            }
            if self.usageInfoKey != nil {
                map["UsageInfoKey"] = self.usageInfoKey!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["UsageInfo"] as? [String: Any?] {
                var model = DescribeCreditUsageInfoResponseBody.UsageInfoList.UsageInfo()
                model.fromMap(value)
                self.usageInfo = model
            }
            if let value = dict["UsageInfoKey"] as? String {
                self.usageInfoKey = value
            }
        }
    }
    public var requestId: String?

    public var usageInfoList: [DescribeCreditUsageInfoResponseBody.UsageInfoList]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.usageInfoList != nil {
            var tmp : [Any] = []
            for k in self.usageInfoList! {
                tmp.append(k.toMap())
            }
            map["UsageInfoList"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["UsageInfoList"] as? [Any?] {
            var tmp : [DescribeCreditUsageInfoResponseBody.UsageInfoList] = []
            for v in value {
                if v != nil {
                    var model = DescribeCreditUsageInfoResponseBody.UsageInfoList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.usageInfoList = tmp
        }
    }
}

public class DescribeCreditUsageInfoResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeCreditUsageInfoResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeCreditUsageInfoResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeDeductionStatisticRequest : Tea.TeaModel {
    public class Periods : Tea.TeaModel {
        public var baseTime: String?

        public var periodUnit: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.baseTime != nil {
                map["BaseTime"] = self.baseTime!
            }
            if self.periodUnit != nil {
                map["PeriodUnit"] = self.periodUnit!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BaseTime"] as? String {
                self.baseTime = value
            }
            if let value = dict["PeriodUnit"] as? String {
                self.periodUnit = value
            }
        }
    }
    public var endTime: Int64?

    public var instanceIds: [String]?

    public var periods: [DescribeDeductionStatisticRequest.Periods]?

    public var resourceTypes: [String]?

    public var startTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.instanceIds != nil {
            map["InstanceIds"] = self.instanceIds!
        }
        if self.periods != nil {
            var tmp : [Any] = []
            for k in self.periods! {
                tmp.append(k.toMap())
            }
            map["Periods"] = tmp
        }
        if self.resourceTypes != nil {
            map["ResourceTypes"] = self.resourceTypes!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["InstanceIds"] as? [String] {
            self.instanceIds = value
        }
        if let value = dict["Periods"] as? [Any?] {
            var tmp : [DescribeDeductionStatisticRequest.Periods] = []
            for v in value {
                if v != nil {
                    var model = DescribeDeductionStatisticRequest.Periods()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.periods = tmp
        }
        if let value = dict["ResourceTypes"] as? [String] {
            self.resourceTypes = value
        }
        if let value = dict["StartTime"] as? Int64 {
            self.startTime = value
        }
    }
}

public class DescribeDeductionStatisticResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class AvailableCorePackages : Tea.TeaModel {
            public var aliUid: Int64?

            public var createTime: String?

            public var endTime: String?

            public var expiredTime: String?

            public var groupId: String?

            public var groupResourceType: String?

            public var noLx: Bool?

            public var noLxSource: String?

            public var resourceId: String?

            public var resourceType: String?

            public var startTime: String?

            public var status: String?

            public var totalTime: Int64?

            public var usedTime: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.aliUid != nil {
                    map["AliUid"] = self.aliUid!
                }
                if self.createTime != nil {
                    map["CreateTime"] = self.createTime!
                }
                if self.endTime != nil {
                    map["EndTime"] = self.endTime!
                }
                if self.expiredTime != nil {
                    map["ExpiredTime"] = self.expiredTime!
                }
                if self.groupId != nil {
                    map["GroupId"] = self.groupId!
                }
                if self.groupResourceType != nil {
                    map["GroupResourceType"] = self.groupResourceType!
                }
                if self.noLx != nil {
                    map["NoLx"] = self.noLx!
                }
                if self.noLxSource != nil {
                    map["NoLxSource"] = self.noLxSource!
                }
                if self.resourceId != nil {
                    map["ResourceId"] = self.resourceId!
                }
                if self.resourceType != nil {
                    map["ResourceType"] = self.resourceType!
                }
                if self.startTime != nil {
                    map["StartTime"] = self.startTime!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.totalTime != nil {
                    map["TotalTime"] = self.totalTime!
                }
                if self.usedTime != nil {
                    map["UsedTime"] = self.usedTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AliUid"] as? Int64 {
                    self.aliUid = value
                }
                if let value = dict["CreateTime"] as? String {
                    self.createTime = value
                }
                if let value = dict["EndTime"] as? String {
                    self.endTime = value
                }
                if let value = dict["ExpiredTime"] as? String {
                    self.expiredTime = value
                }
                if let value = dict["GroupId"] as? String {
                    self.groupId = value
                }
                if let value = dict["GroupResourceType"] as? String {
                    self.groupResourceType = value
                }
                if let value = dict["NoLx"] as? Bool {
                    self.noLx = value
                }
                if let value = dict["NoLxSource"] as? String {
                    self.noLxSource = value
                }
                if let value = dict["ResourceId"] as? String {
                    self.resourceId = value
                }
                if let value = dict["ResourceType"] as? String {
                    self.resourceType = value
                }
                if let value = dict["StartTime"] as? String {
                    self.startTime = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["TotalTime"] as? Int64 {
                    self.totalTime = value
                }
                if let value = dict["UsedTime"] as? Int64 {
                    self.usedTime = value
                }
            }
        }
        public class Deductions : Tea.TeaModel {
            public var consumeSecond: Int64?

            public var deductionDate: String?

            public var resourceType: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.consumeSecond != nil {
                    map["ConsumeSecond"] = self.consumeSecond!
                }
                if self.deductionDate != nil {
                    map["DeductionDate"] = self.deductionDate!
                }
                if self.resourceType != nil {
                    map["ResourceType"] = self.resourceType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ConsumeSecond"] as? Int64 {
                    self.consumeSecond = value
                }
                if let value = dict["DeductionDate"] as? String {
                    self.deductionDate = value
                }
                if let value = dict["ResourceType"] as? String {
                    self.resourceType = value
                }
            }
        }
        public class Usages : Tea.TeaModel {
            public var consumeSecond: Int64?

            public var period: String?

            public var resourceType: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.consumeSecond != nil {
                    map["ConsumeSecond"] = self.consumeSecond!
                }
                if self.period != nil {
                    map["Period"] = self.period!
                }
                if self.resourceType != nil {
                    map["ResourceType"] = self.resourceType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ConsumeSecond"] as? Int64 {
                    self.consumeSecond = value
                }
                if let value = dict["Period"] as? String {
                    self.period = value
                }
                if let value = dict["ResourceType"] as? String {
                    self.resourceType = value
                }
            }
        }
        public var availableCorePackages: [DescribeDeductionStatisticResponseBody.Data.AvailableCorePackages]?

        public var deductions: [DescribeDeductionStatisticResponseBody.Data.Deductions]?

        public var usages: [DescribeDeductionStatisticResponseBody.Data.Usages]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.availableCorePackages != nil {
                var tmp : [Any] = []
                for k in self.availableCorePackages! {
                    tmp.append(k.toMap())
                }
                map["AvailableCorePackages"] = tmp
            }
            if self.deductions != nil {
                var tmp : [Any] = []
                for k in self.deductions! {
                    tmp.append(k.toMap())
                }
                map["Deductions"] = tmp
            }
            if self.usages != nil {
                var tmp : [Any] = []
                for k in self.usages! {
                    tmp.append(k.toMap())
                }
                map["Usages"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AvailableCorePackages"] as? [Any?] {
                var tmp : [DescribeDeductionStatisticResponseBody.Data.AvailableCorePackages] = []
                for v in value {
                    if v != nil {
                        var model = DescribeDeductionStatisticResponseBody.Data.AvailableCorePackages()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.availableCorePackages = tmp
            }
            if let value = dict["Deductions"] as? [Any?] {
                var tmp : [DescribeDeductionStatisticResponseBody.Data.Deductions] = []
                for v in value {
                    if v != nil {
                        var model = DescribeDeductionStatisticResponseBody.Data.Deductions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.deductions = tmp
            }
            if let value = dict["Usages"] as? [Any?] {
                var tmp : [DescribeDeductionStatisticResponseBody.Data.Usages] = []
                for v in value {
                    if v != nil {
                        var model = DescribeDeductionStatisticResponseBody.Data.Usages()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.usages = tmp
            }
        }
    }
    public var data: DescribeDeductionStatisticResponseBody.Data?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = DescribeDeductionStatisticResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeDeductionStatisticResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeDeductionStatisticResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeDeductionStatisticResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeDeliveryAddressResponseBody : Tea.TeaModel {
    public class Addresses : Tea.TeaModel {
        public class Area : Tea.TeaModel {
            public var areaId: Int64?

            public var areaName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.areaId != nil {
                    map["AreaId"] = self.areaId!
                }
                if self.areaName != nil {
                    map["AreaName"] = self.areaName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AreaId"] as? Int64 {
                    self.areaId = value
                }
                if let value = dict["AreaName"] as? String {
                    self.areaName = value
                }
            }
        }
        public class City : Tea.TeaModel {
            public var cityId: Int64?

            public var cityName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.cityId != nil {
                    map["CityId"] = self.cityId!
                }
                if self.cityName != nil {
                    map["CityName"] = self.cityName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CityId"] as? Int64 {
                    self.cityId = value
                }
                if let value = dict["CityName"] as? String {
                    self.cityName = value
                }
            }
        }
        public class Province : Tea.TeaModel {
            public var provinceId: Int64?

            public var provinceName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.provinceId != nil {
                    map["ProvinceId"] = self.provinceId!
                }
                if self.provinceName != nil {
                    map["ProvinceName"] = self.provinceName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ProvinceId"] as? Int64 {
                    self.provinceId = value
                }
                if let value = dict["ProvinceName"] as? String {
                    self.provinceName = value
                }
            }
        }
        public class Town : Tea.TeaModel {
            public var townId: Int64?

            public var townName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.townId != nil {
                    map["TownId"] = self.townId!
                }
                if self.townName != nil {
                    map["TownName"] = self.townName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["TownId"] as? Int64 {
                    self.townId = value
                }
                if let value = dict["TownName"] as? String {
                    self.townName = value
                }
            }
        }
        public var area: DescribeDeliveryAddressResponseBody.Addresses.Area?

        public var city: DescribeDeliveryAddressResponseBody.Addresses.City?

        public var contacts: String?

        public var defaultAddress: Bool?

        public var detail: String?

        public var mobile: String?

        public var postalCode: String?

        public var province: DescribeDeliveryAddressResponseBody.Addresses.Province?

        public var town: DescribeDeliveryAddressResponseBody.Addresses.Town?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.area?.validate()
            try self.city?.validate()
            try self.province?.validate()
            try self.town?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.area != nil {
                map["Area"] = self.area?.toMap()
            }
            if self.city != nil {
                map["City"] = self.city?.toMap()
            }
            if self.contacts != nil {
                map["Contacts"] = self.contacts!
            }
            if self.defaultAddress != nil {
                map["DefaultAddress"] = self.defaultAddress!
            }
            if self.detail != nil {
                map["Detail"] = self.detail!
            }
            if self.mobile != nil {
                map["Mobile"] = self.mobile!
            }
            if self.postalCode != nil {
                map["PostalCode"] = self.postalCode!
            }
            if self.province != nil {
                map["Province"] = self.province?.toMap()
            }
            if self.town != nil {
                map["Town"] = self.town?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Area"] as? [String: Any?] {
                var model = DescribeDeliveryAddressResponseBody.Addresses.Area()
                model.fromMap(value)
                self.area = model
            }
            if let value = dict["City"] as? [String: Any?] {
                var model = DescribeDeliveryAddressResponseBody.Addresses.City()
                model.fromMap(value)
                self.city = model
            }
            if let value = dict["Contacts"] as? String {
                self.contacts = value
            }
            if let value = dict["DefaultAddress"] as? Bool {
                self.defaultAddress = value
            }
            if let value = dict["Detail"] as? String {
                self.detail = value
            }
            if let value = dict["Mobile"] as? String {
                self.mobile = value
            }
            if let value = dict["PostalCode"] as? String {
                self.postalCode = value
            }
            if let value = dict["Province"] as? [String: Any?] {
                var model = DescribeDeliveryAddressResponseBody.Addresses.Province()
                model.fromMap(value)
                self.province = model
            }
            if let value = dict["Town"] as? [String: Any?] {
                var model = DescribeDeliveryAddressResponseBody.Addresses.Town()
                model.fromMap(value)
                self.town = model
            }
        }
    }
    public var addresses: [DescribeDeliveryAddressResponseBody.Addresses]?

    public var requestId: String?

    public var totalCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.addresses != nil {
            var tmp : [Any] = []
            for k in self.addresses! {
                tmp.append(k.toMap())
            }
            map["Addresses"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Addresses"] as? [Any?] {
            var tmp : [DescribeDeliveryAddressResponseBody.Addresses] = []
            for v in value {
                if v != nil {
                    var model = DescribeDeliveryAddressResponseBody.Addresses()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.addresses = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeDeliveryAddressResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeDeliveryAddressResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeDeliveryAddressResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGroupsRequest : Tea.TeaModel {
    public var endTime: Int64?

    public var groupResourceTypes: [String]?

    public var groupType: String?

    public var instanceIds: [String]?

    public var maxResults: String?

    public var nextToken: String?

    public var resourceIds: [String]?

    public var startTime: Int64?

    public var states: [String]?

    public var timeUsingPeriod: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.groupResourceTypes != nil {
            map["GroupResourceTypes"] = self.groupResourceTypes!
        }
        if self.groupType != nil {
            map["GroupType"] = self.groupType!
        }
        if self.instanceIds != nil {
            map["InstanceIds"] = self.instanceIds!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.resourceIds != nil {
            map["ResourceIds"] = self.resourceIds!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.states != nil {
            map["States"] = self.states!
        }
        if self.timeUsingPeriod != nil {
            map["TimeUsingPeriod"] = self.timeUsingPeriod!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["GroupResourceTypes"] as? [String] {
            self.groupResourceTypes = value
        }
        if let value = dict["GroupType"] as? String {
            self.groupType = value
        }
        if let value = dict["InstanceIds"] as? [String] {
            self.instanceIds = value
        }
        if let value = dict["MaxResults"] as? String {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["ResourceIds"] as? [String] {
            self.resourceIds = value
        }
        if let value = dict["StartTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["States"] as? [String] {
            self.states = value
        }
        if let value = dict["TimeUsingPeriod"] as? Bool {
            self.timeUsingPeriod = value
        }
    }
}

public class DescribeGroupsResponseBody : Tea.TeaModel {
    public class Groups : Tea.TeaModel {
        public class Instances : Tea.TeaModel {
            public class UsageAlertRule : Tea.TeaModel {
                public var contactGroupNames: [String]?

                public var lastTriggeredAt: String?

                public var thresholdPercent: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.contactGroupNames != nil {
                        map["ContactGroupNames"] = self.contactGroupNames!
                    }
                    if self.lastTriggeredAt != nil {
                        map["LastTriggeredAt"] = self.lastTriggeredAt!
                    }
                    if self.thresholdPercent != nil {
                        map["ThresholdPercent"] = self.thresholdPercent!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ContactGroupNames"] as? [String] {
                        self.contactGroupNames = value
                    }
                    if let value = dict["LastTriggeredAt"] as? String {
                        self.lastTriggeredAt = value
                    }
                    if let value = dict["ThresholdPercent"] as? Int32 {
                        self.thresholdPercent = value
                    }
                }
            }
            public var aliUid: Int64?

            public var expiredTime: String?

            public var freeTrial: Bool?

            public var groupResourceType: String?

            public var instanceId: String?

            public var period: Int32?

            public var periodEndTime: String?

            public var periodStartTime: String?

            public var periodUnit: String?

            public var priorityDeduction: Bool?

            public var resourceType: String?

            public var startTime: String?

            public var state: String?

            public var totalTime: Int64?

            public var totalTimeDecimal: String?

            public var usageAlertRule: DescribeGroupsResponseBody.Groups.Instances.UsageAlertRule?

            public var usedTime: Int64?

            public var usedTimeDecimal: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.usageAlertRule?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.aliUid != nil {
                    map["AliUid"] = self.aliUid!
                }
                if self.expiredTime != nil {
                    map["ExpiredTime"] = self.expiredTime!
                }
                if self.freeTrial != nil {
                    map["FreeTrial"] = self.freeTrial!
                }
                if self.groupResourceType != nil {
                    map["GroupResourceType"] = self.groupResourceType!
                }
                if self.instanceId != nil {
                    map["InstanceId"] = self.instanceId!
                }
                if self.period != nil {
                    map["Period"] = self.period!
                }
                if self.periodEndTime != nil {
                    map["PeriodEndTime"] = self.periodEndTime!
                }
                if self.periodStartTime != nil {
                    map["PeriodStartTime"] = self.periodStartTime!
                }
                if self.periodUnit != nil {
                    map["PeriodUnit"] = self.periodUnit!
                }
                if self.priorityDeduction != nil {
                    map["PriorityDeduction"] = self.priorityDeduction!
                }
                if self.resourceType != nil {
                    map["ResourceType"] = self.resourceType!
                }
                if self.startTime != nil {
                    map["StartTime"] = self.startTime!
                }
                if self.state != nil {
                    map["State"] = self.state!
                }
                if self.totalTime != nil {
                    map["TotalTime"] = self.totalTime!
                }
                if self.totalTimeDecimal != nil {
                    map["TotalTimeDecimal"] = self.totalTimeDecimal!
                }
                if self.usageAlertRule != nil {
                    map["UsageAlertRule"] = self.usageAlertRule?.toMap()
                }
                if self.usedTime != nil {
                    map["UsedTime"] = self.usedTime!
                }
                if self.usedTimeDecimal != nil {
                    map["UsedTimeDecimal"] = self.usedTimeDecimal!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AliUid"] as? Int64 {
                    self.aliUid = value
                }
                if let value = dict["ExpiredTime"] as? String {
                    self.expiredTime = value
                }
                if let value = dict["FreeTrial"] as? Bool {
                    self.freeTrial = value
                }
                if let value = dict["GroupResourceType"] as? String {
                    self.groupResourceType = value
                }
                if let value = dict["InstanceId"] as? String {
                    self.instanceId = value
                }
                if let value = dict["Period"] as? Int32 {
                    self.period = value
                }
                if let value = dict["PeriodEndTime"] as? String {
                    self.periodEndTime = value
                }
                if let value = dict["PeriodStartTime"] as? String {
                    self.periodStartTime = value
                }
                if let value = dict["PeriodUnit"] as? String {
                    self.periodUnit = value
                }
                if let value = dict["PriorityDeduction"] as? Bool {
                    self.priorityDeduction = value
                }
                if let value = dict["ResourceType"] as? String {
                    self.resourceType = value
                }
                if let value = dict["StartTime"] as? String {
                    self.startTime = value
                }
                if let value = dict["State"] as? String {
                    self.state = value
                }
                if let value = dict["TotalTime"] as? Int64 {
                    self.totalTime = value
                }
                if let value = dict["TotalTimeDecimal"] as? String {
                    self.totalTimeDecimal = value
                }
                if let value = dict["UsageAlertRule"] as? [String: Any?] {
                    var model = DescribeGroupsResponseBody.Groups.Instances.UsageAlertRule()
                    model.fromMap(value)
                    self.usageAlertRule = model
                }
                if let value = dict["UsedTime"] as? Int64 {
                    self.usedTime = value
                }
                if let value = dict["UsedTimeDecimal"] as? String {
                    self.usedTimeDecimal = value
                }
            }
        }
        public var groupId: String?

        public var instanceCount: Int32?

        public var instances: [DescribeGroupsResponseBody.Groups.Instances]?

        public var lastWeekUsedCoreTime: Double?

        public var leftCoreTime: Double?

        public var resourceIds: [String]?

        public var totalTimeDecimal: String?

        public var usedCoreTime: Double?

        public var usedTimeDecimal: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.groupId != nil {
                map["GroupId"] = self.groupId!
            }
            if self.instanceCount != nil {
                map["InstanceCount"] = self.instanceCount!
            }
            if self.instances != nil {
                var tmp : [Any] = []
                for k in self.instances! {
                    tmp.append(k.toMap())
                }
                map["Instances"] = tmp
            }
            if self.lastWeekUsedCoreTime != nil {
                map["LastWeekUsedCoreTime"] = self.lastWeekUsedCoreTime!
            }
            if self.leftCoreTime != nil {
                map["LeftCoreTime"] = self.leftCoreTime!
            }
            if self.resourceIds != nil {
                map["ResourceIds"] = self.resourceIds!
            }
            if self.totalTimeDecimal != nil {
                map["TotalTimeDecimal"] = self.totalTimeDecimal!
            }
            if self.usedCoreTime != nil {
                map["UsedCoreTime"] = self.usedCoreTime!
            }
            if self.usedTimeDecimal != nil {
                map["UsedTimeDecimal"] = self.usedTimeDecimal!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["GroupId"] as? String {
                self.groupId = value
            }
            if let value = dict["InstanceCount"] as? Int32 {
                self.instanceCount = value
            }
            if let value = dict["Instances"] as? [Any?] {
                var tmp : [DescribeGroupsResponseBody.Groups.Instances] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGroupsResponseBody.Groups.Instances()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.instances = tmp
            }
            if let value = dict["LastWeekUsedCoreTime"] as? Double {
                self.lastWeekUsedCoreTime = value
            }
            if let value = dict["LeftCoreTime"] as? Double {
                self.leftCoreTime = value
            }
            if let value = dict["ResourceIds"] as? [String] {
                self.resourceIds = value
            }
            if let value = dict["TotalTimeDecimal"] as? String {
                self.totalTimeDecimal = value
            }
            if let value = dict["UsedCoreTime"] as? Double {
                self.usedCoreTime = value
            }
            if let value = dict["UsedTimeDecimal"] as? String {
                self.usedTimeDecimal = value
            }
        }
    }
    public var groups: [DescribeGroupsResponseBody.Groups]?

    public var nextToken: String?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.groups != nil {
            var tmp : [Any] = []
            for k in self.groups! {
                tmp.append(k.toMap())
            }
            map["Groups"] = tmp
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Groups"] as? [Any?] {
            var tmp : [DescribeGroupsResponseBody.Groups] = []
            for v in value {
                if v != nil {
                    var model = DescribeGroupsResponseBody.Groups()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.groups = tmp
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeGroupsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGroupsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeGroupsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeInstanceAutoRenewalAttributeRequest : Tea.TeaModel {
    public var autoRenewal: Bool?

    public var instanceIdList: [String]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var resourceType: String?

    public var resourceTypeList: [String]?

    public var searchRegionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoRenewal != nil {
            map["AutoRenewal"] = self.autoRenewal!
        }
        if self.instanceIdList != nil {
            map["InstanceIdList"] = self.instanceIdList!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.resourceTypeList != nil {
            map["ResourceTypeList"] = self.resourceTypeList!
        }
        if self.searchRegionId != nil {
            map["SearchRegionId"] = self.searchRegionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoRenewal"] as? Bool {
            self.autoRenewal = value
        }
        if let value = dict["InstanceIdList"] as? [String] {
            self.instanceIdList = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["ResourceTypeList"] as? [String] {
            self.resourceTypeList = value
        }
        if let value = dict["SearchRegionId"] as? String {
            self.searchRegionId = value
        }
    }
}

public class DescribeInstanceAutoRenewalAttributeResponseBody : Tea.TeaModel {
    public class InstanceAttribute : Tea.TeaModel {
        public var aliUid: Int64?

        public var autoRenewal: Bool?

        public var instanceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aliUid != nil {
                map["AliUid"] = self.aliUid!
            }
            if self.autoRenewal != nil {
                map["AutoRenewal"] = self.autoRenewal!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AliUid"] as? Int64 {
                self.aliUid = value
            }
            if let value = dict["AutoRenewal"] as? Bool {
                self.autoRenewal = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
        }
    }
    public var count: Int32?

    public var instanceAttribute: [DescribeInstanceAutoRenewalAttributeResponseBody.InstanceAttribute]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.count != nil {
            map["Count"] = self.count!
        }
        if self.instanceAttribute != nil {
            var tmp : [Any] = []
            for k in self.instanceAttribute! {
                tmp.append(k.toMap())
            }
            map["InstanceAttribute"] = tmp
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Count"] as? Int32 {
            self.count = value
        }
        if let value = dict["InstanceAttribute"] as? [Any?] {
            var tmp : [DescribeInstanceAutoRenewalAttributeResponseBody.InstanceAttribute] = []
            for v in value {
                if v != nil {
                    var model = DescribeInstanceAutoRenewalAttributeResponseBody.InstanceAttribute()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.instanceAttribute = tmp
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeInstanceAutoRenewalAttributeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeInstanceAutoRenewalAttributeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeInstanceAutoRenewalAttributeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeInstancesRequest : Tea.TeaModel {
    public var instanceIds: [String]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var noResourceId: Bool?

    public var propertyKeyList: [String]?

    public var resourceIds: [String]?

    public var resourceType: String?

    public var stateList: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.instanceIds != nil {
            map["InstanceIds"] = self.instanceIds!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.noResourceId != nil {
            map["NoResourceId"] = self.noResourceId!
        }
        if self.propertyKeyList != nil {
            map["PropertyKeyList"] = self.propertyKeyList!
        }
        if self.resourceIds != nil {
            map["ResourceIds"] = self.resourceIds!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.stateList != nil {
            map["StateList"] = self.stateList!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceIds"] as? [String] {
            self.instanceIds = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["NoResourceId"] as? Bool {
            self.noResourceId = value
        }
        if let value = dict["PropertyKeyList"] as? [String] {
            self.propertyKeyList = value
        }
        if let value = dict["ResourceIds"] as? [String] {
            self.resourceIds = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["StateList"] as? [String] {
            self.stateList = value
        }
    }
}

public class DescribeInstancesResponseBody : Tea.TeaModel {
    public class Instances : Tea.TeaModel {
        public class PropertyList : Tea.TeaModel {
            public var key: String?

            public var value: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.key != nil {
                    map["Key"] = self.key!
                }
                if self.value != nil {
                    map["Value"] = self.value!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Key"] as? String {
                    self.key = value
                }
                if let value = dict["Value"] as? String {
                    self.value = value
                }
            }
        }
        public var aliUid: Int64?

        public var expiredTime: String?

        public var instanceId: String?

        public var instanceType: String?

        public var propertyList: [DescribeInstancesResponseBody.Instances.PropertyList]?

        public var resourceId: String?

        public var resourceType: String?

        public var startTime: String?

        public var state: String?

        public var totalTime: Int32?

        public var usedTime: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aliUid != nil {
                map["AliUid"] = self.aliUid!
            }
            if self.expiredTime != nil {
                map["ExpiredTime"] = self.expiredTime!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.instanceType != nil {
                map["InstanceType"] = self.instanceType!
            }
            if self.propertyList != nil {
                var tmp : [Any] = []
                for k in self.propertyList! {
                    tmp.append(k.toMap())
                }
                map["PropertyList"] = tmp
            }
            if self.resourceId != nil {
                map["ResourceId"] = self.resourceId!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.startTime != nil {
                map["StartTime"] = self.startTime!
            }
            if self.state != nil {
                map["State"] = self.state!
            }
            if self.totalTime != nil {
                map["TotalTime"] = self.totalTime!
            }
            if self.usedTime != nil {
                map["UsedTime"] = self.usedTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AliUid"] as? Int64 {
                self.aliUid = value
            }
            if let value = dict["ExpiredTime"] as? String {
                self.expiredTime = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["InstanceType"] as? String {
                self.instanceType = value
            }
            if let value = dict["PropertyList"] as? [Any?] {
                var tmp : [DescribeInstancesResponseBody.Instances.PropertyList] = []
                for v in value {
                    if v != nil {
                        var model = DescribeInstancesResponseBody.Instances.PropertyList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.propertyList = tmp
            }
            if let value = dict["ResourceId"] as? String {
                self.resourceId = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["StartTime"] as? String {
                self.startTime = value
            }
            if let value = dict["State"] as? String {
                self.state = value
            }
            if let value = dict["TotalTime"] as? Int32 {
                self.totalTime = value
            }
            if let value = dict["UsedTime"] as? Int32 {
                self.usedTime = value
            }
        }
    }
    public var instances: [DescribeInstancesResponseBody.Instances]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.instances != nil {
            var tmp : [Any] = []
            for k in self.instances! {
                tmp.append(k.toMap())
            }
            map["Instances"] = tmp
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Instances"] as? [Any?] {
            var tmp : [DescribeInstancesResponseBody.Instances] = []
            for v in value {
                if v != nil {
                    var model = DescribeInstancesResponseBody.Instances()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.instances = tmp
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeInstancesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeInstancesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeInstancesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeMultiPriceRequest : Tea.TeaModel {
    public class OrderItems : Tea.TeaModel {
        public class Components : Tea.TeaModel {
            public var key: String?

            public var value: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.key != nil {
                    map["Key"] = self.key!
                }
                if self.value != nil {
                    map["Value"] = self.value!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Key"] as? String {
                    self.key = value
                }
                if let value = dict["Value"] as? String {
                    self.value = value
                }
            }
        }
        public var amount: Int32?

        public var components: [DescribeMultiPriceRequest.OrderItems.Components]?

        public var data: String?

        public var instanceIds: [String]?

        public var period: Int32?

        public var periodUnit: String?

        public var promotionId: String?

        public var resourceIds: [String]?

        public var resourceType: String?

        public var savingPlanPeriod: String?

        public var unifiedExpireDay: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.amount != nil {
                map["Amount"] = self.amount!
            }
            if self.components != nil {
                var tmp : [Any] = []
                for k in self.components! {
                    tmp.append(k.toMap())
                }
                map["Components"] = tmp
            }
            if self.data != nil {
                map["Data"] = self.data!
            }
            if self.instanceIds != nil {
                map["InstanceIds"] = self.instanceIds!
            }
            if self.period != nil {
                map["Period"] = self.period!
            }
            if self.periodUnit != nil {
                map["PeriodUnit"] = self.periodUnit!
            }
            if self.promotionId != nil {
                map["PromotionId"] = self.promotionId!
            }
            if self.resourceIds != nil {
                map["ResourceIds"] = self.resourceIds!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.savingPlanPeriod != nil {
                map["SavingPlanPeriod"] = self.savingPlanPeriod!
            }
            if self.unifiedExpireDay != nil {
                map["UnifiedExpireDay"] = self.unifiedExpireDay!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Amount"] as? Int32 {
                self.amount = value
            }
            if let value = dict["Components"] as? [Any?] {
                var tmp : [DescribeMultiPriceRequest.OrderItems.Components] = []
                for v in value {
                    if v != nil {
                        var model = DescribeMultiPriceRequest.OrderItems.Components()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.components = tmp
            }
            if let value = dict["Data"] as? String {
                self.data = value
            }
            if let value = dict["InstanceIds"] as? [String] {
                self.instanceIds = value
            }
            if let value = dict["Period"] as? Int32 {
                self.period = value
            }
            if let value = dict["PeriodUnit"] as? String {
                self.periodUnit = value
            }
            if let value = dict["PromotionId"] as? String {
                self.promotionId = value
            }
            if let value = dict["ResourceIds"] as? [String] {
                self.resourceIds = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["SavingPlanPeriod"] as? String {
                self.savingPlanPeriod = value
            }
            if let value = dict["UnifiedExpireDay"] as? Int32 {
                self.unifiedExpireDay = value
            }
        }
    }
    public var orderItems: [DescribeMultiPriceRequest.OrderItems]?

    public var orderType: String?

    public var packageCode: String?

    public var resellerOwnerUid: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.orderItems != nil {
            var tmp : [Any] = []
            for k in self.orderItems! {
                tmp.append(k.toMap())
            }
            map["OrderItems"] = tmp
        }
        if self.orderType != nil {
            map["OrderType"] = self.orderType!
        }
        if self.packageCode != nil {
            map["PackageCode"] = self.packageCode!
        }
        if self.resellerOwnerUid != nil {
            map["ResellerOwnerUid"] = self.resellerOwnerUid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderItems"] as? [Any?] {
            var tmp : [DescribeMultiPriceRequest.OrderItems] = []
            for v in value {
                if v != nil {
                    var model = DescribeMultiPriceRequest.OrderItems()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.orderItems = tmp
        }
        if let value = dict["OrderType"] as? String {
            self.orderType = value
        }
        if let value = dict["PackageCode"] as? String {
            self.packageCode = value
        }
        if let value = dict["ResellerOwnerUid"] as? Int64 {
            self.resellerOwnerUid = value
        }
    }
}

public class DescribeMultiPriceResponseBody : Tea.TeaModel {
    public class PriceInfo : Tea.TeaModel {
        public class Price : Tea.TeaModel {
            public class PriceDetails : Tea.TeaModel {
                public class ModuleDetails : Tea.TeaModel {
                    public var discountPrice: Double?

                    public var moduleCode: String?

                    public var moduleName: String?

                    public var moduleValue: String?

                    public var originalPrice: Double?

                    public var savingPlanDiscountPrice: Double?

                    public var tradePrice: Double?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.discountPrice != nil {
                            map["DiscountPrice"] = self.discountPrice!
                        }
                        if self.moduleCode != nil {
                            map["ModuleCode"] = self.moduleCode!
                        }
                        if self.moduleName != nil {
                            map["ModuleName"] = self.moduleName!
                        }
                        if self.moduleValue != nil {
                            map["ModuleValue"] = self.moduleValue!
                        }
                        if self.originalPrice != nil {
                            map["OriginalPrice"] = self.originalPrice!
                        }
                        if self.savingPlanDiscountPrice != nil {
                            map["SavingPlanDiscountPrice"] = self.savingPlanDiscountPrice!
                        }
                        if self.tradePrice != nil {
                            map["TradePrice"] = self.tradePrice!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["DiscountPrice"] as? Double {
                            self.discountPrice = value
                        }
                        if let value = dict["ModuleCode"] as? String {
                            self.moduleCode = value
                        }
                        if let value = dict["ModuleName"] as? String {
                            self.moduleName = value
                        }
                        if let value = dict["ModuleValue"] as? String {
                            self.moduleValue = value
                        }
                        if let value = dict["OriginalPrice"] as? Double {
                            self.originalPrice = value
                        }
                        if let value = dict["SavingPlanDiscountPrice"] as? Double {
                            self.savingPlanDiscountPrice = value
                        }
                        if let value = dict["TradePrice"] as? Double {
                            self.tradePrice = value
                        }
                    }
                }
                public class PriceDetail : Tea.TeaModel {
                    public var discountPrice: Double?

                    public var originalPrice: Double?

                    public var resourceType: String?

                    public var savingPlanRecommendPrice: Double?

                    public var tradePrice: Double?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.discountPrice != nil {
                            map["DiscountPrice"] = self.discountPrice!
                        }
                        if self.originalPrice != nil {
                            map["OriginalPrice"] = self.originalPrice!
                        }
                        if self.resourceType != nil {
                            map["ResourceType"] = self.resourceType!
                        }
                        if self.savingPlanRecommendPrice != nil {
                            map["SavingPlanRecommendPrice"] = self.savingPlanRecommendPrice!
                        }
                        if self.tradePrice != nil {
                            map["TradePrice"] = self.tradePrice!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["DiscountPrice"] as? Double {
                            self.discountPrice = value
                        }
                        if let value = dict["OriginalPrice"] as? Double {
                            self.originalPrice = value
                        }
                        if let value = dict["ResourceType"] as? String {
                            self.resourceType = value
                        }
                        if let value = dict["SavingPlanRecommendPrice"] as? Double {
                            self.savingPlanRecommendPrice = value
                        }
                        if let value = dict["TradePrice"] as? Double {
                            self.tradePrice = value
                        }
                    }
                }
                public var moduleDetails: [DescribeMultiPriceResponseBody.PriceInfo.Price.PriceDetails.ModuleDetails]?

                public var orderItem: Int32?

                public var priceDetail: DescribeMultiPriceResponseBody.PriceInfo.Price.PriceDetails.PriceDetail?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.priceDetail?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.moduleDetails != nil {
                        var tmp : [Any] = []
                        for k in self.moduleDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ModuleDetails"] = tmp
                    }
                    if self.orderItem != nil {
                        map["OrderItem"] = self.orderItem!
                    }
                    if self.priceDetail != nil {
                        map["PriceDetail"] = self.priceDetail?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ModuleDetails"] as? [Any?] {
                        var tmp : [DescribeMultiPriceResponseBody.PriceInfo.Price.PriceDetails.ModuleDetails] = []
                        for v in value {
                            if v != nil {
                                var model = DescribeMultiPriceResponseBody.PriceInfo.Price.PriceDetails.ModuleDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.moduleDetails = tmp
                    }
                    if let value = dict["OrderItem"] as? Int32 {
                        self.orderItem = value
                    }
                    if let value = dict["PriceDetail"] as? [String: Any?] {
                        var model = DescribeMultiPriceResponseBody.PriceInfo.Price.PriceDetails.PriceDetail()
                        model.fromMap(value)
                        self.priceDetail = model
                    }
                }
            }
            public class Promotions : Tea.TeaModel {
                public var activityId: String?

                public var effective: Bool?

                public var endTimestamp: String?

                public var optionCode: String?

                public var priceBreakReduceValue: String?

                public var priceBreakThreshold: String?

                public var promotionDesc: String?

                public var promotionId: String?

                public var promotionName: String?

                public var selected: Bool?

                public var startTimestamp: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.activityId != nil {
                        map["ActivityId"] = self.activityId!
                    }
                    if self.effective != nil {
                        map["Effective"] = self.effective!
                    }
                    if self.endTimestamp != nil {
                        map["EndTimestamp"] = self.endTimestamp!
                    }
                    if self.optionCode != nil {
                        map["OptionCode"] = self.optionCode!
                    }
                    if self.priceBreakReduceValue != nil {
                        map["PriceBreakReduceValue"] = self.priceBreakReduceValue!
                    }
                    if self.priceBreakThreshold != nil {
                        map["PriceBreakThreshold"] = self.priceBreakThreshold!
                    }
                    if self.promotionDesc != nil {
                        map["PromotionDesc"] = self.promotionDesc!
                    }
                    if self.promotionId != nil {
                        map["PromotionId"] = self.promotionId!
                    }
                    if self.promotionName != nil {
                        map["PromotionName"] = self.promotionName!
                    }
                    if self.selected != nil {
                        map["Selected"] = self.selected!
                    }
                    if self.startTimestamp != nil {
                        map["StartTimestamp"] = self.startTimestamp!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ActivityId"] as? String {
                        self.activityId = value
                    }
                    if let value = dict["Effective"] as? Bool {
                        self.effective = value
                    }
                    if let value = dict["EndTimestamp"] as? String {
                        self.endTimestamp = value
                    }
                    if let value = dict["OptionCode"] as? String {
                        self.optionCode = value
                    }
                    if let value = dict["PriceBreakReduceValue"] as? String {
                        self.priceBreakReduceValue = value
                    }
                    if let value = dict["PriceBreakThreshold"] as? String {
                        self.priceBreakThreshold = value
                    }
                    if let value = dict["PromotionDesc"] as? String {
                        self.promotionDesc = value
                    }
                    if let value = dict["PromotionId"] as? String {
                        self.promotionId = value
                    }
                    if let value = dict["PromotionName"] as? String {
                        self.promotionName = value
                    }
                    if let value = dict["Selected"] as? Bool {
                        self.selected = value
                    }
                    if let value = dict["StartTimestamp"] as? String {
                        self.startTimestamp = value
                    }
                }
            }
            public var currency: String?

            public var discountPrice: Double?

            public var originalPrice: Double?

            public var priceDetails: [DescribeMultiPriceResponseBody.PriceInfo.Price.PriceDetails]?

            public var promotions: [DescribeMultiPriceResponseBody.PriceInfo.Price.Promotions]?

            public var refundInstanceIdPriceMap: [String: Double]?

            public var refundPrice: Double?

            public var tradePrice: Double?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.currency != nil {
                    map["Currency"] = self.currency!
                }
                if self.discountPrice != nil {
                    map["DiscountPrice"] = self.discountPrice!
                }
                if self.originalPrice != nil {
                    map["OriginalPrice"] = self.originalPrice!
                }
                if self.priceDetails != nil {
                    var tmp : [Any] = []
                    for k in self.priceDetails! {
                        tmp.append(k.toMap())
                    }
                    map["PriceDetails"] = tmp
                }
                if self.promotions != nil {
                    var tmp : [Any] = []
                    for k in self.promotions! {
                        tmp.append(k.toMap())
                    }
                    map["Promotions"] = tmp
                }
                if self.refundInstanceIdPriceMap != nil {
                    map["RefundInstanceIdPriceMap"] = self.refundInstanceIdPriceMap!
                }
                if self.refundPrice != nil {
                    map["RefundPrice"] = self.refundPrice!
                }
                if self.tradePrice != nil {
                    map["TradePrice"] = self.tradePrice!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Currency"] as? String {
                    self.currency = value
                }
                if let value = dict["DiscountPrice"] as? Double {
                    self.discountPrice = value
                }
                if let value = dict["OriginalPrice"] as? Double {
                    self.originalPrice = value
                }
                if let value = dict["PriceDetails"] as? [Any?] {
                    var tmp : [DescribeMultiPriceResponseBody.PriceInfo.Price.PriceDetails] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeMultiPriceResponseBody.PriceInfo.Price.PriceDetails()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.priceDetails = tmp
                }
                if let value = dict["Promotions"] as? [Any?] {
                    var tmp : [DescribeMultiPriceResponseBody.PriceInfo.Price.Promotions] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeMultiPriceResponseBody.PriceInfo.Price.Promotions()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.promotions = tmp
                }
                if let value = dict["RefundInstanceIdPriceMap"] as? [String: Double] {
                    self.refundInstanceIdPriceMap = value
                }
                if let value = dict["RefundPrice"] as? Double {
                    self.refundPrice = value
                }
                if let value = dict["TradePrice"] as? Double {
                    self.tradePrice = value
                }
            }
        }
        public class Rules : Tea.TeaModel {
            public var description_: String?

            public var ruleId: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.ruleId != nil {
                    map["RuleId"] = self.ruleId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["RuleId"] as? Int64 {
                    self.ruleId = value
                }
            }
        }
        public var price: DescribeMultiPriceResponseBody.PriceInfo.Price?

        public var rules: [DescribeMultiPriceResponseBody.PriceInfo.Rules]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.price?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.price != nil {
                map["Price"] = self.price?.toMap()
            }
            if self.rules != nil {
                var tmp : [Any] = []
                for k in self.rules! {
                    tmp.append(k.toMap())
                }
                map["Rules"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Price"] as? [String: Any?] {
                var model = DescribeMultiPriceResponseBody.PriceInfo.Price()
                model.fromMap(value)
                self.price = model
            }
            if let value = dict["Rules"] as? [Any?] {
                var tmp : [DescribeMultiPriceResponseBody.PriceInfo.Rules] = []
                for v in value {
                    if v != nil {
                        var model = DescribeMultiPriceResponseBody.PriceInfo.Rules()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.rules = tmp
            }
        }
    }
    public var priceInfo: DescribeMultiPriceResponseBody.PriceInfo?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.priceInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.priceInfo != nil {
            map["PriceInfo"] = self.priceInfo?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PriceInfo"] as? [String: Any?] {
            var model = DescribeMultiPriceResponseBody.PriceInfo()
            model.fromMap(value)
            self.priceInfo = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeMultiPriceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeMultiPriceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeMultiPriceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribePackageDeductionsRequest : Tea.TeaModel {
    public var agentType: String?

    public var agentTypes: [String]?

    public var bizType: String?

    public var consumeWyId: String?

    public var consumeWyIds: [String]?

    public var deductionRequestId: String?

    public var deductionTypes: [String]?

    public var endTime: Int64?

    public var groupResourceTypes: [String]?

    public var instanceId: String?

    public var instanceIdType: String?

    public var instanceIds: [String]?

    public var model: String?

    public var packageIds: [String]?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var resourceType: String?

    public var resourceTypes: [String]?

    public var runId: String?

    public var runIdList: [String]?

    public var startTime: Int64?

    public var wyId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentType != nil {
            map["AgentType"] = self.agentType!
        }
        if self.agentTypes != nil {
            map["AgentTypes"] = self.agentTypes!
        }
        if self.bizType != nil {
            map["BizType"] = self.bizType!
        }
        if self.consumeWyId != nil {
            map["ConsumeWyId"] = self.consumeWyId!
        }
        if self.consumeWyIds != nil {
            map["ConsumeWyIds"] = self.consumeWyIds!
        }
        if self.deductionRequestId != nil {
            map["DeductionRequestId"] = self.deductionRequestId!
        }
        if self.deductionTypes != nil {
            map["DeductionTypes"] = self.deductionTypes!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.groupResourceTypes != nil {
            map["GroupResourceTypes"] = self.groupResourceTypes!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.instanceIdType != nil {
            map["InstanceIdType"] = self.instanceIdType!
        }
        if self.instanceIds != nil {
            map["InstanceIds"] = self.instanceIds!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.packageIds != nil {
            map["PackageIds"] = self.packageIds!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.resourceTypes != nil {
            map["ResourceTypes"] = self.resourceTypes!
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.runIdList != nil {
            map["RunIdList"] = self.runIdList!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.wyId != nil {
            map["WyId"] = self.wyId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentType"] as? String {
            self.agentType = value
        }
        if let value = dict["AgentTypes"] as? [String] {
            self.agentTypes = value
        }
        if let value = dict["BizType"] as? String {
            self.bizType = value
        }
        if let value = dict["ConsumeWyId"] as? String {
            self.consumeWyId = value
        }
        if let value = dict["ConsumeWyIds"] as? [String] {
            self.consumeWyIds = value
        }
        if let value = dict["DeductionRequestId"] as? String {
            self.deductionRequestId = value
        }
        if let value = dict["DeductionTypes"] as? [String] {
            self.deductionTypes = value
        }
        if let value = dict["EndTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["GroupResourceTypes"] as? [String] {
            self.groupResourceTypes = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["InstanceIdType"] as? String {
            self.instanceIdType = value
        }
        if let value = dict["InstanceIds"] as? [String] {
            self.instanceIds = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["PackageIds"] as? [String] {
            self.packageIds = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["ResourceTypes"] as? [String] {
            self.resourceTypes = value
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["RunIdList"] as? [String] {
            self.runIdList = value
        }
        if let value = dict["StartTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["WyId"] as? String {
            self.wyId = value
        }
    }
}

public class DescribePackageDeductionsResponseBody : Tea.TeaModel {
    public class Deductions : Tea.TeaModel {
        public var agentType: String?

        public var cpu: Int32?

        public var deductionRequestId: String?

        public var deductionType: String?

        public var desktopId: String?

        public var desktopName: String?

        public var desktopType: String?

        public var endTime: String?

        public var groupResourceType: String?

        public var instanceId: String?

        public var instanceState: String?

        public var instanceType: String?

        public var memory: Int64?

        public var model: String?

        public var osType: String?

        public var packageId: String?

        public var regionId: String?

        public var resourceId: String?

        public var resourceType: String?

        public var sessionId: String?

        public var staTime: String?

        public var summary: String?

        public var usedCoreTime: Double?

        public var usedTime: Int64?

        public var usedTimeDecimal: String?

        public var usedTimeWithScale: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.agentType != nil {
                map["AgentType"] = self.agentType!
            }
            if self.cpu != nil {
                map["Cpu"] = self.cpu!
            }
            if self.deductionRequestId != nil {
                map["DeductionRequestId"] = self.deductionRequestId!
            }
            if self.deductionType != nil {
                map["DeductionType"] = self.deductionType!
            }
            if self.desktopId != nil {
                map["DesktopId"] = self.desktopId!
            }
            if self.desktopName != nil {
                map["DesktopName"] = self.desktopName!
            }
            if self.desktopType != nil {
                map["DesktopType"] = self.desktopType!
            }
            if self.endTime != nil {
                map["EndTime"] = self.endTime!
            }
            if self.groupResourceType != nil {
                map["GroupResourceType"] = self.groupResourceType!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.instanceState != nil {
                map["InstanceState"] = self.instanceState!
            }
            if self.instanceType != nil {
                map["InstanceType"] = self.instanceType!
            }
            if self.memory != nil {
                map["Memory"] = self.memory!
            }
            if self.model != nil {
                map["Model"] = self.model!
            }
            if self.osType != nil {
                map["OsType"] = self.osType!
            }
            if self.packageId != nil {
                map["PackageId"] = self.packageId!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.resourceId != nil {
                map["ResourceId"] = self.resourceId!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.sessionId != nil {
                map["SessionId"] = self.sessionId!
            }
            if self.staTime != nil {
                map["StaTime"] = self.staTime!
            }
            if self.summary != nil {
                map["Summary"] = self.summary!
            }
            if self.usedCoreTime != nil {
                map["UsedCoreTime"] = self.usedCoreTime!
            }
            if self.usedTime != nil {
                map["UsedTime"] = self.usedTime!
            }
            if self.usedTimeDecimal != nil {
                map["UsedTimeDecimal"] = self.usedTimeDecimal!
            }
            if self.usedTimeWithScale != nil {
                map["UsedTimeWithScale"] = self.usedTimeWithScale!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AgentType"] as? String {
                self.agentType = value
            }
            if let value = dict["Cpu"] as? Int32 {
                self.cpu = value
            }
            if let value = dict["DeductionRequestId"] as? String {
                self.deductionRequestId = value
            }
            if let value = dict["DeductionType"] as? String {
                self.deductionType = value
            }
            if let value = dict["DesktopId"] as? String {
                self.desktopId = value
            }
            if let value = dict["DesktopName"] as? String {
                self.desktopName = value
            }
            if let value = dict["DesktopType"] as? String {
                self.desktopType = value
            }
            if let value = dict["EndTime"] as? String {
                self.endTime = value
            }
            if let value = dict["GroupResourceType"] as? String {
                self.groupResourceType = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["InstanceState"] as? String {
                self.instanceState = value
            }
            if let value = dict["InstanceType"] as? String {
                self.instanceType = value
            }
            if let value = dict["Memory"] as? Int64 {
                self.memory = value
            }
            if let value = dict["Model"] as? String {
                self.model = value
            }
            if let value = dict["OsType"] as? String {
                self.osType = value
            }
            if let value = dict["PackageId"] as? String {
                self.packageId = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["ResourceId"] as? String {
                self.resourceId = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["SessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["StaTime"] as? String {
                self.staTime = value
            }
            if let value = dict["Summary"] as? String {
                self.summary = value
            }
            if let value = dict["UsedCoreTime"] as? Double {
                self.usedCoreTime = value
            }
            if let value = dict["UsedTime"] as? Int64 {
                self.usedTime = value
            }
            if let value = dict["UsedTimeDecimal"] as? String {
                self.usedTimeDecimal = value
            }
            if let value = dict["UsedTimeWithScale"] as? Int64 {
                self.usedTimeWithScale = value
            }
        }
    }
    public var deductions: [DescribePackageDeductionsResponseBody.Deductions]?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var totalCount: Int64?

    public var totalUsedCoreTime: Double?

    public var totalUsedTime: Int64?

    public var totalUsedTimeDecimal: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.deductions != nil {
            var tmp : [Any] = []
            for k in self.deductions! {
                tmp.append(k.toMap())
            }
            map["Deductions"] = tmp
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.totalUsedCoreTime != nil {
            map["TotalUsedCoreTime"] = self.totalUsedCoreTime!
        }
        if self.totalUsedTime != nil {
            map["TotalUsedTime"] = self.totalUsedTime!
        }
        if self.totalUsedTimeDecimal != nil {
            map["TotalUsedTimeDecimal"] = self.totalUsedTimeDecimal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Deductions"] as? [Any?] {
            var tmp : [DescribePackageDeductionsResponseBody.Deductions] = []
            for v in value {
                if v != nil {
                    var model = DescribePackageDeductionsResponseBody.Deductions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.deductions = tmp
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
        if let value = dict["TotalUsedCoreTime"] as? Double {
            self.totalUsedCoreTime = value
        }
        if let value = dict["TotalUsedTime"] as? Int64 {
            self.totalUsedTime = value
        }
        if let value = dict["TotalUsedTimeDecimal"] as? String {
            self.totalUsedTimeDecimal = value
        }
    }
}

public class DescribePackageDeductionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribePackageDeductionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribePackageDeductionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeRunIdDeductionsRequest : Tea.TeaModel {
    public var agentType: String?

    public var agentTypes: [String]?

    public var aliUid: Int64?

    public var bizType: String?

    public var consumeWyId: String?

    public var consumeWyIds: [String]?

    public var deductionRequestId: String?

    public var deductionTypes: [String]?

    public var endTime: Int64?

    public var groupByFields: [String]?

    public var groupResourceTypes: [String]?

    public var groupSeparator: Bool?

    public var instanceId: String?

    public var instanceIdType: String?

    public var instanceIds: [String]?

    public var maxResults: Int32?

    public var model: String?

    public var nextToken: String?

    public var packageIds: [String]?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var resourceType: String?

    public var resourceTypes: [String]?

    public var runId: String?

    public var runIdList: [String]?

    public var startTime: Int64?

    public var wyId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentType != nil {
            map["AgentType"] = self.agentType!
        }
        if self.agentTypes != nil {
            map["AgentTypes"] = self.agentTypes!
        }
        if self.aliUid != nil {
            map["AliUid"] = self.aliUid!
        }
        if self.bizType != nil {
            map["BizType"] = self.bizType!
        }
        if self.consumeWyId != nil {
            map["ConsumeWyId"] = self.consumeWyId!
        }
        if self.consumeWyIds != nil {
            map["ConsumeWyIds"] = self.consumeWyIds!
        }
        if self.deductionRequestId != nil {
            map["DeductionRequestId"] = self.deductionRequestId!
        }
        if self.deductionTypes != nil {
            map["DeductionTypes"] = self.deductionTypes!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.groupByFields != nil {
            map["GroupByFields"] = self.groupByFields!
        }
        if self.groupResourceTypes != nil {
            map["GroupResourceTypes"] = self.groupResourceTypes!
        }
        if self.groupSeparator != nil {
            map["GroupSeparator"] = self.groupSeparator!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.instanceIdType != nil {
            map["InstanceIdType"] = self.instanceIdType!
        }
        if self.instanceIds != nil {
            map["InstanceIds"] = self.instanceIds!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.packageIds != nil {
            map["PackageIds"] = self.packageIds!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.resourceTypes != nil {
            map["ResourceTypes"] = self.resourceTypes!
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.runIdList != nil {
            map["RunIdList"] = self.runIdList!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.wyId != nil {
            map["WyId"] = self.wyId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentType"] as? String {
            self.agentType = value
        }
        if let value = dict["AgentTypes"] as? [String] {
            self.agentTypes = value
        }
        if let value = dict["AliUid"] as? Int64 {
            self.aliUid = value
        }
        if let value = dict["BizType"] as? String {
            self.bizType = value
        }
        if let value = dict["ConsumeWyId"] as? String {
            self.consumeWyId = value
        }
        if let value = dict["ConsumeWyIds"] as? [String] {
            self.consumeWyIds = value
        }
        if let value = dict["DeductionRequestId"] as? String {
            self.deductionRequestId = value
        }
        if let value = dict["DeductionTypes"] as? [String] {
            self.deductionTypes = value
        }
        if let value = dict["EndTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["GroupByFields"] as? [String] {
            self.groupByFields = value
        }
        if let value = dict["GroupResourceTypes"] as? [String] {
            self.groupResourceTypes = value
        }
        if let value = dict["GroupSeparator"] as? Bool {
            self.groupSeparator = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["InstanceIdType"] as? String {
            self.instanceIdType = value
        }
        if let value = dict["InstanceIds"] as? [String] {
            self.instanceIds = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PackageIds"] as? [String] {
            self.packageIds = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["ResourceTypes"] as? [String] {
            self.resourceTypes = value
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["RunIdList"] as? [String] {
            self.runIdList = value
        }
        if let value = dict["StartTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["WyId"] as? String {
            self.wyId = value
        }
    }
}

public class DescribeRunIdDeductionsResponseBody : Tea.TeaModel {
    public class Deductions : Tea.TeaModel {
        public var agentType: String?

        public var endTime: String?

        public var groupResourceType: String?

        public var instanceId: String?

        public var model: String?

        public var packageId: String?

        public var resourceId: String?

        public var resourceType: String?

        public var runId: String?

        public var startTime: String?

        public var summary: String?

        public var usedTime: Int64?

        public var usedTimeDecimal: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.agentType != nil {
                map["AgentType"] = self.agentType!
            }
            if self.endTime != nil {
                map["EndTime"] = self.endTime!
            }
            if self.groupResourceType != nil {
                map["GroupResourceType"] = self.groupResourceType!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.model != nil {
                map["Model"] = self.model!
            }
            if self.packageId != nil {
                map["PackageId"] = self.packageId!
            }
            if self.resourceId != nil {
                map["ResourceId"] = self.resourceId!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.runId != nil {
                map["RunId"] = self.runId!
            }
            if self.startTime != nil {
                map["StartTime"] = self.startTime!
            }
            if self.summary != nil {
                map["Summary"] = self.summary!
            }
            if self.usedTime != nil {
                map["UsedTime"] = self.usedTime!
            }
            if self.usedTimeDecimal != nil {
                map["UsedTimeDecimal"] = self.usedTimeDecimal!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AgentType"] as? String {
                self.agentType = value
            }
            if let value = dict["EndTime"] as? String {
                self.endTime = value
            }
            if let value = dict["GroupResourceType"] as? String {
                self.groupResourceType = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["Model"] as? String {
                self.model = value
            }
            if let value = dict["PackageId"] as? String {
                self.packageId = value
            }
            if let value = dict["ResourceId"] as? String {
                self.resourceId = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["RunId"] as? String {
                self.runId = value
            }
            if let value = dict["StartTime"] as? String {
                self.startTime = value
            }
            if let value = dict["Summary"] as? String {
                self.summary = value
            }
            if let value = dict["UsedTime"] as? Int64 {
                self.usedTime = value
            }
            if let value = dict["UsedTimeDecimal"] as? String {
                self.usedTimeDecimal = value
            }
        }
    }
    public var deductions: [DescribeRunIdDeductionsResponseBody.Deductions]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var totalCount: Int64?

    public var totalUsedTime: Int64?

    public var totalUsedTimeDecimal: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.deductions != nil {
            var tmp : [Any] = []
            for k in self.deductions! {
                tmp.append(k.toMap())
            }
            map["Deductions"] = tmp
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.totalUsedTime != nil {
            map["TotalUsedTime"] = self.totalUsedTime!
        }
        if self.totalUsedTimeDecimal != nil {
            map["TotalUsedTimeDecimal"] = self.totalUsedTimeDecimal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Deductions"] as? [Any?] {
            var tmp : [DescribeRunIdDeductionsResponseBody.Deductions] = []
            for v in value {
                if v != nil {
                    var model = DescribeRunIdDeductionsResponseBody.Deductions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.deductions = tmp
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
        if let value = dict["TotalUsedTime"] as? Int64 {
            self.totalUsedTime = value
        }
        if let value = dict["TotalUsedTimeDecimal"] as? String {
            self.totalUsedTimeDecimal = value
        }
    }
}

public class DescribeRunIdDeductionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeRunIdDeductionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeRunIdDeductionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyInstancePropertiesRequest : Tea.TeaModel {
    public class Properties : Tea.TeaModel {
        public var key: String?

        public var value: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.key != nil {
                map["Key"] = self.key!
            }
            if self.value != nil {
                map["Value"] = self.value!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Key"] as? String {
                self.key = value
            }
            if let value = dict["Value"] as? String {
                self.value = value
            }
        }
    }
    public var instanceId: String?

    public var instanceIds: [String]?

    public var key: String?

    public var properties: [ModifyInstancePropertiesRequest.Properties]?

    public var resourceType: String?

    public var value: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.instanceIds != nil {
            map["InstanceIds"] = self.instanceIds!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.properties != nil {
            var tmp : [Any] = []
            for k in self.properties! {
                tmp.append(k.toMap())
            }
            map["Properties"] = tmp
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.value != nil {
            map["Value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["InstanceIds"] as? [String] {
            self.instanceIds = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Properties"] as? [Any?] {
            var tmp : [ModifyInstancePropertiesRequest.Properties] = []
            for v in value {
                if v != nil {
                    var model = ModifyInstancePropertiesRequest.Properties()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.properties = tmp
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["Value"] as? String {
            self.value = value
        }
    }
}

public class ModifyInstancePropertiesResponseBody : Tea.TeaModel {
    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ModifyInstancePropertiesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ModifyInstancePropertiesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ModifyInstancePropertiesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SetAgentCreditQuotaRequest : Tea.TeaModel {
    public var agentIds: [String]?

    public var agentType: String?

    public var bizType: String?

    public var creditQuota: Int32?

    public var sceneType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentIds != nil {
            map["AgentIds"] = self.agentIds!
        }
        if self.agentType != nil {
            map["AgentType"] = self.agentType!
        }
        if self.bizType != nil {
            map["BizType"] = self.bizType!
        }
        if self.creditQuota != nil {
            map["CreditQuota"] = self.creditQuota!
        }
        if self.sceneType != nil {
            map["SceneType"] = self.sceneType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentIds"] as? [String] {
            self.agentIds = value
        }
        if let value = dict["AgentType"] as? String {
            self.agentType = value
        }
        if let value = dict["BizType"] as? String {
            self.bizType = value
        }
        if let value = dict["CreditQuota"] as? Int32 {
            self.creditQuota = value
        }
        if let value = dict["SceneType"] as? String {
            self.sceneType = value
        }
    }
}

public class SetAgentCreditQuotaResponseBody : Tea.TeaModel {
    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SetAgentCreditQuotaResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SetAgentCreditQuotaResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SetAgentCreditQuotaResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
