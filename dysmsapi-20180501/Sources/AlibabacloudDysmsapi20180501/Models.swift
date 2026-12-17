import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class BatchSendMessageToGlobeRequest : Tea.TeaModel {
    public var channelId: String?

    public var from: String?

    public var message: String?

    public var taskId: String?

    public var to: String?

    public var type: String?

    public var validityPeriod: Int64?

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
        if self.channelId != nil {
            map["ChannelId"] = self.channelId!
        }
        if self.from != nil {
            map["From"] = self.from!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.to != nil {
            map["To"] = self.to!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.validityPeriod != nil {
            map["ValidityPeriod"] = self.validityPeriod!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ChannelId"] as? String {
            self.channelId = value
        }
        if let value = dict["From"] as? String {
            self.from = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["To"] as? String {
            self.to = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["ValidityPeriod"] as? Int64 {
            self.validityPeriod = value
        }
    }
}

public class BatchSendMessageToGlobeResponseBody : Tea.TeaModel {
    public var failedList: String?

    public var from: String?

    public var messageIdList: String?

    public var requestId: String?

    public var responseCode: String?

    public var responseDescription: String?

    public var successCount: String?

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
        if self.failedList != nil {
            map["FailedList"] = self.failedList!
        }
        if self.from != nil {
            map["From"] = self.from!
        }
        if self.messageIdList != nil {
            map["MessageIdList"] = self.messageIdList!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.responseCode != nil {
            map["ResponseCode"] = self.responseCode!
        }
        if self.responseDescription != nil {
            map["ResponseDescription"] = self.responseDescription!
        }
        if self.successCount != nil {
            map["SuccessCount"] = self.successCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FailedList"] as? String {
            self.failedList = value
        }
        if let value = dict["From"] as? String {
            self.from = value
        }
        if let value = dict["MessageIdList"] as? String {
            self.messageIdList = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResponseCode"] as? String {
            self.responseCode = value
        }
        if let value = dict["ResponseDescription"] as? String {
            self.responseDescription = value
        }
        if let value = dict["SuccessCount"] as? String {
            self.successCount = value
        }
    }
}

public class BatchSendMessageToGlobeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: BatchSendMessageToGlobeResponseBody?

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
            var model = BatchSendMessageToGlobeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ConversionDataRequest : Tea.TeaModel {
    public var conversionRate: String?

    public var reportTime: Int64?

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
        if self.conversionRate != nil {
            map["ConversionRate"] = self.conversionRate!
        }
        if self.reportTime != nil {
            map["ReportTime"] = self.reportTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ConversionRate"] as? String {
            self.conversionRate = value
        }
        if let value = dict["ReportTime"] as? Int64 {
            self.reportTime = value
        }
    }
}

public class ConversionDataResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var responseCode: String?

    public var responseDescription: String?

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
        if self.responseCode != nil {
            map["ResponseCode"] = self.responseCode!
        }
        if self.responseDescription != nil {
            map["ResponseDescription"] = self.responseDescription!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResponseCode"] as? String {
            self.responseCode = value
        }
        if let value = dict["ResponseDescription"] as? String {
            self.responseDescription = value
        }
    }
}

public class ConversionDataResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ConversionDataResponseBody?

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
            var model = ConversionDataResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryMessageRequest : Tea.TeaModel {
    public var messageId: String?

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
        if self.messageId != nil {
            map["MessageId"] = self.messageId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MessageId"] as? String {
            self.messageId = value
        }
    }
}

public class QueryMessageResponseBody : Tea.TeaModel {
    public class NumberDetail : Tea.TeaModel {
        public var carrier: String?

        public var country: String?

        public var region: String?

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
            if self.carrier != nil {
                map["Carrier"] = self.carrier!
            }
            if self.country != nil {
                map["Country"] = self.country!
            }
            if self.region != nil {
                map["Region"] = self.region!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Carrier"] as? String {
                self.carrier = value
            }
            if let value = dict["Country"] as? String {
                self.country = value
            }
            if let value = dict["Region"] as? String {
                self.region = value
            }
        }
    }
    public var errorCode: String?

    public var errorDescription: String?

    public var message: String?

    public var messageId: String?

    public var numberDetail: QueryMessageResponseBody.NumberDetail?

    public var receiveDate: String?

    public var requestId: String?

    public var responseCode: String?

    public var responseDescription: String?

    public var sendDate: String?

    public var status: String?

    public var to: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.numberDetail?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.errorCode != nil {
            map["ErrorCode"] = self.errorCode!
        }
        if self.errorDescription != nil {
            map["ErrorDescription"] = self.errorDescription!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.messageId != nil {
            map["MessageId"] = self.messageId!
        }
        if self.numberDetail != nil {
            map["NumberDetail"] = self.numberDetail?.toMap()
        }
        if self.receiveDate != nil {
            map["ReceiveDate"] = self.receiveDate!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.responseCode != nil {
            map["ResponseCode"] = self.responseCode!
        }
        if self.responseDescription != nil {
            map["ResponseDescription"] = self.responseDescription!
        }
        if self.sendDate != nil {
            map["SendDate"] = self.sendDate!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.to != nil {
            map["To"] = self.to!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ErrorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["ErrorDescription"] as? String {
            self.errorDescription = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["MessageId"] as? String {
            self.messageId = value
        }
        if let value = dict["NumberDetail"] as? [String: Any?] {
            var model = QueryMessageResponseBody.NumberDetail()
            model.fromMap(value)
            self.numberDetail = model
        }
        if let value = dict["ReceiveDate"] as? String {
            self.receiveDate = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResponseCode"] as? String {
            self.responseCode = value
        }
        if let value = dict["ResponseDescription"] as? String {
            self.responseDescription = value
        }
        if let value = dict["SendDate"] as? String {
            self.sendDate = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["To"] as? String {
            self.to = value
        }
    }
}

public class QueryMessageResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryMessageResponseBody?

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
            var model = QueryMessageResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SendMessageToGlobeRequest : Tea.TeaModel {
    public var channelId: String?

    public var from: String?

    public var message: String?

    public var taskId: String?

    public var to: String?

    public var type: String?

    public var validityPeriod: Int64?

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
        if self.channelId != nil {
            map["ChannelId"] = self.channelId!
        }
        if self.from != nil {
            map["From"] = self.from!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.to != nil {
            map["To"] = self.to!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.validityPeriod != nil {
            map["ValidityPeriod"] = self.validityPeriod!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ChannelId"] as? String {
            self.channelId = value
        }
        if let value = dict["From"] as? String {
            self.from = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["To"] as? String {
            self.to = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["ValidityPeriod"] as? Int64 {
            self.validityPeriod = value
        }
    }
}

public class SendMessageToGlobeResponseBody : Tea.TeaModel {
    public class NumberDetail : Tea.TeaModel {
        public var carrier: String?

        public var country: String?

        public var region: String?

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
            if self.carrier != nil {
                map["Carrier"] = self.carrier!
            }
            if self.country != nil {
                map["Country"] = self.country!
            }
            if self.region != nil {
                map["Region"] = self.region!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Carrier"] as? String {
                self.carrier = value
            }
            if let value = dict["Country"] as? String {
                self.country = value
            }
            if let value = dict["Region"] as? String {
                self.region = value
            }
        }
    }
    public var from: String?

    public var messageId: String?

    public var numberDetail: SendMessageToGlobeResponseBody.NumberDetail?

    public var requestId: String?

    public var responseCode: String?

    public var responseDescription: String?

    public var segments: String?

    public var to: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.numberDetail?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.from != nil {
            map["From"] = self.from!
        }
        if self.messageId != nil {
            map["MessageId"] = self.messageId!
        }
        if self.numberDetail != nil {
            map["NumberDetail"] = self.numberDetail?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.responseCode != nil {
            map["ResponseCode"] = self.responseCode!
        }
        if self.responseDescription != nil {
            map["ResponseDescription"] = self.responseDescription!
        }
        if self.segments != nil {
            map["Segments"] = self.segments!
        }
        if self.to != nil {
            map["To"] = self.to!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["From"] as? String {
            self.from = value
        }
        if let value = dict["MessageId"] as? String {
            self.messageId = value
        }
        if let value = dict["NumberDetail"] as? [String: Any?] {
            var model = SendMessageToGlobeResponseBody.NumberDetail()
            model.fromMap(value)
            self.numberDetail = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResponseCode"] as? String {
            self.responseCode = value
        }
        if let value = dict["ResponseDescription"] as? String {
            self.responseDescription = value
        }
        if let value = dict["Segments"] as? String {
            self.segments = value
        }
        if let value = dict["To"] as? String {
            self.to = value
        }
    }
}

public class SendMessageToGlobeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SendMessageToGlobeResponseBody?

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
            var model = SendMessageToGlobeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SendMessageWithTemplateRequest : Tea.TeaModel {
    public var channelId: String?

    public var from: String?

    public var smsUpExtendCode: String?

    public var templateCode: String?

    public var templateParam: String?

    public var to: String?

    public var validityPeriod: Int64?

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
        if self.channelId != nil {
            map["ChannelId"] = self.channelId!
        }
        if self.from != nil {
            map["From"] = self.from!
        }
        if self.smsUpExtendCode != nil {
            map["SmsUpExtendCode"] = self.smsUpExtendCode!
        }
        if self.templateCode != nil {
            map["TemplateCode"] = self.templateCode!
        }
        if self.templateParam != nil {
            map["TemplateParam"] = self.templateParam!
        }
        if self.to != nil {
            map["To"] = self.to!
        }
        if self.validityPeriod != nil {
            map["ValidityPeriod"] = self.validityPeriod!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ChannelId"] as? String {
            self.channelId = value
        }
        if let value = dict["From"] as? String {
            self.from = value
        }
        if let value = dict["SmsUpExtendCode"] as? String {
            self.smsUpExtendCode = value
        }
        if let value = dict["TemplateCode"] as? String {
            self.templateCode = value
        }
        if let value = dict["TemplateParam"] as? String {
            self.templateParam = value
        }
        if let value = dict["To"] as? String {
            self.to = value
        }
        if let value = dict["ValidityPeriod"] as? Int64 {
            self.validityPeriod = value
        }
    }
}

public class SendMessageWithTemplateResponseBody : Tea.TeaModel {
    public class NumberDetail : Tea.TeaModel {
        public var carrier: String?

        public var country: String?

        public var region: String?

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
            if self.carrier != nil {
                map["Carrier"] = self.carrier!
            }
            if self.country != nil {
                map["Country"] = self.country!
            }
            if self.region != nil {
                map["Region"] = self.region!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Carrier"] as? String {
                self.carrier = value
            }
            if let value = dict["Country"] as? String {
                self.country = value
            }
            if let value = dict["Region"] as? String {
                self.region = value
            }
        }
    }
    public var messageId: String?

    public var numberDetail: SendMessageWithTemplateResponseBody.NumberDetail?

    public var requestId: String?

    public var responseCode: String?

    public var responseDescription: String?

    public var segments: String?

    public var to: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.numberDetail?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.messageId != nil {
            map["MessageId"] = self.messageId!
        }
        if self.numberDetail != nil {
            map["NumberDetail"] = self.numberDetail?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.responseCode != nil {
            map["ResponseCode"] = self.responseCode!
        }
        if self.responseDescription != nil {
            map["ResponseDescription"] = self.responseDescription!
        }
        if self.segments != nil {
            map["Segments"] = self.segments!
        }
        if self.to != nil {
            map["To"] = self.to!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MessageId"] as? String {
            self.messageId = value
        }
        if let value = dict["NumberDetail"] as? [String: Any?] {
            var model = SendMessageWithTemplateResponseBody.NumberDetail()
            model.fromMap(value)
            self.numberDetail = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResponseCode"] as? String {
            self.responseCode = value
        }
        if let value = dict["ResponseDescription"] as? String {
            self.responseDescription = value
        }
        if let value = dict["Segments"] as? String {
            self.segments = value
        }
        if let value = dict["To"] as? String {
            self.to = value
        }
    }
}

public class SendMessageWithTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SendMessageWithTemplateResponseBody?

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
            var model = SendMessageWithTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SendRcsMessageRequest : Tea.TeaModel {
    public class Content : Tea.TeaModel {
        public class Media : Tea.TeaModel {
            public class ContentInfo : Tea.TeaModel {
                public var fileUrl: String?

                public var thumbnailUrl: String?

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
                    if self.fileUrl != nil {
                        map["FileUrl"] = self.fileUrl!
                    }
                    if self.thumbnailUrl != nil {
                        map["ThumbnailUrl"] = self.thumbnailUrl!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["FileUrl"] as? String {
                        self.fileUrl = value
                    }
                    if let value = dict["ThumbnailUrl"] as? String {
                        self.thumbnailUrl = value
                    }
                }
            }
            public var contentInfo: SendRcsMessageRequest.Content.Media.ContentInfo?

            public var height: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.contentInfo?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.contentInfo != nil {
                    map["ContentInfo"] = self.contentInfo?.toMap()
                }
                if self.height != nil {
                    map["Height"] = self.height!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ContentInfo"] as? [String: Any?] {
                    var model = SendRcsMessageRequest.Content.Media.ContentInfo()
                    model.fromMap(value)
                    self.contentInfo = model
                }
                if let value = dict["Height"] as? String {
                    self.height = value
                }
            }
        }
        public class RichCard : Tea.TeaModel {
            public class CarouselCard : Tea.TeaModel {
                public class CardContents : Tea.TeaModel {
                    public class Media : Tea.TeaModel {
                        public class ContentInfo : Tea.TeaModel {
                            public var fileUrl: String?

                            public var thumbnailUrl: String?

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
                                if self.fileUrl != nil {
                                    map["FileUrl"] = self.fileUrl!
                                }
                                if self.thumbnailUrl != nil {
                                    map["ThumbnailUrl"] = self.thumbnailUrl!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["FileUrl"] as? String {
                                    self.fileUrl = value
                                }
                                if let value = dict["ThumbnailUrl"] as? String {
                                    self.thumbnailUrl = value
                                }
                            }
                        }
                        public var contentInfo: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Media.ContentInfo?

                        public var height: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                            try self.contentInfo?.validate()
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.contentInfo != nil {
                                map["ContentInfo"] = self.contentInfo?.toMap()
                            }
                            if self.height != nil {
                                map["Height"] = self.height!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ContentInfo"] as? [String: Any?] {
                                var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Media.ContentInfo()
                                model.fromMap(value)
                                self.contentInfo = model
                            }
                            if let value = dict["Height"] as? String {
                                self.height = value
                            }
                        }
                    }
                    public class Suggestions : Tea.TeaModel {
                        public class Action : Tea.TeaModel {
                            public class CreateCalendarEventAction : Tea.TeaModel {
                                public var description_: String?

                                public var endTime: Int64?

                                public var startTime: Int64?

                                public var title: String?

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
                                    if self.endTime != nil {
                                        map["EndTime"] = self.endTime!
                                    }
                                    if self.startTime != nil {
                                        map["StartTime"] = self.startTime!
                                    }
                                    if self.title != nil {
                                        map["Title"] = self.title!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["Description"] as? String {
                                        self.description_ = value
                                    }
                                    if let value = dict["EndTime"] as? Int64 {
                                        self.endTime = value
                                    }
                                    if let value = dict["StartTime"] as? Int64 {
                                        self.startTime = value
                                    }
                                    if let value = dict["Title"] as? String {
                                        self.title = value
                                    }
                                }
                            }
                            public class DialAction : Tea.TeaModel {
                                public var phoneNumber: String?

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
                                    if self.phoneNumber != nil {
                                        map["PhoneNumber"] = self.phoneNumber!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["PhoneNumber"] as? String {
                                        self.phoneNumber = value
                                    }
                                }
                            }
                            public class OpenUrlAction : Tea.TeaModel {
                                public var application: String?

                                public var description_: String?

                                public var url: String?

                                public var webviewViewMode: String?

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
                                    if self.application != nil {
                                        map["Application"] = self.application!
                                    }
                                    if self.description_ != nil {
                                        map["Description"] = self.description_!
                                    }
                                    if self.url != nil {
                                        map["Url"] = self.url!
                                    }
                                    if self.webviewViewMode != nil {
                                        map["WebviewViewMode"] = self.webviewViewMode!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["Application"] as? String {
                                        self.application = value
                                    }
                                    if let value = dict["Description"] as? String {
                                        self.description_ = value
                                    }
                                    if let value = dict["Url"] as? String {
                                        self.url = value
                                    }
                                    if let value = dict["WebviewViewMode"] as? String {
                                        self.webviewViewMode = value
                                    }
                                }
                            }
                            public class ViewLocationAction : Tea.TeaModel {
                                public class LatLong : Tea.TeaModel {
                                    public var latitude: Double?

                                    public var longitude: Double?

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
                                        if self.latitude != nil {
                                            map["Latitude"] = self.latitude!
                                        }
                                        if self.longitude != nil {
                                            map["Longitude"] = self.longitude!
                                        }
                                        return map
                                    }

                                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                        guard let dict else { return }
                                        if let value = dict["Latitude"] as? Double {
                                            self.latitude = value
                                        }
                                        if let value = dict["Longitude"] as? Double {
                                            self.longitude = value
                                        }
                                    }
                                }
                                public var label: String?

                                public var latLong: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.ViewLocationAction.LatLong?

                                public var query: String?

                                public override init() {
                                    super.init()
                                }

                                public init(_ dict: [String: Any]) {
                                    super.init()
                                    self.fromMap(dict)
                                }

                                public override func validate() throws -> Void {
                                    try self.latLong?.validate()
                                }

                                public override func toMap() -> [String : Any] {
                                    var map = super.toMap()
                                    if self.label != nil {
                                        map["Label"] = self.label!
                                    }
                                    if self.latLong != nil {
                                        map["LatLong"] = self.latLong?.toMap()
                                    }
                                    if self.query != nil {
                                        map["Query"] = self.query!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["Label"] as? String {
                                        self.label = value
                                    }
                                    if let value = dict["LatLong"] as? [String: Any?] {
                                        var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.ViewLocationAction.LatLong()
                                        model.fromMap(value)
                                        self.latLong = model
                                    }
                                    if let value = dict["Query"] as? String {
                                        self.query = value
                                    }
                                }
                            }
                            public var createCalendarEventAction: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.CreateCalendarEventAction?

                            public var dialAction: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.DialAction?

                            public var fallbackUrl: String?

                            public var openUrlAction: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.OpenUrlAction?

                            public var postbackData: String?

                            public var shareLocationAction: [String: Any]?

                            public var text: String?

                            public var viewLocationAction: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.ViewLocationAction?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                                try self.createCalendarEventAction?.validate()
                                try self.dialAction?.validate()
                                try self.openUrlAction?.validate()
                                try self.viewLocationAction?.validate()
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.createCalendarEventAction != nil {
                                    map["CreateCalendarEventAction"] = self.createCalendarEventAction?.toMap()
                                }
                                if self.dialAction != nil {
                                    map["DialAction"] = self.dialAction?.toMap()
                                }
                                if self.fallbackUrl != nil {
                                    map["FallbackUrl"] = self.fallbackUrl!
                                }
                                if self.openUrlAction != nil {
                                    map["OpenUrlAction"] = self.openUrlAction?.toMap()
                                }
                                if self.postbackData != nil {
                                    map["PostbackData"] = self.postbackData!
                                }
                                if self.shareLocationAction != nil {
                                    map["ShareLocationAction"] = self.shareLocationAction!
                                }
                                if self.text != nil {
                                    map["Text"] = self.text!
                                }
                                if self.viewLocationAction != nil {
                                    map["ViewLocationAction"] = self.viewLocationAction?.toMap()
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["CreateCalendarEventAction"] as? [String: Any?] {
                                    var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.CreateCalendarEventAction()
                                    model.fromMap(value)
                                    self.createCalendarEventAction = model
                                }
                                if let value = dict["DialAction"] as? [String: Any?] {
                                    var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.DialAction()
                                    model.fromMap(value)
                                    self.dialAction = model
                                }
                                if let value = dict["FallbackUrl"] as? String {
                                    self.fallbackUrl = value
                                }
                                if let value = dict["OpenUrlAction"] as? [String: Any?] {
                                    var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.OpenUrlAction()
                                    model.fromMap(value)
                                    self.openUrlAction = model
                                }
                                if let value = dict["PostbackData"] as? String {
                                    self.postbackData = value
                                }
                                if let value = dict["ShareLocationAction"] as? [String: Any] {
                                    self.shareLocationAction = value
                                }
                                if let value = dict["Text"] as? String {
                                    self.text = value
                                }
                                if let value = dict["ViewLocationAction"] as? [String: Any?] {
                                    var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action.ViewLocationAction()
                                    model.fromMap(value)
                                    self.viewLocationAction = model
                                }
                            }
                        }
                        public class Reply : Tea.TeaModel {
                            public var postbackData: String?

                            public var text: String?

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
                                if self.postbackData != nil {
                                    map["PostbackData"] = self.postbackData!
                                }
                                if self.text != nil {
                                    map["Text"] = self.text!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["PostbackData"] as? String {
                                    self.postbackData = value
                                }
                                if let value = dict["Text"] as? String {
                                    self.text = value
                                }
                            }
                        }
                        public var action: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action?

                        public var reply: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Reply?

                        public var suggestionDisplay: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                            try self.action?.validate()
                            try self.reply?.validate()
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.action != nil {
                                map["Action"] = self.action?.toMap()
                            }
                            if self.reply != nil {
                                map["Reply"] = self.reply?.toMap()
                            }
                            if self.suggestionDisplay != nil {
                                map["SuggestionDisplay"] = self.suggestionDisplay!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Action"] as? [String: Any?] {
                                var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Action()
                                model.fromMap(value)
                                self.action = model
                            }
                            if let value = dict["Reply"] as? [String: Any?] {
                                var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions.Reply()
                                model.fromMap(value)
                                self.reply = model
                            }
                            if let value = dict["SuggestionDisplay"] as? String {
                                self.suggestionDisplay = value
                            }
                        }
                    }
                    public var description_: String?

                    public var media: SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Media?

                    public var suggestions: [SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions]?

                    public var title: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.media?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.description_ != nil {
                            map["Description"] = self.description_!
                        }
                        if self.media != nil {
                            map["Media"] = self.media?.toMap()
                        }
                        if self.suggestions != nil {
                            var tmp : [Any] = []
                            for k in self.suggestions! {
                                tmp.append(k.toMap())
                            }
                            map["Suggestions"] = tmp
                        }
                        if self.title != nil {
                            map["Title"] = self.title!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Description"] as? String {
                            self.description_ = value
                        }
                        if let value = dict["Media"] as? [String: Any?] {
                            var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Media()
                            model.fromMap(value)
                            self.media = model
                        }
                        if let value = dict["Suggestions"] as? [Any?] {
                            var tmp : [SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions] = []
                            for v in value {
                                if v != nil {
                                    var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents.Suggestions()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.suggestions = tmp
                        }
                        if let value = dict["Title"] as? String {
                            self.title = value
                        }
                    }
                }
                public var cardContents: [SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents]?

                public var cardWidth: String?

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
                    if self.cardContents != nil {
                        var tmp : [Any] = []
                        for k in self.cardContents! {
                            tmp.append(k.toMap())
                        }
                        map["CardContents"] = tmp
                    }
                    if self.cardWidth != nil {
                        map["CardWidth"] = self.cardWidth!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CardContents"] as? [Any?] {
                        var tmp : [SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents] = []
                        for v in value {
                            if v != nil {
                                var model = SendRcsMessageRequest.Content.RichCard.CarouselCard.CardContents()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.cardContents = tmp
                    }
                    if let value = dict["CardWidth"] as? String {
                        self.cardWidth = value
                    }
                }
            }
            public class StandaloneCard : Tea.TeaModel {
                public class CardContent : Tea.TeaModel {
                    public class Media : Tea.TeaModel {
                        public class ContentInfo : Tea.TeaModel {
                            public var fileUrl: String?

                            public var thumbnailUrl: String?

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
                                if self.fileUrl != nil {
                                    map["FileUrl"] = self.fileUrl!
                                }
                                if self.thumbnailUrl != nil {
                                    map["ThumbnailUrl"] = self.thumbnailUrl!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["FileUrl"] as? String {
                                    self.fileUrl = value
                                }
                                if let value = dict["ThumbnailUrl"] as? String {
                                    self.thumbnailUrl = value
                                }
                            }
                        }
                        public var contentInfo: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Media.ContentInfo?

                        public var height: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                            try self.contentInfo?.validate()
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.contentInfo != nil {
                                map["ContentInfo"] = self.contentInfo?.toMap()
                            }
                            if self.height != nil {
                                map["Height"] = self.height!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ContentInfo"] as? [String: Any?] {
                                var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Media.ContentInfo()
                                model.fromMap(value)
                                self.contentInfo = model
                            }
                            if let value = dict["Height"] as? String {
                                self.height = value
                            }
                        }
                    }
                    public class Suggestions : Tea.TeaModel {
                        public class Action : Tea.TeaModel {
                            public class CreateCalendarEventAction : Tea.TeaModel {
                                public var description_: String?

                                public var endTime: Int64?

                                public var startTime: Int64?

                                public var title: String?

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
                                    if self.endTime != nil {
                                        map["EndTime"] = self.endTime!
                                    }
                                    if self.startTime != nil {
                                        map["StartTime"] = self.startTime!
                                    }
                                    if self.title != nil {
                                        map["Title"] = self.title!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["Description"] as? String {
                                        self.description_ = value
                                    }
                                    if let value = dict["EndTime"] as? Int64 {
                                        self.endTime = value
                                    }
                                    if let value = dict["StartTime"] as? Int64 {
                                        self.startTime = value
                                    }
                                    if let value = dict["Title"] as? String {
                                        self.title = value
                                    }
                                }
                            }
                            public class DialAction : Tea.TeaModel {
                                public var phoneNumber: String?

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
                                    if self.phoneNumber != nil {
                                        map["PhoneNumber"] = self.phoneNumber!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["PhoneNumber"] as? String {
                                        self.phoneNumber = value
                                    }
                                }
                            }
                            public class OpenUrlAction : Tea.TeaModel {
                                public var application: String?

                                public var description_: String?

                                public var url: String?

                                public var webviewViewMode: String?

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
                                    if self.application != nil {
                                        map["Application"] = self.application!
                                    }
                                    if self.description_ != nil {
                                        map["Description"] = self.description_!
                                    }
                                    if self.url != nil {
                                        map["Url"] = self.url!
                                    }
                                    if self.webviewViewMode != nil {
                                        map["WebviewViewMode"] = self.webviewViewMode!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["Application"] as? String {
                                        self.application = value
                                    }
                                    if let value = dict["Description"] as? String {
                                        self.description_ = value
                                    }
                                    if let value = dict["Url"] as? String {
                                        self.url = value
                                    }
                                    if let value = dict["WebviewViewMode"] as? String {
                                        self.webviewViewMode = value
                                    }
                                }
                            }
                            public class ViewLocationAction : Tea.TeaModel {
                                public class LatLong : Tea.TeaModel {
                                    public var latitude: Double?

                                    public var longitude: Double?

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
                                        if self.latitude != nil {
                                            map["Latitude"] = self.latitude!
                                        }
                                        if self.longitude != nil {
                                            map["Longitude"] = self.longitude!
                                        }
                                        return map
                                    }

                                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                        guard let dict else { return }
                                        if let value = dict["Latitude"] as? Double {
                                            self.latitude = value
                                        }
                                        if let value = dict["Longitude"] as? Double {
                                            self.longitude = value
                                        }
                                    }
                                }
                                public var label: String?

                                public var latLong: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.ViewLocationAction.LatLong?

                                public var query: String?

                                public override init() {
                                    super.init()
                                }

                                public init(_ dict: [String: Any]) {
                                    super.init()
                                    self.fromMap(dict)
                                }

                                public override func validate() throws -> Void {
                                    try self.latLong?.validate()
                                }

                                public override func toMap() -> [String : Any] {
                                    var map = super.toMap()
                                    if self.label != nil {
                                        map["Label"] = self.label!
                                    }
                                    if self.latLong != nil {
                                        map["LatLong"] = self.latLong?.toMap()
                                    }
                                    if self.query != nil {
                                        map["Query"] = self.query!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["Label"] as? String {
                                        self.label = value
                                    }
                                    if let value = dict["LatLong"] as? [String: Any?] {
                                        var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.ViewLocationAction.LatLong()
                                        model.fromMap(value)
                                        self.latLong = model
                                    }
                                    if let value = dict["Query"] as? String {
                                        self.query = value
                                    }
                                }
                            }
                            public var createCalendarEventAction: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.CreateCalendarEventAction?

                            public var dialAction: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.DialAction?

                            public var fallbackUrl: String?

                            public var openUrlAction: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.OpenUrlAction?

                            public var postbackData: String?

                            public var shareLocationAction: [String: Any]?

                            public var text: String?

                            public var viewLocationAction: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.ViewLocationAction?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                                try self.createCalendarEventAction?.validate()
                                try self.dialAction?.validate()
                                try self.openUrlAction?.validate()
                                try self.viewLocationAction?.validate()
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.createCalendarEventAction != nil {
                                    map["CreateCalendarEventAction"] = self.createCalendarEventAction?.toMap()
                                }
                                if self.dialAction != nil {
                                    map["DialAction"] = self.dialAction?.toMap()
                                }
                                if self.fallbackUrl != nil {
                                    map["FallbackUrl"] = self.fallbackUrl!
                                }
                                if self.openUrlAction != nil {
                                    map["OpenUrlAction"] = self.openUrlAction?.toMap()
                                }
                                if self.postbackData != nil {
                                    map["PostbackData"] = self.postbackData!
                                }
                                if self.shareLocationAction != nil {
                                    map["ShareLocationAction"] = self.shareLocationAction!
                                }
                                if self.text != nil {
                                    map["Text"] = self.text!
                                }
                                if self.viewLocationAction != nil {
                                    map["ViewLocationAction"] = self.viewLocationAction?.toMap()
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["CreateCalendarEventAction"] as? [String: Any?] {
                                    var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.CreateCalendarEventAction()
                                    model.fromMap(value)
                                    self.createCalendarEventAction = model
                                }
                                if let value = dict["DialAction"] as? [String: Any?] {
                                    var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.DialAction()
                                    model.fromMap(value)
                                    self.dialAction = model
                                }
                                if let value = dict["FallbackUrl"] as? String {
                                    self.fallbackUrl = value
                                }
                                if let value = dict["OpenUrlAction"] as? [String: Any?] {
                                    var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.OpenUrlAction()
                                    model.fromMap(value)
                                    self.openUrlAction = model
                                }
                                if let value = dict["PostbackData"] as? String {
                                    self.postbackData = value
                                }
                                if let value = dict["ShareLocationAction"] as? [String: Any] {
                                    self.shareLocationAction = value
                                }
                                if let value = dict["Text"] as? String {
                                    self.text = value
                                }
                                if let value = dict["ViewLocationAction"] as? [String: Any?] {
                                    var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action.ViewLocationAction()
                                    model.fromMap(value)
                                    self.viewLocationAction = model
                                }
                            }
                        }
                        public class Reply : Tea.TeaModel {
                            public var postbackData: String?

                            public var text: String?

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
                                if self.postbackData != nil {
                                    map["PostbackData"] = self.postbackData!
                                }
                                if self.text != nil {
                                    map["Text"] = self.text!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["PostbackData"] as? String {
                                    self.postbackData = value
                                }
                                if let value = dict["Text"] as? String {
                                    self.text = value
                                }
                            }
                        }
                        public var action: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action?

                        public var reply: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Reply?

                        public var suggestionDisplay: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                            try self.action?.validate()
                            try self.reply?.validate()
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.action != nil {
                                map["Action"] = self.action?.toMap()
                            }
                            if self.reply != nil {
                                map["Reply"] = self.reply?.toMap()
                            }
                            if self.suggestionDisplay != nil {
                                map["SuggestionDisplay"] = self.suggestionDisplay!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Action"] as? [String: Any?] {
                                var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Action()
                                model.fromMap(value)
                                self.action = model
                            }
                            if let value = dict["Reply"] as? [String: Any?] {
                                var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions.Reply()
                                model.fromMap(value)
                                self.reply = model
                            }
                            if let value = dict["SuggestionDisplay"] as? String {
                                self.suggestionDisplay = value
                            }
                        }
                    }
                    public var description_: String?

                    public var media: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Media?

                    public var suggestions: [SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions]?

                    public var title: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.media?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.description_ != nil {
                            map["Description"] = self.description_!
                        }
                        if self.media != nil {
                            map["Media"] = self.media?.toMap()
                        }
                        if self.suggestions != nil {
                            var tmp : [Any] = []
                            for k in self.suggestions! {
                                tmp.append(k.toMap())
                            }
                            map["Suggestions"] = tmp
                        }
                        if self.title != nil {
                            map["Title"] = self.title!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Description"] as? String {
                            self.description_ = value
                        }
                        if let value = dict["Media"] as? [String: Any?] {
                            var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Media()
                            model.fromMap(value)
                            self.media = model
                        }
                        if let value = dict["Suggestions"] as? [Any?] {
                            var tmp : [SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions] = []
                            for v in value {
                                if v != nil {
                                    var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent.Suggestions()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.suggestions = tmp
                        }
                        if let value = dict["Title"] as? String {
                            self.title = value
                        }
                    }
                }
                public var cardContent: SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent?

                public var cardOrientation: String?

                public var thumbnailImageAlignment: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.cardContent?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.cardContent != nil {
                        map["CardContent"] = self.cardContent?.toMap()
                    }
                    if self.cardOrientation != nil {
                        map["CardOrientation"] = self.cardOrientation!
                    }
                    if self.thumbnailImageAlignment != nil {
                        map["ThumbnailImageAlignment"] = self.thumbnailImageAlignment!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CardContent"] as? [String: Any?] {
                        var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard.CardContent()
                        model.fromMap(value)
                        self.cardContent = model
                    }
                    if let value = dict["CardOrientation"] as? String {
                        self.cardOrientation = value
                    }
                    if let value = dict["ThumbnailImageAlignment"] as? String {
                        self.thumbnailImageAlignment = value
                    }
                }
            }
            public var carouselCard: SendRcsMessageRequest.Content.RichCard.CarouselCard?

            public var standaloneCard: SendRcsMessageRequest.Content.RichCard.StandaloneCard?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.carouselCard?.validate()
                try self.standaloneCard?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.carouselCard != nil {
                    map["CarouselCard"] = self.carouselCard?.toMap()
                }
                if self.standaloneCard != nil {
                    map["StandaloneCard"] = self.standaloneCard?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CarouselCard"] as? [String: Any?] {
                    var model = SendRcsMessageRequest.Content.RichCard.CarouselCard()
                    model.fromMap(value)
                    self.carouselCard = model
                }
                if let value = dict["StandaloneCard"] as? [String: Any?] {
                    var model = SendRcsMessageRequest.Content.RichCard.StandaloneCard()
                    model.fromMap(value)
                    self.standaloneCard = model
                }
            }
        }
        public class Suggestions : Tea.TeaModel {
            public class Action : Tea.TeaModel {
                public class CreateCalendarEventAction : Tea.TeaModel {
                    public var description_: String?

                    public var endTime: Int64?

                    public var startTime: Int64?

                    public var title: String?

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
                        if self.endTime != nil {
                            map["EndTime"] = self.endTime!
                        }
                        if self.startTime != nil {
                            map["StartTime"] = self.startTime!
                        }
                        if self.title != nil {
                            map["Title"] = self.title!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Description"] as? String {
                            self.description_ = value
                        }
                        if let value = dict["EndTime"] as? Int64 {
                            self.endTime = value
                        }
                        if let value = dict["StartTime"] as? Int64 {
                            self.startTime = value
                        }
                        if let value = dict["Title"] as? String {
                            self.title = value
                        }
                    }
                }
                public class DialAction : Tea.TeaModel {
                    public var phoneNumber: String?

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
                        if self.phoneNumber != nil {
                            map["PhoneNumber"] = self.phoneNumber!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["PhoneNumber"] as? String {
                            self.phoneNumber = value
                        }
                    }
                }
                public class OpenUrlAction : Tea.TeaModel {
                    public var application: String?

                    public var description_: String?

                    public var url: String?

                    public var webviewViewMode: String?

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
                        if self.application != nil {
                            map["Application"] = self.application!
                        }
                        if self.description_ != nil {
                            map["Description"] = self.description_!
                        }
                        if self.url != nil {
                            map["Url"] = self.url!
                        }
                        if self.webviewViewMode != nil {
                            map["WebviewViewMode"] = self.webviewViewMode!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Application"] as? String {
                            self.application = value
                        }
                        if let value = dict["Description"] as? String {
                            self.description_ = value
                        }
                        if let value = dict["Url"] as? String {
                            self.url = value
                        }
                        if let value = dict["WebviewViewMode"] as? String {
                            self.webviewViewMode = value
                        }
                    }
                }
                public class ViewLocationAction : Tea.TeaModel {
                    public class LatLong : Tea.TeaModel {
                        public var latitude: Double?

                        public var longitude: Double?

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
                            if self.latitude != nil {
                                map["Latitude"] = self.latitude!
                            }
                            if self.longitude != nil {
                                map["Longitude"] = self.longitude!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Latitude"] as? Double {
                                self.latitude = value
                            }
                            if let value = dict["Longitude"] as? Double {
                                self.longitude = value
                            }
                        }
                    }
                    public var label: String?

                    public var latLong: SendRcsMessageRequest.Content.Suggestions.Action.ViewLocationAction.LatLong?

                    public var query: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.latLong?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.label != nil {
                            map["Label"] = self.label!
                        }
                        if self.latLong != nil {
                            map["LatLong"] = self.latLong?.toMap()
                        }
                        if self.query != nil {
                            map["Query"] = self.query!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Label"] as? String {
                            self.label = value
                        }
                        if let value = dict["LatLong"] as? [String: Any?] {
                            var model = SendRcsMessageRequest.Content.Suggestions.Action.ViewLocationAction.LatLong()
                            model.fromMap(value)
                            self.latLong = model
                        }
                        if let value = dict["Query"] as? String {
                            self.query = value
                        }
                    }
                }
                public var createCalendarEventAction: SendRcsMessageRequest.Content.Suggestions.Action.CreateCalendarEventAction?

                public var dialAction: SendRcsMessageRequest.Content.Suggestions.Action.DialAction?

                public var fallbackUrl: String?

                public var openUrlAction: SendRcsMessageRequest.Content.Suggestions.Action.OpenUrlAction?

                public var postbackData: String?

                public var shareLocationAction: [String: Any]?

                public var text: String?

                public var viewLocationAction: SendRcsMessageRequest.Content.Suggestions.Action.ViewLocationAction?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.createCalendarEventAction?.validate()
                    try self.dialAction?.validate()
                    try self.openUrlAction?.validate()
                    try self.viewLocationAction?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.createCalendarEventAction != nil {
                        map["CreateCalendarEventAction"] = self.createCalendarEventAction?.toMap()
                    }
                    if self.dialAction != nil {
                        map["DialAction"] = self.dialAction?.toMap()
                    }
                    if self.fallbackUrl != nil {
                        map["FallbackUrl"] = self.fallbackUrl!
                    }
                    if self.openUrlAction != nil {
                        map["OpenUrlAction"] = self.openUrlAction?.toMap()
                    }
                    if self.postbackData != nil {
                        map["PostbackData"] = self.postbackData!
                    }
                    if self.shareLocationAction != nil {
                        map["ShareLocationAction"] = self.shareLocationAction!
                    }
                    if self.text != nil {
                        map["Text"] = self.text!
                    }
                    if self.viewLocationAction != nil {
                        map["ViewLocationAction"] = self.viewLocationAction?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CreateCalendarEventAction"] as? [String: Any?] {
                        var model = SendRcsMessageRequest.Content.Suggestions.Action.CreateCalendarEventAction()
                        model.fromMap(value)
                        self.createCalendarEventAction = model
                    }
                    if let value = dict["DialAction"] as? [String: Any?] {
                        var model = SendRcsMessageRequest.Content.Suggestions.Action.DialAction()
                        model.fromMap(value)
                        self.dialAction = model
                    }
                    if let value = dict["FallbackUrl"] as? String {
                        self.fallbackUrl = value
                    }
                    if let value = dict["OpenUrlAction"] as? [String: Any?] {
                        var model = SendRcsMessageRequest.Content.Suggestions.Action.OpenUrlAction()
                        model.fromMap(value)
                        self.openUrlAction = model
                    }
                    if let value = dict["PostbackData"] as? String {
                        self.postbackData = value
                    }
                    if let value = dict["ShareLocationAction"] as? [String: Any] {
                        self.shareLocationAction = value
                    }
                    if let value = dict["Text"] as? String {
                        self.text = value
                    }
                    if let value = dict["ViewLocationAction"] as? [String: Any?] {
                        var model = SendRcsMessageRequest.Content.Suggestions.Action.ViewLocationAction()
                        model.fromMap(value)
                        self.viewLocationAction = model
                    }
                }
            }
            public class Reply : Tea.TeaModel {
                public var postbackData: String?

                public var text: String?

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
                    if self.postbackData != nil {
                        map["PostbackData"] = self.postbackData!
                    }
                    if self.text != nil {
                        map["Text"] = self.text!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["PostbackData"] as? String {
                        self.postbackData = value
                    }
                    if let value = dict["Text"] as? String {
                        self.text = value
                    }
                }
            }
            public var action: SendRcsMessageRequest.Content.Suggestions.Action?

            public var reply: SendRcsMessageRequest.Content.Suggestions.Reply?

            public var suggestionDisplay: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.action?.validate()
                try self.reply?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.action != nil {
                    map["Action"] = self.action?.toMap()
                }
                if self.reply != nil {
                    map["Reply"] = self.reply?.toMap()
                }
                if self.suggestionDisplay != nil {
                    map["SuggestionDisplay"] = self.suggestionDisplay!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Action"] as? [String: Any?] {
                    var model = SendRcsMessageRequest.Content.Suggestions.Action()
                    model.fromMap(value)
                    self.action = model
                }
                if let value = dict["Reply"] as? [String: Any?] {
                    var model = SendRcsMessageRequest.Content.Suggestions.Reply()
                    model.fromMap(value)
                    self.reply = model
                }
                if let value = dict["SuggestionDisplay"] as? String {
                    self.suggestionDisplay = value
                }
            }
        }
        public var media: SendRcsMessageRequest.Content.Media?

        public var richCard: SendRcsMessageRequest.Content.RichCard?

        public var suggestions: [SendRcsMessageRequest.Content.Suggestions]?

        public var text: String?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.media?.validate()
            try self.richCard?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.media != nil {
                map["Media"] = self.media?.toMap()
            }
            if self.richCard != nil {
                map["RichCard"] = self.richCard?.toMap()
            }
            if self.suggestions != nil {
                var tmp : [Any] = []
                for k in self.suggestions! {
                    tmp.append(k.toMap())
                }
                map["Suggestions"] = tmp
            }
            if self.text != nil {
                map["Text"] = self.text!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Media"] as? [String: Any?] {
                var model = SendRcsMessageRequest.Content.Media()
                model.fromMap(value)
                self.media = model
            }
            if let value = dict["RichCard"] as? [String: Any?] {
                var model = SendRcsMessageRequest.Content.RichCard()
                model.fromMap(value)
                self.richCard = model
            }
            if let value = dict["Suggestions"] as? [Any?] {
                var tmp : [SendRcsMessageRequest.Content.Suggestions] = []
                for v in value {
                    if v != nil {
                        var model = SendRcsMessageRequest.Content.Suggestions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.suggestions = tmp
            }
            if let value = dict["Text"] as? String {
                self.text = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var agentId: String?

    public var content: SendRcsMessageRequest.Content?

    public var extra: String?

    public var recipient: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.content?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentId != nil {
            map["AgentId"] = self.agentId!
        }
        if self.content != nil {
            map["Content"] = self.content?.toMap()
        }
        if self.extra != nil {
            map["Extra"] = self.extra!
        }
        if self.recipient != nil {
            map["Recipient"] = self.recipient!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentId"] as? String {
            self.agentId = value
        }
        if let value = dict["Content"] as? [String: Any?] {
            var model = SendRcsMessageRequest.Content()
            model.fromMap(value)
            self.content = model
        }
        if let value = dict["Extra"] as? String {
            self.extra = value
        }
        if let value = dict["Recipient"] as? String {
            self.recipient = value
        }
    }
}

public class SendRcsMessageShrinkRequest : Tea.TeaModel {
    public var agentId: String?

    public var contentShrink: String?

    public var extra: String?

    public var recipient: String?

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
        if self.contentShrink != nil {
            map["Content"] = self.contentShrink!
        }
        if self.extra != nil {
            map["Extra"] = self.extra!
        }
        if self.recipient != nil {
            map["Recipient"] = self.recipient!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentId"] as? String {
            self.agentId = value
        }
        if let value = dict["Content"] as? String {
            self.contentShrink = value
        }
        if let value = dict["Extra"] as? String {
            self.extra = value
        }
        if let value = dict["Recipient"] as? String {
            self.recipient = value
        }
    }
}

public class SendRcsMessageResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var code: String?

    public var message: String?

    public var model: [String: Any]?

    public var requestId: String?

    public var success: Bool?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Model"] as? [String: Any] {
            self.model = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class SendRcsMessageResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SendRcsMessageResponseBody?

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
            var model = SendRcsMessageResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SmsConversionRequest : Tea.TeaModel {
    public var conversionTime: Int64?

    public var delivered: Bool?

    public var messageId: String?

    public var to: String?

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
        if self.conversionTime != nil {
            map["ConversionTime"] = self.conversionTime!
        }
        if self.delivered != nil {
            map["Delivered"] = self.delivered!
        }
        if self.messageId != nil {
            map["MessageId"] = self.messageId!
        }
        if self.to != nil {
            map["To"] = self.to!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ConversionTime"] as? Int64 {
            self.conversionTime = value
        }
        if let value = dict["Delivered"] as? Bool {
            self.delivered = value
        }
        if let value = dict["MessageId"] as? String {
            self.messageId = value
        }
        if let value = dict["To"] as? String {
            self.to = value
        }
    }
}

public class SmsConversionResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var responseCode: String?

    public var responseDescription: String?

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
        if self.responseCode != nil {
            map["ResponseCode"] = self.responseCode!
        }
        if self.responseDescription != nil {
            map["ResponseDescription"] = self.responseDescription!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResponseCode"] as? String {
            self.responseCode = value
        }
        if let value = dict["ResponseDescription"] as? String {
            self.responseDescription = value
        }
    }
}

public class SmsConversionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SmsConversionResponseBody?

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
            var model = SmsConversionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
