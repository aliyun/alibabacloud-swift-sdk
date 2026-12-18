import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabacloudEndpointUtil

public class OpenServiceRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class OpenServiceResponseBody : Tea.TeaModel {
    public var accessKey: String?

    public var orderId: String?

    public var secretKey: String?

    public var spInstanceId: String?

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
        if self.accessKey != nil {
            map["accessKey"] = self.accessKey!
        }
        if self.orderId != nil {
            map["orderId"] = self.orderId!
        }
        if self.secretKey != nil {
            map["secretKey"] = self.secretKey!
        }
        if self.spInstanceId != nil {
            map["spInstanceId"] = self.spInstanceId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accessKey"] as? String {
            self.accessKey = value
        }
        if let value = dict["orderId"] as? String {
            self.orderId = value
        }
        if let value = dict["secretKey"] as? String {
            self.secretKey = value
        }
        if let value = dict["spInstanceId"] as? String {
            self.spInstanceId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class OpenServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: OpenServiceResponseBody?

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
            var model = OpenServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
