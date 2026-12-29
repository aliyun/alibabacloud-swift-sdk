import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AddCloudAccessRequest : Tea.TeaModel {
    public var cloudName: String?

    public var secretId: String?

    public var secretKey: String?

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
        if self.cloudName != nil {
            map["CloudName"] = self.cloudName!
        }
        if self.secretId != nil {
            map["SecretId"] = self.secretId!
        }
        if self.secretKey != nil {
            map["SecretKey"] = self.secretKey!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CloudName"] as? String {
            self.cloudName = value
        }
        if let value = dict["SecretId"] as? String {
            self.secretId = value
        }
        if let value = dict["SecretKey"] as? String {
            self.secretKey = value
        }
    }
}

public class AddCloudAccessResponseBody : Tea.TeaModel {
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

public class AddCloudAccessResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AddCloudAccessResponseBody?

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
            var model = AddCloudAccessResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ApplyCertificateRequest : Tea.TeaModel {
    public var dryRun: Bool?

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
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class ApplyCertificateResponseBody : Tea.TeaModel {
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

public class ApplyCertificateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ApplyCertificateResponseBody?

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
            var model = ApplyCertificateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class BatchUpdateNoticeStatusRequest : Tea.TeaModel {
    public var ids: String?

    public var lang: String?

    public var noticeBiz: String?

    public var noticeStatus: String?

    public var sourceIp: String?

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
        if self.ids != nil {
            map["Ids"] = self.ids!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.noticeBiz != nil {
            map["NoticeBiz"] = self.noticeBiz!
        }
        if self.noticeStatus != nil {
            map["NoticeStatus"] = self.noticeStatus!
        }
        if self.sourceIp != nil {
            map["SourceIp"] = self.sourceIp!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Ids"] as? String {
            self.ids = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["NoticeBiz"] as? String {
            self.noticeBiz = value
        }
        if let value = dict["NoticeStatus"] as? String {
            self.noticeStatus = value
        }
        if let value = dict["SourceIp"] as? String {
            self.sourceIp = value
        }
    }
}

public class BatchUpdateNoticeStatusResponseBody : Tea.TeaModel {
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

public class BatchUpdateNoticeStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: BatchUpdateNoticeStatusResponseBody?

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
            var model = BatchUpdateNoticeStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelCertificateForPackageRequestRequest : Tea.TeaModel {
    public var orderId: Int64?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
    }
}

public class CancelCertificateForPackageRequestResponseBody : Tea.TeaModel {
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

public class CancelCertificateForPackageRequestResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelCertificateForPackageRequestResponseBody?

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
            var model = CancelCertificateForPackageRequestResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelOrderRequestRequest : Tea.TeaModel {
    public var orderId: Int64?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
    }
}

public class CancelOrderRequestResponseBody : Tea.TeaModel {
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

public class CancelOrderRequestResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelOrderRequestResponseBody?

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
            var model = CancelOrderRequestResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelPendingCertificateRequest : Tea.TeaModel {
    public var dryRun: Bool?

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
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class CancelPendingCertificateResponseBody : Tea.TeaModel {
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

public class CancelPendingCertificateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelPendingCertificateResponseBody?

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
            var model = CancelPendingCertificateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateCertificateForPackageRequestRequest : Tea.TeaModel {
    public class Tags : Tea.TeaModel {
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
    public var companyName: String?

    public var csr: String?

    public var domain: String?

    public var email: String?

    public var phone: String?

    public var productCode: String?

    public var tags: [CreateCertificateForPackageRequestRequest.Tags]?

    public var username: String?

    public var validateType: String?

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
        if self.companyName != nil {
            map["CompanyName"] = self.companyName!
        }
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.domain != nil {
            map["Domain"] = self.domain!
        }
        if self.email != nil {
            map["Email"] = self.email!
        }
        if self.phone != nil {
            map["Phone"] = self.phone!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.validateType != nil {
            map["ValidateType"] = self.validateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CompanyName"] as? String {
            self.companyName = value
        }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["Domain"] as? String {
            self.domain = value
        }
        if let value = dict["Email"] as? String {
            self.email = value
        }
        if let value = dict["Phone"] as? String {
            self.phone = value
        }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [CreateCertificateForPackageRequestRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = CreateCertificateForPackageRequestRequest.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["ValidateType"] as? String {
            self.validateType = value
        }
    }
}

public class CreateCertificateForPackageRequestResponseBody : Tea.TeaModel {
    public var orderId: Int64?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateCertificateForPackageRequestResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateCertificateForPackageRequestResponseBody?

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
            var model = CreateCertificateForPackageRequestResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateCertificateRequestRequest : Tea.TeaModel {
    public class Tags : Tea.TeaModel {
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
    public var domain: String?

    public var email: String?

    public var phone: String?

    public var productCode: String?

    public var tags: [CreateCertificateRequestRequest.Tags]?

    public var username: String?

    public var validateType: String?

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
        if self.domain != nil {
            map["Domain"] = self.domain!
        }
        if self.email != nil {
            map["Email"] = self.email!
        }
        if self.phone != nil {
            map["Phone"] = self.phone!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.validateType != nil {
            map["ValidateType"] = self.validateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Domain"] as? String {
            self.domain = value
        }
        if let value = dict["Email"] as? String {
            self.email = value
        }
        if let value = dict["Phone"] as? String {
            self.phone = value
        }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [CreateCertificateRequestRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = CreateCertificateRequestRequest.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["ValidateType"] as? String {
            self.validateType = value
        }
    }
}

public class CreateCertificateRequestResponseBody : Tea.TeaModel {
    public var orderId: Int64?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateCertificateRequestResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateCertificateRequestResponseBody?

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
            var model = CreateCertificateRequestResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateCertificateWithCsrRequestRequest : Tea.TeaModel {
    public class Tags : Tea.TeaModel {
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
    public var csr: String?

    public var email: String?

    public var phone: String?

    public var productCode: String?

    public var tags: [CreateCertificateWithCsrRequestRequest.Tags]?

    public var username: String?

    public var validateType: String?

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
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.email != nil {
            map["Email"] = self.email!
        }
        if self.phone != nil {
            map["Phone"] = self.phone!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.validateType != nil {
            map["ValidateType"] = self.validateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["Email"] as? String {
            self.email = value
        }
        if let value = dict["Phone"] as? String {
            self.phone = value
        }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [CreateCertificateWithCsrRequestRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = CreateCertificateWithCsrRequestRequest.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["ValidateType"] as? String {
            self.validateType = value
        }
    }
}

public class CreateCertificateWithCsrRequestResponseBody : Tea.TeaModel {
    public var orderId: Int64?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateCertificateWithCsrRequestResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateCertificateWithCsrRequestResponseBody?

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
            var model = CreateCertificateWithCsrRequestResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateCompanyRequest : Tea.TeaModel {
    public var city: String?

    public var companyAddress: String?

    public var companyCode: String?

    public var companyEmail: String?

    public var companyName: String?

    public var companyPhone: String?

    public var companyType: Int32?

    public var countryCode: String?

    public var department: String?

    public var lang: String?

    public var postCode: String?

    public var province: String?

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
        if self.city != nil {
            map["City"] = self.city!
        }
        if self.companyAddress != nil {
            map["CompanyAddress"] = self.companyAddress!
        }
        if self.companyCode != nil {
            map["CompanyCode"] = self.companyCode!
        }
        if self.companyEmail != nil {
            map["CompanyEmail"] = self.companyEmail!
        }
        if self.companyName != nil {
            map["CompanyName"] = self.companyName!
        }
        if self.companyPhone != nil {
            map["CompanyPhone"] = self.companyPhone!
        }
        if self.companyType != nil {
            map["CompanyType"] = self.companyType!
        }
        if self.countryCode != nil {
            map["CountryCode"] = self.countryCode!
        }
        if self.department != nil {
            map["Department"] = self.department!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.postCode != nil {
            map["PostCode"] = self.postCode!
        }
        if self.province != nil {
            map["Province"] = self.province!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["City"] as? String {
            self.city = value
        }
        if let value = dict["CompanyAddress"] as? String {
            self.companyAddress = value
        }
        if let value = dict["CompanyCode"] as? String {
            self.companyCode = value
        }
        if let value = dict["CompanyEmail"] as? String {
            self.companyEmail = value
        }
        if let value = dict["CompanyName"] as? String {
            self.companyName = value
        }
        if let value = dict["CompanyPhone"] as? String {
            self.companyPhone = value
        }
        if let value = dict["CompanyType"] as? Int32 {
            self.companyType = value
        }
        if let value = dict["CountryCode"] as? String {
            self.countryCode = value
        }
        if let value = dict["Department"] as? String {
            self.department = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["PostCode"] as? String {
            self.postCode = value
        }
        if let value = dict["Province"] as? String {
            self.province = value
        }
    }
}

public class CreateCompanyResponseBody : Tea.TeaModel {
    public var companyId: Int64?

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
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateCompanyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateCompanyResponseBody?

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
            var model = CreateCompanyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateContactRequest : Tea.TeaModel {
    public var email: String?

    public var idcard: String?

    public var mobile: String?

    public var name: String?

    public var webhooks: String?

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
        if self.email != nil {
            map["Email"] = self.email!
        }
        if self.idcard != nil {
            map["Idcard"] = self.idcard!
        }
        if self.mobile != nil {
            map["Mobile"] = self.mobile!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.webhooks != nil {
            map["Webhooks"] = self.webhooks!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Email"] as? String {
            self.email = value
        }
        if let value = dict["Idcard"] as? String {
            self.idcard = value
        }
        if let value = dict["Mobile"] as? String {
            self.mobile = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Webhooks"] as? String {
            self.webhooks = value
        }
    }
}

public class CreateContactResponseBody : Tea.TeaModel {
    public var contactId: Int64?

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
        if self.contactId != nil {
            map["ContactId"] = self.contactId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactId"] as? Int64 {
            self.contactId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateContactResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateContactResponseBody?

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
            var model = CreateContactResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateCsrRequest : Tea.TeaModel {
    public var algorithm: String?

    public var commonName: String?

    public var corpName: String?

    public var countryCode: String?

    public var department: String?

    public var keySize: Int32?

    public var locality: String?

    public var name: String?

    public var province: String?

    public var sans: String?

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
        if self.algorithm != nil {
            map["Algorithm"] = self.algorithm!
        }
        if self.commonName != nil {
            map["CommonName"] = self.commonName!
        }
        if self.corpName != nil {
            map["CorpName"] = self.corpName!
        }
        if self.countryCode != nil {
            map["CountryCode"] = self.countryCode!
        }
        if self.department != nil {
            map["Department"] = self.department!
        }
        if self.keySize != nil {
            map["KeySize"] = self.keySize!
        }
        if self.locality != nil {
            map["Locality"] = self.locality!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.province != nil {
            map["Province"] = self.province!
        }
        if self.sans != nil {
            map["Sans"] = self.sans!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Algorithm"] as? String {
            self.algorithm = value
        }
        if let value = dict["CommonName"] as? String {
            self.commonName = value
        }
        if let value = dict["CorpName"] as? String {
            self.corpName = value
        }
        if let value = dict["CountryCode"] as? String {
            self.countryCode = value
        }
        if let value = dict["Department"] as? String {
            self.department = value
        }
        if let value = dict["KeySize"] as? Int32 {
            self.keySize = value
        }
        if let value = dict["Locality"] as? String {
            self.locality = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Province"] as? String {
            self.province = value
        }
        if let value = dict["Sans"] as? String {
            self.sans = value
        }
    }
}

public class CreateCsrResponseBody : Tea.TeaModel {
    public var csr: String?

    public var csrId: Int64?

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
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.csrId != nil {
            map["CsrId"] = self.csrId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["CsrId"] as? Int64 {
            self.csrId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateCsrResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateCsrResponseBody?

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
            var model = CreateCsrResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDeploymentJobRequest : Tea.TeaModel {
    public var certIds: String?

    public var contactIds: String?

    public var jobType: String?

    public var name: String?

    public var resourceIds: String?

    public var scheduleTime: Int64?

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
        if self.certIds != nil {
            map["CertIds"] = self.certIds!
        }
        if self.contactIds != nil {
            map["ContactIds"] = self.contactIds!
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.resourceIds != nil {
            map["ResourceIds"] = self.resourceIds!
        }
        if self.scheduleTime != nil {
            map["ScheduleTime"] = self.scheduleTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIds"] as? String {
            self.certIds = value
        }
        if let value = dict["ContactIds"] as? String {
            self.contactIds = value
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["ResourceIds"] as? String {
            self.resourceIds = value
        }
        if let value = dict["ScheduleTime"] as? Int64 {
            self.scheduleTime = value
        }
    }
}

public class CreateDeploymentJobResponseBody : Tea.TeaModel {
    public var jobId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateDeploymentJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDeploymentJobResponseBody?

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
            var model = CreateDeploymentJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateRollbackTaskRequest : Tea.TeaModel {
    public var jobId: Int64?

    public var workerId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.workerId != nil {
            map["WorkerId"] = self.workerId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
        if let value = dict["WorkerId"] as? Int64 {
            self.workerId = value
        }
    }
}

public class CreateRollbackTaskResponseBody : Tea.TeaModel {
    public var data: Any?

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
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? Any {
            self.data = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateRollbackTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateRollbackTaskResponseBody?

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
            var model = CreateRollbackTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateWHClientCertificateRequest : Tea.TeaModel {
    public var afterTime: Int64?

    public var algorithm: String?

    public var beforeTime: Int64?

    public var commonName: String?

    public var country: String?

    public var csr: String?

    public var days: Int64?

    public var immediately: Int64?

    public var locality: String?

    public var months: Int64?

    public var organization: String?

    public var organizationUnit: String?

    public var parentIdentifier: String?

    public var sanType: Int64?

    public var sanValue: String?

    public var state: String?

    public var years: Int64?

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
        if self.afterTime != nil {
            map["AfterTime"] = self.afterTime!
        }
        if self.algorithm != nil {
            map["Algorithm"] = self.algorithm!
        }
        if self.beforeTime != nil {
            map["BeforeTime"] = self.beforeTime!
        }
        if self.commonName != nil {
            map["CommonName"] = self.commonName!
        }
        if self.country != nil {
            map["Country"] = self.country!
        }
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.days != nil {
            map["Days"] = self.days!
        }
        if self.immediately != nil {
            map["Immediately"] = self.immediately!
        }
        if self.locality != nil {
            map["Locality"] = self.locality!
        }
        if self.months != nil {
            map["Months"] = self.months!
        }
        if self.organization != nil {
            map["Organization"] = self.organization!
        }
        if self.organizationUnit != nil {
            map["OrganizationUnit"] = self.organizationUnit!
        }
        if self.parentIdentifier != nil {
            map["ParentIdentifier"] = self.parentIdentifier!
        }
        if self.sanType != nil {
            map["SanType"] = self.sanType!
        }
        if self.sanValue != nil {
            map["SanValue"] = self.sanValue!
        }
        if self.state != nil {
            map["State"] = self.state!
        }
        if self.years != nil {
            map["Years"] = self.years!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AfterTime"] as? Int64 {
            self.afterTime = value
        }
        if let value = dict["Algorithm"] as? String {
            self.algorithm = value
        }
        if let value = dict["BeforeTime"] as? Int64 {
            self.beforeTime = value
        }
        if let value = dict["CommonName"] as? String {
            self.commonName = value
        }
        if let value = dict["Country"] as? String {
            self.country = value
        }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["Days"] as? Int64 {
            self.days = value
        }
        if let value = dict["Immediately"] as? Int64 {
            self.immediately = value
        }
        if let value = dict["Locality"] as? String {
            self.locality = value
        }
        if let value = dict["Months"] as? Int64 {
            self.months = value
        }
        if let value = dict["Organization"] as? String {
            self.organization = value
        }
        if let value = dict["OrganizationUnit"] as? String {
            self.organizationUnit = value
        }
        if let value = dict["ParentIdentifier"] as? String {
            self.parentIdentifier = value
        }
        if let value = dict["SanType"] as? Int64 {
            self.sanType = value
        }
        if let value = dict["SanValue"] as? String {
            self.sanValue = value
        }
        if let value = dict["State"] as? String {
            self.state = value
        }
        if let value = dict["Years"] as? Int64 {
            self.years = value
        }
    }
}

public class CreateWHClientCertificateResponseBody : Tea.TeaModel {
    public var certificateChain: String?

    public var identifier: String?

    public var parentX509Certificate: String?

    public var requestId: String?

    public var rootX509Certificate: String?

    public var x509Certificate: String?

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
        if self.certificateChain != nil {
            map["CertificateChain"] = self.certificateChain!
        }
        if self.identifier != nil {
            map["Identifier"] = self.identifier!
        }
        if self.parentX509Certificate != nil {
            map["ParentX509Certificate"] = self.parentX509Certificate!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.rootX509Certificate != nil {
            map["RootX509Certificate"] = self.rootX509Certificate!
        }
        if self.x509Certificate != nil {
            map["X509Certificate"] = self.x509Certificate!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateChain"] as? String {
            self.certificateChain = value
        }
        if let value = dict["Identifier"] as? String {
            self.identifier = value
        }
        if let value = dict["ParentX509Certificate"] as? String {
            self.parentX509Certificate = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["RootX509Certificate"] as? String {
            self.rootX509Certificate = value
        }
        if let value = dict["X509Certificate"] as? String {
            self.x509Certificate = value
        }
    }
}

public class CreateWHClientCertificateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateWHClientCertificateResponseBody?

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
            var model = CreateWHClientCertificateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateWarehouseRequest : Tea.TeaModel {
    public var biz: String?

    public var name: String?

    public var type: String?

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
        if self.biz != nil {
            map["Biz"] = self.biz!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Biz"] as? String {
            self.biz = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class CreateWarehouseResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var warehouseInstanceId: String?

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
        if self.warehouseInstanceId != nil {
            map["WarehouseInstanceId"] = self.warehouseInstanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["WarehouseInstanceId"] as? String {
            self.warehouseInstanceId = value
        }
    }
}

public class CreateWarehouseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateWarehouseResponseBody?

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
            var model = CreateWarehouseResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DecryptRequest : Tea.TeaModel {
    public var algorithm: String?

    public var certIdentifier: String?

    public var ciphertextBlob: String?

    public var customIdentifier: String?

    public var messageType: String?

    public var warehouseId: Int64?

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
        if self.algorithm != nil {
            map["Algorithm"] = self.algorithm!
        }
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.ciphertextBlob != nil {
            map["CiphertextBlob"] = self.ciphertextBlob!
        }
        if self.customIdentifier != nil {
            map["CustomIdentifier"] = self.customIdentifier!
        }
        if self.messageType != nil {
            map["MessageType"] = self.messageType!
        }
        if self.warehouseId != nil {
            map["WarehouseId"] = self.warehouseId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Algorithm"] as? String {
            self.algorithm = value
        }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CiphertextBlob"] as? String {
            self.ciphertextBlob = value
        }
        if let value = dict["CustomIdentifier"] as? String {
            self.customIdentifier = value
        }
        if let value = dict["MessageType"] as? String {
            self.messageType = value
        }
        if let value = dict["WarehouseId"] as? Int64 {
            self.warehouseId = value
        }
    }
}

public class DecryptResponseBody : Tea.TeaModel {
    public var certIdentifier: String?

    public var plaintext: String?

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
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.plaintext != nil {
            map["Plaintext"] = self.plaintext!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["Plaintext"] as? String {
            self.plaintext = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DecryptResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DecryptResponseBody?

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
            var model = DecryptResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteCertificateRequestRequest : Tea.TeaModel {
    public var orderId: Int64?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
    }
}

public class DeleteCertificateRequestResponseBody : Tea.TeaModel {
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

public class DeleteCertificateRequestResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteCertificateRequestResponseBody?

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
            var model = DeleteCertificateRequestResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteCloudAccessRequest : Tea.TeaModel {
    public var accessId: String?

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
        if self.accessId != nil {
            map["AccessId"] = self.accessId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessId"] as? String {
            self.accessId = value
        }
    }
}

public class DeleteCloudAccessResponseBody : Tea.TeaModel {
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

public class DeleteCloudAccessResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteCloudAccessResponseBody?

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
            var model = DeleteCloudAccessResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteCompanyRequest : Tea.TeaModel {
    public var companyId: Int64?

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
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
    }
}

public class DeleteCompanyResponseBody : Tea.TeaModel {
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

public class DeleteCompanyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteCompanyResponseBody?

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
            var model = DeleteCompanyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteContactRequest : Tea.TeaModel {
    public var contactId: Int64?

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
        if self.contactId != nil {
            map["ContactId"] = self.contactId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactId"] as? Int64 {
            self.contactId = value
        }
    }
}

public class DeleteContactResponseBody : Tea.TeaModel {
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

public class DeleteContactResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteContactResponseBody?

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
            var model = DeleteContactResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteCsrRequest : Tea.TeaModel {
    public var csrId: Int64?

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
        if self.csrId != nil {
            map["CsrId"] = self.csrId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CsrId"] as? Int64 {
            self.csrId = value
        }
    }
}

public class DeleteCsrResponseBody : Tea.TeaModel {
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

public class DeleteCsrResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteCsrResponseBody?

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
            var model = DeleteCsrResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDeploymentJobRequest : Tea.TeaModel {
    public var jobId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
    }
}

public class DeleteDeploymentJobResponseBody : Tea.TeaModel {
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

public class DeleteDeploymentJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDeploymentJobResponseBody?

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
            var model = DeleteDeploymentJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteInstanceRequest : Tea.TeaModel {
    public var clientToken: String?

    public var dryRun: Bool?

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
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class DeleteInstanceResponseBody : Tea.TeaModel {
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

public class DeleteInstanceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteInstanceResponseBody?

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
            var model = DeleteInstanceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeletePCACertRequest : Tea.TeaModel {
    public var identifier: String?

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
        if self.identifier != nil {
            map["Identifier"] = self.identifier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Identifier"] as? String {
            self.identifier = value
        }
    }
}

public class DeletePCACertResponseBody : Tea.TeaModel {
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

public class DeletePCACertResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeletePCACertResponseBody?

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
            var model = DeletePCACertResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteUserCertificateRequest : Tea.TeaModel {
    public var certId: Int64?

    public var clientToken: String?

    public var dryRun: Bool?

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
        if self.certId != nil {
            map["CertId"] = self.certId!
        }
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertId"] as? Int64 {
            self.certId = value
        }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
    }
}

public class DeleteUserCertificateResponseBody : Tea.TeaModel {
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

public class DeleteUserCertificateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteUserCertificateResponseBody?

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
            var model = DeleteUserCertificateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteWarehouseRequest : Tea.TeaModel {
    public var warehouseInstanceId: String?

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
        if self.warehouseInstanceId != nil {
            map["WarehouseInstanceId"] = self.warehouseInstanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["WarehouseInstanceId"] as? String {
            self.warehouseInstanceId = value
        }
    }
}

public class DeleteWarehouseResponseBody : Tea.TeaModel {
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

public class DeleteWarehouseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteWarehouseResponseBody?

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
            var model = DeleteWarehouseResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteWorkerResourceRequest : Tea.TeaModel {
    public var jobId: Int64?

    public var workerId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.workerId != nil {
            map["WorkerId"] = self.workerId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
        if let value = dict["WorkerId"] as? Int64 {
            self.workerId = value
        }
    }
}

public class DeleteWorkerResourceResponseBody : Tea.TeaModel {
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

public class DeleteWorkerResourceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteWorkerResourceResponseBody?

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
            var model = DeleteWorkerResourceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeCertificateStateRequest : Tea.TeaModel {
    public var orderId: Int64?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
    }
}

public class DescribeCertificateStateResponseBody : Tea.TeaModel {
    public var certId: String?

    public var certificate: String?

    public var content: String?

    public var domain: String?

    public var privateKey: String?

    public var recordDomain: String?

    public var recordType: String?

    public var recordValue: String?

    public var requestId: String?

    public var type: String?

    public var uri: String?

    public var validateType: String?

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
        if self.certId != nil {
            map["CertId"] = self.certId!
        }
        if self.certificate != nil {
            map["Certificate"] = self.certificate!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.domain != nil {
            map["Domain"] = self.domain!
        }
        if self.privateKey != nil {
            map["PrivateKey"] = self.privateKey!
        }
        if self.recordDomain != nil {
            map["RecordDomain"] = self.recordDomain!
        }
        if self.recordType != nil {
            map["RecordType"] = self.recordType!
        }
        if self.recordValue != nil {
            map["RecordValue"] = self.recordValue!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.uri != nil {
            map["Uri"] = self.uri!
        }
        if self.validateType != nil {
            map["ValidateType"] = self.validateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertId"] as? String {
            self.certId = value
        }
        if let value = dict["Certificate"] as? String {
            self.certificate = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Domain"] as? String {
            self.domain = value
        }
        if let value = dict["PrivateKey"] as? String {
            self.privateKey = value
        }
        if let value = dict["RecordDomain"] as? String {
            self.recordDomain = value
        }
        if let value = dict["RecordType"] as? String {
            self.recordType = value
        }
        if let value = dict["RecordValue"] as? String {
            self.recordValue = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["Uri"] as? String {
            self.uri = value
        }
        if let value = dict["ValidateType"] as? String {
            self.validateType = value
        }
    }
}

public class DescribeCertificateStateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeCertificateStateResponseBody?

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
            var model = DescribeCertificateStateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeCloudResourceStatusRequest : Tea.TeaModel {
    public var secretId: String?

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
        if self.secretId != nil {
            map["SecretId"] = self.secretId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecretId"] as? String {
            self.secretId = value
        }
    }
}

public class DescribeCloudResourceStatusResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var cloudName: String?

        public var cloudProduct: String?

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
            if self.cloudName != nil {
                map["CloudName"] = self.cloudName!
            }
            if self.cloudProduct != nil {
                map["CloudProduct"] = self.cloudProduct!
            }
            if self.totalCount != nil {
                map["TotalCount"] = self.totalCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CloudName"] as? String {
                self.cloudName = value
            }
            if let value = dict["CloudProduct"] as? String {
                self.cloudProduct = value
            }
            if let value = dict["TotalCount"] as? Int64 {
                self.totalCount = value
            }
        }
    }
    public var data: [DescribeCloudResourceStatusResponseBody.Data]?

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
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [DescribeCloudResourceStatusResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = DescribeCloudResourceStatusResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeCloudResourceStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeCloudResourceStatusResponseBody?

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
            var model = DescribeCloudResourceStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeDeploymentJobRequest : Tea.TeaModel {
    public var jobId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
    }
}

public class DescribeDeploymentJobResponseBody : Tea.TeaModel {
    public class CasContacts : Tea.TeaModel {
        public var email: String?

        public var id: String?

        public var mobile: String?

        public var name: String?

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
            if self.email != nil {
                map["Email"] = self.email!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.mobile != nil {
                map["Mobile"] = self.mobile!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Email"] as? String {
                self.email = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["Mobile"] as? String {
                self.mobile = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
        }
    }
    public var casContacts: [DescribeDeploymentJobResponseBody.CasContacts]?

    public var certDomain: String?

    public var certType: String?

    public var config: String?

    public var del: Int32?

    public var endTime: String?

    public var gmtCreate: String?

    public var gmtModified: String?

    public var id: Int64?

    public var instanceId: String?

    public var jobType: String?

    public var name: String?

    public var productName: String?

    public var requestId: String?

    public var rollback: Int32?

    public var scheduleTime: String?

    public var startTime: String?

    public var status: String?

    public var userId: Int64?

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
        if self.casContacts != nil {
            var tmp : [Any] = []
            for k in self.casContacts! {
                tmp.append(k.toMap())
            }
            map["CasContacts"] = tmp
        }
        if self.certDomain != nil {
            map["CertDomain"] = self.certDomain!
        }
        if self.certType != nil {
            map["CertType"] = self.certType!
        }
        if self.config != nil {
            map["Config"] = self.config!
        }
        if self.del != nil {
            map["Del"] = self.del!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.gmtCreate != nil {
            map["GmtCreate"] = self.gmtCreate!
        }
        if self.gmtModified != nil {
            map["GmtModified"] = self.gmtModified!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.productName != nil {
            map["ProductName"] = self.productName!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.rollback != nil {
            map["Rollback"] = self.rollback!
        }
        if self.scheduleTime != nil {
            map["ScheduleTime"] = self.scheduleTime!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CasContacts"] as? [Any?] {
            var tmp : [DescribeDeploymentJobResponseBody.CasContacts] = []
            for v in value {
                if v != nil {
                    var model = DescribeDeploymentJobResponseBody.CasContacts()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.casContacts = tmp
        }
        if let value = dict["CertDomain"] as? String {
            self.certDomain = value
        }
        if let value = dict["CertType"] as? String {
            self.certType = value
        }
        if let value = dict["Config"] as? String {
            self.config = value
        }
        if let value = dict["Del"] as? Int32 {
            self.del = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["GmtCreate"] as? String {
            self.gmtCreate = value
        }
        if let value = dict["GmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["Id"] as? Int64 {
            self.id = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["ProductName"] as? String {
            self.productName = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Rollback"] as? Int32 {
            self.rollback = value
        }
        if let value = dict["ScheduleTime"] as? String {
            self.scheduleTime = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["UserId"] as? Int64 {
            self.userId = value
        }
    }
}

public class DescribeDeploymentJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeDeploymentJobResponseBody?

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
            var model = DescribeDeploymentJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeDeploymentJobStatusRequest : Tea.TeaModel {
    public var jobId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
    }
}

public class DescribeDeploymentJobStatusResponseBody : Tea.TeaModel {
    public class ProductWorkerCount : Tea.TeaModel {
        public var count: Int32?

        public var productName: String?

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
            if self.productName != nil {
                map["ProductName"] = self.productName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Count"] as? Int32 {
                self.count = value
            }
            if let value = dict["ProductName"] as? String {
                self.productName = value
            }
        }
    }
    public var buyCount: Int32?

    public var certCount: Int32?

    public var costCount: Int32?

    public var failedCount: Int32?

    public var matchWorkerCount: Int32?

    public var productWorkerCount: [DescribeDeploymentJobStatusResponseBody.ProductWorkerCount]?

    public var requestId: String?

    public var resourceCount: Int32?

    public var rollbackCount: Int32?

    public var rollbackFailedCount: Int32?

    public var rollbackSuccessCount: Int32?

    public var successCount: Int32?

    public var useCount: Int32?

    public var workerCount: Int32?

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
        if self.buyCount != nil {
            map["BuyCount"] = self.buyCount!
        }
        if self.certCount != nil {
            map["CertCount"] = self.certCount!
        }
        if self.costCount != nil {
            map["CostCount"] = self.costCount!
        }
        if self.failedCount != nil {
            map["FailedCount"] = self.failedCount!
        }
        if self.matchWorkerCount != nil {
            map["MatchWorkerCount"] = self.matchWorkerCount!
        }
        if self.productWorkerCount != nil {
            var tmp : [Any] = []
            for k in self.productWorkerCount! {
                tmp.append(k.toMap())
            }
            map["ProductWorkerCount"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.resourceCount != nil {
            map["ResourceCount"] = self.resourceCount!
        }
        if self.rollbackCount != nil {
            map["RollbackCount"] = self.rollbackCount!
        }
        if self.rollbackFailedCount != nil {
            map["RollbackFailedCount"] = self.rollbackFailedCount!
        }
        if self.rollbackSuccessCount != nil {
            map["RollbackSuccessCount"] = self.rollbackSuccessCount!
        }
        if self.successCount != nil {
            map["SuccessCount"] = self.successCount!
        }
        if self.useCount != nil {
            map["UseCount"] = self.useCount!
        }
        if self.workerCount != nil {
            map["WorkerCount"] = self.workerCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BuyCount"] as? Int32 {
            self.buyCount = value
        }
        if let value = dict["CertCount"] as? Int32 {
            self.certCount = value
        }
        if let value = dict["CostCount"] as? Int32 {
            self.costCount = value
        }
        if let value = dict["FailedCount"] as? Int32 {
            self.failedCount = value
        }
        if let value = dict["MatchWorkerCount"] as? Int32 {
            self.matchWorkerCount = value
        }
        if let value = dict["ProductWorkerCount"] as? [Any?] {
            var tmp : [DescribeDeploymentJobStatusResponseBody.ProductWorkerCount] = []
            for v in value {
                if v != nil {
                    var model = DescribeDeploymentJobStatusResponseBody.ProductWorkerCount()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.productWorkerCount = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResourceCount"] as? Int32 {
            self.resourceCount = value
        }
        if let value = dict["RollbackCount"] as? Int32 {
            self.rollbackCount = value
        }
        if let value = dict["RollbackFailedCount"] as? Int32 {
            self.rollbackFailedCount = value
        }
        if let value = dict["RollbackSuccessCount"] as? Int32 {
            self.rollbackSuccessCount = value
        }
        if let value = dict["SuccessCount"] as? Int32 {
            self.successCount = value
        }
        if let value = dict["UseCount"] as? Int32 {
            self.useCount = value
        }
        if let value = dict["WorkerCount"] as? Int32 {
            self.workerCount = value
        }
    }
}

public class DescribeDeploymentJobStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeDeploymentJobStatusResponseBody?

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
            var model = DescribeDeploymentJobStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribePackageStateRequest : Tea.TeaModel {
    public var productCode: String?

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
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
    }
}

public class DescribePackageStateResponseBody : Tea.TeaModel {
    public var issuedCount: Int64?

    public var productCode: String?

    public var requestId: String?

    public var totalCount: Int64?

    public var usedCount: Int64?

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
        if self.issuedCount != nil {
            map["IssuedCount"] = self.issuedCount!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.usedCount != nil {
            map["UsedCount"] = self.usedCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IssuedCount"] as? Int64 {
            self.issuedCount = value
        }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
        if let value = dict["UsedCount"] as? Int64 {
            self.usedCount = value
        }
    }
}

public class DescribePackageStateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribePackageStateResponseBody?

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
            var model = DescribePackageStateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeWarehouseCertRequest : Tea.TeaModel {
    public var certIdentifier: String?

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
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
    }
}

public class DescribeWarehouseCertResponseBody : Tea.TeaModel {
    public var certIdentifier: String?

    public var certStatus: String?

    public var certType: String?

    public var commonName: String?

    public var content: String?

    public var fingerprint: String?

    public var issuer: String?

    public var issuerIdentifier: String?

    public var privateCaInstanceId: String?

    public var privateCaRegionId: String?

    public var requestId: String?

    public var warehouseInstanceId: String?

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
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.certStatus != nil {
            map["CertStatus"] = self.certStatus!
        }
        if self.certType != nil {
            map["CertType"] = self.certType!
        }
        if self.commonName != nil {
            map["CommonName"] = self.commonName!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.fingerprint != nil {
            map["Fingerprint"] = self.fingerprint!
        }
        if self.issuer != nil {
            map["Issuer"] = self.issuer!
        }
        if self.issuerIdentifier != nil {
            map["IssuerIdentifier"] = self.issuerIdentifier!
        }
        if self.privateCaInstanceId != nil {
            map["PrivateCaInstanceId"] = self.privateCaInstanceId!
        }
        if self.privateCaRegionId != nil {
            map["PrivateCaRegionId"] = self.privateCaRegionId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.warehouseInstanceId != nil {
            map["WarehouseInstanceId"] = self.warehouseInstanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CertStatus"] as? String {
            self.certStatus = value
        }
        if let value = dict["CertType"] as? String {
            self.certType = value
        }
        if let value = dict["CommonName"] as? String {
            self.commonName = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Fingerprint"] as? String {
            self.fingerprint = value
        }
        if let value = dict["Issuer"] as? String {
            self.issuer = value
        }
        if let value = dict["IssuerIdentifier"] as? String {
            self.issuerIdentifier = value
        }
        if let value = dict["PrivateCaInstanceId"] as? String {
            self.privateCaInstanceId = value
        }
        if let value = dict["PrivateCaRegionId"] as? String {
            self.privateCaRegionId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["WarehouseInstanceId"] as? String {
            self.warehouseInstanceId = value
        }
    }
}

public class DescribeWarehouseCertResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeWarehouseCertResponseBody?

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
            var model = DescribeWarehouseCertResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class EncryptRequest : Tea.TeaModel {
    public var algorithm: String?

    public var certIdentifier: String?

    public var customIdentifier: String?

    public var messageType: String?

    public var plaintext: String?

    public var warehouseId: Int64?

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
        if self.algorithm != nil {
            map["Algorithm"] = self.algorithm!
        }
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.customIdentifier != nil {
            map["CustomIdentifier"] = self.customIdentifier!
        }
        if self.messageType != nil {
            map["MessageType"] = self.messageType!
        }
        if self.plaintext != nil {
            map["Plaintext"] = self.plaintext!
        }
        if self.warehouseId != nil {
            map["WarehouseId"] = self.warehouseId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Algorithm"] as? String {
            self.algorithm = value
        }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CustomIdentifier"] as? String {
            self.customIdentifier = value
        }
        if let value = dict["MessageType"] as? String {
            self.messageType = value
        }
        if let value = dict["Plaintext"] as? String {
            self.plaintext = value
        }
        if let value = dict["WarehouseId"] as? Int64 {
            self.warehouseId = value
        }
    }
}

public class EncryptResponseBody : Tea.TeaModel {
    public var certIdentifier: String?

    public var ciphertextBlob: String?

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
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.ciphertextBlob != nil {
            map["CiphertextBlob"] = self.ciphertextBlob!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CiphertextBlob"] as? String {
            self.ciphertextBlob = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class EncryptResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: EncryptResponseBody?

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
            var model = EncryptResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAssetCountResponseBody : Tea.TeaModel {
    public var aliyunAssetCount: Int32?

    public var awsAssetCount: Int32?

    public var buyCertificateCount: Int32?

    public var domainAssetCount: Int32?

    public var freeCertificateCount: Int32?

    public var huaweiAssetCount: Int32?

    public var lastPoint: Int32?

    public var point: Int32?

    public var pointRatio: Int32?

    public var pointTime: Int64?

    public var requestId: String?

    public var tencentAssetCount: Int32?

    public var uploadCertificateCount: Int32?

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
        if self.aliyunAssetCount != nil {
            map["AliyunAssetCount"] = self.aliyunAssetCount!
        }
        if self.awsAssetCount != nil {
            map["AwsAssetCount"] = self.awsAssetCount!
        }
        if self.buyCertificateCount != nil {
            map["BuyCertificateCount"] = self.buyCertificateCount!
        }
        if self.domainAssetCount != nil {
            map["DomainAssetCount"] = self.domainAssetCount!
        }
        if self.freeCertificateCount != nil {
            map["FreeCertificateCount"] = self.freeCertificateCount!
        }
        if self.huaweiAssetCount != nil {
            map["HuaweiAssetCount"] = self.huaweiAssetCount!
        }
        if self.lastPoint != nil {
            map["LastPoint"] = self.lastPoint!
        }
        if self.point != nil {
            map["Point"] = self.point!
        }
        if self.pointRatio != nil {
            map["PointRatio"] = self.pointRatio!
        }
        if self.pointTime != nil {
            map["PointTime"] = self.pointTime!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.tencentAssetCount != nil {
            map["TencentAssetCount"] = self.tencentAssetCount!
        }
        if self.uploadCertificateCount != nil {
            map["UploadCertificateCount"] = self.uploadCertificateCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AliyunAssetCount"] as? Int32 {
            self.aliyunAssetCount = value
        }
        if let value = dict["AwsAssetCount"] as? Int32 {
            self.awsAssetCount = value
        }
        if let value = dict["BuyCertificateCount"] as? Int32 {
            self.buyCertificateCount = value
        }
        if let value = dict["DomainAssetCount"] as? Int32 {
            self.domainAssetCount = value
        }
        if let value = dict["FreeCertificateCount"] as? Int32 {
            self.freeCertificateCount = value
        }
        if let value = dict["HuaweiAssetCount"] as? Int32 {
            self.huaweiAssetCount = value
        }
        if let value = dict["LastPoint"] as? Int32 {
            self.lastPoint = value
        }
        if let value = dict["Point"] as? Int32 {
            self.point = value
        }
        if let value = dict["PointRatio"] as? Int32 {
            self.pointRatio = value
        }
        if let value = dict["PointTime"] as? Int64 {
            self.pointTime = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TencentAssetCount"] as? Int32 {
            self.tencentAssetCount = value
        }
        if let value = dict["UploadCertificateCount"] as? Int32 {
            self.uploadCertificateCount = value
        }
    }
}

public class GetAssetCountResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAssetCountResponseBody?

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
            var model = GetAssetCountResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCertWarehouseQuotaResponseBody : Tea.TeaModel {
    public var appTotalQuota: Int64?

    public var appUseCount: Int64?

    public var requestId: String?

    public var totalQuota: Int64?

    public var useCount: Int64?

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
        if self.appTotalQuota != nil {
            map["AppTotalQuota"] = self.appTotalQuota!
        }
        if self.appUseCount != nil {
            map["AppUseCount"] = self.appUseCount!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalQuota != nil {
            map["TotalQuota"] = self.totalQuota!
        }
        if self.useCount != nil {
            map["UseCount"] = self.useCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppTotalQuota"] as? Int64 {
            self.appTotalQuota = value
        }
        if let value = dict["AppUseCount"] as? Int64 {
            self.appUseCount = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalQuota"] as? Int64 {
            self.totalQuota = value
        }
        if let value = dict["UseCount"] as? Int64 {
            self.useCount = value
        }
    }
}

public class GetCertWarehouseQuotaResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCertWarehouseQuotaResponseBody?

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
            var model = GetCertWarehouseQuotaResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCertificateDetailRequest : Tea.TeaModel {
    public var certificateId: Int64?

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
        if self.certificateId != nil {
            map["CertificateId"] = self.certificateId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateId"] as? Int64 {
            self.certificateId = value
        }
    }
}

public class GetCertificateDetailResponseBody : Tea.TeaModel {
    public class CertificateChainList : Tea.TeaModel {
        public var issuer: String?

        public var notAfter: Int64?

        public var notBefore: Int64?

        public var remainDay: Int32?

        public var subject: String?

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
            if self.issuer != nil {
                map["Issuer"] = self.issuer!
            }
            if self.notAfter != nil {
                map["NotAfter"] = self.notAfter!
            }
            if self.notBefore != nil {
                map["NotBefore"] = self.notBefore!
            }
            if self.remainDay != nil {
                map["RemainDay"] = self.remainDay!
            }
            if self.subject != nil {
                map["Subject"] = self.subject!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Issuer"] as? String {
                self.issuer = value
            }
            if let value = dict["NotAfter"] as? Int64 {
                self.notAfter = value
            }
            if let value = dict["NotBefore"] as? Int64 {
                self.notBefore = value
            }
            if let value = dict["RemainDay"] as? Int32 {
                self.remainDay = value
            }
            if let value = dict["Subject"] as? String {
                self.subject = value
            }
        }
    }
    public class Tags : Tea.TeaModel {
        public var tagKey: String?

        public var tagValue: String?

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
            if self.tagKey != nil {
                map["TagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["TagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["TagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var algorithm: String?

    public var certIdentifier: String?

    public var certificateChainList: [GetCertificateDetailResponseBody.CertificateChainList]?

    public var certificateId: Int32?

    public var certificateName: String?

    public var certificateSource: String?

    public var certificateStatus: String?

    public var commonName: String?

    public var companyId: Int64?

    public var contactId: Int64?

    public var csr: String?

    public var deploymentDesc: String?

    public var domain: String?

    public var existPrivateKey: Bool?

    public var fingerPrint: String?

    public var instanceId: String?

    public var issuer: String?

    public var keySize: Int32?

    public var notAfter: Int64?

    public var notBefore: Int64?

    public var ownerUserId: Int64?

    public var requestId: String?

    public var serial: String?

    public var subjectAlternativeNames: [String]?

    public var tags: [GetCertificateDetailResponseBody.Tags]?

    public var usingProductList: [String]?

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
        if self.algorithm != nil {
            map["Algorithm"] = self.algorithm!
        }
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.certificateChainList != nil {
            var tmp : [Any] = []
            for k in self.certificateChainList! {
                tmp.append(k.toMap())
            }
            map["CertificateChainList"] = tmp
        }
        if self.certificateId != nil {
            map["CertificateId"] = self.certificateId!
        }
        if self.certificateName != nil {
            map["CertificateName"] = self.certificateName!
        }
        if self.certificateSource != nil {
            map["CertificateSource"] = self.certificateSource!
        }
        if self.certificateStatus != nil {
            map["CertificateStatus"] = self.certificateStatus!
        }
        if self.commonName != nil {
            map["CommonName"] = self.commonName!
        }
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        if self.contactId != nil {
            map["ContactId"] = self.contactId!
        }
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.deploymentDesc != nil {
            map["DeploymentDesc"] = self.deploymentDesc!
        }
        if self.domain != nil {
            map["Domain"] = self.domain!
        }
        if self.existPrivateKey != nil {
            map["ExistPrivateKey"] = self.existPrivateKey!
        }
        if self.fingerPrint != nil {
            map["FingerPrint"] = self.fingerPrint!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.issuer != nil {
            map["Issuer"] = self.issuer!
        }
        if self.keySize != nil {
            map["KeySize"] = self.keySize!
        }
        if self.notAfter != nil {
            map["NotAfter"] = self.notAfter!
        }
        if self.notBefore != nil {
            map["NotBefore"] = self.notBefore!
        }
        if self.ownerUserId != nil {
            map["OwnerUserId"] = self.ownerUserId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.serial != nil {
            map["Serial"] = self.serial!
        }
        if self.subjectAlternativeNames != nil {
            map["SubjectAlternativeNames"] = self.subjectAlternativeNames!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        if self.usingProductList != nil {
            map["UsingProductList"] = self.usingProductList!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Algorithm"] as? String {
            self.algorithm = value
        }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CertificateChainList"] as? [Any?] {
            var tmp : [GetCertificateDetailResponseBody.CertificateChainList] = []
            for v in value {
                if v != nil {
                    var model = GetCertificateDetailResponseBody.CertificateChainList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.certificateChainList = tmp
        }
        if let value = dict["CertificateId"] as? Int32 {
            self.certificateId = value
        }
        if let value = dict["CertificateName"] as? String {
            self.certificateName = value
        }
        if let value = dict["CertificateSource"] as? String {
            self.certificateSource = value
        }
        if let value = dict["CertificateStatus"] as? String {
            self.certificateStatus = value
        }
        if let value = dict["CommonName"] as? String {
            self.commonName = value
        }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
        if let value = dict["ContactId"] as? Int64 {
            self.contactId = value
        }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["DeploymentDesc"] as? String {
            self.deploymentDesc = value
        }
        if let value = dict["Domain"] as? String {
            self.domain = value
        }
        if let value = dict["ExistPrivateKey"] as? Bool {
            self.existPrivateKey = value
        }
        if let value = dict["FingerPrint"] as? String {
            self.fingerPrint = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Issuer"] as? String {
            self.issuer = value
        }
        if let value = dict["KeySize"] as? Int32 {
            self.keySize = value
        }
        if let value = dict["NotAfter"] as? Int64 {
            self.notAfter = value
        }
        if let value = dict["NotBefore"] as? Int64 {
            self.notBefore = value
        }
        if let value = dict["OwnerUserId"] as? Int64 {
            self.ownerUserId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Serial"] as? String {
            self.serial = value
        }
        if let value = dict["SubjectAlternativeNames"] as? [String] {
            self.subjectAlternativeNames = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [GetCertificateDetailResponseBody.Tags] = []
            for v in value {
                if v != nil {
                    var model = GetCertificateDetailResponseBody.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["UsingProductList"] as? [String] {
            self.usingProductList = value
        }
    }
}

public class GetCertificateDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCertificateDetailResponseBody?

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
            var model = GetCertificateDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCertificatePackageCountRequest : Tea.TeaModel {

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
    }
}

public class GetCertificatePackageCountResponseBody : Tea.TeaModel {
    public var noticeCountDetail: String?

    public var productCountList: String?

    public var proxyCountDetail: String?

    public var requestId: String?

    public var totalCountDetail: String?

    public var trusteeCountDetail: String?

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
        if self.noticeCountDetail != nil {
            map["NoticeCountDetail"] = self.noticeCountDetail!
        }
        if self.productCountList != nil {
            map["ProductCountList"] = self.productCountList!
        }
        if self.proxyCountDetail != nil {
            map["ProxyCountDetail"] = self.proxyCountDetail!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCountDetail != nil {
            map["TotalCountDetail"] = self.totalCountDetail!
        }
        if self.trusteeCountDetail != nil {
            map["TrusteeCountDetail"] = self.trusteeCountDetail!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["NoticeCountDetail"] as? String {
            self.noticeCountDetail = value
        }
        if let value = dict["ProductCountList"] as? String {
            self.productCountList = value
        }
        if let value = dict["ProxyCountDetail"] as? String {
            self.proxyCountDetail = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCountDetail"] as? String {
            self.totalCountDetail = value
        }
        if let value = dict["TrusteeCountDetail"] as? String {
            self.trusteeCountDetail = value
        }
    }
}

public class GetCertificatePackageCountResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCertificatePackageCountResponseBody?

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
            var model = GetCertificatePackageCountResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCompanyRequest : Tea.TeaModel {
    public var companyId: Int64?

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
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
    }
}

public class GetCompanyResponseBody : Tea.TeaModel {
    public var city: String?

    public var companyAddress: String?

    public var companyCode: String?

    public var companyEmail: String?

    public var companyId: Int64?

    public var companyName: String?

    public var companyPhone: String?

    public var companyType: Int32?

    public var countryCode: String?

    public var department: String?

    public var lang: String?

    public var postCode: String?

    public var province: String?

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
        if self.city != nil {
            map["City"] = self.city!
        }
        if self.companyAddress != nil {
            map["CompanyAddress"] = self.companyAddress!
        }
        if self.companyCode != nil {
            map["CompanyCode"] = self.companyCode!
        }
        if self.companyEmail != nil {
            map["CompanyEmail"] = self.companyEmail!
        }
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        if self.companyName != nil {
            map["CompanyName"] = self.companyName!
        }
        if self.companyPhone != nil {
            map["CompanyPhone"] = self.companyPhone!
        }
        if self.companyType != nil {
            map["CompanyType"] = self.companyType!
        }
        if self.countryCode != nil {
            map["CountryCode"] = self.countryCode!
        }
        if self.department != nil {
            map["Department"] = self.department!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.postCode != nil {
            map["PostCode"] = self.postCode!
        }
        if self.province != nil {
            map["Province"] = self.province!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["City"] as? String {
            self.city = value
        }
        if let value = dict["CompanyAddress"] as? String {
            self.companyAddress = value
        }
        if let value = dict["CompanyCode"] as? String {
            self.companyCode = value
        }
        if let value = dict["CompanyEmail"] as? String {
            self.companyEmail = value
        }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
        if let value = dict["CompanyName"] as? String {
            self.companyName = value
        }
        if let value = dict["CompanyPhone"] as? String {
            self.companyPhone = value
        }
        if let value = dict["CompanyType"] as? Int32 {
            self.companyType = value
        }
        if let value = dict["CountryCode"] as? String {
            self.countryCode = value
        }
        if let value = dict["Department"] as? String {
            self.department = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["PostCode"] as? String {
            self.postCode = value
        }
        if let value = dict["Province"] as? String {
            self.province = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetCompanyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCompanyResponseBody?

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
            var model = GetCompanyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetContactRequest : Tea.TeaModel {
    public var contactId: Int64?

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
        if self.contactId != nil {
            map["ContactId"] = self.contactId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactId"] as? Int64 {
            self.contactId = value
        }
    }
}

public class GetContactResponseBody : Tea.TeaModel {
    public var contactId: Int64?

    public var email: String?

    public var emailStatus: Int32?

    public var idCard: String?

    public var mobile: String?

    public var mobileStatus: Int32?

    public var name: String?

    public var requestId: String?

    public var webhookList: [String]?

    public var webhooks: String?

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
        if self.contactId != nil {
            map["ContactId"] = self.contactId!
        }
        if self.email != nil {
            map["Email"] = self.email!
        }
        if self.emailStatus != nil {
            map["EmailStatus"] = self.emailStatus!
        }
        if self.idCard != nil {
            map["IdCard"] = self.idCard!
        }
        if self.mobile != nil {
            map["Mobile"] = self.mobile!
        }
        if self.mobileStatus != nil {
            map["MobileStatus"] = self.mobileStatus!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.webhookList != nil {
            map["WebhookList"] = self.webhookList!
        }
        if self.webhooks != nil {
            map["Webhooks"] = self.webhooks!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactId"] as? Int64 {
            self.contactId = value
        }
        if let value = dict["Email"] as? String {
            self.email = value
        }
        if let value = dict["EmailStatus"] as? Int32 {
            self.emailStatus = value
        }
        if let value = dict["IdCard"] as? String {
            self.idCard = value
        }
        if let value = dict["Mobile"] as? String {
            self.mobile = value
        }
        if let value = dict["MobileStatus"] as? Int32 {
            self.mobileStatus = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["WebhookList"] as? [String] {
            self.webhookList = value
        }
        if let value = dict["Webhooks"] as? String {
            self.webhooks = value
        }
    }
}

public class GetContactResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetContactResponseBody?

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
            var model = GetContactResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCsrDetailRequest : Tea.TeaModel {
    public var csrId: Int64?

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
        if self.csrId != nil {
            map["CsrId"] = self.csrId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CsrId"] as? Int64 {
            self.csrId = value
        }
    }
}

public class GetCsrDetailResponseBody : Tea.TeaModel {
    public var csr: String?

    public var privateKey: String?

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
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.privateKey != nil {
            map["PrivateKey"] = self.privateKey!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["PrivateKey"] as? String {
            self.privateKey = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetCsrDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCsrDetailResponseBody?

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
            var model = GetCsrDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetInstanceDetailRequest : Tea.TeaModel {
    public var instanceId: String?

    public var ownerUserId: Int64?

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
        if self.ownerUserId != nil {
            map["OwnerUserId"] = self.ownerUserId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["OwnerUserId"] as? Int64 {
            self.ownerUserId = value
        }
    }
}

public class GetInstanceDetailResponseBody : Tea.TeaModel {
    public class DingGroupList : Tea.TeaModel {
        public var dingGroupInstanceId: String?

        public var dingGroupName: String?

        public var dingGroupType: String?

        public var dingGroupUrl: String?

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
            if self.dingGroupInstanceId != nil {
                map["DingGroupInstanceId"] = self.dingGroupInstanceId!
            }
            if self.dingGroupName != nil {
                map["DingGroupName"] = self.dingGroupName!
            }
            if self.dingGroupType != nil {
                map["DingGroupType"] = self.dingGroupType!
            }
            if self.dingGroupUrl != nil {
                map["DingGroupUrl"] = self.dingGroupUrl!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DingGroupInstanceId"] as? String {
                self.dingGroupInstanceId = value
            }
            if let value = dict["DingGroupName"] as? String {
                self.dingGroupName = value
            }
            if let value = dict["DingGroupType"] as? String {
                self.dingGroupType = value
            }
            if let value = dict["DingGroupUrl"] as? String {
                self.dingGroupUrl = value
            }
        }
    }
    public class DomainValidationList : Tea.TeaModel {
        public var cname: String?

        public var cnameKey: String?

        public var domain: String?

        public var rootDomain: String?

        public var validationKey: String?

        public var validationType: String?

        public var validationValue: String?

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
            if self.cname != nil {
                map["Cname"] = self.cname!
            }
            if self.cnameKey != nil {
                map["CnameKey"] = self.cnameKey!
            }
            if self.domain != nil {
                map["Domain"] = self.domain!
            }
            if self.rootDomain != nil {
                map["RootDomain"] = self.rootDomain!
            }
            if self.validationKey != nil {
                map["ValidationKey"] = self.validationKey!
            }
            if self.validationType != nil {
                map["ValidationType"] = self.validationType!
            }
            if self.validationValue != nil {
                map["ValidationValue"] = self.validationValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Cname"] as? String {
                self.cname = value
            }
            if let value = dict["CnameKey"] as? String {
                self.cnameKey = value
            }
            if let value = dict["Domain"] as? String {
                self.domain = value
            }
            if let value = dict["RootDomain"] as? String {
                self.rootDomain = value
            }
            if let value = dict["ValidationKey"] as? String {
                self.validationKey = value
            }
            if let value = dict["ValidationType"] as? String {
                self.validationType = value
            }
            if let value = dict["ValidationValue"] as? String {
                self.validationValue = value
            }
        }
    }
    public class Tags : Tea.TeaModel {
        public var tagKey: String?

        public var tagValue: String?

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
            if self.tagKey != nil {
                map["TagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["TagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["TagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var autoReissue: String?

    public var autoReissueFlag: Int32?

    public var autoRenewalStatus: String?

    public var averageWaitingTime: String?

    public var brand: String?

    public var certIdentifier: String?

    public var certificateId: Int32?

    public var certificateName: String?

    public var certificateNotAfter: Int64?

    public var certificateNotBefore: Int64?

    public var certificateRevokeTime: Int64?

    public var certificateStatus: String?

    public var certificateType: String?

    public var city: String?

    public var companyId: Int64?

    public var contactIdList: [Int64]?

    public var countryCode: String?

    public var csr: String?

    public var deploymentResourceCount: Int32?

    public var deploymentUseCount: Int32?

    public var dingGroupList: [GetInstanceDetailResponseBody.DingGroupList]?

    public var domain: String?

    public var domainValidationList: [GetInstanceDetailResponseBody.DomainValidationList]?

    public var fullDomainCount: Int32?

    public var generateCsrMethod: String?

    public var instanceEndTime: Int64?

    public var instanceId: String?

    public var instanceStartTime: Int64?

    public var instanceType: String?

    public var keyAlgorithm: String?

    public var monitorExpandFlag: Int32?

    public var monitorUseCount: Int32?

    public var orderEndTime: Int64?

    public var orderProgress: String?

    public var orderStartTime: Int64?

    public var ownerUserId: Int64?

    public var pendingResult: String?

    public var province: String?

    public var requestId: String?

    public var resourceGroupId: String?

    public var spec: String?

    public var status: String?

    public var tags: [GetInstanceDetailResponseBody.Tags]?

    public var totalDeploymentCount: Int32?

    public var totalMonitorCount: Int32?

    public var upgradeStatus: String?

    public var validationMethod: String?

    public var versionType: String?

    public var wildcardDomainCount: Int32?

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
        if self.autoReissue != nil {
            map["AutoReissue"] = self.autoReissue!
        }
        if self.autoReissueFlag != nil {
            map["AutoReissueFlag"] = self.autoReissueFlag!
        }
        if self.autoRenewalStatus != nil {
            map["AutoRenewalStatus"] = self.autoRenewalStatus!
        }
        if self.averageWaitingTime != nil {
            map["AverageWaitingTime"] = self.averageWaitingTime!
        }
        if self.brand != nil {
            map["Brand"] = self.brand!
        }
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.certificateId != nil {
            map["CertificateId"] = self.certificateId!
        }
        if self.certificateName != nil {
            map["CertificateName"] = self.certificateName!
        }
        if self.certificateNotAfter != nil {
            map["CertificateNotAfter"] = self.certificateNotAfter!
        }
        if self.certificateNotBefore != nil {
            map["CertificateNotBefore"] = self.certificateNotBefore!
        }
        if self.certificateRevokeTime != nil {
            map["CertificateRevokeTime"] = self.certificateRevokeTime!
        }
        if self.certificateStatus != nil {
            map["CertificateStatus"] = self.certificateStatus!
        }
        if self.certificateType != nil {
            map["CertificateType"] = self.certificateType!
        }
        if self.city != nil {
            map["City"] = self.city!
        }
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        if self.contactIdList != nil {
            map["ContactIdList"] = self.contactIdList!
        }
        if self.countryCode != nil {
            map["CountryCode"] = self.countryCode!
        }
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.deploymentResourceCount != nil {
            map["DeploymentResourceCount"] = self.deploymentResourceCount!
        }
        if self.deploymentUseCount != nil {
            map["DeploymentUseCount"] = self.deploymentUseCount!
        }
        if self.dingGroupList != nil {
            var tmp : [Any] = []
            for k in self.dingGroupList! {
                tmp.append(k.toMap())
            }
            map["DingGroupList"] = tmp
        }
        if self.domain != nil {
            map["Domain"] = self.domain!
        }
        if self.domainValidationList != nil {
            var tmp : [Any] = []
            for k in self.domainValidationList! {
                tmp.append(k.toMap())
            }
            map["DomainValidationList"] = tmp
        }
        if self.fullDomainCount != nil {
            map["FullDomainCount"] = self.fullDomainCount!
        }
        if self.generateCsrMethod != nil {
            map["GenerateCsrMethod"] = self.generateCsrMethod!
        }
        if self.instanceEndTime != nil {
            map["InstanceEndTime"] = self.instanceEndTime!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.instanceStartTime != nil {
            map["InstanceStartTime"] = self.instanceStartTime!
        }
        if self.instanceType != nil {
            map["InstanceType"] = self.instanceType!
        }
        if self.keyAlgorithm != nil {
            map["KeyAlgorithm"] = self.keyAlgorithm!
        }
        if self.monitorExpandFlag != nil {
            map["MonitorExpandFlag"] = self.monitorExpandFlag!
        }
        if self.monitorUseCount != nil {
            map["MonitorUseCount"] = self.monitorUseCount!
        }
        if self.orderEndTime != nil {
            map["OrderEndTime"] = self.orderEndTime!
        }
        if self.orderProgress != nil {
            map["OrderProgress"] = self.orderProgress!
        }
        if self.orderStartTime != nil {
            map["OrderStartTime"] = self.orderStartTime!
        }
        if self.ownerUserId != nil {
            map["OwnerUserId"] = self.ownerUserId!
        }
        if self.pendingResult != nil {
            map["PendingResult"] = self.pendingResult!
        }
        if self.province != nil {
            map["Province"] = self.province!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.spec != nil {
            map["Spec"] = self.spec!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        if self.totalDeploymentCount != nil {
            map["TotalDeploymentCount"] = self.totalDeploymentCount!
        }
        if self.totalMonitorCount != nil {
            map["TotalMonitorCount"] = self.totalMonitorCount!
        }
        if self.upgradeStatus != nil {
            map["UpgradeStatus"] = self.upgradeStatus!
        }
        if self.validationMethod != nil {
            map["ValidationMethod"] = self.validationMethod!
        }
        if self.versionType != nil {
            map["VersionType"] = self.versionType!
        }
        if self.wildcardDomainCount != nil {
            map["WildcardDomainCount"] = self.wildcardDomainCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoReissue"] as? String {
            self.autoReissue = value
        }
        if let value = dict["AutoReissueFlag"] as? Int32 {
            self.autoReissueFlag = value
        }
        if let value = dict["AutoRenewalStatus"] as? String {
            self.autoRenewalStatus = value
        }
        if let value = dict["AverageWaitingTime"] as? String {
            self.averageWaitingTime = value
        }
        if let value = dict["Brand"] as? String {
            self.brand = value
        }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CertificateId"] as? Int32 {
            self.certificateId = value
        }
        if let value = dict["CertificateName"] as? String {
            self.certificateName = value
        }
        if let value = dict["CertificateNotAfter"] as? Int64 {
            self.certificateNotAfter = value
        }
        if let value = dict["CertificateNotBefore"] as? Int64 {
            self.certificateNotBefore = value
        }
        if let value = dict["CertificateRevokeTime"] as? Int64 {
            self.certificateRevokeTime = value
        }
        if let value = dict["CertificateStatus"] as? String {
            self.certificateStatus = value
        }
        if let value = dict["CertificateType"] as? String {
            self.certificateType = value
        }
        if let value = dict["City"] as? String {
            self.city = value
        }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
        if let value = dict["ContactIdList"] as? [Int64] {
            self.contactIdList = value
        }
        if let value = dict["CountryCode"] as? String {
            self.countryCode = value
        }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["DeploymentResourceCount"] as? Int32 {
            self.deploymentResourceCount = value
        }
        if let value = dict["DeploymentUseCount"] as? Int32 {
            self.deploymentUseCount = value
        }
        if let value = dict["DingGroupList"] as? [Any?] {
            var tmp : [GetInstanceDetailResponseBody.DingGroupList] = []
            for v in value {
                if v != nil {
                    var model = GetInstanceDetailResponseBody.DingGroupList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.dingGroupList = tmp
        }
        if let value = dict["Domain"] as? String {
            self.domain = value
        }
        if let value = dict["DomainValidationList"] as? [Any?] {
            var tmp : [GetInstanceDetailResponseBody.DomainValidationList] = []
            for v in value {
                if v != nil {
                    var model = GetInstanceDetailResponseBody.DomainValidationList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.domainValidationList = tmp
        }
        if let value = dict["FullDomainCount"] as? Int32 {
            self.fullDomainCount = value
        }
        if let value = dict["GenerateCsrMethod"] as? String {
            self.generateCsrMethod = value
        }
        if let value = dict["InstanceEndTime"] as? Int64 {
            self.instanceEndTime = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["InstanceStartTime"] as? Int64 {
            self.instanceStartTime = value
        }
        if let value = dict["InstanceType"] as? String {
            self.instanceType = value
        }
        if let value = dict["KeyAlgorithm"] as? String {
            self.keyAlgorithm = value
        }
        if let value = dict["MonitorExpandFlag"] as? Int32 {
            self.monitorExpandFlag = value
        }
        if let value = dict["MonitorUseCount"] as? Int32 {
            self.monitorUseCount = value
        }
        if let value = dict["OrderEndTime"] as? Int64 {
            self.orderEndTime = value
        }
        if let value = dict["OrderProgress"] as? String {
            self.orderProgress = value
        }
        if let value = dict["OrderStartTime"] as? Int64 {
            self.orderStartTime = value
        }
        if let value = dict["OwnerUserId"] as? Int64 {
            self.ownerUserId = value
        }
        if let value = dict["PendingResult"] as? String {
            self.pendingResult = value
        }
        if let value = dict["Province"] as? String {
            self.province = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["Spec"] as? String {
            self.spec = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [GetInstanceDetailResponseBody.Tags] = []
            for v in value {
                if v != nil {
                    var model = GetInstanceDetailResponseBody.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["TotalDeploymentCount"] as? Int32 {
            self.totalDeploymentCount = value
        }
        if let value = dict["TotalMonitorCount"] as? Int32 {
            self.totalMonitorCount = value
        }
        if let value = dict["UpgradeStatus"] as? String {
            self.upgradeStatus = value
        }
        if let value = dict["ValidationMethod"] as? String {
            self.validationMethod = value
        }
        if let value = dict["VersionType"] as? String {
            self.versionType = value
        }
        if let value = dict["WildcardDomainCount"] as? Int32 {
            self.wildcardDomainCount = value
        }
    }
}

public class GetInstanceDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetInstanceDetailResponseBody?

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
            var model = GetInstanceDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetInstanceSummaryRequest : Tea.TeaModel {
    public var instanceType: String?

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
        if self.instanceType != nil {
            map["InstanceType"] = self.instanceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceType"] as? String {
            self.instanceType = value
        }
    }
}

public class GetInstanceSummaryResponseBody : Tea.TeaModel {
    public var autoReissueCount: Int32?

    public var certificateCount: Int32?

    public var inactiveCount: Int32?

    public var requestId: String?

    public var totalCount: Int32?

    public var trusteeCount: String?

    public var willExpireCount: Int32?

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
        if self.autoReissueCount != nil {
            map["AutoReissueCount"] = self.autoReissueCount!
        }
        if self.certificateCount != nil {
            map["CertificateCount"] = self.certificateCount!
        }
        if self.inactiveCount != nil {
            map["InactiveCount"] = self.inactiveCount!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.trusteeCount != nil {
            map["TrusteeCount"] = self.trusteeCount!
        }
        if self.willExpireCount != nil {
            map["WillExpireCount"] = self.willExpireCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoReissueCount"] as? Int32 {
            self.autoReissueCount = value
        }
        if let value = dict["CertificateCount"] as? Int32 {
            self.certificateCount = value
        }
        if let value = dict["InactiveCount"] as? Int32 {
            self.inactiveCount = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["TrusteeCount"] as? String {
            self.trusteeCount = value
        }
        if let value = dict["WillExpireCount"] as? Int32 {
            self.willExpireCount = value
        }
    }
}

public class GetInstanceSummaryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetInstanceSummaryResponseBody?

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
            var model = GetInstanceSummaryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetMatchedResourcesRequest : Tea.TeaModel {
    public var certIds: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var resourceScope: String?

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
        if self.certIds != nil {
            map["CertIds"] = self.certIds!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.resourceScope != nil {
            map["ResourceScope"] = self.resourceScope!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIds"] as? String {
            self.certIds = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["ResourceScope"] as? String {
            self.resourceScope = value
        }
    }
}

public class GetMatchedResourcesResponseBody : Tea.TeaModel {
    public var data: Any?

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
        if self.data != nil {
            map["Data"] = self.data!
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
        if let value = dict["Data"] as? Any {
            self.data = value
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

public class GetMatchedResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetMatchedResourcesResponseBody?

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
            var model = GetMatchedResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRiskCountResponseBody : Tea.TeaModel {
    public var aliyunAssetCertificateExpiredCount: Int32?

    public var aliyunAssetCertificateWillExpiredCount: Int32?

    public var buyCertificateExpireCount: Int32?

    public var buyCertificateNotDeploymentCount: Int32?

    public var buyCertificateNotTrusteeCount: Int32?

    public var buyCertificateWillExpiredCount: Int32?

    public var buyCheckedFailCount: Int32?

    public var domainAssetNotMonitorCount: Int32?

    public var freeCertificateExpireCount: Int32?

    public var freeCertificateNotDeploymentCount: Int32?

    public var freeCertificateWillExpiredCount: Int32?

    public var freeCheckedFailCount: Int32?

    public var multiCloudAssetCertificateExpiredCount: Int32?

    public var multiCloudAssetCertificateWillExpiredCount: Int32?

    public var requestId: String?

    public var uploadCertificateExpireCount: Int32?

    public var uploadCertificateNotDeploymentCount: Int32?

    public var uploadCertificateNotNoticeCount: Int32?

    public var uploadCertificateWillExpiredCount: Int32?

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
        if self.aliyunAssetCertificateExpiredCount != nil {
            map["AliyunAssetCertificateExpiredCount"] = self.aliyunAssetCertificateExpiredCount!
        }
        if self.aliyunAssetCertificateWillExpiredCount != nil {
            map["AliyunAssetCertificateWillExpiredCount"] = self.aliyunAssetCertificateWillExpiredCount!
        }
        if self.buyCertificateExpireCount != nil {
            map["BuyCertificateExpireCount"] = self.buyCertificateExpireCount!
        }
        if self.buyCertificateNotDeploymentCount != nil {
            map["BuyCertificateNotDeploymentCount"] = self.buyCertificateNotDeploymentCount!
        }
        if self.buyCertificateNotTrusteeCount != nil {
            map["BuyCertificateNotTrusteeCount"] = self.buyCertificateNotTrusteeCount!
        }
        if self.buyCertificateWillExpiredCount != nil {
            map["BuyCertificateWillExpiredCount"] = self.buyCertificateWillExpiredCount!
        }
        if self.buyCheckedFailCount != nil {
            map["BuyCheckedFailCount"] = self.buyCheckedFailCount!
        }
        if self.domainAssetNotMonitorCount != nil {
            map["DomainAssetNotMonitorCount"] = self.domainAssetNotMonitorCount!
        }
        if self.freeCertificateExpireCount != nil {
            map["FreeCertificateExpireCount"] = self.freeCertificateExpireCount!
        }
        if self.freeCertificateNotDeploymentCount != nil {
            map["FreeCertificateNotDeploymentCount"] = self.freeCertificateNotDeploymentCount!
        }
        if self.freeCertificateWillExpiredCount != nil {
            map["FreeCertificateWillExpiredCount"] = self.freeCertificateWillExpiredCount!
        }
        if self.freeCheckedFailCount != nil {
            map["FreeCheckedFailCount"] = self.freeCheckedFailCount!
        }
        if self.multiCloudAssetCertificateExpiredCount != nil {
            map["MultiCloudAssetCertificateExpiredCount"] = self.multiCloudAssetCertificateExpiredCount!
        }
        if self.multiCloudAssetCertificateWillExpiredCount != nil {
            map["MultiCloudAssetCertificateWillExpiredCount"] = self.multiCloudAssetCertificateWillExpiredCount!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.uploadCertificateExpireCount != nil {
            map["UploadCertificateExpireCount"] = self.uploadCertificateExpireCount!
        }
        if self.uploadCertificateNotDeploymentCount != nil {
            map["UploadCertificateNotDeploymentCount"] = self.uploadCertificateNotDeploymentCount!
        }
        if self.uploadCertificateNotNoticeCount != nil {
            map["UploadCertificateNotNoticeCount"] = self.uploadCertificateNotNoticeCount!
        }
        if self.uploadCertificateWillExpiredCount != nil {
            map["UploadCertificateWillExpiredCount"] = self.uploadCertificateWillExpiredCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AliyunAssetCertificateExpiredCount"] as? Int32 {
            self.aliyunAssetCertificateExpiredCount = value
        }
        if let value = dict["AliyunAssetCertificateWillExpiredCount"] as? Int32 {
            self.aliyunAssetCertificateWillExpiredCount = value
        }
        if let value = dict["BuyCertificateExpireCount"] as? Int32 {
            self.buyCertificateExpireCount = value
        }
        if let value = dict["BuyCertificateNotDeploymentCount"] as? Int32 {
            self.buyCertificateNotDeploymentCount = value
        }
        if let value = dict["BuyCertificateNotTrusteeCount"] as? Int32 {
            self.buyCertificateNotTrusteeCount = value
        }
        if let value = dict["BuyCertificateWillExpiredCount"] as? Int32 {
            self.buyCertificateWillExpiredCount = value
        }
        if let value = dict["BuyCheckedFailCount"] as? Int32 {
            self.buyCheckedFailCount = value
        }
        if let value = dict["DomainAssetNotMonitorCount"] as? Int32 {
            self.domainAssetNotMonitorCount = value
        }
        if let value = dict["FreeCertificateExpireCount"] as? Int32 {
            self.freeCertificateExpireCount = value
        }
        if let value = dict["FreeCertificateNotDeploymentCount"] as? Int32 {
            self.freeCertificateNotDeploymentCount = value
        }
        if let value = dict["FreeCertificateWillExpiredCount"] as? Int32 {
            self.freeCertificateWillExpiredCount = value
        }
        if let value = dict["FreeCheckedFailCount"] as? Int32 {
            self.freeCheckedFailCount = value
        }
        if let value = dict["MultiCloudAssetCertificateExpiredCount"] as? Int32 {
            self.multiCloudAssetCertificateExpiredCount = value
        }
        if let value = dict["MultiCloudAssetCertificateWillExpiredCount"] as? Int32 {
            self.multiCloudAssetCertificateWillExpiredCount = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["UploadCertificateExpireCount"] as? Int32 {
            self.uploadCertificateExpireCount = value
        }
        if let value = dict["UploadCertificateNotDeploymentCount"] as? Int32 {
            self.uploadCertificateNotDeploymentCount = value
        }
        if let value = dict["UploadCertificateNotNoticeCount"] as? Int32 {
            self.uploadCertificateNotNoticeCount = value
        }
        if let value = dict["UploadCertificateWillExpiredCount"] as? Int32 {
            self.uploadCertificateWillExpiredCount = value
        }
    }
}

public class GetRiskCountResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRiskCountResponseBody?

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
            var model = GetRiskCountResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTaskAttributeRequest : Tea.TeaModel {
    public var taskId: String?

    public var taskType: String?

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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.taskType != nil {
            map["TaskType"] = self.taskType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["TaskType"] as? String {
            self.taskType = value
        }
    }
}

public class GetTaskAttributeResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var taskMessage: String?

    public var taskStatus: String?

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
        if self.taskMessage != nil {
            map["TaskMessage"] = self.taskMessage!
        }
        if self.taskStatus != nil {
            map["TaskStatus"] = self.taskStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TaskMessage"] as? String {
            self.taskMessage = value
        }
        if let value = dict["TaskStatus"] as? String {
            self.taskStatus = value
        }
    }
}

public class GetTaskAttributeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTaskAttributeResponseBody?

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
            var model = GetTaskAttributeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetUserCertificateDetailRequest : Tea.TeaModel {
    public var certFilter: Bool?

    public var certId: Int64?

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
        if self.certFilter != nil {
            map["CertFilter"] = self.certFilter!
        }
        if self.certId != nil {
            map["CertId"] = self.certId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertFilter"] as? Bool {
            self.certFilter = value
        }
        if let value = dict["CertId"] as? Int64 {
            self.certId = value
        }
    }
}

public class GetUserCertificateDetailResponseBody : Tea.TeaModel {
    public class CertChain : Tea.TeaModel {
        public var commonName: String?

        public var issuerCommonName: String?

        public var notAfter: Int64?

        public var notBefore: Int64?

        public var remainDay: Int32?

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
            if self.commonName != nil {
                map["CommonName"] = self.commonName!
            }
            if self.issuerCommonName != nil {
                map["IssuerCommonName"] = self.issuerCommonName!
            }
            if self.notAfter != nil {
                map["NotAfter"] = self.notAfter!
            }
            if self.notBefore != nil {
                map["NotBefore"] = self.notBefore!
            }
            if self.remainDay != nil {
                map["RemainDay"] = self.remainDay!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CommonName"] as? String {
                self.commonName = value
            }
            if let value = dict["IssuerCommonName"] as? String {
                self.issuerCommonName = value
            }
            if let value = dict["NotAfter"] as? Int64 {
                self.notAfter = value
            }
            if let value = dict["NotBefore"] as? Int64 {
                self.notBefore = value
            }
            if let value = dict["RemainDay"] as? Int32 {
                self.remainDay = value
            }
        }
    }
    public class Tags : Tea.TeaModel {
        public var tagKey: String?

        public var tagValue: String?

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
            if self.tagKey != nil {
                map["TagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["TagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["TagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var algorithm: String?

    public var buyInAliyun: Bool?

    public var cert: String?

    public var certChain: [GetUserCertificateDetailResponseBody.CertChain]?

    public var certIdentifier: String?

    public var certSha2: String?

    public var city: String?

    public var common: String?

    public var country: String?

    public var encryptCert: String?

    public var encryptPrivateKey: String?

    public var endDate: String?

    public var expired: Bool?

    public var fingerprint: String?

    public var id: Int64?

    public var instanceId: String?

    public var issuer: String?

    public var key: String?

    public var name: String?

    public var notAfter: Int64?

    public var notBefore: Int64?

    public var orderId: Int64?

    public var orgName: String?

    public var ownerUserId: Int64?

    public var province: String?

    public var requestId: String?

    public var resourceGroupId: String?

    public var sans: String?

    public var serialNo: String?

    public var sha2: String?

    public var signCert: String?

    public var signPrivateKey: String?

    public var startDate: String?

    public var tags: [GetUserCertificateDetailResponseBody.Tags]?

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
        if self.algorithm != nil {
            map["Algorithm"] = self.algorithm!
        }
        if self.buyInAliyun != nil {
            map["BuyInAliyun"] = self.buyInAliyun!
        }
        if self.cert != nil {
            map["Cert"] = self.cert!
        }
        if self.certChain != nil {
            var tmp : [Any] = []
            for k in self.certChain! {
                tmp.append(k.toMap())
            }
            map["CertChain"] = tmp
        }
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.certSha2 != nil {
            map["CertSha2"] = self.certSha2!
        }
        if self.city != nil {
            map["City"] = self.city!
        }
        if self.common != nil {
            map["Common"] = self.common!
        }
        if self.country != nil {
            map["Country"] = self.country!
        }
        if self.encryptCert != nil {
            map["EncryptCert"] = self.encryptCert!
        }
        if self.encryptPrivateKey != nil {
            map["EncryptPrivateKey"] = self.encryptPrivateKey!
        }
        if self.endDate != nil {
            map["EndDate"] = self.endDate!
        }
        if self.expired != nil {
            map["Expired"] = self.expired!
        }
        if self.fingerprint != nil {
            map["Fingerprint"] = self.fingerprint!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.issuer != nil {
            map["Issuer"] = self.issuer!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.notAfter != nil {
            map["NotAfter"] = self.notAfter!
        }
        if self.notBefore != nil {
            map["NotBefore"] = self.notBefore!
        }
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.orgName != nil {
            map["OrgName"] = self.orgName!
        }
        if self.ownerUserId != nil {
            map["OwnerUserId"] = self.ownerUserId!
        }
        if self.province != nil {
            map["Province"] = self.province!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.sans != nil {
            map["Sans"] = self.sans!
        }
        if self.serialNo != nil {
            map["SerialNo"] = self.serialNo!
        }
        if self.sha2 != nil {
            map["Sha2"] = self.sha2!
        }
        if self.signCert != nil {
            map["SignCert"] = self.signCert!
        }
        if self.signPrivateKey != nil {
            map["SignPrivateKey"] = self.signPrivateKey!
        }
        if self.startDate != nil {
            map["StartDate"] = self.startDate!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Algorithm"] as? String {
            self.algorithm = value
        }
        if let value = dict["BuyInAliyun"] as? Bool {
            self.buyInAliyun = value
        }
        if let value = dict["Cert"] as? String {
            self.cert = value
        }
        if let value = dict["CertChain"] as? [Any?] {
            var tmp : [GetUserCertificateDetailResponseBody.CertChain] = []
            for v in value {
                if v != nil {
                    var model = GetUserCertificateDetailResponseBody.CertChain()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.certChain = tmp
        }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CertSha2"] as? String {
            self.certSha2 = value
        }
        if let value = dict["City"] as? String {
            self.city = value
        }
        if let value = dict["Common"] as? String {
            self.common = value
        }
        if let value = dict["Country"] as? String {
            self.country = value
        }
        if let value = dict["EncryptCert"] as? String {
            self.encryptCert = value
        }
        if let value = dict["EncryptPrivateKey"] as? String {
            self.encryptPrivateKey = value
        }
        if let value = dict["EndDate"] as? String {
            self.endDate = value
        }
        if let value = dict["Expired"] as? Bool {
            self.expired = value
        }
        if let value = dict["Fingerprint"] as? String {
            self.fingerprint = value
        }
        if let value = dict["Id"] as? Int64 {
            self.id = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Issuer"] as? String {
            self.issuer = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["NotAfter"] as? Int64 {
            self.notAfter = value
        }
        if let value = dict["NotBefore"] as? Int64 {
            self.notBefore = value
        }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["OrgName"] as? String {
            self.orgName = value
        }
        if let value = dict["OwnerUserId"] as? Int64 {
            self.ownerUserId = value
        }
        if let value = dict["Province"] as? String {
            self.province = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["Sans"] as? String {
            self.sans = value
        }
        if let value = dict["SerialNo"] as? String {
            self.serialNo = value
        }
        if let value = dict["Sha2"] as? String {
            self.sha2 = value
        }
        if let value = dict["SignCert"] as? String {
            self.signCert = value
        }
        if let value = dict["SignPrivateKey"] as? String {
            self.signPrivateKey = value
        }
        if let value = dict["StartDate"] as? String {
            self.startDate = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [GetUserCertificateDetailResponseBody.Tags] = []
            for v in value {
                if v != nil {
                    var model = GetUserCertificateDetailResponseBody.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
    }
}

public class GetUserCertificateDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetUserCertificateDetailResponseBody?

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
            var model = GetUserCertificateDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAssetCountRequest : Tea.TeaModel {
    public var currentPage: Int64?

    public var endDate: Int64?

    public var showSize: Int64?

    public var startDate: Int64?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.endDate != nil {
            map["EndDate"] = self.endDate!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.startDate != nil {
            map["StartDate"] = self.startDate!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["EndDate"] as? Int64 {
            self.endDate = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["StartDate"] as? Int64 {
            self.startDate = value
        }
    }
}

public class ListAssetCountResponseBody : Tea.TeaModel {
    public class AssetCountList : Tea.TeaModel {
        public var aliyunAssetCount: Int64?

        public var certificateCount: Int32?

        public var countDate: Int64?

        public var domainAssetCount: Int32?

        public var multiCloudAssetCount: Int64?

        public var points: Int64?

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
            if self.aliyunAssetCount != nil {
                map["AliyunAssetCount"] = self.aliyunAssetCount!
            }
            if self.certificateCount != nil {
                map["CertificateCount"] = self.certificateCount!
            }
            if self.countDate != nil {
                map["CountDate"] = self.countDate!
            }
            if self.domainAssetCount != nil {
                map["DomainAssetCount"] = self.domainAssetCount!
            }
            if self.multiCloudAssetCount != nil {
                map["MultiCloudAssetCount"] = self.multiCloudAssetCount!
            }
            if self.points != nil {
                map["Points"] = self.points!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AliyunAssetCount"] as? Int64 {
                self.aliyunAssetCount = value
            }
            if let value = dict["CertificateCount"] as? Int32 {
                self.certificateCount = value
            }
            if let value = dict["CountDate"] as? Int64 {
                self.countDate = value
            }
            if let value = dict["DomainAssetCount"] as? Int32 {
                self.domainAssetCount = value
            }
            if let value = dict["MultiCloudAssetCount"] as? Int64 {
                self.multiCloudAssetCount = value
            }
            if let value = dict["Points"] as? Int64 {
                self.points = value
            }
        }
    }
    public var assetCountList: [ListAssetCountResponseBody.AssetCountList]?

    public var currentPage: Int64?

    public var requestId: String?

    public var showSize: Int64?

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
        if self.assetCountList != nil {
            var tmp : [Any] = []
            for k in self.assetCountList! {
                tmp.append(k.toMap())
            }
            map["AssetCountList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AssetCountList"] as? [Any?] {
            var tmp : [ListAssetCountResponseBody.AssetCountList] = []
            for v in value {
                if v != nil {
                    var model = ListAssetCountResponseBody.AssetCountList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.assetCountList = tmp
        }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListAssetCountResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAssetCountResponseBody?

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
            var model = ListAssetCountResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCertRequest : Tea.TeaModel {
    public var certType: String?

    public var currentPage: Int64?

    public var identifiers: String?

    public var keyWord: String?

    public var showSize: Int64?

    public var sourceType: String?

    public var status: String?

    public var warehouseId: Int64?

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
        if self.certType != nil {
            map["CertType"] = self.certType!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.identifiers != nil {
            map["Identifiers"] = self.identifiers!
        }
        if self.keyWord != nil {
            map["KeyWord"] = self.keyWord!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.sourceType != nil {
            map["SourceType"] = self.sourceType!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.warehouseId != nil {
            map["WarehouseId"] = self.warehouseId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertType"] as? String {
            self.certType = value
        }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["Identifiers"] as? String {
            self.identifiers = value
        }
        if let value = dict["KeyWord"] as? String {
            self.keyWord = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["SourceType"] as? String {
            self.sourceType = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["WarehouseId"] as? Int64 {
            self.warehouseId = value
        }
    }
}

public class ListCertResponseBody : Tea.TeaModel {
    public class CertList : Tea.TeaModel {
        public var afterDate: Int64?

        public var algorithm: String?

        public var beforeDate: Int64?

        public var certType: String?

        public var commonName: String?

        public var existPrivateKey: Bool?

        public var identifier: String?

        public var issuer: String?

        public var sans: String?

        public var serialNo: String?

        public var signAlgorithm: String?

        public var sourceType: String?

        public var status: String?

        public var whId: Int64?

        public var whInstanceId: String?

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
            if self.afterDate != nil {
                map["AfterDate"] = self.afterDate!
            }
            if self.algorithm != nil {
                map["Algorithm"] = self.algorithm!
            }
            if self.beforeDate != nil {
                map["BeforeDate"] = self.beforeDate!
            }
            if self.certType != nil {
                map["CertType"] = self.certType!
            }
            if self.commonName != nil {
                map["CommonName"] = self.commonName!
            }
            if self.existPrivateKey != nil {
                map["ExistPrivateKey"] = self.existPrivateKey!
            }
            if self.identifier != nil {
                map["Identifier"] = self.identifier!
            }
            if self.issuer != nil {
                map["Issuer"] = self.issuer!
            }
            if self.sans != nil {
                map["Sans"] = self.sans!
            }
            if self.serialNo != nil {
                map["SerialNo"] = self.serialNo!
            }
            if self.signAlgorithm != nil {
                map["SignAlgorithm"] = self.signAlgorithm!
            }
            if self.sourceType != nil {
                map["SourceType"] = self.sourceType!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.whId != nil {
                map["WhId"] = self.whId!
            }
            if self.whInstanceId != nil {
                map["WhInstanceId"] = self.whInstanceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AfterDate"] as? Int64 {
                self.afterDate = value
            }
            if let value = dict["Algorithm"] as? String {
                self.algorithm = value
            }
            if let value = dict["BeforeDate"] as? Int64 {
                self.beforeDate = value
            }
            if let value = dict["CertType"] as? String {
                self.certType = value
            }
            if let value = dict["CommonName"] as? String {
                self.commonName = value
            }
            if let value = dict["ExistPrivateKey"] as? Bool {
                self.existPrivateKey = value
            }
            if let value = dict["Identifier"] as? String {
                self.identifier = value
            }
            if let value = dict["Issuer"] as? String {
                self.issuer = value
            }
            if let value = dict["Sans"] as? String {
                self.sans = value
            }
            if let value = dict["SerialNo"] as? String {
                self.serialNo = value
            }
            if let value = dict["SignAlgorithm"] as? String {
                self.signAlgorithm = value
            }
            if let value = dict["SourceType"] as? String {
                self.sourceType = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["WhId"] as? Int64 {
                self.whId = value
            }
            if let value = dict["WhInstanceId"] as? String {
                self.whInstanceId = value
            }
        }
    }
    public var certList: [ListCertResponseBody.CertList]?

    public var currentPage: Int64?

    public var requestId: String?

    public var showSize: Int64?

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
        if self.certList != nil {
            var tmp : [Any] = []
            for k in self.certList! {
                tmp.append(k.toMap())
            }
            map["CertList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertList"] as? [Any?] {
            var tmp : [ListCertResponseBody.CertList] = []
            for v in value {
                if v != nil {
                    var model = ListCertResponseBody.CertList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.certList = tmp
        }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListCertResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCertResponseBody?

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
            var model = ListCertResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCertWarehouseRequest : Tea.TeaModel {
    public var currentPage: Int64?

    public var instanceId: String?

    public var name: String?

    public var showSize: Int64?

    public var type: String?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class ListCertWarehouseResponseBody : Tea.TeaModel {
    public class CertWarehouseList : Tea.TeaModel {
        public var endTime: Int64?

        public var instanceId: String?

        public var isExpired: Bool?

        public var name: String?

        public var pcaInstanceId: String?

        public var qps: Int64?

        public var type: String?

        public var whId: Int64?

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
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.isExpired != nil {
                map["IsExpired"] = self.isExpired!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.pcaInstanceId != nil {
                map["PcaInstanceId"] = self.pcaInstanceId!
            }
            if self.qps != nil {
                map["Qps"] = self.qps!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            if self.whId != nil {
                map["WhId"] = self.whId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["EndTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["IsExpired"] as? Bool {
                self.isExpired = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["PcaInstanceId"] as? String {
                self.pcaInstanceId = value
            }
            if let value = dict["Qps"] as? Int64 {
                self.qps = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
            if let value = dict["WhId"] as? Int64 {
                self.whId = value
            }
        }
    }
    public var certWarehouseList: [ListCertWarehouseResponseBody.CertWarehouseList]?

    public var currentPage: Int64?

    public var requestId: String?

    public var showSize: Int64?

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
        if self.certWarehouseList != nil {
            var tmp : [Any] = []
            for k in self.certWarehouseList! {
                tmp.append(k.toMap())
            }
            map["CertWarehouseList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertWarehouseList"] as? [Any?] {
            var tmp : [ListCertWarehouseResponseBody.CertWarehouseList] = []
            for v in value {
                if v != nil {
                    var model = ListCertWarehouseResponseBody.CertWarehouseList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.certWarehouseList = tmp
        }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListCertWarehouseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCertWarehouseResponseBody?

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
            var model = ListCertWarehouseResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCertificatesRequest : Tea.TeaModel {
    public var certificateSource: String?

    public var certificateStatus: String?

    public var currentPage: Int32?

    public var instanceId: String?

    public var keyword: String?

    public var resourceGroupId: String?

    public var showSize: Int32?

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
        if self.certificateSource != nil {
            map["CertificateSource"] = self.certificateSource!
        }
        if self.certificateStatus != nil {
            map["CertificateStatus"] = self.certificateStatus!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateSource"] as? String {
            self.certificateSource = value
        }
        if let value = dict["CertificateStatus"] as? String {
            self.certificateStatus = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
    }
}

public class ListCertificatesResponseBody : Tea.TeaModel {
    public class CertificateList : Tea.TeaModel {
        public var algorithm: String?

        public var certIdentifier: String?

        public var certificateId: String?

        public var certificateName: String?

        public var certificateSource: String?

        public var certificateStatus: String?

        public var commonName: String?

        public var deploymentDesc: String?

        public var domain: String?

        public var existPrivateKey: Bool?

        public var fingerPrint: String?

        public var instanceId: String?

        public var issuer: String?

        public var keySize: Int32?

        public var notAfter: Int64?

        public var notBefore: Int64?

        public var ownerUserId: Int64?

        public var serial: String?

        public var subjectAlternativeNames: [String]?

        public var usingProductList: [String]?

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
            if self.algorithm != nil {
                map["Algorithm"] = self.algorithm!
            }
            if self.certIdentifier != nil {
                map["CertIdentifier"] = self.certIdentifier!
            }
            if self.certificateId != nil {
                map["CertificateId"] = self.certificateId!
            }
            if self.certificateName != nil {
                map["CertificateName"] = self.certificateName!
            }
            if self.certificateSource != nil {
                map["CertificateSource"] = self.certificateSource!
            }
            if self.certificateStatus != nil {
                map["CertificateStatus"] = self.certificateStatus!
            }
            if self.commonName != nil {
                map["CommonName"] = self.commonName!
            }
            if self.deploymentDesc != nil {
                map["DeploymentDesc"] = self.deploymentDesc!
            }
            if self.domain != nil {
                map["Domain"] = self.domain!
            }
            if self.existPrivateKey != nil {
                map["ExistPrivateKey"] = self.existPrivateKey!
            }
            if self.fingerPrint != nil {
                map["FingerPrint"] = self.fingerPrint!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.issuer != nil {
                map["Issuer"] = self.issuer!
            }
            if self.keySize != nil {
                map["KeySize"] = self.keySize!
            }
            if self.notAfter != nil {
                map["NotAfter"] = self.notAfter!
            }
            if self.notBefore != nil {
                map["NotBefore"] = self.notBefore!
            }
            if self.ownerUserId != nil {
                map["OwnerUserId"] = self.ownerUserId!
            }
            if self.serial != nil {
                map["Serial"] = self.serial!
            }
            if self.subjectAlternativeNames != nil {
                map["SubjectAlternativeNames"] = self.subjectAlternativeNames!
            }
            if self.usingProductList != nil {
                map["UsingProductList"] = self.usingProductList!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Algorithm"] as? String {
                self.algorithm = value
            }
            if let value = dict["CertIdentifier"] as? String {
                self.certIdentifier = value
            }
            if let value = dict["CertificateId"] as? String {
                self.certificateId = value
            }
            if let value = dict["CertificateName"] as? String {
                self.certificateName = value
            }
            if let value = dict["CertificateSource"] as? String {
                self.certificateSource = value
            }
            if let value = dict["CertificateStatus"] as? String {
                self.certificateStatus = value
            }
            if let value = dict["CommonName"] as? String {
                self.commonName = value
            }
            if let value = dict["DeploymentDesc"] as? String {
                self.deploymentDesc = value
            }
            if let value = dict["Domain"] as? String {
                self.domain = value
            }
            if let value = dict["ExistPrivateKey"] as? Bool {
                self.existPrivateKey = value
            }
            if let value = dict["FingerPrint"] as? String {
                self.fingerPrint = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["Issuer"] as? String {
                self.issuer = value
            }
            if let value = dict["KeySize"] as? Int32 {
                self.keySize = value
            }
            if let value = dict["NotAfter"] as? Int64 {
                self.notAfter = value
            }
            if let value = dict["NotBefore"] as? Int64 {
                self.notBefore = value
            }
            if let value = dict["OwnerUserId"] as? Int64 {
                self.ownerUserId = value
            }
            if let value = dict["Serial"] as? String {
                self.serial = value
            }
            if let value = dict["SubjectAlternativeNames"] as? [String] {
                self.subjectAlternativeNames = value
            }
            if let value = dict["UsingProductList"] as? [String] {
                self.usingProductList = value
            }
        }
    }
    public var certificateList: [ListCertificatesResponseBody.CertificateList]?

    public var currentPage: Int32?

    public var requestId: String?

    public var showSize: Int32?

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
        if self.certificateList != nil {
            var tmp : [Any] = []
            for k in self.certificateList! {
                tmp.append(k.toMap())
            }
            map["CertificateList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateList"] as? [Any?] {
            var tmp : [ListCertificatesResponseBody.CertificateList] = []
            for v in value {
                if v != nil {
                    var model = ListCertificatesResponseBody.CertificateList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.certificateList = tmp
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListCertificatesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCertificatesResponseBody?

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
            var model = ListCertificatesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCloudAccessRequest : Tea.TeaModel {
    public var cloudName: String?

    public var currentPage: Int32?

    public var secretId: String?

    public var showSize: Int32?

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
        if self.cloudName != nil {
            map["CloudName"] = self.cloudName!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.secretId != nil {
            map["SecretId"] = self.secretId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CloudName"] as? String {
            self.cloudName = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["SecretId"] as? String {
            self.secretId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
    }
}

public class ListCloudAccessResponseBody : Tea.TeaModel {
    public class CloudAccessList : Tea.TeaModel {
        public var accessId: Int64?

        public var cloudName: String?

        public var secretId: String?

        public var serviceStatus: String?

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
            if self.accessId != nil {
                map["AccessId"] = self.accessId!
            }
            if self.cloudName != nil {
                map["CloudName"] = self.cloudName!
            }
            if self.secretId != nil {
                map["SecretId"] = self.secretId!
            }
            if self.serviceStatus != nil {
                map["ServiceStatus"] = self.serviceStatus!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccessId"] as? Int64 {
                self.accessId = value
            }
            if let value = dict["CloudName"] as? String {
                self.cloudName = value
            }
            if let value = dict["SecretId"] as? String {
                self.secretId = value
            }
            if let value = dict["ServiceStatus"] as? String {
                self.serviceStatus = value
            }
        }
    }
    public var cloudAccessList: [ListCloudAccessResponseBody.CloudAccessList]?

    public var currentPage: Int32?

    public var requestId: String?

    public var showSize: Int32?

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
        if self.cloudAccessList != nil {
            var tmp : [Any] = []
            for k in self.cloudAccessList! {
                tmp.append(k.toMap())
            }
            map["CloudAccessList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CloudAccessList"] as? [Any?] {
            var tmp : [ListCloudAccessResponseBody.CloudAccessList] = []
            for v in value {
                if v != nil {
                    var model = ListCloudAccessResponseBody.CloudAccessList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.cloudAccessList = tmp
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListCloudAccessResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCloudAccessResponseBody?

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
            var model = ListCloudAccessResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCloudResourcesRequest : Tea.TeaModel {
    public var certIds: [Int64]?

    public var cloudName: String?

    public var cloudProduct: String?

    public var currentPage: Int32?

    public var keyword: String?

    public var secretId: String?

    public var showSize: Int32?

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
        if self.certIds != nil {
            map["CertIds"] = self.certIds!
        }
        if self.cloudName != nil {
            map["CloudName"] = self.cloudName!
        }
        if self.cloudProduct != nil {
            map["CloudProduct"] = self.cloudProduct!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.secretId != nil {
            map["SecretId"] = self.secretId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIds"] as? [Int64] {
            self.certIds = value
        }
        if let value = dict["CloudName"] as? String {
            self.cloudName = value
        }
        if let value = dict["CloudProduct"] as? String {
            self.cloudProduct = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["SecretId"] as? String {
            self.secretId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
    }
}

public class ListCloudResourcesShrinkRequest : Tea.TeaModel {
    public var certIdsShrink: String?

    public var cloudName: String?

    public var cloudProduct: String?

    public var currentPage: Int32?

    public var keyword: String?

    public var secretId: String?

    public var showSize: Int32?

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
        if self.certIdsShrink != nil {
            map["CertIds"] = self.certIdsShrink!
        }
        if self.cloudName != nil {
            map["CloudName"] = self.cloudName!
        }
        if self.cloudProduct != nil {
            map["CloudProduct"] = self.cloudProduct!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.secretId != nil {
            map["SecretId"] = self.secretId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIds"] as? String {
            self.certIdsShrink = value
        }
        if let value = dict["CloudName"] as? String {
            self.cloudName = value
        }
        if let value = dict["CloudProduct"] as? String {
            self.cloudProduct = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["SecretId"] as? String {
            self.secretId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
    }
}

public class ListCloudResourcesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var certEndTime: String?

        public var certId: Int64?

        public var certName: String?

        public var certStartTime: String?

        public var cloudAccessId: String?

        public var cloudName: String?

        public var cloudProduct: String?

        public var cloudRegion: String?

        public var defaultResource: Int32?

        public var domain: String?

        public var enableHttps: Int32?

        public var gmtCreate: String?

        public var gmtModified: String?

        public var id: Int64?

        public var instanceId: String?

        public var listenerId: String?

        public var listenerPort: String?

        public var regionId: String?

        public var status: String?

        public var useSsl: Int32?

        public var userId: Int64?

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
            if self.certEndTime != nil {
                map["CertEndTime"] = self.certEndTime!
            }
            if self.certId != nil {
                map["CertId"] = self.certId!
            }
            if self.certName != nil {
                map["CertName"] = self.certName!
            }
            if self.certStartTime != nil {
                map["CertStartTime"] = self.certStartTime!
            }
            if self.cloudAccessId != nil {
                map["CloudAccessId"] = self.cloudAccessId!
            }
            if self.cloudName != nil {
                map["CloudName"] = self.cloudName!
            }
            if self.cloudProduct != nil {
                map["CloudProduct"] = self.cloudProduct!
            }
            if self.cloudRegion != nil {
                map["CloudRegion"] = self.cloudRegion!
            }
            if self.defaultResource != nil {
                map["DefaultResource"] = self.defaultResource!
            }
            if self.domain != nil {
                map["Domain"] = self.domain!
            }
            if self.enableHttps != nil {
                map["EnableHttps"] = self.enableHttps!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.listenerId != nil {
                map["ListenerId"] = self.listenerId!
            }
            if self.listenerPort != nil {
                map["ListenerPort"] = self.listenerPort!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.useSsl != nil {
                map["UseSsl"] = self.useSsl!
            }
            if self.userId != nil {
                map["UserId"] = self.userId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CertEndTime"] as? String {
                self.certEndTime = value
            }
            if let value = dict["CertId"] as? Int64 {
                self.certId = value
            }
            if let value = dict["CertName"] as? String {
                self.certName = value
            }
            if let value = dict["CertStartTime"] as? String {
                self.certStartTime = value
            }
            if let value = dict["CloudAccessId"] as? String {
                self.cloudAccessId = value
            }
            if let value = dict["CloudName"] as? String {
                self.cloudName = value
            }
            if let value = dict["CloudProduct"] as? String {
                self.cloudProduct = value
            }
            if let value = dict["CloudRegion"] as? String {
                self.cloudRegion = value
            }
            if let value = dict["DefaultResource"] as? Int32 {
                self.defaultResource = value
            }
            if let value = dict["Domain"] as? String {
                self.domain = value
            }
            if let value = dict["EnableHttps"] as? Int32 {
                self.enableHttps = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["ListenerId"] as? String {
                self.listenerId = value
            }
            if let value = dict["ListenerPort"] as? String {
                self.listenerPort = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UseSsl"] as? Int32 {
                self.useSsl = value
            }
            if let value = dict["UserId"] as? Int64 {
                self.userId = value
            }
        }
    }
    public var currentPage: Int32?

    public var data: [ListCloudResourcesResponseBody.Data]?

    public var requestId: String?

    public var showSize: Int32?

    public var total: Int64?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListCloudResourcesResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListCloudResourcesResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListCloudResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCloudResourcesResponseBody?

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
            var model = ListCloudResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCompaniesRequest : Tea.TeaModel {
    public var companyId: Int64?

    public var currentPage: Int32?

    public var keyword: String?

    public var showSize: Int32?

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
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
    }
}

public class ListCompaniesResponseBody : Tea.TeaModel {
    public class CompanyList : Tea.TeaModel {
        public var city: String?

        public var companyAddress: String?

        public var companyCode: String?

        public var companyEmail: String?

        public var companyId: Int64?

        public var companyName: String?

        public var companyPhone: String?

        public var companyType: Int32?

        public var countryCode: String?

        public var department: String?

        public var lang: String?

        public var postCode: String?

        public var province: String?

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
            if self.city != nil {
                map["City"] = self.city!
            }
            if self.companyAddress != nil {
                map["CompanyAddress"] = self.companyAddress!
            }
            if self.companyCode != nil {
                map["CompanyCode"] = self.companyCode!
            }
            if self.companyEmail != nil {
                map["CompanyEmail"] = self.companyEmail!
            }
            if self.companyId != nil {
                map["CompanyId"] = self.companyId!
            }
            if self.companyName != nil {
                map["CompanyName"] = self.companyName!
            }
            if self.companyPhone != nil {
                map["CompanyPhone"] = self.companyPhone!
            }
            if self.companyType != nil {
                map["CompanyType"] = self.companyType!
            }
            if self.countryCode != nil {
                map["CountryCode"] = self.countryCode!
            }
            if self.department != nil {
                map["Department"] = self.department!
            }
            if self.lang != nil {
                map["Lang"] = self.lang!
            }
            if self.postCode != nil {
                map["PostCode"] = self.postCode!
            }
            if self.province != nil {
                map["Province"] = self.province!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["City"] as? String {
                self.city = value
            }
            if let value = dict["CompanyAddress"] as? String {
                self.companyAddress = value
            }
            if let value = dict["CompanyCode"] as? String {
                self.companyCode = value
            }
            if let value = dict["CompanyEmail"] as? String {
                self.companyEmail = value
            }
            if let value = dict["CompanyId"] as? Int64 {
                self.companyId = value
            }
            if let value = dict["CompanyName"] as? String {
                self.companyName = value
            }
            if let value = dict["CompanyPhone"] as? String {
                self.companyPhone = value
            }
            if let value = dict["CompanyType"] as? Int32 {
                self.companyType = value
            }
            if let value = dict["CountryCode"] as? String {
                self.countryCode = value
            }
            if let value = dict["Department"] as? String {
                self.department = value
            }
            if let value = dict["Lang"] as? String {
                self.lang = value
            }
            if let value = dict["PostCode"] as? String {
                self.postCode = value
            }
            if let value = dict["Province"] as? String {
                self.province = value
            }
        }
    }
    public var companyList: [ListCompaniesResponseBody.CompanyList]?

    public var currentPage: Int32?

    public var requestId: String?

    public var showSize: Int32?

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
        if self.companyList != nil {
            var tmp : [Any] = []
            for k in self.companyList! {
                tmp.append(k.toMap())
            }
            map["CompanyList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CompanyList"] as? [Any?] {
            var tmp : [ListCompaniesResponseBody.CompanyList] = []
            for v in value {
                if v != nil {
                    var model = ListCompaniesResponseBody.CompanyList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.companyList = tmp
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListCompaniesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCompaniesResponseBody?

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
            var model = ListCompaniesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListContactRequest : Tea.TeaModel {
    public var currentPage: Int32?

    public var keyword: String?

    public var showSize: Int32?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
    }
}

public class ListContactResponseBody : Tea.TeaModel {
    public class ContactList : Tea.TeaModel {
        public var contactId: Int64?

        public var email: String?

        public var emailStatus: Int32?

        public var mobile: String?

        public var mobileStatus: Int32?

        public var name: String?

        public var webhookList: [String]?

        public var webhooks: String?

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
            if self.contactId != nil {
                map["ContactId"] = self.contactId!
            }
            if self.email != nil {
                map["Email"] = self.email!
            }
            if self.emailStatus != nil {
                map["EmailStatus"] = self.emailStatus!
            }
            if self.mobile != nil {
                map["Mobile"] = self.mobile!
            }
            if self.mobileStatus != nil {
                map["MobileStatus"] = self.mobileStatus!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.webhookList != nil {
                map["WebhookList"] = self.webhookList!
            }
            if self.webhooks != nil {
                map["Webhooks"] = self.webhooks!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ContactId"] as? Int64 {
                self.contactId = value
            }
            if let value = dict["Email"] as? String {
                self.email = value
            }
            if let value = dict["EmailStatus"] as? Int32 {
                self.emailStatus = value
            }
            if let value = dict["Mobile"] as? String {
                self.mobile = value
            }
            if let value = dict["MobileStatus"] as? Int32 {
                self.mobileStatus = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["WebhookList"] as? [String] {
                self.webhookList = value
            }
            if let value = dict["Webhooks"] as? String {
                self.webhooks = value
            }
        }
    }
    public var contactList: [ListContactResponseBody.ContactList]?

    public var currentPage: Int32?

    public var keyword: String?

    public var requestId: String?

    public var showSize: Int32?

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
        if self.contactList != nil {
            var tmp : [Any] = []
            for k in self.contactList! {
                tmp.append(k.toMap())
            }
            map["ContactList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactList"] as? [Any?] {
            var tmp : [ListContactResponseBody.ContactList] = []
            for v in value {
                if v != nil {
                    var model = ListContactResponseBody.ContactList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.contactList = tmp
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListContactResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListContactResponseBody?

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
            var model = ListContactResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCsrRequest : Tea.TeaModel {
    public var algorithm: String?

    public var currentPage: Int64?

    public var keyWord: String?

    public var showSize: Int64?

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
        if self.algorithm != nil {
            map["Algorithm"] = self.algorithm!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.keyWord != nil {
            map["KeyWord"] = self.keyWord!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Algorithm"] as? String {
            self.algorithm = value
        }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["KeyWord"] as? String {
            self.keyWord = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
    }
}

public class ListCsrResponseBody : Tea.TeaModel {
    public class CsrList : Tea.TeaModel {
        public var algorithm: String?

        public var commonName: String?

        public var corpName: String?

        public var countryCode: String?

        public var csrId: Int64?

        public var department: String?

        public var hasPrivateKey: Bool?

        public var keySha2: String?

        public var keySize: Int32?

        public var locality: String?

        public var name: String?

        public var province: String?

        public var sans: String?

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
            if self.algorithm != nil {
                map["Algorithm"] = self.algorithm!
            }
            if self.commonName != nil {
                map["CommonName"] = self.commonName!
            }
            if self.corpName != nil {
                map["CorpName"] = self.corpName!
            }
            if self.countryCode != nil {
                map["CountryCode"] = self.countryCode!
            }
            if self.csrId != nil {
                map["CsrId"] = self.csrId!
            }
            if self.department != nil {
                map["Department"] = self.department!
            }
            if self.hasPrivateKey != nil {
                map["HasPrivateKey"] = self.hasPrivateKey!
            }
            if self.keySha2 != nil {
                map["KeySha2"] = self.keySha2!
            }
            if self.keySize != nil {
                map["KeySize"] = self.keySize!
            }
            if self.locality != nil {
                map["Locality"] = self.locality!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.province != nil {
                map["Province"] = self.province!
            }
            if self.sans != nil {
                map["Sans"] = self.sans!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Algorithm"] as? String {
                self.algorithm = value
            }
            if let value = dict["CommonName"] as? String {
                self.commonName = value
            }
            if let value = dict["CorpName"] as? String {
                self.corpName = value
            }
            if let value = dict["CountryCode"] as? String {
                self.countryCode = value
            }
            if let value = dict["CsrId"] as? Int64 {
                self.csrId = value
            }
            if let value = dict["Department"] as? String {
                self.department = value
            }
            if let value = dict["HasPrivateKey"] as? Bool {
                self.hasPrivateKey = value
            }
            if let value = dict["KeySha2"] as? String {
                self.keySha2 = value
            }
            if let value = dict["KeySize"] as? Int32 {
                self.keySize = value
            }
            if let value = dict["Locality"] as? String {
                self.locality = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Province"] as? String {
                self.province = value
            }
            if let value = dict["Sans"] as? String {
                self.sans = value
            }
        }
    }
    public var csrList: [ListCsrResponseBody.CsrList]?

    public var currentPage: Int64?

    public var requestId: String?

    public var showSize: Int64?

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
        if self.csrList != nil {
            var tmp : [Any] = []
            for k in self.csrList! {
                tmp.append(k.toMap())
            }
            map["CsrList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CsrList"] as? [Any?] {
            var tmp : [ListCsrResponseBody.CsrList] = []
            for v in value {
                if v != nil {
                    var model = ListCsrResponseBody.CsrList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.csrList = tmp
        }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListCsrResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCsrResponseBody?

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
            var model = ListCsrResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDeploymentJobRequest : Tea.TeaModel {
    public var certId: Int64?

    public var currentPage: Int32?

    public var instanceId: String?

    public var jobType: String?

    public var showSize: Int32?

    public var status: String?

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
        if self.certId != nil {
            map["CertId"] = self.certId!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertId"] as? Int64 {
            self.certId = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class ListDeploymentJobResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var certDomain: String?

        public var certType: String?

        public var certificates: Any?

        public var del: Int32?

        public var endTime: String?

        public var gmtCreate: String?

        public var gmtModified: String?

        public var id: Int64?

        public var instanceId: String?

        public var jobType: String?

        public var name: String?

        public var productName: String?

        public var rollback: Int32?

        public var scheduleTime: String?

        public var startTime: String?

        public var status: String?

        public var userId: Int64?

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
            if self.certDomain != nil {
                map["CertDomain"] = self.certDomain!
            }
            if self.certType != nil {
                map["CertType"] = self.certType!
            }
            if self.certificates != nil {
                map["Certificates"] = self.certificates!
            }
            if self.del != nil {
                map["Del"] = self.del!
            }
            if self.endTime != nil {
                map["EndTime"] = self.endTime!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.jobType != nil {
                map["JobType"] = self.jobType!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.productName != nil {
                map["ProductName"] = self.productName!
            }
            if self.rollback != nil {
                map["Rollback"] = self.rollback!
            }
            if self.scheduleTime != nil {
                map["ScheduleTime"] = self.scheduleTime!
            }
            if self.startTime != nil {
                map["StartTime"] = self.startTime!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.userId != nil {
                map["UserId"] = self.userId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CertDomain"] as? String {
                self.certDomain = value
            }
            if let value = dict["CertType"] as? String {
                self.certType = value
            }
            if let value = dict["Certificates"] as? Any {
                self.certificates = value
            }
            if let value = dict["Del"] as? Int32 {
                self.del = value
            }
            if let value = dict["EndTime"] as? String {
                self.endTime = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["JobType"] as? String {
                self.jobType = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["ProductName"] as? String {
                self.productName = value
            }
            if let value = dict["Rollback"] as? Int32 {
                self.rollback = value
            }
            if let value = dict["ScheduleTime"] as? String {
                self.scheduleTime = value
            }
            if let value = dict["StartTime"] as? String {
                self.startTime = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UserId"] as? Int64 {
                self.userId = value
            }
        }
    }
    public var currentPage: Int32?

    public var data: [ListDeploymentJobResponseBody.Data]?

    public var requestId: String?

    public var showSize: Int32?

    public var total: Int64?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListDeploymentJobResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListDeploymentJobResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListDeploymentJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDeploymentJobResponseBody?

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
            var model = ListDeploymentJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDeploymentJobCertRequest : Tea.TeaModel {
    public var jobId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
    }
}

public class ListDeploymentJobCertResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var algorithm: String?

        public var certId: Int64?

        public var certInstanceId: String?

        public var certName: String?

        public var certOrderType: String?

        public var certType: String?

        public var commonName: String?

        public var isTrustee: Bool?

        public var month: Int32?

        public var notAfterTime: Int64?

        public var notBeforeTime: Int64?

        public var orderId: Int64?

        public var ownerUserId: Int64?

        public var sans: [String]?

        public var statusCode: String?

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
            if self.algorithm != nil {
                map["Algorithm"] = self.algorithm!
            }
            if self.certId != nil {
                map["CertId"] = self.certId!
            }
            if self.certInstanceId != nil {
                map["CertInstanceId"] = self.certInstanceId!
            }
            if self.certName != nil {
                map["CertName"] = self.certName!
            }
            if self.certOrderType != nil {
                map["CertOrderType"] = self.certOrderType!
            }
            if self.certType != nil {
                map["CertType"] = self.certType!
            }
            if self.commonName != nil {
                map["CommonName"] = self.commonName!
            }
            if self.isTrustee != nil {
                map["IsTrustee"] = self.isTrustee!
            }
            if self.month != nil {
                map["Month"] = self.month!
            }
            if self.notAfterTime != nil {
                map["NotAfterTime"] = self.notAfterTime!
            }
            if self.notBeforeTime != nil {
                map["NotBeforeTime"] = self.notBeforeTime!
            }
            if self.orderId != nil {
                map["OrderId"] = self.orderId!
            }
            if self.ownerUserId != nil {
                map["OwnerUserId"] = self.ownerUserId!
            }
            if self.sans != nil {
                map["Sans"] = self.sans!
            }
            if self.statusCode != nil {
                map["StatusCode"] = self.statusCode!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Algorithm"] as? String {
                self.algorithm = value
            }
            if let value = dict["CertId"] as? Int64 {
                self.certId = value
            }
            if let value = dict["CertInstanceId"] as? String {
                self.certInstanceId = value
            }
            if let value = dict["CertName"] as? String {
                self.certName = value
            }
            if let value = dict["CertOrderType"] as? String {
                self.certOrderType = value
            }
            if let value = dict["CertType"] as? String {
                self.certType = value
            }
            if let value = dict["CommonName"] as? String {
                self.commonName = value
            }
            if let value = dict["IsTrustee"] as? Bool {
                self.isTrustee = value
            }
            if let value = dict["Month"] as? Int32 {
                self.month = value
            }
            if let value = dict["NotAfterTime"] as? Int64 {
                self.notAfterTime = value
            }
            if let value = dict["NotBeforeTime"] as? Int64 {
                self.notBeforeTime = value
            }
            if let value = dict["OrderId"] as? Int64 {
                self.orderId = value
            }
            if let value = dict["OwnerUserId"] as? Int64 {
                self.ownerUserId = value
            }
            if let value = dict["Sans"] as? [String] {
                self.sans = value
            }
            if let value = dict["StatusCode"] as? String {
                self.statusCode = value
            }
        }
    }
    public var data: [ListDeploymentJobCertResponseBody.Data]?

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
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListDeploymentJobCertResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListDeploymentJobCertResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListDeploymentJobCertResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDeploymentJobCertResponseBody?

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
            var model = ListDeploymentJobCertResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDeploymentJobResourceRequest : Tea.TeaModel {
    public var jobId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
    }
}

public class ListDeploymentJobResourceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var certEndTime: String?

        public var certId: Int64?

        public var certName: String?

        public var certStartTime: String?

        public var cloudAccessId: String?

        public var cloudName: String?

        public var cloudProduct: String?

        public var cloudRegion: String?

        public var defaultResource: Int32?

        public var domain: String?

        public var enableHttps: Int32?

        public var gmtCreate: String?

        public var gmtModified: String?

        public var id: Int64?

        public var instanceId: String?

        public var listenerId: String?

        public var listenerPort: String?

        public var regionId: String?

        public var remark: String?

        public var status: String?

        public var useSsl: Int32?

        public var userId: Int64?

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
            if self.certEndTime != nil {
                map["CertEndTime"] = self.certEndTime!
            }
            if self.certId != nil {
                map["CertId"] = self.certId!
            }
            if self.certName != nil {
                map["CertName"] = self.certName!
            }
            if self.certStartTime != nil {
                map["CertStartTime"] = self.certStartTime!
            }
            if self.cloudAccessId != nil {
                map["CloudAccessId"] = self.cloudAccessId!
            }
            if self.cloudName != nil {
                map["CloudName"] = self.cloudName!
            }
            if self.cloudProduct != nil {
                map["CloudProduct"] = self.cloudProduct!
            }
            if self.cloudRegion != nil {
                map["CloudRegion"] = self.cloudRegion!
            }
            if self.defaultResource != nil {
                map["DefaultResource"] = self.defaultResource!
            }
            if self.domain != nil {
                map["Domain"] = self.domain!
            }
            if self.enableHttps != nil {
                map["EnableHttps"] = self.enableHttps!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.listenerId != nil {
                map["ListenerId"] = self.listenerId!
            }
            if self.listenerPort != nil {
                map["ListenerPort"] = self.listenerPort!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.remark != nil {
                map["Remark"] = self.remark!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.useSsl != nil {
                map["UseSsl"] = self.useSsl!
            }
            if self.userId != nil {
                map["UserId"] = self.userId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CertEndTime"] as? String {
                self.certEndTime = value
            }
            if let value = dict["CertId"] as? Int64 {
                self.certId = value
            }
            if let value = dict["CertName"] as? String {
                self.certName = value
            }
            if let value = dict["CertStartTime"] as? String {
                self.certStartTime = value
            }
            if let value = dict["CloudAccessId"] as? String {
                self.cloudAccessId = value
            }
            if let value = dict["CloudName"] as? String {
                self.cloudName = value
            }
            if let value = dict["CloudProduct"] as? String {
                self.cloudProduct = value
            }
            if let value = dict["CloudRegion"] as? String {
                self.cloudRegion = value
            }
            if let value = dict["DefaultResource"] as? Int32 {
                self.defaultResource = value
            }
            if let value = dict["Domain"] as? String {
                self.domain = value
            }
            if let value = dict["EnableHttps"] as? Int32 {
                self.enableHttps = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["ListenerId"] as? String {
                self.listenerId = value
            }
            if let value = dict["ListenerPort"] as? String {
                self.listenerPort = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["Remark"] as? String {
                self.remark = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UseSsl"] as? Int32 {
                self.useSsl = value
            }
            if let value = dict["UserId"] as? Int64 {
                self.userId = value
            }
        }
    }
    public var data: [ListDeploymentJobResourceResponseBody.Data]?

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
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListDeploymentJobResourceResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListDeploymentJobResourceResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListDeploymentJobResourceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDeploymentJobResourceResponseBody?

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
            var model = ListDeploymentJobResourceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListInstancesRequest : Tea.TeaModel {
    public var autoReissueFlag: Int32?

    public var brand: String?

    public var certificateStatus: String?

    public var certificateType: String?

    public var currentPage: Int32?

    public var instanceType: String?

    public var keyword: String?

    public var resourceGroupId: String?

    public var serverDeployFlag: Int32?

    public var showSize: Int32?

    public var status: String?

    public var versionType: String?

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
        if self.autoReissueFlag != nil {
            map["AutoReissueFlag"] = self.autoReissueFlag!
        }
        if self.brand != nil {
            map["Brand"] = self.brand!
        }
        if self.certificateStatus != nil {
            map["CertificateStatus"] = self.certificateStatus!
        }
        if self.certificateType != nil {
            map["CertificateType"] = self.certificateType!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.instanceType != nil {
            map["InstanceType"] = self.instanceType!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.serverDeployFlag != nil {
            map["ServerDeployFlag"] = self.serverDeployFlag!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.versionType != nil {
            map["VersionType"] = self.versionType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoReissueFlag"] as? Int32 {
            self.autoReissueFlag = value
        }
        if let value = dict["Brand"] as? String {
            self.brand = value
        }
        if let value = dict["CertificateStatus"] as? String {
            self.certificateStatus = value
        }
        if let value = dict["CertificateType"] as? String {
            self.certificateType = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["InstanceType"] as? String {
            self.instanceType = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["ServerDeployFlag"] as? Int32 {
            self.serverDeployFlag = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["VersionType"] as? String {
            self.versionType = value
        }
    }
}

public class ListInstancesResponseBody : Tea.TeaModel {
    public class InstanceList : Tea.TeaModel {
        public var autoReissue: String?

        public var autoRenewalStatus: String?

        public var brand: String?

        public var certIdentifier: String?

        public var certificateDomain: String?

        public var certificateId: Int64?

        public var certificateName: String?

        public var certificateNotAfter: Int64?

        public var certificateNotBefore: Int64?

        public var certificateRevokeTime: Int64?

        public var certificateStatus: String?

        public var certificateType: String?

        public var domain: String?

        public var fullDomainCount: Int32?

        public var instanceEndTime: Int64?

        public var instanceId: String?

        public var instanceStartTime: Int64?

        public var instanceType: String?

        public var keyAlgorithm: String?

        public var orderEndTime: Int64?

        public var orderStartTime: Int64?

        public var ownerUserId: Int64?

        public var pendingResult: String?

        public var resourceGroupId: String?

        public var spec: String?

        public var status: String?

        public var usingProductList: [String]?

        public var versionType: String?

        public var wildcardDomainCount: Int32?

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
            if self.autoReissue != nil {
                map["AutoReissue"] = self.autoReissue!
            }
            if self.autoRenewalStatus != nil {
                map["AutoRenewalStatus"] = self.autoRenewalStatus!
            }
            if self.brand != nil {
                map["Brand"] = self.brand!
            }
            if self.certIdentifier != nil {
                map["CertIdentifier"] = self.certIdentifier!
            }
            if self.certificateDomain != nil {
                map["CertificateDomain"] = self.certificateDomain!
            }
            if self.certificateId != nil {
                map["CertificateId"] = self.certificateId!
            }
            if self.certificateName != nil {
                map["CertificateName"] = self.certificateName!
            }
            if self.certificateNotAfter != nil {
                map["CertificateNotAfter"] = self.certificateNotAfter!
            }
            if self.certificateNotBefore != nil {
                map["CertificateNotBefore"] = self.certificateNotBefore!
            }
            if self.certificateRevokeTime != nil {
                map["CertificateRevokeTime"] = self.certificateRevokeTime!
            }
            if self.certificateStatus != nil {
                map["CertificateStatus"] = self.certificateStatus!
            }
            if self.certificateType != nil {
                map["CertificateType"] = self.certificateType!
            }
            if self.domain != nil {
                map["Domain"] = self.domain!
            }
            if self.fullDomainCount != nil {
                map["FullDomainCount"] = self.fullDomainCount!
            }
            if self.instanceEndTime != nil {
                map["InstanceEndTime"] = self.instanceEndTime!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.instanceStartTime != nil {
                map["InstanceStartTime"] = self.instanceStartTime!
            }
            if self.instanceType != nil {
                map["InstanceType"] = self.instanceType!
            }
            if self.keyAlgorithm != nil {
                map["KeyAlgorithm"] = self.keyAlgorithm!
            }
            if self.orderEndTime != nil {
                map["OrderEndTime"] = self.orderEndTime!
            }
            if self.orderStartTime != nil {
                map["OrderStartTime"] = self.orderStartTime!
            }
            if self.ownerUserId != nil {
                map["OwnerUserId"] = self.ownerUserId!
            }
            if self.pendingResult != nil {
                map["PendingResult"] = self.pendingResult!
            }
            if self.resourceGroupId != nil {
                map["ResourceGroupId"] = self.resourceGroupId!
            }
            if self.spec != nil {
                map["Spec"] = self.spec!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.usingProductList != nil {
                map["UsingProductList"] = self.usingProductList!
            }
            if self.versionType != nil {
                map["VersionType"] = self.versionType!
            }
            if self.wildcardDomainCount != nil {
                map["WildcardDomainCount"] = self.wildcardDomainCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AutoReissue"] as? String {
                self.autoReissue = value
            }
            if let value = dict["AutoRenewalStatus"] as? String {
                self.autoRenewalStatus = value
            }
            if let value = dict["Brand"] as? String {
                self.brand = value
            }
            if let value = dict["CertIdentifier"] as? String {
                self.certIdentifier = value
            }
            if let value = dict["CertificateDomain"] as? String {
                self.certificateDomain = value
            }
            if let value = dict["CertificateId"] as? Int64 {
                self.certificateId = value
            }
            if let value = dict["CertificateName"] as? String {
                self.certificateName = value
            }
            if let value = dict["CertificateNotAfter"] as? Int64 {
                self.certificateNotAfter = value
            }
            if let value = dict["CertificateNotBefore"] as? Int64 {
                self.certificateNotBefore = value
            }
            if let value = dict["CertificateRevokeTime"] as? Int64 {
                self.certificateRevokeTime = value
            }
            if let value = dict["CertificateStatus"] as? String {
                self.certificateStatus = value
            }
            if let value = dict["CertificateType"] as? String {
                self.certificateType = value
            }
            if let value = dict["Domain"] as? String {
                self.domain = value
            }
            if let value = dict["FullDomainCount"] as? Int32 {
                self.fullDomainCount = value
            }
            if let value = dict["InstanceEndTime"] as? Int64 {
                self.instanceEndTime = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["InstanceStartTime"] as? Int64 {
                self.instanceStartTime = value
            }
            if let value = dict["InstanceType"] as? String {
                self.instanceType = value
            }
            if let value = dict["KeyAlgorithm"] as? String {
                self.keyAlgorithm = value
            }
            if let value = dict["OrderEndTime"] as? Int64 {
                self.orderEndTime = value
            }
            if let value = dict["OrderStartTime"] as? Int64 {
                self.orderStartTime = value
            }
            if let value = dict["OwnerUserId"] as? Int64 {
                self.ownerUserId = value
            }
            if let value = dict["PendingResult"] as? String {
                self.pendingResult = value
            }
            if let value = dict["ResourceGroupId"] as? String {
                self.resourceGroupId = value
            }
            if let value = dict["Spec"] as? String {
                self.spec = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UsingProductList"] as? [String] {
                self.usingProductList = value
            }
            if let value = dict["VersionType"] as? String {
                self.versionType = value
            }
            if let value = dict["WildcardDomainCount"] as? Int32 {
                self.wildcardDomainCount = value
            }
        }
    }
    public var currentPage: Int32?

    public var disableReissueCount: Int64?

    public var enableReissueCount: Int64?

    public var instanceList: [ListInstancesResponseBody.InstanceList]?

    public var requestId: String?

    public var showSize: Int32?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.disableReissueCount != nil {
            map["DisableReissueCount"] = self.disableReissueCount!
        }
        if self.enableReissueCount != nil {
            map["EnableReissueCount"] = self.enableReissueCount!
        }
        if self.instanceList != nil {
            var tmp : [Any] = []
            for k in self.instanceList! {
                tmp.append(k.toMap())
            }
            map["InstanceList"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["DisableReissueCount"] as? Int64 {
            self.disableReissueCount = value
        }
        if let value = dict["EnableReissueCount"] as? Int64 {
            self.enableReissueCount = value
        }
        if let value = dict["InstanceList"] as? [Any?] {
            var tmp : [ListInstancesResponseBody.InstanceList] = []
            for v in value {
                if v != nil {
                    var model = ListInstancesResponseBody.InstanceList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.instanceList = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListInstancesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListInstancesResponseBody?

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
            var model = ListInstancesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTagKeysRequest : Tea.TeaModel {
    public var currentPage: Int32?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageSize: Int32?

    public var regionId: String?

    public var resourceGroupId: String?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
    }
}

public class ListTagKeysResponseBody : Tea.TeaModel {
    public class TagKeys : Tea.TeaModel {
        public var tagCount: Int32?

        public var tagKey: String?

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
            if self.tagCount != nil {
                map["TagCount"] = self.tagCount!
            }
            if self.tagKey != nil {
                map["TagKey"] = self.tagKey!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TagCount"] as? Int32 {
                self.tagCount = value
            }
            if let value = dict["TagKey"] as? String {
                self.tagKey = value
            }
        }
    }
    public var currentPage: Int32?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageSize: Int32?

    public var requestId: String?

    public var tagKeys: [ListTagKeysResponseBody.TagKeys]?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.tagKeys != nil {
            var tmp : [Any] = []
            for k in self.tagKeys! {
                tmp.append(k.toMap())
            }
            map["TagKeys"] = tmp
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TagKeys"] as? [Any?] {
            var tmp : [ListTagKeysResponseBody.TagKeys] = []
            for v in value {
                if v != nil {
                    var model = ListTagKeysResponseBody.TagKeys()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tagKeys = tmp
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListTagKeysResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTagKeysResponseBody?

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
            var model = ListTagKeysResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTagResourcesRequest : Tea.TeaModel {
    public class Tag : Tea.TeaModel {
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
    public var maxResults: Int32?

    public var nextToken: String?

    public var regionId: String?

    public var resourceId: [String]?

    public var resourceType: String?

    public var tag: [ListTagResourcesRequest.Tag]?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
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
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["Tag"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["Tag"] as? [Any?] {
            var tmp : [ListTagResourcesRequest.Tag] = []
            for v in value {
                if v != nil {
                    var model = ListTagResourcesRequest.Tag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tag = tmp
        }
    }
}

public class ListTagResourcesResponseBody : Tea.TeaModel {
    public class TagResources : Tea.TeaModel {
        public class TagResource : Tea.TeaModel {
            public var resourceId: String?

            public var resourceType: String?

            public var tagKey: String?

            public var tagValue: String?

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
                if self.resourceId != nil {
                    map["ResourceId"] = self.resourceId!
                }
                if self.resourceType != nil {
                    map["ResourceType"] = self.resourceType!
                }
                if self.tagKey != nil {
                    map["TagKey"] = self.tagKey!
                }
                if self.tagValue != nil {
                    map["TagValue"] = self.tagValue!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ResourceId"] as? String {
                    self.resourceId = value
                }
                if let value = dict["ResourceType"] as? String {
                    self.resourceType = value
                }
                if let value = dict["TagKey"] as? String {
                    self.tagKey = value
                }
                if let value = dict["TagValue"] as? String {
                    self.tagValue = value
                }
            }
        }
        public var tagResource: [ListTagResourcesResponseBody.TagResources.TagResource]?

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
            if self.tagResource != nil {
                var tmp : [Any] = []
                for k in self.tagResource! {
                    tmp.append(k.toMap())
                }
                map["TagResource"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TagResource"] as? [Any?] {
                var tmp : [ListTagResourcesResponseBody.TagResources.TagResource] = []
                for v in value {
                    if v != nil {
                        var model = ListTagResourcesResponseBody.TagResources.TagResource()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tagResource = tmp
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var tagResources: ListTagResourcesResponseBody.TagResources?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.tagResources?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.tagResources != nil {
            map["TagResources"] = self.tagResources?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TagResources"] as? [String: Any?] {
            var model = ListTagResourcesResponseBody.TagResources()
            model.fromMap(value)
            self.tagResources = model
        }
    }
}

public class ListTagResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTagResourcesResponseBody?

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
            var model = ListTagResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTrusteeOrderRequest : Tea.TeaModel {
    public var certificateId: Int64?

    public var maxResults: Int32?

    public var nextToken: String?

    public var orderId: Int64?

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
        if self.certificateId != nil {
            map["CertificateId"] = self.certificateId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateId"] as? Int64 {
            self.certificateId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
    }
}

public class ListTrusteeOrderResponseBody : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var totalCount: Int32?

    public var trusteeOrderList: String?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.trusteeOrderList != nil {
            map["TrusteeOrderList"] = self.trusteeOrderList!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["TrusteeOrderList"] as? String {
            self.trusteeOrderList = value
        }
    }
}

public class ListTrusteeOrderResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTrusteeOrderResponseBody?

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
            var model = ListTrusteeOrderResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListUploadInstanceCertificatesRequest : Tea.TeaModel {
    public var certificateStatus: String?

    public var instanceId: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var resourceGroupId: String?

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
        if self.certificateStatus != nil {
            map["CertificateStatus"] = self.certificateStatus!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateStatus"] as? String {
            self.certificateStatus = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
    }
}

public class ListUploadInstanceCertificatesResponseBody : Tea.TeaModel {
    public class CertificateList : Tea.TeaModel {
        public var algorithm: String?

        public var certIdentifier: String?

        public var certificateId: String?

        public var certificateName: String?

        public var certificateSha: String?

        public var certificateStatus: String?

        public var commonName: String?

        public var domain: String?

        public var existPrivateKey: Bool?

        public var fingerPrint: String?

        public var instanceId: String?

        public var issuer: String?

        public var keySize: Int32?

        public var notAfter: Int64?

        public var notBefore: Int64?

        public var serialNo: String?

        public var sha: String?

        public var signAlgorithm: String?

        public var subjectAlternativeNames: [String]?

        public var usingProductList: [String]?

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
            if self.algorithm != nil {
                map["Algorithm"] = self.algorithm!
            }
            if self.certIdentifier != nil {
                map["CertIdentifier"] = self.certIdentifier!
            }
            if self.certificateId != nil {
                map["CertificateId"] = self.certificateId!
            }
            if self.certificateName != nil {
                map["CertificateName"] = self.certificateName!
            }
            if self.certificateSha != nil {
                map["CertificateSha"] = self.certificateSha!
            }
            if self.certificateStatus != nil {
                map["CertificateStatus"] = self.certificateStatus!
            }
            if self.commonName != nil {
                map["CommonName"] = self.commonName!
            }
            if self.domain != nil {
                map["Domain"] = self.domain!
            }
            if self.existPrivateKey != nil {
                map["ExistPrivateKey"] = self.existPrivateKey!
            }
            if self.fingerPrint != nil {
                map["FingerPrint"] = self.fingerPrint!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.issuer != nil {
                map["Issuer"] = self.issuer!
            }
            if self.keySize != nil {
                map["KeySize"] = self.keySize!
            }
            if self.notAfter != nil {
                map["NotAfter"] = self.notAfter!
            }
            if self.notBefore != nil {
                map["NotBefore"] = self.notBefore!
            }
            if self.serialNo != nil {
                map["SerialNo"] = self.serialNo!
            }
            if self.sha != nil {
                map["Sha"] = self.sha!
            }
            if self.signAlgorithm != nil {
                map["SignAlgorithm"] = self.signAlgorithm!
            }
            if self.subjectAlternativeNames != nil {
                map["SubjectAlternativeNames"] = self.subjectAlternativeNames!
            }
            if self.usingProductList != nil {
                map["UsingProductList"] = self.usingProductList!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Algorithm"] as? String {
                self.algorithm = value
            }
            if let value = dict["CertIdentifier"] as? String {
                self.certIdentifier = value
            }
            if let value = dict["CertificateId"] as? String {
                self.certificateId = value
            }
            if let value = dict["CertificateName"] as? String {
                self.certificateName = value
            }
            if let value = dict["CertificateSha"] as? String {
                self.certificateSha = value
            }
            if let value = dict["CertificateStatus"] as? String {
                self.certificateStatus = value
            }
            if let value = dict["CommonName"] as? String {
                self.commonName = value
            }
            if let value = dict["Domain"] as? String {
                self.domain = value
            }
            if let value = dict["ExistPrivateKey"] as? Bool {
                self.existPrivateKey = value
            }
            if let value = dict["FingerPrint"] as? String {
                self.fingerPrint = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["Issuer"] as? String {
                self.issuer = value
            }
            if let value = dict["KeySize"] as? Int32 {
                self.keySize = value
            }
            if let value = dict["NotAfter"] as? Int64 {
                self.notAfter = value
            }
            if let value = dict["NotBefore"] as? Int64 {
                self.notBefore = value
            }
            if let value = dict["SerialNo"] as? String {
                self.serialNo = value
            }
            if let value = dict["Sha"] as? String {
                self.sha = value
            }
            if let value = dict["SignAlgorithm"] as? String {
                self.signAlgorithm = value
            }
            if let value = dict["SubjectAlternativeNames"] as? [String] {
                self.subjectAlternativeNames = value
            }
            if let value = dict["UsingProductList"] as? [String] {
                self.usingProductList = value
            }
        }
    }
    public var certificateList: [ListUploadInstanceCertificatesResponseBody.CertificateList]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.certificateList != nil {
            var tmp : [Any] = []
            for k in self.certificateList! {
                tmp.append(k.toMap())
            }
            map["CertificateList"] = tmp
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateList"] as? [Any?] {
            var tmp : [ListUploadInstanceCertificatesResponseBody.CertificateList] = []
            for v in value {
                if v != nil {
                    var model = ListUploadInstanceCertificatesResponseBody.CertificateList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.certificateList = tmp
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
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListUploadInstanceCertificatesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListUploadInstanceCertificatesResponseBody?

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
            var model = ListUploadInstanceCertificatesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListUploadInstancesRequest : Tea.TeaModel {
    public var certificateStatus: String?

    public var keyword: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var resourceGroupId: String?

    public var trusteeFlag: Int32?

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
        if self.certificateStatus != nil {
            map["CertificateStatus"] = self.certificateStatus!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.trusteeFlag != nil {
            map["TrusteeFlag"] = self.trusteeFlag!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateStatus"] as? String {
            self.certificateStatus = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["TrusteeFlag"] as? Int32 {
            self.trusteeFlag = value
        }
    }
}

public class ListUploadInstancesResponseBody : Tea.TeaModel {
    public class InstanceList : Tea.TeaModel {
        public var algorithm: String?

        public var allDomain: String?

        public var brand: String?

        public var certificateId: Int64?

        public var certificateName: String?

        public var certificateStatus: String?

        public var domain: String?

        public var instanceId: String?

        public var issuer: String?

        public var keySize: Int32?

        public var name: String?

        public var notAfter: Int64?

        public var notBefore: Int64?

        public var resourceGroupId: String?

        public var sans: String?

        public var status: String?

        public var trusteeFlag: Int32?

        public var updatedCount: Int32?

        public var uploadInstanceId: Int64?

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
            if self.algorithm != nil {
                map["Algorithm"] = self.algorithm!
            }
            if self.allDomain != nil {
                map["AllDomain"] = self.allDomain!
            }
            if self.brand != nil {
                map["Brand"] = self.brand!
            }
            if self.certificateId != nil {
                map["CertificateId"] = self.certificateId!
            }
            if self.certificateName != nil {
                map["CertificateName"] = self.certificateName!
            }
            if self.certificateStatus != nil {
                map["CertificateStatus"] = self.certificateStatus!
            }
            if self.domain != nil {
                map["Domain"] = self.domain!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.issuer != nil {
                map["Issuer"] = self.issuer!
            }
            if self.keySize != nil {
                map["KeySize"] = self.keySize!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.notAfter != nil {
                map["NotAfter"] = self.notAfter!
            }
            if self.notBefore != nil {
                map["NotBefore"] = self.notBefore!
            }
            if self.resourceGroupId != nil {
                map["ResourceGroupId"] = self.resourceGroupId!
            }
            if self.sans != nil {
                map["Sans"] = self.sans!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.trusteeFlag != nil {
                map["TrusteeFlag"] = self.trusteeFlag!
            }
            if self.updatedCount != nil {
                map["UpdatedCount"] = self.updatedCount!
            }
            if self.uploadInstanceId != nil {
                map["UploadInstanceId"] = self.uploadInstanceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Algorithm"] as? String {
                self.algorithm = value
            }
            if let value = dict["AllDomain"] as? String {
                self.allDomain = value
            }
            if let value = dict["Brand"] as? String {
                self.brand = value
            }
            if let value = dict["CertificateId"] as? Int64 {
                self.certificateId = value
            }
            if let value = dict["CertificateName"] as? String {
                self.certificateName = value
            }
            if let value = dict["CertificateStatus"] as? String {
                self.certificateStatus = value
            }
            if let value = dict["Domain"] as? String {
                self.domain = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["Issuer"] as? String {
                self.issuer = value
            }
            if let value = dict["KeySize"] as? Int32 {
                self.keySize = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["NotAfter"] as? Int64 {
                self.notAfter = value
            }
            if let value = dict["NotBefore"] as? Int64 {
                self.notBefore = value
            }
            if let value = dict["ResourceGroupId"] as? String {
                self.resourceGroupId = value
            }
            if let value = dict["Sans"] as? String {
                self.sans = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["TrusteeFlag"] as? Int32 {
                self.trusteeFlag = value
            }
            if let value = dict["UpdatedCount"] as? Int32 {
                self.updatedCount = value
            }
            if let value = dict["UploadInstanceId"] as? Int64 {
                self.uploadInstanceId = value
            }
        }
    }
    public var instanceList: [ListUploadInstancesResponseBody.InstanceList]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.instanceList != nil {
            var tmp : [Any] = []
            for k in self.instanceList! {
                tmp.append(k.toMap())
            }
            map["InstanceList"] = tmp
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceList"] as? [Any?] {
            var tmp : [ListUploadInstancesResponseBody.InstanceList] = []
            for v in value {
                if v != nil {
                    var model = ListUploadInstancesResponseBody.InstanceList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.instanceList = tmp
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
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListUploadInstancesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListUploadInstancesResponseBody?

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
            var model = ListUploadInstancesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListUserCertificateOrderRequest : Tea.TeaModel {
    public var currentPage: Int64?

    public var keyword: String?

    public var orderType: String?

    public var resourceGroupId: String?

    public var showSize: Int64?

    public var status: String?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.orderType != nil {
            map["OrderType"] = self.orderType!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["OrderType"] as? String {
            self.orderType = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class ListUserCertificateOrderResponseBody : Tea.TeaModel {
    public class CertificateOrderList : Tea.TeaModel {
        public var algorithm: String?

        public var aliyunOrderId: Int64?

        public var buyDate: Int64?

        public var certEndTime: Int64?

        public var certStartTime: Int64?

        public var certType: String?

        public var certificateId: Int64?

        public var city: String?

        public var commonName: String?

        public var country: String?

        public var domain: String?

        public var domainCount: Int64?

        public var domainType: String?

        public var endDate: String?

        public var expired: Bool?

        public var fingerprint: String?

        public var instanceId: String?

        public var issuer: String?

        public var name: String?

        public var orderId: Int64?

        public var orgName: String?

        public var ownerUserId: Int64?

        public var partnerOrderId: String?

        public var productCode: String?

        public var productName: String?

        public var province: String?

        public var resourceGroupId: String?

        public var rootBrand: String?

        public var sans: String?

        public var serialNo: String?

        public var sha2: String?

        public var sourceType: String?

        public var startDate: String?

        public var status: String?

        public var trusteeStatus: String?

        public var upload: Bool?

        public var wildDomainCount: Int64?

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
            if self.algorithm != nil {
                map["Algorithm"] = self.algorithm!
            }
            if self.aliyunOrderId != nil {
                map["AliyunOrderId"] = self.aliyunOrderId!
            }
            if self.buyDate != nil {
                map["BuyDate"] = self.buyDate!
            }
            if self.certEndTime != nil {
                map["CertEndTime"] = self.certEndTime!
            }
            if self.certStartTime != nil {
                map["CertStartTime"] = self.certStartTime!
            }
            if self.certType != nil {
                map["CertType"] = self.certType!
            }
            if self.certificateId != nil {
                map["CertificateId"] = self.certificateId!
            }
            if self.city != nil {
                map["City"] = self.city!
            }
            if self.commonName != nil {
                map["CommonName"] = self.commonName!
            }
            if self.country != nil {
                map["Country"] = self.country!
            }
            if self.domain != nil {
                map["Domain"] = self.domain!
            }
            if self.domainCount != nil {
                map["DomainCount"] = self.domainCount!
            }
            if self.domainType != nil {
                map["DomainType"] = self.domainType!
            }
            if self.endDate != nil {
                map["EndDate"] = self.endDate!
            }
            if self.expired != nil {
                map["Expired"] = self.expired!
            }
            if self.fingerprint != nil {
                map["Fingerprint"] = self.fingerprint!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.issuer != nil {
                map["Issuer"] = self.issuer!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.orderId != nil {
                map["OrderId"] = self.orderId!
            }
            if self.orgName != nil {
                map["OrgName"] = self.orgName!
            }
            if self.ownerUserId != nil {
                map["OwnerUserId"] = self.ownerUserId!
            }
            if self.partnerOrderId != nil {
                map["PartnerOrderId"] = self.partnerOrderId!
            }
            if self.productCode != nil {
                map["ProductCode"] = self.productCode!
            }
            if self.productName != nil {
                map["ProductName"] = self.productName!
            }
            if self.province != nil {
                map["Province"] = self.province!
            }
            if self.resourceGroupId != nil {
                map["ResourceGroupId"] = self.resourceGroupId!
            }
            if self.rootBrand != nil {
                map["RootBrand"] = self.rootBrand!
            }
            if self.sans != nil {
                map["Sans"] = self.sans!
            }
            if self.serialNo != nil {
                map["SerialNo"] = self.serialNo!
            }
            if self.sha2 != nil {
                map["Sha2"] = self.sha2!
            }
            if self.sourceType != nil {
                map["SourceType"] = self.sourceType!
            }
            if self.startDate != nil {
                map["StartDate"] = self.startDate!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.trusteeStatus != nil {
                map["TrusteeStatus"] = self.trusteeStatus!
            }
            if self.upload != nil {
                map["Upload"] = self.upload!
            }
            if self.wildDomainCount != nil {
                map["WildDomainCount"] = self.wildDomainCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Algorithm"] as? String {
                self.algorithm = value
            }
            if let value = dict["AliyunOrderId"] as? Int64 {
                self.aliyunOrderId = value
            }
            if let value = dict["BuyDate"] as? Int64 {
                self.buyDate = value
            }
            if let value = dict["CertEndTime"] as? Int64 {
                self.certEndTime = value
            }
            if let value = dict["CertStartTime"] as? Int64 {
                self.certStartTime = value
            }
            if let value = dict["CertType"] as? String {
                self.certType = value
            }
            if let value = dict["CertificateId"] as? Int64 {
                self.certificateId = value
            }
            if let value = dict["City"] as? String {
                self.city = value
            }
            if let value = dict["CommonName"] as? String {
                self.commonName = value
            }
            if let value = dict["Country"] as? String {
                self.country = value
            }
            if let value = dict["Domain"] as? String {
                self.domain = value
            }
            if let value = dict["DomainCount"] as? Int64 {
                self.domainCount = value
            }
            if let value = dict["DomainType"] as? String {
                self.domainType = value
            }
            if let value = dict["EndDate"] as? String {
                self.endDate = value
            }
            if let value = dict["Expired"] as? Bool {
                self.expired = value
            }
            if let value = dict["Fingerprint"] as? String {
                self.fingerprint = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["Issuer"] as? String {
                self.issuer = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["OrderId"] as? Int64 {
                self.orderId = value
            }
            if let value = dict["OrgName"] as? String {
                self.orgName = value
            }
            if let value = dict["OwnerUserId"] as? Int64 {
                self.ownerUserId = value
            }
            if let value = dict["PartnerOrderId"] as? String {
                self.partnerOrderId = value
            }
            if let value = dict["ProductCode"] as? String {
                self.productCode = value
            }
            if let value = dict["ProductName"] as? String {
                self.productName = value
            }
            if let value = dict["Province"] as? String {
                self.province = value
            }
            if let value = dict["ResourceGroupId"] as? String {
                self.resourceGroupId = value
            }
            if let value = dict["RootBrand"] as? String {
                self.rootBrand = value
            }
            if let value = dict["Sans"] as? String {
                self.sans = value
            }
            if let value = dict["SerialNo"] as? String {
                self.serialNo = value
            }
            if let value = dict["Sha2"] as? String {
                self.sha2 = value
            }
            if let value = dict["SourceType"] as? String {
                self.sourceType = value
            }
            if let value = dict["StartDate"] as? String {
                self.startDate = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["TrusteeStatus"] as? String {
                self.trusteeStatus = value
            }
            if let value = dict["Upload"] as? Bool {
                self.upload = value
            }
            if let value = dict["WildDomainCount"] as? Int64 {
                self.wildDomainCount = value
            }
        }
    }
    public var certificateOrderList: [ListUserCertificateOrderResponseBody.CertificateOrderList]?

    public var currentPage: Int64?

    public var requestId: String?

    public var showSize: Int64?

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
        if self.certificateOrderList != nil {
            var tmp : [Any] = []
            for k in self.certificateOrderList! {
                tmp.append(k.toMap())
            }
            map["CertificateOrderList"] = tmp
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateOrderList"] as? [Any?] {
            var tmp : [ListUserCertificateOrderResponseBody.CertificateOrderList] = []
            for v in value {
                if v != nil {
                    var model = ListUserCertificateOrderResponseBody.CertificateOrderList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.certificateOrderList = tmp
        }
        if let value = dict["CurrentPage"] as? Int64 {
            self.currentPage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int64 {
            self.showSize = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListUserCertificateOrderResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListUserCertificateOrderResponseBody?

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
            var model = ListUserCertificateOrderResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListWarehouseRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var warehouseInstanceIds: [String]?

    public var warehouseTypes: [String]?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.warehouseInstanceIds != nil {
            map["WarehouseInstanceIds"] = self.warehouseInstanceIds!
        }
        if self.warehouseTypes != nil {
            map["WarehouseTypes"] = self.warehouseTypes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["WarehouseInstanceIds"] as? [String] {
            self.warehouseInstanceIds = value
        }
        if let value = dict["WarehouseTypes"] as? [String] {
            self.warehouseTypes = value
        }
    }
}

public class ListWarehouseShrinkRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var warehouseInstanceIdsShrink: String?

    public var warehouseTypesShrink: String?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.warehouseInstanceIdsShrink != nil {
            map["WarehouseInstanceIds"] = self.warehouseInstanceIdsShrink!
        }
        if self.warehouseTypesShrink != nil {
            map["WarehouseTypes"] = self.warehouseTypesShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["WarehouseInstanceIds"] as? String {
            self.warehouseInstanceIdsShrink = value
        }
        if let value = dict["WarehouseTypes"] as? String {
            self.warehouseTypesShrink = value
        }
    }
}

public class ListWarehouseResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var warehouseInstanceId: String?

        public var warehouseName: String?

        public var warehouseType: String?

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
            if self.warehouseInstanceId != nil {
                map["WarehouseInstanceId"] = self.warehouseInstanceId!
            }
            if self.warehouseName != nil {
                map["WarehouseName"] = self.warehouseName!
            }
            if self.warehouseType != nil {
                map["WarehouseType"] = self.warehouseType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["WarehouseInstanceId"] as? String {
                self.warehouseInstanceId = value
            }
            if let value = dict["WarehouseName"] as? String {
                self.warehouseName = value
            }
            if let value = dict["WarehouseType"] as? String {
                self.warehouseType = value
            }
        }
    }
    public var data: [ListWarehouseResponseBody.Data]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListWarehouseResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListWarehouseResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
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
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListWarehouseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListWarehouseResponseBody?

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
            var model = ListWarehouseResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListWorkerResourceRequest : Tea.TeaModel {
    public var cloudProduct: String?

    public var currentPage: Int32?

    public var jobId: Int64?

    public var showSize: Int32?

    public var status: String?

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
        if self.cloudProduct != nil {
            map["CloudProduct"] = self.cloudProduct!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CloudProduct"] as? String {
            self.cloudProduct = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class ListWorkerResourceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var certDomain: String?

        public var certId: Int64?

        public var certInstanceId: String?

        public var certName: String?

        public var cloudName: String?

        public var cloudProduct: String?

        public var cloudRegion: String?

        public var defaultResource: Bool?

        public var gmtCreate: String?

        public var gmtModified: String?

        public var id: Int64?

        public var instanceId: String?

        public var jobId: Int64?

        public var listenerId: String?

        public var namespaceId: String?

        public var orderId: Int64?

        public var port: Int32?

        public var regionId: String?

        public var resourceCertId: Int64?

        public var resourceDomain: String?

        public var resourceId: Int64?

        public var status: String?

        public var userId: Int64?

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
            if self.certDomain != nil {
                map["CertDomain"] = self.certDomain!
            }
            if self.certId != nil {
                map["CertId"] = self.certId!
            }
            if self.certInstanceId != nil {
                map["CertInstanceId"] = self.certInstanceId!
            }
            if self.certName != nil {
                map["CertName"] = self.certName!
            }
            if self.cloudName != nil {
                map["CloudName"] = self.cloudName!
            }
            if self.cloudProduct != nil {
                map["CloudProduct"] = self.cloudProduct!
            }
            if self.cloudRegion != nil {
                map["CloudRegion"] = self.cloudRegion!
            }
            if self.defaultResource != nil {
                map["DefaultResource"] = self.defaultResource!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.jobId != nil {
                map["JobId"] = self.jobId!
            }
            if self.listenerId != nil {
                map["ListenerId"] = self.listenerId!
            }
            if self.namespaceId != nil {
                map["NamespaceId"] = self.namespaceId!
            }
            if self.orderId != nil {
                map["OrderId"] = self.orderId!
            }
            if self.port != nil {
                map["Port"] = self.port!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.resourceCertId != nil {
                map["ResourceCertId"] = self.resourceCertId!
            }
            if self.resourceDomain != nil {
                map["ResourceDomain"] = self.resourceDomain!
            }
            if self.resourceId != nil {
                map["ResourceId"] = self.resourceId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.userId != nil {
                map["UserId"] = self.userId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CertDomain"] as? String {
                self.certDomain = value
            }
            if let value = dict["CertId"] as? Int64 {
                self.certId = value
            }
            if let value = dict["CertInstanceId"] as? String {
                self.certInstanceId = value
            }
            if let value = dict["CertName"] as? String {
                self.certName = value
            }
            if let value = dict["CloudName"] as? String {
                self.cloudName = value
            }
            if let value = dict["CloudProduct"] as? String {
                self.cloudProduct = value
            }
            if let value = dict["CloudRegion"] as? String {
                self.cloudRegion = value
            }
            if let value = dict["DefaultResource"] as? Bool {
                self.defaultResource = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["JobId"] as? Int64 {
                self.jobId = value
            }
            if let value = dict["ListenerId"] as? String {
                self.listenerId = value
            }
            if let value = dict["NamespaceId"] as? String {
                self.namespaceId = value
            }
            if let value = dict["OrderId"] as? Int64 {
                self.orderId = value
            }
            if let value = dict["Port"] as? Int32 {
                self.port = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["ResourceCertId"] as? Int64 {
                self.resourceCertId = value
            }
            if let value = dict["ResourceDomain"] as? String {
                self.resourceDomain = value
            }
            if let value = dict["ResourceId"] as? Int64 {
                self.resourceId = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UserId"] as? Int64 {
                self.userId = value
            }
        }
    }
    public var currentPage: Int32?

    public var data: [ListWorkerResourceResponseBody.Data]?

    public var requestId: String?

    public var showSize: Int32?

    public var total: Int64?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.showSize != nil {
            map["ShowSize"] = self.showSize!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListWorkerResourceResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListWorkerResourceResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ShowSize"] as? Int32 {
            self.showSize = value
        }
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListWorkerResourceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListWorkerResourceResponseBody?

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
            var model = ListWorkerResourceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MoveResourceGroupRequest : Tea.TeaModel {
    public var regionId: String?

    public var resourceGroupId: String?

    public var resourceId: String?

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
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
    }
}

public class MoveResourceGroupResponseBody : Tea.TeaModel {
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

public class MoveResourceGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MoveResourceGroupResponseBody?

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
            var model = MoveResourceGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RefundInstanceRequest : Tea.TeaModel {
    public var dryRun: Bool?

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
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class RefundInstanceResponseBody : Tea.TeaModel {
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

public class RefundInstanceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RefundInstanceResponseBody?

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
            var model = RefundInstanceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RenewCertificateOrderForPackageRequestRequest : Tea.TeaModel {
    public class Tags : Tea.TeaModel {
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
    public var csr: String?

    public var orderId: Int64?

    public var tags: [RenewCertificateOrderForPackageRequestRequest.Tags]?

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
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [RenewCertificateOrderForPackageRequestRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = RenewCertificateOrderForPackageRequestRequest.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
    }
}

public class RenewCertificateOrderForPackageRequestResponseBody : Tea.TeaModel {
    public var orderId: Int64?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class RenewCertificateOrderForPackageRequestResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RenewCertificateOrderForPackageRequestResponseBody?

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
            var model = RenewCertificateOrderForPackageRequestResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RevokeCertificateRequest : Tea.TeaModel {
    public var certificateId: Int64?

    public var dryRun: Bool?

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
        if self.certificateId != nil {
            map["CertificateId"] = self.certificateId!
        }
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateId"] as? Int64 {
            self.certificateId = value
        }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class RevokeCertificateResponseBody : Tea.TeaModel {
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

public class RevokeCertificateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RevokeCertificateResponseBody?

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
            var model = RevokeCertificateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RevokeWHClientCertificateRequest : Tea.TeaModel {
    public var identifier: String?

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
        if self.identifier != nil {
            map["Identifier"] = self.identifier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Identifier"] as? String {
            self.identifier = value
        }
    }
}

public class RevokeWHClientCertificateResponseBody : Tea.TeaModel {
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

public class RevokeWHClientCertificateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RevokeWHClientCertificateResponseBody?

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
            var model = RevokeWHClientCertificateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ShareCertificateRequest : Tea.TeaModel {
    public var certificateId: Int64?

    public var targetUserId: Int64?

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
        if self.certificateId != nil {
            map["CertificateId"] = self.certificateId!
        }
        if self.targetUserId != nil {
            map["TargetUserId"] = self.targetUserId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateId"] as? Int64 {
            self.certificateId = value
        }
        if let value = dict["TargetUserId"] as? Int64 {
            self.targetUserId = value
        }
    }
}

public class ShareCertificateResponseBody : Tea.TeaModel {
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

public class ShareCertificateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ShareCertificateResponseBody?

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
            var model = ShareCertificateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SignRequest : Tea.TeaModel {
    public var certIdentifier: String?

    public var customIdentifier: String?

    public var message: String?

    public var messageType: String?

    public var signingAlgorithm: String?

    public var warehouseId: Int64?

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
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.customIdentifier != nil {
            map["CustomIdentifier"] = self.customIdentifier!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.messageType != nil {
            map["MessageType"] = self.messageType!
        }
        if self.signingAlgorithm != nil {
            map["SigningAlgorithm"] = self.signingAlgorithm!
        }
        if self.warehouseId != nil {
            map["WarehouseId"] = self.warehouseId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CustomIdentifier"] as? String {
            self.customIdentifier = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["MessageType"] as? String {
            self.messageType = value
        }
        if let value = dict["SigningAlgorithm"] as? String {
            self.signingAlgorithm = value
        }
        if let value = dict["WarehouseId"] as? Int64 {
            self.warehouseId = value
        }
    }
}

public class SignResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var signature: String?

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
        if self.signature != nil {
            map["Signature"] = self.signature!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Signature"] as? String {
            self.signature = value
        }
    }
}

public class SignResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SignResponseBody?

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
            var model = SignResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TagResourcesRequest : Tea.TeaModel {
    public class Tag : Tea.TeaModel {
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
    public var regionId: String?

    public var resourceId: [String]?

    public var resourceType: String?

    public var tag: [TagResourcesRequest.Tag]?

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
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["Tag"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["Tag"] as? [Any?] {
            var tmp : [TagResourcesRequest.Tag] = []
            for v in value {
                if v != nil {
                    var model = TagResourcesRequest.Tag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tag = tmp
        }
    }
}

public class TagResourcesResponseBody : Tea.TeaModel {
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

public class TagResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TagResourcesResponseBody?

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
            var model = TagResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UntagResourcesRequest : Tea.TeaModel {
    public var all: Bool?

    public var regionId: String?

    public var resourceId: [String]?

    public var resourceType: String?

    public var tagKey: [String]?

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
        if self.all != nil {
            map["All"] = self.all!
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
        if self.tagKey != nil {
            map["TagKey"] = self.tagKey!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["All"] as? Bool {
            self.all = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["TagKey"] as? [String] {
            self.tagKey = value
        }
    }
}

public class UntagResourcesResponseBody : Tea.TeaModel {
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

public class UntagResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UntagResourcesResponseBody?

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
            var model = UntagResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateCompanyRequest : Tea.TeaModel {
    public var city: String?

    public var companyAddress: String?

    public var companyCode: String?

    public var companyEmail: String?

    public var companyId: Int64?

    public var companyName: String?

    public var companyPhone: String?

    public var companyType: Int32?

    public var countryCode: String?

    public var department: String?

    public var lang: String?

    public var postCode: String?

    public var province: String?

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
        if self.city != nil {
            map["City"] = self.city!
        }
        if self.companyAddress != nil {
            map["CompanyAddress"] = self.companyAddress!
        }
        if self.companyCode != nil {
            map["CompanyCode"] = self.companyCode!
        }
        if self.companyEmail != nil {
            map["CompanyEmail"] = self.companyEmail!
        }
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        if self.companyName != nil {
            map["CompanyName"] = self.companyName!
        }
        if self.companyPhone != nil {
            map["CompanyPhone"] = self.companyPhone!
        }
        if self.companyType != nil {
            map["CompanyType"] = self.companyType!
        }
        if self.countryCode != nil {
            map["CountryCode"] = self.countryCode!
        }
        if self.department != nil {
            map["Department"] = self.department!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.postCode != nil {
            map["PostCode"] = self.postCode!
        }
        if self.province != nil {
            map["Province"] = self.province!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["City"] as? String {
            self.city = value
        }
        if let value = dict["CompanyAddress"] as? String {
            self.companyAddress = value
        }
        if let value = dict["CompanyCode"] as? String {
            self.companyCode = value
        }
        if let value = dict["CompanyEmail"] as? String {
            self.companyEmail = value
        }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
        if let value = dict["CompanyName"] as? String {
            self.companyName = value
        }
        if let value = dict["CompanyPhone"] as? String {
            self.companyPhone = value
        }
        if let value = dict["CompanyType"] as? Int32 {
            self.companyType = value
        }
        if let value = dict["CountryCode"] as? String {
            self.countryCode = value
        }
        if let value = dict["Department"] as? String {
            self.department = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["PostCode"] as? String {
            self.postCode = value
        }
        if let value = dict["Province"] as? String {
            self.province = value
        }
    }
}

public class UpdateCompanyResponseBody : Tea.TeaModel {
    public var companyId: Int64?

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
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateCompanyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateCompanyResponseBody?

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
            var model = UpdateCompanyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateContactRequest : Tea.TeaModel {
    public var contactId: Int64?

    public var email: String?

    public var idcard: String?

    public var mobile: String?

    public var name: String?

    public var webhooks: String?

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
        if self.contactId != nil {
            map["ContactId"] = self.contactId!
        }
        if self.email != nil {
            map["Email"] = self.email!
        }
        if self.idcard != nil {
            map["Idcard"] = self.idcard!
        }
        if self.mobile != nil {
            map["Mobile"] = self.mobile!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.webhooks != nil {
            map["Webhooks"] = self.webhooks!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactId"] as? Int64 {
            self.contactId = value
        }
        if let value = dict["Email"] as? String {
            self.email = value
        }
        if let value = dict["Idcard"] as? String {
            self.idcard = value
        }
        if let value = dict["Mobile"] as? String {
            self.mobile = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Webhooks"] as? String {
            self.webhooks = value
        }
    }
}

public class UpdateContactResponseBody : Tea.TeaModel {
    public var contactId: Int64?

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
        if self.contactId != nil {
            map["ContactId"] = self.contactId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactId"] as? Int64 {
            self.contactId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateContactResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateContactResponseBody?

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
            var model = UpdateContactResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateCsrRequest : Tea.TeaModel {
    public var csrId: Int64?

    public var key: String?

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
        if self.csrId != nil {
            map["CsrId"] = self.csrId!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CsrId"] as? Int64 {
            self.csrId = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
    }
}

public class UpdateCsrResponseBody : Tea.TeaModel {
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

public class UpdateCsrResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateCsrResponseBody?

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
            var model = UpdateCsrResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDeploymentJobRequest : Tea.TeaModel {
    public var certIds: String?

    public var contactIds: String?

    public var jobId: Int64?

    public var name: String?

    public var resourceIds: String?

    public var scheduleTime: Int64?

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
        if self.certIds != nil {
            map["CertIds"] = self.certIds!
        }
        if self.contactIds != nil {
            map["ContactIds"] = self.contactIds!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.resourceIds != nil {
            map["ResourceIds"] = self.resourceIds!
        }
        if self.scheduleTime != nil {
            map["ScheduleTime"] = self.scheduleTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIds"] as? String {
            self.certIds = value
        }
        if let value = dict["ContactIds"] as? String {
            self.contactIds = value
        }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["ResourceIds"] as? String {
            self.resourceIds = value
        }
        if let value = dict["ScheduleTime"] as? Int64 {
            self.scheduleTime = value
        }
    }
}

public class UpdateDeploymentJobResponseBody : Tea.TeaModel {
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

public class UpdateDeploymentJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDeploymentJobResponseBody?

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
            var model = UpdateDeploymentJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDeploymentJobStatusRequest : Tea.TeaModel {
    public var jobId: Int64?

    public var status: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class UpdateDeploymentJobStatusResponseBody : Tea.TeaModel {
    public var data: Any?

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
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? Any {
            self.data = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateDeploymentJobStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDeploymentJobStatusResponseBody?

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
            var model = UpdateDeploymentJobStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateInstanceRequest : Tea.TeaModel {
    public class Tags : Tea.TeaModel {
        public var tagKey: String?

        public var tagValue: String?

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
            if self.tagKey != nil {
                map["TagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["TagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["TagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var autoReissue: String?

    public var autoRenewalStatus: String?

    public var certificateName: String?

    public var city: String?

    public var companyId: Int64?

    public var contactIdList: [Int64]?

    public var countryCode: String?

    public var csr: String?

    public var domain: String?

    public var dryRun: Bool?

    public var generateCsrMethod: String?

    public var instanceId: String?

    public var keyAlgorithm: String?

    public var province: String?

    public var resourceGroupId: String?

    public var tags: [UpdateInstanceRequest.Tags]?

    public var validationMethod: String?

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
        if self.autoReissue != nil {
            map["AutoReissue"] = self.autoReissue!
        }
        if self.autoRenewalStatus != nil {
            map["AutoRenewalStatus"] = self.autoRenewalStatus!
        }
        if self.certificateName != nil {
            map["CertificateName"] = self.certificateName!
        }
        if self.city != nil {
            map["City"] = self.city!
        }
        if self.companyId != nil {
            map["CompanyId"] = self.companyId!
        }
        if self.contactIdList != nil {
            map["ContactIdList"] = self.contactIdList!
        }
        if self.countryCode != nil {
            map["CountryCode"] = self.countryCode!
        }
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.domain != nil {
            map["Domain"] = self.domain!
        }
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.generateCsrMethod != nil {
            map["GenerateCsrMethod"] = self.generateCsrMethod!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.keyAlgorithm != nil {
            map["KeyAlgorithm"] = self.keyAlgorithm!
        }
        if self.province != nil {
            map["Province"] = self.province!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        if self.validationMethod != nil {
            map["ValidationMethod"] = self.validationMethod!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoReissue"] as? String {
            self.autoReissue = value
        }
        if let value = dict["AutoRenewalStatus"] as? String {
            self.autoRenewalStatus = value
        }
        if let value = dict["CertificateName"] as? String {
            self.certificateName = value
        }
        if let value = dict["City"] as? String {
            self.city = value
        }
        if let value = dict["CompanyId"] as? Int64 {
            self.companyId = value
        }
        if let value = dict["ContactIdList"] as? [Int64] {
            self.contactIdList = value
        }
        if let value = dict["CountryCode"] as? String {
            self.countryCode = value
        }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["Domain"] as? String {
            self.domain = value
        }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["GenerateCsrMethod"] as? String {
            self.generateCsrMethod = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["KeyAlgorithm"] as? String {
            self.keyAlgorithm = value
        }
        if let value = dict["Province"] as? String {
            self.province = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [UpdateInstanceRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = UpdateInstanceRequest.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["ValidationMethod"] as? String {
            self.validationMethod = value
        }
    }
}

public class UpdateInstanceResponseBody : Tea.TeaModel {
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

public class UpdateInstanceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateInstanceResponseBody?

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
            var model = UpdateInstanceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateUploadInstanceTrusteeRequest : Tea.TeaModel {
    public var certificateId: Int64?

    public var instanceId: String?

    public var name: String?

    public var trusteeFlag: Int32?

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
        if self.certificateId != nil {
            map["CertificateId"] = self.certificateId!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.trusteeFlag != nil {
            map["TrusteeFlag"] = self.trusteeFlag!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertificateId"] as? Int64 {
            self.certificateId = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["TrusteeFlag"] as? Int32 {
            self.trusteeFlag = value
        }
    }
}

public class UpdateUploadInstanceTrusteeResponseBody : Tea.TeaModel {
    public var id: Int64?

    public var instanceId: String?

    public var name: String?

    public var requestId: String?

    public var status: String?

    public var trusteeFlag: Int32?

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
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.trusteeFlag != nil {
            map["TrusteeFlag"] = self.trusteeFlag!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? Int64 {
            self.id = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["TrusteeFlag"] as? Int32 {
            self.trusteeFlag = value
        }
    }
}

public class UpdateUploadInstanceTrusteeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateUploadInstanceTrusteeResponseBody?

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
            var model = UpdateUploadInstanceTrusteeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateWorkerResourceStatusRequest : Tea.TeaModel {
    public var jobId: Int64?

    public var status: String?

    public var workerId: Int64?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.workerId != nil {
            map["WorkerId"] = self.workerId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? Int64 {
            self.jobId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["WorkerId"] as? Int64 {
            self.workerId = value
        }
    }
}

public class UpdateWorkerResourceStatusResponseBody : Tea.TeaModel {
    public var data: Any?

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
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? Any {
            self.data = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateWorkerResourceStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateWorkerResourceStatusResponseBody?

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
            var model = UpdateWorkerResourceStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UploadCsrRequest : Tea.TeaModel {
    public var csr: String?

    public var key: String?

    public var name: String?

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
        if self.csr != nil {
            map["Csr"] = self.csr!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Csr"] as? String {
            self.csr = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
    }
}

public class UploadCsrResponseBody : Tea.TeaModel {
    public var csrId: Int64?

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
        if self.csrId != nil {
            map["CsrId"] = self.csrId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CsrId"] as? Int64 {
            self.csrId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UploadCsrResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UploadCsrResponseBody?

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
            var model = UploadCsrResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UploadPCACertRequest : Tea.TeaModel {
    public var cert: String?

    public var name: String?

    public var privateKey: String?

    public var warehouseId: Int64?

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
        if self.cert != nil {
            map["Cert"] = self.cert!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.privateKey != nil {
            map["PrivateKey"] = self.privateKey!
        }
        if self.warehouseId != nil {
            map["WarehouseId"] = self.warehouseId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Cert"] as? String {
            self.cert = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["PrivateKey"] as? String {
            self.privateKey = value
        }
        if let value = dict["WarehouseId"] as? Int64 {
            self.warehouseId = value
        }
    }
}

public class UploadPCACertResponseBody : Tea.TeaModel {
    public var identifier: String?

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
        if self.identifier != nil {
            map["Identifier"] = self.identifier!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Identifier"] as? String {
            self.identifier = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UploadPCACertResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UploadPCACertResponseBody?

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
            var model = UploadPCACertResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UploadUserCertificateRequest : Tea.TeaModel {
    public class Tags : Tea.TeaModel {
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
    public var cert: String?

    public var clientToken: String?

    public var dryRun: Bool?

    public var encryptCert: String?

    public var encryptPrivateKey: String?

    public var instanceId: String?

    public var key: String?

    public var name: String?

    public var resourceGroupId: String?

    public var signCert: String?

    public var signPrivateKey: String?

    public var tags: [UploadUserCertificateRequest.Tags]?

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
        if self.cert != nil {
            map["Cert"] = self.cert!
        }
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.encryptCert != nil {
            map["EncryptCert"] = self.encryptCert!
        }
        if self.encryptPrivateKey != nil {
            map["EncryptPrivateKey"] = self.encryptPrivateKey!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.resourceGroupId != nil {
            map["ResourceGroupId"] = self.resourceGroupId!
        }
        if self.signCert != nil {
            map["SignCert"] = self.signCert!
        }
        if self.signPrivateKey != nil {
            map["SignPrivateKey"] = self.signPrivateKey!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["Tags"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Cert"] as? String {
            self.cert = value
        }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["EncryptCert"] as? String {
            self.encryptCert = value
        }
        if let value = dict["EncryptPrivateKey"] as? String {
            self.encryptPrivateKey = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["ResourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["SignCert"] as? String {
            self.signCert = value
        }
        if let value = dict["SignPrivateKey"] as? String {
            self.signPrivateKey = value
        }
        if let value = dict["Tags"] as? [Any?] {
            var tmp : [UploadUserCertificateRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = UploadUserCertificateRequest.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
    }
}

public class UploadUserCertificateResponseBody : Tea.TeaModel {
    public var certId: Int64?

    public var requestId: String?

    public var resourceId: String?

    public var uploadInstanceId: Int64?

    public var uploadInstanceInstanceId: String?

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
        if self.certId != nil {
            map["CertId"] = self.certId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.uploadInstanceId != nil {
            map["UploadInstanceId"] = self.uploadInstanceId!
        }
        if self.uploadInstanceInstanceId != nil {
            map["UploadInstanceInstanceId"] = self.uploadInstanceInstanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertId"] as? Int64 {
            self.certId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["UploadInstanceId"] as? Int64 {
            self.uploadInstanceId = value
        }
        if let value = dict["UploadInstanceInstanceId"] as? String {
            self.uploadInstanceInstanceId = value
        }
    }
}

public class UploadUserCertificateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UploadUserCertificateResponseBody?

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
            var model = UploadUserCertificateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VerifyRequest : Tea.TeaModel {
    public var certIdentifier: String?

    public var customIdentifier: String?

    public var message: String?

    public var messageType: String?

    public var signatureValue: String?

    public var signingAlgorithm: String?

    public var warehouseId: String?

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
        if self.certIdentifier != nil {
            map["CertIdentifier"] = self.certIdentifier!
        }
        if self.customIdentifier != nil {
            map["CustomIdentifier"] = self.customIdentifier!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.messageType != nil {
            map["MessageType"] = self.messageType!
        }
        if self.signatureValue != nil {
            map["SignatureValue"] = self.signatureValue!
        }
        if self.signingAlgorithm != nil {
            map["SigningAlgorithm"] = self.signingAlgorithm!
        }
        if self.warehouseId != nil {
            map["WarehouseId"] = self.warehouseId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CertIdentifier"] as? String {
            self.certIdentifier = value
        }
        if let value = dict["CustomIdentifier"] as? String {
            self.customIdentifier = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["MessageType"] as? String {
            self.messageType = value
        }
        if let value = dict["SignatureValue"] as? String {
            self.signatureValue = value
        }
        if let value = dict["SigningAlgorithm"] as? String {
            self.signingAlgorithm = value
        }
        if let value = dict["WarehouseId"] as? String {
            self.warehouseId = value
        }
    }
}

public class VerifyResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var signatureValid: Bool?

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
        if self.signatureValid != nil {
            map["SignatureValid"] = self.signatureValid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SignatureValid"] as? Bool {
            self.signatureValid = value
        }
    }
}

public class VerifyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VerifyResponseBody?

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
            var model = VerifyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
