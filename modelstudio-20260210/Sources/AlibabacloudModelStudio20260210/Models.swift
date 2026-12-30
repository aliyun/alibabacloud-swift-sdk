import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AddOrganizationMemberRequest : Tea.TeaModel {
    public var accountName: String?

    public var orgRoleCode: String?

    public var specType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accountName != nil {
            map["AccountName"] = self.accountName!
        }
        if self.orgRoleCode != nil {
            map["OrgRoleCode"] = self.orgRoleCode!
        }
        if self.specType != nil {
            map["SpecType"] = self.specType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccountName"] as? String {
            self.accountName = value
        }
        if let value = dict["OrgRoleCode"] as? String {
            self.orgRoleCode = value
        }
        if let value = dict["SpecType"] as? String {
            self.specType = value
        }
    }
}

public class AddOrganizationMemberResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var accountId: String?

        public var seatAssigned: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accountId != nil {
                map["AccountId"] = self.accountId!
            }
            if self.seatAssigned != nil {
                map["SeatAssigned"] = self.seatAssigned!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccountId"] as? String {
                self.accountId = value
            }
            if let value = dict["SeatAssigned"] as? Bool {
                self.seatAssigned = value
            }
        }
    }
    public var code: String?

    public var data: AddOrganizationMemberResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = AddOrganizationMemberResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class AddOrganizationMemberResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AddOrganizationMemberResponseBody?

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
            var model = AddOrganizationMemberResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class BatchAssignSeatsRequest : Tea.TeaModel {
    public var accountIds: [String]?

    public var locale: String?

    public var seatType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accountIds != nil {
            map["AccountIds"] = self.accountIds!
        }
        if self.locale != nil {
            map["Locale"] = self.locale!
        }
        if self.seatType != nil {
            map["SeatType"] = self.seatType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccountIds"] as? [String] {
            self.accountIds = value
        }
        if let value = dict["Locale"] as? String {
            self.locale = value
        }
        if let value = dict["SeatType"] as? String {
            self.seatType = value
        }
    }
}

public class BatchAssignSeatsResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class BatchAssignSeatsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: BatchAssignSeatsResponseBody?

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
            var model = BatchAssignSeatsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class BatchRevokeSeatsRequest : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public var accountId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accountId != nil {
                map["AccountId"] = self.accountId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccountId"] as? String {
                self.accountId = value
            }
        }
    }
    public var items: [BatchRevokeSeatsRequest.Items]?

    public var locale: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
        }
        if self.locale != nil {
            map["Locale"] = self.locale!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Items"] as? [Any?] {
            var tmp : [BatchRevokeSeatsRequest.Items] = []
            for v in value {
                if v != nil {
                    var model = BatchRevokeSeatsRequest.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
        }
        if let value = dict["Locale"] as? String {
            self.locale = value
        }
    }
}

public class BatchRevokeSeatsShrinkRequest : Tea.TeaModel {
    public var itemsShrink: String?

    public var locale: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.itemsShrink != nil {
            map["Items"] = self.itemsShrink!
        }
        if self.locale != nil {
            map["Locale"] = self.locale!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Items"] as? String {
            self.itemsShrink = value
        }
        if let value = dict["Locale"] as? String {
            self.locale = value
        }
    }
}

public class BatchRevokeSeatsResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class BatchRevokeSeatsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: BatchRevokeSeatsResponseBody?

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
            var model = BatchRevokeSeatsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateApiKeyRequest : Tea.TeaModel {
    public class Auth : Tea.TeaModel {
        public class ModelAccessScope : Tea.TeaModel {
            public var accessibleModels: [String]?

            public var allowAllModels: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessibleModels != nil {
                    map["accessibleModels"] = self.accessibleModels!
                }
                if self.allowAllModels != nil {
                    map["allowAllModels"] = self.allowAllModels!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accessibleModels"] as? [String] {
                    self.accessibleModels = value
                }
                if let value = dict["allowAllModels"] as? Bool {
                    self.allowAllModels = value
                }
            }
        }
        public var accessIps: [String]?

        public var modelAccessScope: CreateApiKeyRequest.Auth.ModelAccessScope?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.modelAccessScope?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessIps != nil {
                map["accessIps"] = self.accessIps!
            }
            if self.modelAccessScope != nil {
                map["modelAccessScope"] = self.modelAccessScope?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessIps"] as? [String] {
                self.accessIps = value
            }
            if let value = dict["modelAccessScope"] as? [String: Any?] {
                var model = CreateApiKeyRequest.Auth.ModelAccessScope()
                model.fromMap(value)
                self.modelAccessScope = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var auth: CreateApiKeyRequest.Auth?

    public var description_: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.auth?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.auth != nil {
            map["auth"] = self.auth?.toMap()
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["auth"] as? [String: Any?] {
            var model = CreateApiKeyRequest.Auth()
            model.fromMap(value)
            self.auth = model
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateApiKeyResponseBody : Tea.TeaModel {
    public class ApiKey : Tea.TeaModel {
        public var apiKeyId: Int64?

        public var apiKeyValue: String?

        public var createdBy: String?

        public var description_: String?

        public var gmtCreate: Int64?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiKeyId != nil {
                map["apiKeyId"] = self.apiKeyId!
            }
            if self.apiKeyValue != nil {
                map["apiKeyValue"] = self.apiKeyValue!
            }
            if self.createdBy != nil {
                map["createdBy"] = self.createdBy!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["apiKeyId"] as? Int64 {
                self.apiKeyId = value
            }
            if let value = dict["apiKeyValue"] as? String {
                self.apiKeyValue = value
            }
            if let value = dict["createdBy"] as? String {
                self.createdBy = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var apiKey: CreateApiKeyResponseBody.ApiKey?

    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        try self.apiKey?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKey != nil {
            map["apiKey"] = self.apiKey?.toMap()
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKey"] as? [String: Any?] {
            var model = CreateApiKeyResponseBody.ApiKey()
            model.fromMap(value)
            self.apiKey = model
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateApiKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateApiKeyResponseBody?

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
            var model = CreateApiKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTokenPlanInviteLinkRequest : Tea.TeaModel {
    public var expireType: String?

    public var ssoSource: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expireType != nil {
            map["ExpireType"] = self.expireType!
        }
        if self.ssoSource != nil {
            map["SsoSource"] = self.ssoSource!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpireType"] as? String {
            self.expireType = value
        }
        if let value = dict["SsoSource"] as? String {
            self.ssoSource = value
        }
    }
}

public class CreateTokenPlanInviteLinkResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var token: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.token != nil {
                map["Token"] = self.token!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Token"] as? String {
                self.token = value
            }
        }
    }
    public var code: String?

    public var data: CreateTokenPlanInviteLinkResponseBody.Data?

    public var message: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CreateTokenPlanInviteLinkResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateTokenPlanInviteLinkResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateTokenPlanInviteLinkResponseBody?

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
            var model = CreateTokenPlanInviteLinkResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTokenPlanKeyRequest : Tea.TeaModel {
    public var accountId: String?

    public var description_: String?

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
        if self.accountId != nil {
            map["AccountId"] = self.accountId!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccountId"] as? String {
            self.accountId = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
    }
}

public class CreateTokenPlanKeyResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var apiKeyId: String?

        public var createdAt: String?

        public var description_: String?

        public var keyType: String?

        public var maskedApiKey: String?

        public var name: String?

        public var parentApiKeyId: String?

        public var plainApiKey: String?

        public var sourceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiKeyId != nil {
                map["ApiKeyId"] = self.apiKeyId!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.keyType != nil {
                map["KeyType"] = self.keyType!
            }
            if self.maskedApiKey != nil {
                map["MaskedApiKey"] = self.maskedApiKey!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.parentApiKeyId != nil {
                map["ParentApiKeyId"] = self.parentApiKeyId!
            }
            if self.plainApiKey != nil {
                map["PlainApiKey"] = self.plainApiKey!
            }
            if self.sourceId != nil {
                map["SourceId"] = self.sourceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ApiKeyId"] as? String {
                self.apiKeyId = value
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["KeyType"] as? String {
                self.keyType = value
            }
            if let value = dict["MaskedApiKey"] as? String {
                self.maskedApiKey = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["ParentApiKeyId"] as? String {
                self.parentApiKeyId = value
            }
            if let value = dict["PlainApiKey"] as? String {
                self.plainApiKey = value
            }
            if let value = dict["SourceId"] as? String {
                self.sourceId = value
            }
        }
    }
    public var code: String?

    public var data: CreateTokenPlanKeyResponseBody.Data?

    public var message: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CreateTokenPlanKeyResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateTokenPlanKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateTokenPlanKeyResponseBody?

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
            var model = CreateTokenPlanKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateWorkspaceRequest : Tea.TeaModel {
    public var serviceSite: String?

    public var workspaceName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.serviceSite != nil {
            map["serviceSite"] = self.serviceSite!
        }
        if self.workspaceName != nil {
            map["workspaceName"] = self.workspaceName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["serviceSite"] as? String {
            self.serviceSite = value
        }
        if let value = dict["workspaceName"] as? String {
            self.workspaceName = value
        }
    }
}

public class CreateWorkspaceResponseBody : Tea.TeaModel {
    public class Workspace : Tea.TeaModel {
        public var apiHost: String?

        public var gmtCreate: Int64?

        public var region: String?

        public var serviceSite: String?

        public var workspaceId: String?

        public var workspaceName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiHost != nil {
                map["apiHost"] = self.apiHost!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.serviceSite != nil {
                map["serviceSite"] = self.serviceSite!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            if self.workspaceName != nil {
                map["workspaceName"] = self.workspaceName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["apiHost"] as? String {
                self.apiHost = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["serviceSite"] as? String {
                self.serviceSite = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
            if let value = dict["workspaceName"] as? String {
                self.workspaceName = value
            }
        }
    }
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var workspace: CreateWorkspaceResponseBody.Workspace?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.workspace?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        if self.workspace != nil {
            map["workspace"] = self.workspace?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
        if let value = dict["workspace"] as? [String: Any?] {
            var model = CreateWorkspaceResponseBody.Workspace()
            model.fromMap(value)
            self.workspace = model
        }
    }
}

public class CreateWorkspaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateWorkspaceResponseBody?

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
            var model = CreateWorkspaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteApiKeyResponseBody : Tea.TeaModel {
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class DeleteApiKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteApiKeyResponseBody?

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
            var model = DeleteApiKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteWorkspaceRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteWorkspaceResponseBody : Tea.TeaModel {
    public class FailReasons : Tea.TeaModel {
        public var reason: String?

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
            if self.reason != nil {
                map["reason"] = self.reason!
            }
            if self.resourceType != nil {
                map["resourceType"] = self.resourceType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["reason"] as? String {
                self.reason = value
            }
            if let value = dict["resourceType"] as? String {
                self.resourceType = value
            }
        }
    }
    public var code: String?

    public var failReasons: [DeleteWorkspaceResponseBody.FailReasons]?

    public var httpStatusCode: Int32?

    public var isDeleted: Bool?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.failReasons != nil {
            var tmp : [Any] = []
            for k in self.failReasons! {
                tmp.append(k.toMap())
            }
            map["failReasons"] = tmp
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.isDeleted != nil {
            map["isDeleted"] = self.isDeleted!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["failReasons"] as? [Any?] {
            var tmp : [DeleteWorkspaceResponseBody.FailReasons] = []
            for v in value {
                if v != nil {
                    var model = DeleteWorkspaceResponseBody.FailReasons()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.failReasons = tmp
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["isDeleted"] as? Bool {
            self.isDeleted = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class DeleteWorkspaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteWorkspaceResponseBody?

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
            var model = DeleteWorkspaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DisableApiKeyRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DisableApiKeyResponseBody : Tea.TeaModel {
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class DisableApiKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DisableApiKeyResponseBody?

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
            var model = DisableApiKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DisableTelemetryRequest : Tea.TeaModel {
    public var locale: String?

    public var resourceId: String?

    public var resourceType: String?

    public var telemetryType: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.resourceId != nil {
            map["resourceId"] = self.resourceId!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.telemetryType != nil {
            map["telemetryType"] = self.telemetryType!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["resourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["telemetryType"] as? String {
            self.telemetryType = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DisableTelemetryResponseBody : Tea.TeaModel {
    public var code: String?

    public var errorMessage: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class DisableTelemetryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DisableTelemetryResponseBody?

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
            var model = DisableTelemetryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class EnableApiKeyRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class EnableApiKeyResponseBody : Tea.TeaModel {
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class EnableApiKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: EnableApiKeyResponseBody?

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
            var model = EnableApiKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class EnableTelemetryRequest : Tea.TeaModel {
    public var locale: String?

    public var resourceId: String?

    public var resourceType: String?

    public var telemetryType: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.resourceId != nil {
            map["resourceId"] = self.resourceId!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.telemetryType != nil {
            map["telemetryType"] = self.telemetryType!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["resourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["telemetryType"] as? String {
            self.telemetryType = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class EnableTelemetryResponseBody : Tea.TeaModel {
    public var code: String?

    public var errorMessage: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class EnableTelemetryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: EnableTelemetryResponseBody?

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
            var model = EnableTelemetryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetApiKeyResponseBody : Tea.TeaModel {
    public class ApiKey : Tea.TeaModel {
        public class Auth : Tea.TeaModel {
            public class ModelAccessScope : Tea.TeaModel {
                public var accessibleModels: [String]?

                public var allowAllModels: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.accessibleModels != nil {
                        map["accessibleModels"] = self.accessibleModels!
                    }
                    if self.allowAllModels != nil {
                        map["allowAllModels"] = self.allowAllModels!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["accessibleModels"] as? [String] {
                        self.accessibleModels = value
                    }
                    if let value = dict["allowAllModels"] as? Bool {
                        self.allowAllModels = value
                    }
                }
            }
            public var accessIps: [String]?

            public var modelAccessScope: GetApiKeyResponseBody.ApiKey.Auth.ModelAccessScope?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.modelAccessScope?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessIps != nil {
                    map["accessIps"] = self.accessIps!
                }
                if self.modelAccessScope != nil {
                    map["modelAccessScope"] = self.modelAccessScope?.toMap()
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accessIps"] as? [String] {
                    self.accessIps = value
                }
                if let value = dict["modelAccessScope"] as? [String: Any?] {
                    var model = GetApiKeyResponseBody.ApiKey.Auth.ModelAccessScope()
                    model.fromMap(value)
                    self.modelAccessScope = model
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var apiKeyId: Int64?

        public var apiKeyValue: String?

        public var auth: GetApiKeyResponseBody.ApiKey.Auth?

        public var createdBy: String?

        public var description_: String?

        public var disabled: Int32?

        public var gmtCreate: Int64?

        public var workspaceId: String?

        public var workspaceName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.auth?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiKeyId != nil {
                map["apiKeyId"] = self.apiKeyId!
            }
            if self.apiKeyValue != nil {
                map["apiKeyValue"] = self.apiKeyValue!
            }
            if self.auth != nil {
                map["auth"] = self.auth?.toMap()
            }
            if self.createdBy != nil {
                map["createdBy"] = self.createdBy!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.disabled != nil {
                map["disabled"] = self.disabled!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            if self.workspaceName != nil {
                map["workspaceName"] = self.workspaceName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["apiKeyId"] as? Int64 {
                self.apiKeyId = value
            }
            if let value = dict["apiKeyValue"] as? String {
                self.apiKeyValue = value
            }
            if let value = dict["auth"] as? [String: Any?] {
                var model = GetApiKeyResponseBody.ApiKey.Auth()
                model.fromMap(value)
                self.auth = model
            }
            if let value = dict["createdBy"] as? String {
                self.createdBy = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["disabled"] as? Int32 {
                self.disabled = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
            if let value = dict["workspaceName"] as? String {
                self.workspaceName = value
            }
        }
    }
    public var apiKey: GetApiKeyResponseBody.ApiKey?

    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        try self.apiKey?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKey != nil {
            map["apiKey"] = self.apiKey?.toMap()
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKey"] as? [String: Any?] {
            var model = GetApiKeyResponseBody.ApiKey()
            model.fromMap(value)
            self.apiKey = model
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class GetApiKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetApiKeyResponseBody?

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
            var model = GetApiKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetBillingOverviewRequest : Tea.TeaModel {
    public class Filter : Tea.TeaModel {
        public class Dimensions : Tea.TeaModel {
            public var code: String?

            public var selectType: String?

            public var values: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.code != nil {
                    map["code"] = self.code!
                }
                if self.selectType != nil {
                    map["selectType"] = self.selectType!
                }
                if self.values != nil {
                    map["values"] = self.values!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["code"] as? String {
                    self.code = value
                }
                if let value = dict["selectType"] as? String {
                    self.selectType = value
                }
                if let value = dict["values"] as? [String] {
                    self.values = value
                }
            }
        }
        public var dimensions: [GetBillingOverviewRequest.Filter.Dimensions]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.dimensions != nil {
                var tmp : [Any] = []
                for k in self.dimensions! {
                    tmp.append(k.toMap())
                }
                map["dimensions"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["dimensions"] as? [Any?] {
                var tmp : [GetBillingOverviewRequest.Filter.Dimensions] = []
                for v in value {
                    if v != nil {
                        var model = GetBillingOverviewRequest.Filter.Dimensions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.dimensions = tmp
            }
        }
    }
    public class GroupBy : Tea.TeaModel {
        public var code: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.code != nil {
                map["code"] = self.code!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["code"] as? String {
                self.code = value
            }
        }
    }
    public class TimePeriod : Tea.TeaModel {
        public var end: String?

        public var start: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.end != nil {
                map["end"] = self.end!
            }
            if self.start != nil {
                map["start"] = self.start!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["end"] as? String {
                self.end = value
            }
            if let value = dict["start"] as? String {
                self.start = value
            }
        }
    }
    public var billMonth: String?

    public var filter: GetBillingOverviewRequest.Filter?

    public var granularity: String?

    public var groupBy: [GetBillingOverviewRequest.GroupBy]?

    public var locale: String?

    public var regionId: String?

    public var timePeriod: GetBillingOverviewRequest.TimePeriod?

    public var topNum: Int32?

    public var zeroFilter: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.filter?.validate()
        try self.timePeriod?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.billMonth != nil {
            map["billMonth"] = self.billMonth!
        }
        if self.filter != nil {
            map["filter"] = self.filter?.toMap()
        }
        if self.granularity != nil {
            map["granularity"] = self.granularity!
        }
        if self.groupBy != nil {
            var tmp : [Any] = []
            for k in self.groupBy! {
                tmp.append(k.toMap())
            }
            map["groupBy"] = tmp
        }
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.timePeriod != nil {
            map["timePeriod"] = self.timePeriod?.toMap()
        }
        if self.topNum != nil {
            map["topNum"] = self.topNum!
        }
        if self.zeroFilter != nil {
            map["zeroFilter"] = self.zeroFilter!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["billMonth"] as? String {
            self.billMonth = value
        }
        if let value = dict["filter"] as? [String: Any?] {
            var model = GetBillingOverviewRequest.Filter()
            model.fromMap(value)
            self.filter = model
        }
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["groupBy"] as? [Any?] {
            var tmp : [GetBillingOverviewRequest.GroupBy] = []
            for v in value {
                if v != nil {
                    var model = GetBillingOverviewRequest.GroupBy()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.groupBy = tmp
        }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["timePeriod"] as? [String: Any?] {
            var model = GetBillingOverviewRequest.TimePeriod()
            model.fromMap(value)
            self.timePeriod = model
        }
        if let value = dict["topNum"] as? Int32 {
            self.topNum = value
        }
        if let value = dict["zeroFilter"] as? Bool {
            self.zeroFilter = value
        }
    }
}

public class GetBillingOverviewShrinkRequest : Tea.TeaModel {
    public var billMonth: String?

    public var filterShrink: String?

    public var granularity: String?

    public var groupByShrink: String?

    public var locale: String?

    public var regionId: String?

    public var timePeriodShrink: String?

    public var topNum: Int32?

    public var zeroFilter: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.billMonth != nil {
            map["billMonth"] = self.billMonth!
        }
        if self.filterShrink != nil {
            map["filter"] = self.filterShrink!
        }
        if self.granularity != nil {
            map["granularity"] = self.granularity!
        }
        if self.groupByShrink != nil {
            map["groupBy"] = self.groupByShrink!
        }
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.timePeriodShrink != nil {
            map["timePeriod"] = self.timePeriodShrink!
        }
        if self.topNum != nil {
            map["topNum"] = self.topNum!
        }
        if self.zeroFilter != nil {
            map["zeroFilter"] = self.zeroFilter!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["billMonth"] as? String {
            self.billMonth = value
        }
        if let value = dict["filter"] as? String {
            self.filterShrink = value
        }
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["groupBy"] as? String {
            self.groupByShrink = value
        }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["timePeriod"] as? String {
            self.timePeriodShrink = value
        }
        if let value = dict["topNum"] as? Int32 {
            self.topNum = value
        }
        if let value = dict["zeroFilter"] as? Bool {
            self.zeroFilter = value
        }
    }
}

public class GetBillingOverviewResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Groups : Tea.TeaModel {
            public var amount: String?

            public var articleCodes: [String]?

            public var key: String?

            public var name: String?

            public var percentage: String?

            public override init() {
                super.init()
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
                    map["amount"] = self.amount!
                }
                if self.articleCodes != nil {
                    map["articleCodes"] = self.articleCodes!
                }
                if self.key != nil {
                    map["key"] = self.key!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.percentage != nil {
                    map["percentage"] = self.percentage!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["amount"] as? String {
                    self.amount = value
                }
                if let value = dict["articleCodes"] as? [String] {
                    self.articleCodes = value
                }
                if let value = dict["key"] as? String {
                    self.key = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["percentage"] as? String {
                    self.percentage = value
                }
            }
        }
        public var currency: String?

        public var groups: [GetBillingOverviewResponseBody.Data.Groups]?

        public var pretaxAmount: String?

        public var taxAmount: String?

        public var totalAmount: String?

        public override init() {
            super.init()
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
                map["currency"] = self.currency!
            }
            if self.groups != nil {
                var tmp : [Any] = []
                for k in self.groups! {
                    tmp.append(k.toMap())
                }
                map["groups"] = tmp
            }
            if self.pretaxAmount != nil {
                map["pretaxAmount"] = self.pretaxAmount!
            }
            if self.taxAmount != nil {
                map["taxAmount"] = self.taxAmount!
            }
            if self.totalAmount != nil {
                map["totalAmount"] = self.totalAmount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["currency"] as? String {
                self.currency = value
            }
            if let value = dict["groups"] as? [Any?] {
                var tmp : [GetBillingOverviewResponseBody.Data.Groups] = []
                for v in value {
                    if v != nil {
                        var model = GetBillingOverviewResponseBody.Data.Groups()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.groups = tmp
            }
            if let value = dict["pretaxAmount"] as? String {
                self.pretaxAmount = value
            }
            if let value = dict["taxAmount"] as? String {
                self.taxAmount = value
            }
            if let value = dict["totalAmount"] as? String {
                self.totalAmount = value
            }
        }
    }
    public var code: String?

    public var data: GetBillingOverviewResponseBody.Data?

    public var message: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetBillingOverviewResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class GetBillingOverviewResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetBillingOverviewResponseBody?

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
            var model = GetBillingOverviewResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetBillingTrendRequest : Tea.TeaModel {
    public class Filter : Tea.TeaModel {
        public class Dimensions : Tea.TeaModel {
            public var code: String?

            public var selectType: String?

            public var values: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.code != nil {
                    map["code"] = self.code!
                }
                if self.selectType != nil {
                    map["selectType"] = self.selectType!
                }
                if self.values != nil {
                    map["values"] = self.values!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["code"] as? String {
                    self.code = value
                }
                if let value = dict["selectType"] as? String {
                    self.selectType = value
                }
                if let value = dict["values"] as? [String] {
                    self.values = value
                }
            }
        }
        public var dimensions: [GetBillingTrendRequest.Filter.Dimensions]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.dimensions != nil {
                var tmp : [Any] = []
                for k in self.dimensions! {
                    tmp.append(k.toMap())
                }
                map["dimensions"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["dimensions"] as? [Any?] {
                var tmp : [GetBillingTrendRequest.Filter.Dimensions] = []
                for v in value {
                    if v != nil {
                        var model = GetBillingTrendRequest.Filter.Dimensions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.dimensions = tmp
            }
        }
    }
    public class GroupBy : Tea.TeaModel {
        public var code: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.code != nil {
                map["code"] = self.code!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["code"] as? String {
                self.code = value
            }
        }
    }
    public class TimePeriod : Tea.TeaModel {
        public var end: String?

        public var start: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.end != nil {
                map["end"] = self.end!
            }
            if self.start != nil {
                map["start"] = self.start!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["end"] as? String {
                self.end = value
            }
            if let value = dict["start"] as? String {
                self.start = value
            }
        }
    }
    public var filter: GetBillingTrendRequest.Filter?

    public var granularity: String?

    public var groupBy: [GetBillingTrendRequest.GroupBy]?

    public var includeHistoryPeriod: Bool?

    public var locale: String?

    public var regionId: String?

    public var timePeriod: GetBillingTrendRequest.TimePeriod?

    public var topNum: Int32?

    public var zeroFilter: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.filter?.validate()
        try self.timePeriod?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.filter != nil {
            map["filter"] = self.filter?.toMap()
        }
        if self.granularity != nil {
            map["granularity"] = self.granularity!
        }
        if self.groupBy != nil {
            var tmp : [Any] = []
            for k in self.groupBy! {
                tmp.append(k.toMap())
            }
            map["groupBy"] = tmp
        }
        if self.includeHistoryPeriod != nil {
            map["includeHistoryPeriod"] = self.includeHistoryPeriod!
        }
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.timePeriod != nil {
            map["timePeriod"] = self.timePeriod?.toMap()
        }
        if self.topNum != nil {
            map["topNum"] = self.topNum!
        }
        if self.zeroFilter != nil {
            map["zeroFilter"] = self.zeroFilter!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["filter"] as? [String: Any?] {
            var model = GetBillingTrendRequest.Filter()
            model.fromMap(value)
            self.filter = model
        }
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["groupBy"] as? [Any?] {
            var tmp : [GetBillingTrendRequest.GroupBy] = []
            for v in value {
                if v != nil {
                    var model = GetBillingTrendRequest.GroupBy()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.groupBy = tmp
        }
        if let value = dict["includeHistoryPeriod"] as? Bool {
            self.includeHistoryPeriod = value
        }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["timePeriod"] as? [String: Any?] {
            var model = GetBillingTrendRequest.TimePeriod()
            model.fromMap(value)
            self.timePeriod = model
        }
        if let value = dict["topNum"] as? Int32 {
            self.topNum = value
        }
        if let value = dict["zeroFilter"] as? Bool {
            self.zeroFilter = value
        }
    }
}

public class GetBillingTrendShrinkRequest : Tea.TeaModel {
    public var filterShrink: String?

    public var granularity: String?

    public var groupByShrink: String?

    public var includeHistoryPeriod: Bool?

    public var locale: String?

    public var regionId: String?

    public var timePeriodShrink: String?

    public var topNum: Int32?

    public var zeroFilter: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.filterShrink != nil {
            map["filter"] = self.filterShrink!
        }
        if self.granularity != nil {
            map["granularity"] = self.granularity!
        }
        if self.groupByShrink != nil {
            map["groupBy"] = self.groupByShrink!
        }
        if self.includeHistoryPeriod != nil {
            map["includeHistoryPeriod"] = self.includeHistoryPeriod!
        }
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.timePeriodShrink != nil {
            map["timePeriod"] = self.timePeriodShrink!
        }
        if self.topNum != nil {
            map["topNum"] = self.topNum!
        }
        if self.zeroFilter != nil {
            map["zeroFilter"] = self.zeroFilter!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["filter"] as? String {
            self.filterShrink = value
        }
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["groupBy"] as? String {
            self.groupByShrink = value
        }
        if let value = dict["includeHistoryPeriod"] as? Bool {
            self.includeHistoryPeriod = value
        }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["timePeriod"] as? String {
            self.timePeriodShrink = value
        }
        if let value = dict["topNum"] as? Int32 {
            self.topNum = value
        }
        if let value = dict["zeroFilter"] as? Bool {
            self.zeroFilter = value
        }
    }
}

public class GetBillingTrendResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class CostTotals : Tea.TeaModel {
            public var amount: String?

            public var currency: String?

            public var pretaxAmount: String?

            public var taxAmount: String?

            public override init() {
                super.init()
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
                    map["amount"] = self.amount!
                }
                if self.currency != nil {
                    map["currency"] = self.currency!
                }
                if self.pretaxAmount != nil {
                    map["pretaxAmount"] = self.pretaxAmount!
                }
                if self.taxAmount != nil {
                    map["taxAmount"] = self.taxAmount!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["amount"] as? String {
                    self.amount = value
                }
                if let value = dict["currency"] as? String {
                    self.currency = value
                }
                if let value = dict["pretaxAmount"] as? String {
                    self.pretaxAmount = value
                }
                if let value = dict["taxAmount"] as? String {
                    self.taxAmount = value
                }
            }
        }
        public class GroupByTotal : Tea.TeaModel {
            public var amount: String?

            public var key: String?

            public var name: String?

            public var pretaxAmount: String?

            public var taxAmount: String?

            public override init() {
                super.init()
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
                    map["amount"] = self.amount!
                }
                if self.key != nil {
                    map["key"] = self.key!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.pretaxAmount != nil {
                    map["pretaxAmount"] = self.pretaxAmount!
                }
                if self.taxAmount != nil {
                    map["taxAmount"] = self.taxAmount!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["amount"] as? String {
                    self.amount = value
                }
                if let value = dict["key"] as? String {
                    self.key = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["pretaxAmount"] as? String {
                    self.pretaxAmount = value
                }
                if let value = dict["taxAmount"] as? String {
                    self.taxAmount = value
                }
            }
        }
        public class HistoryPeriod : Tea.TeaModel {
            public class CostTotals : Tea.TeaModel {
                public var amount: String?

                public var currency: String?

                public var pretaxAmount: String?

                public var taxAmount: String?

                public override init() {
                    super.init()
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
                        map["amount"] = self.amount!
                    }
                    if self.currency != nil {
                        map["currency"] = self.currency!
                    }
                    if self.pretaxAmount != nil {
                        map["pretaxAmount"] = self.pretaxAmount!
                    }
                    if self.taxAmount != nil {
                        map["taxAmount"] = self.taxAmount!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["amount"] as? String {
                        self.amount = value
                    }
                    if let value = dict["currency"] as? String {
                        self.currency = value
                    }
                    if let value = dict["pretaxAmount"] as? String {
                        self.pretaxAmount = value
                    }
                    if let value = dict["taxAmount"] as? String {
                        self.taxAmount = value
                    }
                }
            }
            public class GroupByTotal : Tea.TeaModel {
                public var amount: String?

                public var key: String?

                public var name: String?

                public var pretaxAmount: String?

                public var taxAmount: String?

                public override init() {
                    super.init()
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
                        map["amount"] = self.amount!
                    }
                    if self.key != nil {
                        map["key"] = self.key!
                    }
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    if self.pretaxAmount != nil {
                        map["pretaxAmount"] = self.pretaxAmount!
                    }
                    if self.taxAmount != nil {
                        map["taxAmount"] = self.taxAmount!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["amount"] as? String {
                        self.amount = value
                    }
                    if let value = dict["key"] as? String {
                        self.key = value
                    }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                    if let value = dict["pretaxAmount"] as? String {
                        self.pretaxAmount = value
                    }
                    if let value = dict["taxAmount"] as? String {
                        self.taxAmount = value
                    }
                }
            }
            public class ResultByTime : Tea.TeaModel {
                public class PeriodDetails : Tea.TeaModel {
                    public var amount: String?

                    public var key: String?

                    public var name: String?

                    public var percentage: String?

                    public var pretaxAmount: String?

                    public var taxAmount: String?

                    public override init() {
                        super.init()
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
                            map["amount"] = self.amount!
                        }
                        if self.key != nil {
                            map["key"] = self.key!
                        }
                        if self.name != nil {
                            map["name"] = self.name!
                        }
                        if self.percentage != nil {
                            map["percentage"] = self.percentage!
                        }
                        if self.pretaxAmount != nil {
                            map["pretaxAmount"] = self.pretaxAmount!
                        }
                        if self.taxAmount != nil {
                            map["taxAmount"] = self.taxAmount!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["amount"] as? String {
                            self.amount = value
                        }
                        if let value = dict["key"] as? String {
                            self.key = value
                        }
                        if let value = dict["name"] as? String {
                            self.name = value
                        }
                        if let value = dict["percentage"] as? String {
                            self.percentage = value
                        }
                        if let value = dict["pretaxAmount"] as? String {
                            self.pretaxAmount = value
                        }
                        if let value = dict["taxAmount"] as? String {
                            self.taxAmount = value
                        }
                    }
                }
                public class Total : Tea.TeaModel {
                    public var amount: String?

                    public var currency: String?

                    public var pretaxAmount: String?

                    public var taxAmount: String?

                    public override init() {
                        super.init()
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
                            map["amount"] = self.amount!
                        }
                        if self.currency != nil {
                            map["currency"] = self.currency!
                        }
                        if self.pretaxAmount != nil {
                            map["pretaxAmount"] = self.pretaxAmount!
                        }
                        if self.taxAmount != nil {
                            map["taxAmount"] = self.taxAmount!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["amount"] as? String {
                            self.amount = value
                        }
                        if let value = dict["currency"] as? String {
                            self.currency = value
                        }
                        if let value = dict["pretaxAmount"] as? String {
                            self.pretaxAmount = value
                        }
                        if let value = dict["taxAmount"] as? String {
                            self.taxAmount = value
                        }
                    }
                }
                public var period: String?

                public var periodDetails: [GetBillingTrendResponseBody.Data.HistoryPeriod.ResultByTime.PeriodDetails]?

                public var total: GetBillingTrendResponseBody.Data.HistoryPeriod.ResultByTime.Total?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.total?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.period != nil {
                        map["period"] = self.period!
                    }
                    if self.periodDetails != nil {
                        var tmp : [Any] = []
                        for k in self.periodDetails! {
                            tmp.append(k.toMap())
                        }
                        map["periodDetails"] = tmp
                    }
                    if self.total != nil {
                        map["total"] = self.total?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["period"] as? String {
                        self.period = value
                    }
                    if let value = dict["periodDetails"] as? [Any?] {
                        var tmp : [GetBillingTrendResponseBody.Data.HistoryPeriod.ResultByTime.PeriodDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetBillingTrendResponseBody.Data.HistoryPeriod.ResultByTime.PeriodDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.periodDetails = tmp
                    }
                    if let value = dict["total"] as? [String: Any?] {
                        var model = GetBillingTrendResponseBody.Data.HistoryPeriod.ResultByTime.Total()
                        model.fromMap(value)
                        self.total = model
                    }
                }
            }
            public var costTotals: GetBillingTrendResponseBody.Data.HistoryPeriod.CostTotals?

            public var groupByTotal: [GetBillingTrendResponseBody.Data.HistoryPeriod.GroupByTotal]?

            public var resultByTime: [GetBillingTrendResponseBody.Data.HistoryPeriod.ResultByTime]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.costTotals?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.costTotals != nil {
                    map["costTotals"] = self.costTotals?.toMap()
                }
                if self.groupByTotal != nil {
                    var tmp : [Any] = []
                    for k in self.groupByTotal! {
                        tmp.append(k.toMap())
                    }
                    map["groupByTotal"] = tmp
                }
                if self.resultByTime != nil {
                    var tmp : [Any] = []
                    for k in self.resultByTime! {
                        tmp.append(k.toMap())
                    }
                    map["resultByTime"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["costTotals"] as? [String: Any?] {
                    var model = GetBillingTrendResponseBody.Data.HistoryPeriod.CostTotals()
                    model.fromMap(value)
                    self.costTotals = model
                }
                if let value = dict["groupByTotal"] as? [Any?] {
                    var tmp : [GetBillingTrendResponseBody.Data.HistoryPeriod.GroupByTotal] = []
                    for v in value {
                        if v != nil {
                            var model = GetBillingTrendResponseBody.Data.HistoryPeriod.GroupByTotal()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.groupByTotal = tmp
                }
                if let value = dict["resultByTime"] as? [Any?] {
                    var tmp : [GetBillingTrendResponseBody.Data.HistoryPeriod.ResultByTime] = []
                    for v in value {
                        if v != nil {
                            var model = GetBillingTrendResponseBody.Data.HistoryPeriod.ResultByTime()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.resultByTime = tmp
                }
            }
        }
        public class ResultByTime : Tea.TeaModel {
            public class PeriodDetails : Tea.TeaModel {
                public var amount: String?

                public var key: String?

                public var name: String?

                public var percentage: String?

                public var pretaxAmount: String?

                public var taxAmount: String?

                public override init() {
                    super.init()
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
                        map["amount"] = self.amount!
                    }
                    if self.key != nil {
                        map["key"] = self.key!
                    }
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    if self.percentage != nil {
                        map["percentage"] = self.percentage!
                    }
                    if self.pretaxAmount != nil {
                        map["pretaxAmount"] = self.pretaxAmount!
                    }
                    if self.taxAmount != nil {
                        map["taxAmount"] = self.taxAmount!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["amount"] as? String {
                        self.amount = value
                    }
                    if let value = dict["key"] as? String {
                        self.key = value
                    }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                    if let value = dict["percentage"] as? String {
                        self.percentage = value
                    }
                    if let value = dict["pretaxAmount"] as? String {
                        self.pretaxAmount = value
                    }
                    if let value = dict["taxAmount"] as? String {
                        self.taxAmount = value
                    }
                }
            }
            public class Total : Tea.TeaModel {
                public var amount: String?

                public var currency: String?

                public var pretaxAmount: String?

                public var taxAmount: String?

                public override init() {
                    super.init()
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
                        map["amount"] = self.amount!
                    }
                    if self.currency != nil {
                        map["currency"] = self.currency!
                    }
                    if self.pretaxAmount != nil {
                        map["pretaxAmount"] = self.pretaxAmount!
                    }
                    if self.taxAmount != nil {
                        map["taxAmount"] = self.taxAmount!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["amount"] as? String {
                        self.amount = value
                    }
                    if let value = dict["currency"] as? String {
                        self.currency = value
                    }
                    if let value = dict["pretaxAmount"] as? String {
                        self.pretaxAmount = value
                    }
                    if let value = dict["taxAmount"] as? String {
                        self.taxAmount = value
                    }
                }
            }
            public var period: String?

            public var periodDetails: [GetBillingTrendResponseBody.Data.ResultByTime.PeriodDetails]?

            public var total: GetBillingTrendResponseBody.Data.ResultByTime.Total?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.total?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.period != nil {
                    map["period"] = self.period!
                }
                if self.periodDetails != nil {
                    var tmp : [Any] = []
                    for k in self.periodDetails! {
                        tmp.append(k.toMap())
                    }
                    map["periodDetails"] = tmp
                }
                if self.total != nil {
                    map["total"] = self.total?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["period"] as? String {
                    self.period = value
                }
                if let value = dict["periodDetails"] as? [Any?] {
                    var tmp : [GetBillingTrendResponseBody.Data.ResultByTime.PeriodDetails] = []
                    for v in value {
                        if v != nil {
                            var model = GetBillingTrendResponseBody.Data.ResultByTime.PeriodDetails()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.periodDetails = tmp
                }
                if let value = dict["total"] as? [String: Any?] {
                    var model = GetBillingTrendResponseBody.Data.ResultByTime.Total()
                    model.fromMap(value)
                    self.total = model
                }
            }
        }
        public var costTotals: GetBillingTrendResponseBody.Data.CostTotals?

        public var groupByTotal: [GetBillingTrendResponseBody.Data.GroupByTotal]?

        public var historyPeriod: GetBillingTrendResponseBody.Data.HistoryPeriod?

        public var resultByTime: [GetBillingTrendResponseBody.Data.ResultByTime]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.costTotals?.validate()
            try self.historyPeriod?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.costTotals != nil {
                map["costTotals"] = self.costTotals?.toMap()
            }
            if self.groupByTotal != nil {
                var tmp : [Any] = []
                for k in self.groupByTotal! {
                    tmp.append(k.toMap())
                }
                map["groupByTotal"] = tmp
            }
            if self.historyPeriod != nil {
                map["historyPeriod"] = self.historyPeriod?.toMap()
            }
            if self.resultByTime != nil {
                var tmp : [Any] = []
                for k in self.resultByTime! {
                    tmp.append(k.toMap())
                }
                map["resultByTime"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["costTotals"] as? [String: Any?] {
                var model = GetBillingTrendResponseBody.Data.CostTotals()
                model.fromMap(value)
                self.costTotals = model
            }
            if let value = dict["groupByTotal"] as? [Any?] {
                var tmp : [GetBillingTrendResponseBody.Data.GroupByTotal] = []
                for v in value {
                    if v != nil {
                        var model = GetBillingTrendResponseBody.Data.GroupByTotal()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.groupByTotal = tmp
            }
            if let value = dict["historyPeriod"] as? [String: Any?] {
                var model = GetBillingTrendResponseBody.Data.HistoryPeriod()
                model.fromMap(value)
                self.historyPeriod = model
            }
            if let value = dict["resultByTime"] as? [Any?] {
                var tmp : [GetBillingTrendResponseBody.Data.ResultByTime] = []
                for v in value {
                    if v != nil {
                        var model = GetBillingTrendResponseBody.Data.ResultByTime()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.resultByTime = tmp
            }
        }
    }
    public var code: String?

    public var data: GetBillingTrendResponseBody.Data?

    public var message: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetBillingTrendResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class GetBillingTrendResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetBillingTrendResponseBody?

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
            var model = GetBillingTrendResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetOrganizationRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetOrganizationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var description_: String?

        public var gmtCreate: String?

        public var gmtModified: String?

        public var name: String?

        public var namespaceId: String?

        public var orgId: String?

        public var ownerBizAccountId: String?

        public var ownerId: String?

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
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.namespaceId != nil {
                map["NamespaceId"] = self.namespaceId!
            }
            if self.orgId != nil {
                map["OrgId"] = self.orgId!
            }
            if self.ownerBizAccountId != nil {
                map["OwnerBizAccountId"] = self.ownerBizAccountId!
            }
            if self.ownerId != nil {
                map["OwnerId"] = self.ownerId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["NamespaceId"] as? String {
                self.namespaceId = value
            }
            if let value = dict["OrgId"] as? String {
                self.orgId = value
            }
            if let value = dict["OwnerBizAccountId"] as? String {
                self.ownerBizAccountId = value
            }
            if let value = dict["OwnerId"] as? String {
                self.ownerId = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
        }
    }
    public var code: String?

    public var data: GetOrganizationResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetOrganizationResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetOrganizationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetOrganizationResponseBody?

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
            var model = GetOrganizationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetOrganizationMemberSeatStatsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetOrganizationMemberSeatStatsResponseBody : Tea.TeaModel {
    public var adminRoleUserCount: Int32?

    public var memberRoleUserCount: Int32?

    public var orgId: String?

    public var ownerRoleUserCount: Int32?

    public var seatedMemberCount: Int32?

    public var totalMemberCount: Int32?

    public var unseatedMemberCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.adminRoleUserCount != nil {
            map["AdminRoleUserCount"] = self.adminRoleUserCount!
        }
        if self.memberRoleUserCount != nil {
            map["MemberRoleUserCount"] = self.memberRoleUserCount!
        }
        if self.orgId != nil {
            map["OrgId"] = self.orgId!
        }
        if self.ownerRoleUserCount != nil {
            map["OwnerRoleUserCount"] = self.ownerRoleUserCount!
        }
        if self.seatedMemberCount != nil {
            map["SeatedMemberCount"] = self.seatedMemberCount!
        }
        if self.totalMemberCount != nil {
            map["TotalMemberCount"] = self.totalMemberCount!
        }
        if self.unseatedMemberCount != nil {
            map["UnseatedMemberCount"] = self.unseatedMemberCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AdminRoleUserCount"] as? Int32 {
            self.adminRoleUserCount = value
        }
        if let value = dict["MemberRoleUserCount"] as? Int32 {
            self.memberRoleUserCount = value
        }
        if let value = dict["OrgId"] as? String {
            self.orgId = value
        }
        if let value = dict["OwnerRoleUserCount"] as? Int32 {
            self.ownerRoleUserCount = value
        }
        if let value = dict["SeatedMemberCount"] as? Int32 {
            self.seatedMemberCount = value
        }
        if let value = dict["TotalMemberCount"] as? Int32 {
            self.totalMemberCount = value
        }
        if let value = dict["UnseatedMemberCount"] as? Int32 {
            self.unseatedMemberCount = value
        }
    }
}

public class GetOrganizationMemberSeatStatsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetOrganizationMemberSeatStatsResponseBody?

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
            var model = GetOrganizationMemberSeatStatsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSubscriptionSeatDetailsRequest : Tea.TeaModel {
    public var instanceCode: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var queryAssigned: Bool?

    public var seatId: String?

    public var seatType: String?

    public var statusList: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.instanceCode != nil {
            map["InstanceCode"] = self.instanceCode!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.queryAssigned != nil {
            map["QueryAssigned"] = self.queryAssigned!
        }
        if self.seatId != nil {
            map["SeatId"] = self.seatId!
        }
        if self.seatType != nil {
            map["SeatType"] = self.seatType!
        }
        if self.statusList != nil {
            map["StatusList"] = self.statusList!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceCode"] as? String {
            self.instanceCode = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["QueryAssigned"] as? Bool {
            self.queryAssigned = value
        }
        if let value = dict["SeatId"] as? String {
            self.seatId = value
        }
        if let value = dict["SeatType"] as? String {
            self.seatType = value
        }
        if let value = dict["StatusList"] as? [String] {
            self.statusList = value
        }
    }
}

public class GetSubscriptionSeatDetailsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class EquityList : Tea.TeaModel {
                public var cycleEndTime: Int64?

                public var cycleInstanceId: String?

                public var cycleStartTime: Int64?

                public var cycleSurplusValue: Double?

                public var cycleTotalValue: Double?

                public var cycleVersion: Int64?

                public var equityType: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.cycleEndTime != nil {
                        map["CycleEndTime"] = self.cycleEndTime!
                    }
                    if self.cycleInstanceId != nil {
                        map["CycleInstanceId"] = self.cycleInstanceId!
                    }
                    if self.cycleStartTime != nil {
                        map["CycleStartTime"] = self.cycleStartTime!
                    }
                    if self.cycleSurplusValue != nil {
                        map["CycleSurplusValue"] = self.cycleSurplusValue!
                    }
                    if self.cycleTotalValue != nil {
                        map["CycleTotalValue"] = self.cycleTotalValue!
                    }
                    if self.cycleVersion != nil {
                        map["CycleVersion"] = self.cycleVersion!
                    }
                    if self.equityType != nil {
                        map["EquityType"] = self.equityType!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CycleEndTime"] as? Int64 {
                        self.cycleEndTime = value
                    }
                    if let value = dict["CycleInstanceId"] as? String {
                        self.cycleInstanceId = value
                    }
                    if let value = dict["CycleStartTime"] as? Int64 {
                        self.cycleStartTime = value
                    }
                    if let value = dict["CycleSurplusValue"] as? Double {
                        self.cycleSurplusValue = value
                    }
                    if let value = dict["CycleTotalValue"] as? Double {
                        self.cycleTotalValue = value
                    }
                    if let value = dict["CycleVersion"] as? Int64 {
                        self.cycleVersion = value
                    }
                    if let value = dict["EquityType"] as? String {
                        self.equityType = value
                    }
                }
            }
            public var accountEmail: String?

            public var accountId: String?

            public var accountName: String?

            public var assignedStatus: String?

            public var endTime: Int64?

            public var equityList: [GetSubscriptionSeatDetailsResponseBody.Data.Items.EquityList]?

            public var instanceCode: String?

            public var seatId: String?

            public var specType: String?

            public var startTime: Int64?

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
                if self.accountEmail != nil {
                    map["AccountEmail"] = self.accountEmail!
                }
                if self.accountId != nil {
                    map["AccountId"] = self.accountId!
                }
                if self.accountName != nil {
                    map["AccountName"] = self.accountName!
                }
                if self.assignedStatus != nil {
                    map["AssignedStatus"] = self.assignedStatus!
                }
                if self.endTime != nil {
                    map["EndTime"] = self.endTime!
                }
                if self.equityList != nil {
                    var tmp : [Any] = []
                    for k in self.equityList! {
                        tmp.append(k.toMap())
                    }
                    map["EquityList"] = tmp
                }
                if self.instanceCode != nil {
                    map["InstanceCode"] = self.instanceCode!
                }
                if self.seatId != nil {
                    map["SeatId"] = self.seatId!
                }
                if self.specType != nil {
                    map["SpecType"] = self.specType!
                }
                if self.startTime != nil {
                    map["StartTime"] = self.startTime!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AccountEmail"] as? String {
                    self.accountEmail = value
                }
                if let value = dict["AccountId"] as? String {
                    self.accountId = value
                }
                if let value = dict["AccountName"] as? String {
                    self.accountName = value
                }
                if let value = dict["AssignedStatus"] as? String {
                    self.assignedStatus = value
                }
                if let value = dict["EndTime"] as? Int64 {
                    self.endTime = value
                }
                if let value = dict["EquityList"] as? [Any?] {
                    var tmp : [GetSubscriptionSeatDetailsResponseBody.Data.Items.EquityList] = []
                    for v in value {
                        if v != nil {
                            var model = GetSubscriptionSeatDetailsResponseBody.Data.Items.EquityList()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.equityList = tmp
                }
                if let value = dict["InstanceCode"] as? String {
                    self.instanceCode = value
                }
                if let value = dict["SeatId"] as? String {
                    self.seatId = value
                }
                if let value = dict["SpecType"] as? String {
                    self.specType = value
                }
                if let value = dict["StartTime"] as? Int64 {
                    self.startTime = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
            }
        }
        public var items: [GetSubscriptionSeatDetailsResponseBody.Data.Items]?

        public var pageNo: Int32?

        public var pageSize: Int32?

        public var total: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.items != nil {
                var tmp : [Any] = []
                for k in self.items! {
                    tmp.append(k.toMap())
                }
                map["Items"] = tmp
            }
            if self.pageNo != nil {
                map["PageNo"] = self.pageNo!
            }
            if self.pageSize != nil {
                map["PageSize"] = self.pageSize!
            }
            if self.total != nil {
                map["Total"] = self.total!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [GetSubscriptionSeatDetailsResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = GetSubscriptionSeatDetailsResponseBody.Data.Items()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.items = tmp
            }
            if let value = dict["PageNo"] as? Int32 {
                self.pageNo = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["Total"] as? Int32 {
                self.total = value
            }
        }
    }
    public var code: String?

    public var data: GetSubscriptionSeatDetailsResponseBody.Data?

    public var message: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetSubscriptionSeatDetailsResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetSubscriptionSeatDetailsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSubscriptionSeatDetailsResponseBody?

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
            var model = GetSubscriptionSeatDetailsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSubscriptionStatsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetSubscriptionStatsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public var assignedSeats: Int64?

            public var seatCredits: Double?

            public var seatRefreshTime: Int64?

            public var seatRemainingCredits: Double?

            public var seatType: String?

            public var totalSeats: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.assignedSeats != nil {
                    map["AssignedSeats"] = self.assignedSeats!
                }
                if self.seatCredits != nil {
                    map["SeatCredits"] = self.seatCredits!
                }
                if self.seatRefreshTime != nil {
                    map["SeatRefreshTime"] = self.seatRefreshTime!
                }
                if self.seatRemainingCredits != nil {
                    map["SeatRemainingCredits"] = self.seatRemainingCredits!
                }
                if self.seatType != nil {
                    map["SeatType"] = self.seatType!
                }
                if self.totalSeats != nil {
                    map["TotalSeats"] = self.totalSeats!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AssignedSeats"] as? Int64 {
                    self.assignedSeats = value
                }
                if let value = dict["SeatCredits"] as? Double {
                    self.seatCredits = value
                }
                if let value = dict["SeatRefreshTime"] as? Int64 {
                    self.seatRefreshTime = value
                }
                if let value = dict["SeatRemainingCredits"] as? Double {
                    self.seatRemainingCredits = value
                }
                if let value = dict["SeatType"] as? String {
                    self.seatType = value
                }
                if let value = dict["TotalSeats"] as? Int64 {
                    self.totalSeats = value
                }
            }
        }
        public var items: [GetSubscriptionStatsResponseBody.Data.Items]?

        public var subscriptionEndTime: Int64?

        public var subscriptionStartTime: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.items != nil {
                var tmp : [Any] = []
                for k in self.items! {
                    tmp.append(k.toMap())
                }
                map["Items"] = tmp
            }
            if self.subscriptionEndTime != nil {
                map["SubscriptionEndTime"] = self.subscriptionEndTime!
            }
            if self.subscriptionStartTime != nil {
                map["SubscriptionStartTime"] = self.subscriptionStartTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [GetSubscriptionStatsResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = GetSubscriptionStatsResponseBody.Data.Items()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.items = tmp
            }
            if let value = dict["SubscriptionEndTime"] as? Int64 {
                self.subscriptionEndTime = value
            }
            if let value = dict["SubscriptionStartTime"] as? Int64 {
                self.subscriptionStartTime = value
            }
        }
    }
    public var code: String?

    public var data: GetSubscriptionStatsResponseBody.Data?

    public var message: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetSubscriptionStatsResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetSubscriptionStatsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSubscriptionStatsResponseBody?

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
            var model = GetSubscriptionStatsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTelemetrySettingsRequest : Tea.TeaModel {
    public var locale: String?

    public var resourceIds: [String]?

    public var resourceType: String?

    public var telemetryType: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.resourceIds != nil {
            map["resourceIds"] = self.resourceIds!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.telemetryType != nil {
            map["telemetryType"] = self.telemetryType!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["resourceIds"] as? [String] {
            self.resourceIds = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["telemetryType"] as? String {
            self.telemetryType = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTelemetrySettingsShrinkRequest : Tea.TeaModel {
    public var locale: String?

    public var resourceIdsShrink: String?

    public var resourceType: String?

    public var telemetryType: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.resourceIdsShrink != nil {
            map["resourceIds"] = self.resourceIdsShrink!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.telemetryType != nil {
            map["telemetryType"] = self.telemetryType!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["resourceIds"] as? String {
            self.resourceIdsShrink = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["telemetryType"] as? String {
            self.telemetryType = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTelemetrySettingsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var resourceId: String?

        public var resourceType: String?

        public var telemetryStatus: String?

        public var telemetryType: String?

        public var workspaceId: String?

        public override init() {
            super.init()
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
                map["resourceId"] = self.resourceId!
            }
            if self.resourceType != nil {
                map["resourceType"] = self.resourceType!
            }
            if self.telemetryStatus != nil {
                map["telemetryStatus"] = self.telemetryStatus!
            }
            if self.telemetryType != nil {
                map["telemetryType"] = self.telemetryType!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["resourceId"] as? String {
                self.resourceId = value
            }
            if let value = dict["resourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["telemetryStatus"] as? String {
                self.telemetryStatus = value
            }
            if let value = dict["telemetryType"] as? String {
                self.telemetryType = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var code: String?

    public var data: [GetTelemetrySettingsResponseBody.Data]?

    public var errorMessage: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["data"] = tmp
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [Any?] {
            var tmp : [GetTelemetrySettingsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = GetTelemetrySettingsResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class GetTelemetrySettingsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTelemetrySettingsResponseBody?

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
            var model = GetTelemetrySettingsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTelemetryStoreInstanceRequest : Tea.TeaModel {
    public var locale: String?

    public var serviceType: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.serviceType != nil {
            map["serviceType"] = self.serviceType!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["serviceType"] as? String {
            self.serviceType = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTelemetryStoreInstanceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class InstanceInfo : Tea.TeaModel {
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
                if self.instanceId != nil {
                    map["instanceId"] = self.instanceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["instanceId"] as? String {
                    self.instanceId = value
                }
            }
        }
        public var instanceInfo: GetTelemetryStoreInstanceResponseBody.Data.InstanceInfo?

        public var instanceStatus: String?

        public var serviceOpenStatus: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.instanceInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.instanceInfo != nil {
                map["instanceInfo"] = self.instanceInfo?.toMap()
            }
            if self.instanceStatus != nil {
                map["instanceStatus"] = self.instanceStatus!
            }
            if self.serviceOpenStatus != nil {
                map["serviceOpenStatus"] = self.serviceOpenStatus!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["instanceInfo"] as? [String: Any?] {
                var model = GetTelemetryStoreInstanceResponseBody.Data.InstanceInfo()
                model.fromMap(value)
                self.instanceInfo = model
            }
            if let value = dict["instanceStatus"] as? String {
                self.instanceStatus = value
            }
            if let value = dict["serviceOpenStatus"] as? Bool {
                self.serviceOpenStatus = value
            }
        }
    }
    public var code: String?

    public var data: GetTelemetryStoreInstanceResponseBody.Data?

    public var errorMessage: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetTelemetryStoreInstanceResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class GetTelemetryStoreInstanceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTelemetryStoreInstanceResponseBody?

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
            var model = GetTelemetryStoreInstanceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTokenPlanAccountDetailRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetTokenPlanAccountDetailResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class OrgMemberships : Tea.TeaModel {
            public class Workspaces : Tea.TeaModel {
                public var memberStatus: String?

                public var roleCode: String?

                public var roleId: String?

                public var workspaceId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.memberStatus != nil {
                        map["MemberStatus"] = self.memberStatus!
                    }
                    if self.roleCode != nil {
                        map["RoleCode"] = self.roleCode!
                    }
                    if self.roleId != nil {
                        map["RoleId"] = self.roleId!
                    }
                    if self.workspaceId != nil {
                        map["WorkspaceId"] = self.workspaceId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["MemberStatus"] as? String {
                        self.memberStatus = value
                    }
                    if let value = dict["RoleCode"] as? String {
                        self.roleCode = value
                    }
                    if let value = dict["RoleId"] as? String {
                        self.roleId = value
                    }
                    if let value = dict["WorkspaceId"] as? String {
                        self.workspaceId = value
                    }
                }
            }
            public var memberStatus: String?

            public var orgId: String?

            public var roleCode: String?

            public var roleId: String?

            public var workspaces: [GetTokenPlanAccountDetailResponseBody.Data.OrgMemberships.Workspaces]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.memberStatus != nil {
                    map["MemberStatus"] = self.memberStatus!
                }
                if self.orgId != nil {
                    map["OrgId"] = self.orgId!
                }
                if self.roleCode != nil {
                    map["RoleCode"] = self.roleCode!
                }
                if self.roleId != nil {
                    map["RoleId"] = self.roleId!
                }
                if self.workspaces != nil {
                    var tmp : [Any] = []
                    for k in self.workspaces! {
                        tmp.append(k.toMap())
                    }
                    map["Workspaces"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MemberStatus"] as? String {
                    self.memberStatus = value
                }
                if let value = dict["OrgId"] as? String {
                    self.orgId = value
                }
                if let value = dict["RoleCode"] as? String {
                    self.roleCode = value
                }
                if let value = dict["RoleId"] as? String {
                    self.roleId = value
                }
                if let value = dict["Workspaces"] as? [Any?] {
                    var tmp : [GetTokenPlanAccountDetailResponseBody.Data.OrgMemberships.Workspaces] = []
                    for v in value {
                        if v != nil {
                            var model = GetTokenPlanAccountDetailResponseBody.Data.OrgMemberships.Workspaces()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.workspaces = tmp
                }
            }
        }
        public var accountId: String?

        public var accountType: String?

        public var aliyunUid: String?

        public var createdAt: String?

        public var email: String?

        public var isDeleted: Bool?

        public var name: String?

        public var orgMemberships: [GetTokenPlanAccountDetailResponseBody.Data.OrgMemberships]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accountId != nil {
                map["AccountId"] = self.accountId!
            }
            if self.accountType != nil {
                map["AccountType"] = self.accountType!
            }
            if self.aliyunUid != nil {
                map["AliyunUid"] = self.aliyunUid!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.email != nil {
                map["Email"] = self.email!
            }
            if self.isDeleted != nil {
                map["IsDeleted"] = self.isDeleted!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.orgMemberships != nil {
                var tmp : [Any] = []
                for k in self.orgMemberships! {
                    tmp.append(k.toMap())
                }
                map["OrgMemberships"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccountId"] as? String {
                self.accountId = value
            }
            if let value = dict["AccountType"] as? String {
                self.accountType = value
            }
            if let value = dict["AliyunUid"] as? String {
                self.aliyunUid = value
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["Email"] as? String {
                self.email = value
            }
            if let value = dict["IsDeleted"] as? Bool {
                self.isDeleted = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["OrgMemberships"] as? [Any?] {
                var tmp : [GetTokenPlanAccountDetailResponseBody.Data.OrgMemberships] = []
                for v in value {
                    if v != nil {
                        var model = GetTokenPlanAccountDetailResponseBody.Data.OrgMemberships()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.orgMemberships = tmp
            }
        }
    }
    public var code: String?

    public var data: GetTokenPlanAccountDetailResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetTokenPlanAccountDetailResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetTokenPlanAccountDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTokenPlanAccountDetailResponseBody?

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
            var model = GetTokenPlanAccountDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTokenPlanInviteLinkRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetTokenPlanInviteLinkResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var expireTime: Int64?

        public var token: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.expireTime != nil {
                map["ExpireTime"] = self.expireTime!
            }
            if self.token != nil {
                map["Token"] = self.token!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ExpireTime"] as? Int64 {
                self.expireTime = value
            }
            if let value = dict["Token"] as? String {
                self.token = value
            }
        }
    }
    public var code: String?

    public var data: GetTokenPlanInviteLinkResponseBody.Data?

    public var message: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetTokenPlanInviteLinkResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetTokenPlanInviteLinkResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTokenPlanInviteLinkResponseBody?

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
            var model = GetTokenPlanInviteLinkResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTokenPlanOrgInviteConfigRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetTokenPlanOrgInviteConfigResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var defaultRoleId: String?

        public var orgId: String?

        public var seatAssignStrategy: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.defaultRoleId != nil {
                map["DefaultRoleId"] = self.defaultRoleId!
            }
            if self.orgId != nil {
                map["OrgId"] = self.orgId!
            }
            if self.seatAssignStrategy != nil {
                map["SeatAssignStrategy"] = self.seatAssignStrategy!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DefaultRoleId"] as? String {
                self.defaultRoleId = value
            }
            if let value = dict["OrgId"] as? String {
                self.orgId = value
            }
            if let value = dict["SeatAssignStrategy"] as? String {
                self.seatAssignStrategy = value
            }
        }
    }
    public var code: String?

    public var data: GetTokenPlanOrgInviteConfigResponseBody.Data?

    public var message: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetTokenPlanOrgInviteConfigResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetTokenPlanOrgInviteConfigResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTokenPlanOrgInviteConfigResponseBody?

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
            var model = GetTokenPlanOrgInviteConfigResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class InitTelemetryStoreInstanceRequest : Tea.TeaModel {
    public var locale: String?

    public var serviceType: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.locale != nil {
            map["locale"] = self.locale!
        }
        if self.serviceType != nil {
            map["serviceType"] = self.serviceType!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["serviceType"] as? String {
            self.serviceType = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class InitTelemetryStoreInstanceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class InstanceInfo : Tea.TeaModel {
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
                if self.instanceId != nil {
                    map["instanceId"] = self.instanceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["instanceId"] as? String {
                    self.instanceId = value
                }
            }
        }
        public var instanceInfo: InitTelemetryStoreInstanceResponseBody.Data.InstanceInfo?

        public var instanceStatus: String?

        public var serviceOpenStatus: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.instanceInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.instanceInfo != nil {
                map["instanceInfo"] = self.instanceInfo?.toMap()
            }
            if self.instanceStatus != nil {
                map["instanceStatus"] = self.instanceStatus!
            }
            if self.serviceOpenStatus != nil {
                map["serviceOpenStatus"] = self.serviceOpenStatus!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["instanceInfo"] as? [String: Any?] {
                var model = InitTelemetryStoreInstanceResponseBody.Data.InstanceInfo()
                model.fromMap(value)
                self.instanceInfo = model
            }
            if let value = dict["instanceStatus"] as? String {
                self.instanceStatus = value
            }
            if let value = dict["serviceOpenStatus"] as? Bool {
                self.serviceOpenStatus = value
            }
        }
    }
    public var code: String?

    public var data: InitTelemetryStoreInstanceResponseBody.Data?

    public var errorMessage: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = InitTelemetryStoreInstanceResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class InitTelemetryStoreInstanceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: InitTelemetryStoreInstanceResponseBody?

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
            var model = InitTelemetryStoreInstanceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListApiKeysRequest : Tea.TeaModel {
    public var apiKeyId: Int64?

    public var description_: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var order: String?

    public var orderBy: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKeyId != nil {
            map["apiKeyId"] = self.apiKeyId!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.order != nil {
            map["order"] = self.order!
        }
        if self.orderBy != nil {
            map["orderBy"] = self.orderBy!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKeyId"] as? Int64 {
            self.apiKeyId = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["order"] as? String {
            self.order = value
        }
        if let value = dict["orderBy"] as? String {
            self.orderBy = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListApiKeysResponseBody : Tea.TeaModel {
    public class ApiKeys : Tea.TeaModel {
        public class Auth : Tea.TeaModel {
            public class ModelAccessScope : Tea.TeaModel {
                public var accessibleModels: [String]?

                public var allowAllModels: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.accessibleModels != nil {
                        map["accessibleModels"] = self.accessibleModels!
                    }
                    if self.allowAllModels != nil {
                        map["allowAllModels"] = self.allowAllModels!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["accessibleModels"] as? [String] {
                        self.accessibleModels = value
                    }
                    if let value = dict["allowAllModels"] as? Bool {
                        self.allowAllModels = value
                    }
                }
            }
            public var accessIps: [String]?

            public var modelAccessScope: ListApiKeysResponseBody.ApiKeys.Auth.ModelAccessScope?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.modelAccessScope?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessIps != nil {
                    map["accessIps"] = self.accessIps!
                }
                if self.modelAccessScope != nil {
                    map["modelAccessScope"] = self.modelAccessScope?.toMap()
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accessIps"] as? [String] {
                    self.accessIps = value
                }
                if let value = dict["modelAccessScope"] as? [String: Any?] {
                    var model = ListApiKeysResponseBody.ApiKeys.Auth.ModelAccessScope()
                    model.fromMap(value)
                    self.modelAccessScope = model
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var apiKeyId: Int64?

        public var apiKeyValue: String?

        public var auth: ListApiKeysResponseBody.ApiKeys.Auth?

        public var createdBy: String?

        public var description_: String?

        public var disabled: Int32?

        public var gmtCreate: Int64?

        public var workspaceId: String?

        public var workspaceName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.auth?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiKeyId != nil {
                map["apiKeyId"] = self.apiKeyId!
            }
            if self.apiKeyValue != nil {
                map["apiKeyValue"] = self.apiKeyValue!
            }
            if self.auth != nil {
                map["auth"] = self.auth?.toMap()
            }
            if self.createdBy != nil {
                map["createdBy"] = self.createdBy!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.disabled != nil {
                map["disabled"] = self.disabled!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            if self.workspaceName != nil {
                map["workspaceName"] = self.workspaceName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["apiKeyId"] as? Int64 {
                self.apiKeyId = value
            }
            if let value = dict["apiKeyValue"] as? String {
                self.apiKeyValue = value
            }
            if let value = dict["auth"] as? [String: Any?] {
                var model = ListApiKeysResponseBody.ApiKeys.Auth()
                model.fromMap(value)
                self.auth = model
            }
            if let value = dict["createdBy"] as? String {
                self.createdBy = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["disabled"] as? Int32 {
                self.disabled = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
            if let value = dict["workspaceName"] as? String {
                self.workspaceName = value
            }
        }
    }
    public var apiKeys: [ListApiKeysResponseBody.ApiKeys]?

    public var code: String?

    public var httpStatusCode: Int32?

    public var maxResults: Int32?

    public var message: String?

    public var nextToken: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.apiKeys != nil {
            var tmp : [Any] = []
            for k in self.apiKeys! {
                tmp.append(k.toMap())
            }
            map["apiKeys"] = tmp
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKeys"] as? [Any?] {
            var tmp : [ListApiKeysResponseBody.ApiKeys] = []
            for v in value {
                if v != nil {
                    var model = ListApiKeysResponseBody.ApiKeys()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.apiKeys = tmp
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListApiKeysResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListApiKeysResponseBody?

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
            var model = ListApiKeysResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListModelLimitsRequest : Tea.TeaModel {
    public var maxResults: Int64?

    public var model: String?

    public var name: String?

    public var nextToken: String?

    public var workspaceId: String?

    public override init() {
        super.init()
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
            map["maxResults"] = self.maxResults!
        }
        if self.model != nil {
            map["model"] = self.model!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["model"] as? String {
            self.model = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListModelLimitsResponseBody : Tea.TeaModel {
    public class Limits : Tea.TeaModel {
        public class ModelLimit : Tea.TeaModel {
            public var asyncUserConcurrencyLimit: Int64?

            public var asyncUserQueueLimit: Int64?

            public var requestLimit: Int64?

            public var requestLimitPeriod: Int32?

            public var usageLimit: Int64?

            public var usageLimitField: String?

            public var usageLimitPeriod: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.asyncUserConcurrencyLimit != nil {
                    map["asyncUserConcurrencyLimit"] = self.asyncUserConcurrencyLimit!
                }
                if self.asyncUserQueueLimit != nil {
                    map["asyncUserQueueLimit"] = self.asyncUserQueueLimit!
                }
                if self.requestLimit != nil {
                    map["requestLimit"] = self.requestLimit!
                }
                if self.requestLimitPeriod != nil {
                    map["requestLimitPeriod"] = self.requestLimitPeriod!
                }
                if self.usageLimit != nil {
                    map["usageLimit"] = self.usageLimit!
                }
                if self.usageLimitField != nil {
                    map["usageLimitField"] = self.usageLimitField!
                }
                if self.usageLimitPeriod != nil {
                    map["usageLimitPeriod"] = self.usageLimitPeriod!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["asyncUserConcurrencyLimit"] as? Int64 {
                    self.asyncUserConcurrencyLimit = value
                }
                if let value = dict["asyncUserQueueLimit"] as? Int64 {
                    self.asyncUserQueueLimit = value
                }
                if let value = dict["requestLimit"] as? Int64 {
                    self.requestLimit = value
                }
                if let value = dict["requestLimitPeriod"] as? Int32 {
                    self.requestLimitPeriod = value
                }
                if let value = dict["usageLimit"] as? Int64 {
                    self.usageLimit = value
                }
                if let value = dict["usageLimitField"] as? String {
                    self.usageLimitField = value
                }
                if let value = dict["usageLimitPeriod"] as? Int32 {
                    self.usageLimitPeriod = value
                }
            }
        }
        public class WorkspaceLimit : Tea.TeaModel {
            public var asyncUserConcurrencyLimit: Int64?

            public var asyncUserQueueLimit: Int64?

            public var requestLimit: Int64?

            public var requestLimitPeriod: Int32?

            public var usageLimit: Int64?

            public var usageLimitField: String?

            public var usageLimitPeriod: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.asyncUserConcurrencyLimit != nil {
                    map["asyncUserConcurrencyLimit"] = self.asyncUserConcurrencyLimit!
                }
                if self.asyncUserQueueLimit != nil {
                    map["asyncUserQueueLimit"] = self.asyncUserQueueLimit!
                }
                if self.requestLimit != nil {
                    map["requestLimit"] = self.requestLimit!
                }
                if self.requestLimitPeriod != nil {
                    map["requestLimitPeriod"] = self.requestLimitPeriod!
                }
                if self.usageLimit != nil {
                    map["usageLimit"] = self.usageLimit!
                }
                if self.usageLimitField != nil {
                    map["usageLimitField"] = self.usageLimitField!
                }
                if self.usageLimitPeriod != nil {
                    map["usageLimitPeriod"] = self.usageLimitPeriod!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["asyncUserConcurrencyLimit"] as? Int64 {
                    self.asyncUserConcurrencyLimit = value
                }
                if let value = dict["asyncUserQueueLimit"] as? Int64 {
                    self.asyncUserQueueLimit = value
                }
                if let value = dict["requestLimit"] as? Int64 {
                    self.requestLimit = value
                }
                if let value = dict["requestLimitPeriod"] as? Int32 {
                    self.requestLimitPeriod = value
                }
                if let value = dict["usageLimit"] as? Int64 {
                    self.usageLimit = value
                }
                if let value = dict["usageLimitField"] as? String {
                    self.usageLimitField = value
                }
                if let value = dict["usageLimitPeriod"] as? Int32 {
                    self.usageLimitPeriod = value
                }
            }
        }
        public var model: String?

        public var modelLimit: ListModelLimitsResponseBody.Limits.ModelLimit?

        public var name: String?

        public var workspaceId: String?

        public var workspaceLimit: ListModelLimitsResponseBody.Limits.WorkspaceLimit?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.modelLimit?.validate()
            try self.workspaceLimit?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.model != nil {
                map["model"] = self.model!
            }
            if self.modelLimit != nil {
                map["modelLimit"] = self.modelLimit?.toMap()
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            if self.workspaceLimit != nil {
                map["workspaceLimit"] = self.workspaceLimit?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["model"] as? String {
                self.model = value
            }
            if let value = dict["modelLimit"] as? [String: Any?] {
                var model = ListModelLimitsResponseBody.Limits.ModelLimit()
                model.fromMap(value)
                self.modelLimit = model
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
            if let value = dict["workspaceLimit"] as? [String: Any?] {
                var model = ListModelLimitsResponseBody.Limits.WorkspaceLimit()
                model.fromMap(value)
                self.workspaceLimit = model
            }
        }
    }
    public var code: String?

    public var errorMessage: String?

    public var httpStatusCode: Int64?

    public var limits: [ListModelLimitsResponseBody.Limits]?

    public var maxResults: Int64?

    public var nextToken: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.limits != nil {
            var tmp : [Any] = []
            for k in self.limits! {
                tmp.append(k.toMap())
            }
            map["limits"] = tmp
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["httpStatusCode"] as? Int64 {
            self.httpStatusCode = value
        }
        if let value = dict["limits"] as? [Any?] {
            var tmp : [ListModelLimitsResponseBody.Limits] = []
            for v in value {
                if v != nil {
                    var model = ListModelLimitsResponseBody.Limits()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.limits = tmp
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListModelLimitsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListModelLimitsResponseBody?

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
            var model = ListModelLimitsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListModelPermissionsRequest : Tea.TeaModel {
    public class Filter : Tea.TeaModel {
        public var model: String?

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
            if self.model != nil {
                map["model"] = self.model!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["model"] as? String {
                self.model = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
        }
    }
    public var authorizationScope: String?

    public var filter: ListModelPermissionsRequest.Filter?

    public var maxResults: Int32?

    public var modelAction: String?

    public var nextToken: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.filter?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authorizationScope != nil {
            map["authorizationScope"] = self.authorizationScope!
        }
        if self.filter != nil {
            map["filter"] = self.filter?.toMap()
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.modelAction != nil {
            map["modelAction"] = self.modelAction!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authorizationScope"] as? String {
            self.authorizationScope = value
        }
        if let value = dict["filter"] as? [String: Any?] {
            var model = ListModelPermissionsRequest.Filter()
            model.fromMap(value)
            self.filter = model
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["modelAction"] as? String {
            self.modelAction = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListModelPermissionsResponseBody : Tea.TeaModel {
    public class List : Tea.TeaModel {
        public class Permissions : Tea.TeaModel {
            public var deploy: Bool?

            public var fineTune: Bool?

            public var inference: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.deploy != nil {
                    map["deploy"] = self.deploy!
                }
                if self.fineTune != nil {
                    map["fineTune"] = self.fineTune!
                }
                if self.inference != nil {
                    map["inference"] = self.inference!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["deploy"] as? Bool {
                    self.deploy = value
                }
                if let value = dict["fineTune"] as? Bool {
                    self.fineTune = value
                }
                if let value = dict["inference"] as? Bool {
                    self.inference = value
                }
            }
        }
        public var model: String?

        public var name: String?

        public var permissions: ListModelPermissionsResponseBody.List.Permissions?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.permissions?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.model != nil {
                map["model"] = self.model!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.permissions != nil {
                map["permissions"] = self.permissions?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["model"] as? String {
                self.model = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["permissions"] as? [String: Any?] {
                var model = ListModelPermissionsResponseBody.List.Permissions()
                model.fromMap(value)
                self.permissions = model
            }
        }
    }
    public var code: String?

    public var errorMessage: String?

    public var httpStatusCode: Int32?

    public var list: [ListModelPermissionsResponseBody.List]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.list != nil {
            var tmp : [Any] = []
            for k in self.list! {
                tmp.append(k.toMap())
            }
            map["list"] = tmp
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["list"] as? [Any?] {
            var tmp : [ListModelPermissionsResponseBody.List] = []
            for v in value {
                if v != nil {
                    var model = ListModelPermissionsResponseBody.List()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.list = tmp
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListModelPermissionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListModelPermissionsResponseBody?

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
            var model = ListModelPermissionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListModelsRequest : Tea.TeaModel {
    public var capabilities: [String]?

    public var contextWindow: Int64?

    public var features: [String]?

    public var language: String?

    public var maxResults: Int64?

    public var model: String?

    public var name: String?

    public var nextToken: String?

    public var providers: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.capabilities != nil {
            map["capabilities"] = self.capabilities!
        }
        if self.contextWindow != nil {
            map["contextWindow"] = self.contextWindow!
        }
        if self.features != nil {
            map["features"] = self.features!
        }
        if self.language != nil {
            map["language"] = self.language!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.model != nil {
            map["model"] = self.model!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.providers != nil {
            map["providers"] = self.providers!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["capabilities"] as? [String] {
            self.capabilities = value
        }
        if let value = dict["contextWindow"] as? Int64 {
            self.contextWindow = value
        }
        if let value = dict["features"] as? [String] {
            self.features = value
        }
        if let value = dict["language"] as? String {
            self.language = value
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["model"] as? String {
            self.model = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["providers"] as? [String] {
            self.providers = value
        }
    }
}

public class ListModelsShrinkRequest : Tea.TeaModel {
    public var capabilitiesShrink: String?

    public var contextWindow: Int64?

    public var featuresShrink: String?

    public var language: String?

    public var maxResults: Int64?

    public var model: String?

    public var name: String?

    public var nextToken: String?

    public var providersShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.capabilitiesShrink != nil {
            map["capabilities"] = self.capabilitiesShrink!
        }
        if self.contextWindow != nil {
            map["contextWindow"] = self.contextWindow!
        }
        if self.featuresShrink != nil {
            map["features"] = self.featuresShrink!
        }
        if self.language != nil {
            map["language"] = self.language!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.model != nil {
            map["model"] = self.model!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.providersShrink != nil {
            map["providers"] = self.providersShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["capabilities"] as? String {
            self.capabilitiesShrink = value
        }
        if let value = dict["contextWindow"] as? Int64 {
            self.contextWindow = value
        }
        if let value = dict["features"] as? String {
            self.featuresShrink = value
        }
        if let value = dict["language"] as? String {
            self.language = value
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["model"] as? String {
            self.model = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["providers"] as? String {
            self.providersShrink = value
        }
    }
}

public class ListModelsResponseBody : Tea.TeaModel {
    public class Models : Tea.TeaModel {
        public class InferenceMetadata : Tea.TeaModel {
            public var requestModality: [String]?

            public var responseModality: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.requestModality != nil {
                    map["requestModality"] = self.requestModality!
                }
                if self.responseModality != nil {
                    map["responseModality"] = self.responseModality!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["requestModality"] as? [String] {
                    self.requestModality = value
                }
                if let value = dict["responseModality"] as? [String] {
                    self.responseModality = value
                }
            }
        }
        public class ModelInfo : Tea.TeaModel {
            public var contextWindow: Int64?

            public var maxInputTokens: Int64?

            public var maxOutputTokens: Int64?

            public var maxReasoningTokens: Int64?

            public var reasoningMaxInputTokens: Int64?

            public var reasoningMaxOutputTokens: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.contextWindow != nil {
                    map["contextWindow"] = self.contextWindow!
                }
                if self.maxInputTokens != nil {
                    map["maxInputTokens"] = self.maxInputTokens!
                }
                if self.maxOutputTokens != nil {
                    map["maxOutputTokens"] = self.maxOutputTokens!
                }
                if self.maxReasoningTokens != nil {
                    map["maxReasoningTokens"] = self.maxReasoningTokens!
                }
                if self.reasoningMaxInputTokens != nil {
                    map["reasoningMaxInputTokens"] = self.reasoningMaxInputTokens!
                }
                if self.reasoningMaxOutputTokens != nil {
                    map["reasoningMaxOutputTokens"] = self.reasoningMaxOutputTokens!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["contextWindow"] as? Int64 {
                    self.contextWindow = value
                }
                if let value = dict["maxInputTokens"] as? Int64 {
                    self.maxInputTokens = value
                }
                if let value = dict["maxOutputTokens"] as? Int64 {
                    self.maxOutputTokens = value
                }
                if let value = dict["maxReasoningTokens"] as? Int64 {
                    self.maxReasoningTokens = value
                }
                if let value = dict["reasoningMaxInputTokens"] as? Int64 {
                    self.reasoningMaxInputTokens = value
                }
                if let value = dict["reasoningMaxOutputTokens"] as? Int64 {
                    self.reasoningMaxOutputTokens = value
                }
            }
        }
        public class Prices : Tea.TeaModel {
            public class Prices : Tea.TeaModel {
                public var price: String?

                public var priceName: String?

                public var priceUnit: String?

                public var timeBand: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.price != nil {
                        map["price"] = self.price!
                    }
                    if self.priceName != nil {
                        map["priceName"] = self.priceName!
                    }
                    if self.priceUnit != nil {
                        map["priceUnit"] = self.priceUnit!
                    }
                    if self.timeBand != nil {
                        map["timeBand"] = self.timeBand!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["price"] as? String {
                        self.price = value
                    }
                    if let value = dict["priceName"] as? String {
                        self.priceName = value
                    }
                    if let value = dict["priceUnit"] as? String {
                        self.priceUnit = value
                    }
                    if let value = dict["timeBand"] as? String {
                        self.timeBand = value
                    }
                }
            }
            public var prices: [ListModelsResponseBody.Models.Prices.Prices]?

            public var rangeName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.prices != nil {
                    var tmp : [Any] = []
                    for k in self.prices! {
                        tmp.append(k.toMap())
                    }
                    map["prices"] = tmp
                }
                if self.rangeName != nil {
                    map["rangeName"] = self.rangeName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["prices"] as? [Any?] {
                    var tmp : [ListModelsResponseBody.Models.Prices.Prices] = []
                    for v in value {
                        if v != nil {
                            var model = ListModelsResponseBody.Models.Prices.Prices()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.prices = tmp
                }
                if let value = dict["rangeName"] as? String {
                    self.rangeName = value
                }
            }
        }
        public var capabilities: [String]?

        public var description_: String?

        public var features: [String]?

        public var inferenceMetadata: ListModelsResponseBody.Models.InferenceMetadata?

        public var model: String?

        public var modelInfo: ListModelsResponseBody.Models.ModelInfo?

        public var name: String?

        public var prices: [ListModelsResponseBody.Models.Prices]?

        public var provider: String?

        public var publishedTime: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.inferenceMetadata?.validate()
            try self.modelInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.capabilities != nil {
                map["capabilities"] = self.capabilities!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.features != nil {
                map["features"] = self.features!
            }
            if self.inferenceMetadata != nil {
                map["inferenceMetadata"] = self.inferenceMetadata?.toMap()
            }
            if self.model != nil {
                map["model"] = self.model!
            }
            if self.modelInfo != nil {
                map["modelInfo"] = self.modelInfo?.toMap()
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.prices != nil {
                var tmp : [Any] = []
                for k in self.prices! {
                    tmp.append(k.toMap())
                }
                map["prices"] = tmp
            }
            if self.provider != nil {
                map["provider"] = self.provider!
            }
            if self.publishedTime != nil {
                map["publishedTime"] = self.publishedTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["capabilities"] as? [String] {
                self.capabilities = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["features"] as? [String] {
                self.features = value
            }
            if let value = dict["inferenceMetadata"] as? [String: Any?] {
                var model = ListModelsResponseBody.Models.InferenceMetadata()
                model.fromMap(value)
                self.inferenceMetadata = model
            }
            if let value = dict["model"] as? String {
                self.model = value
            }
            if let value = dict["modelInfo"] as? [String: Any?] {
                var model = ListModelsResponseBody.Models.ModelInfo()
                model.fromMap(value)
                self.modelInfo = model
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["prices"] as? [Any?] {
                var tmp : [ListModelsResponseBody.Models.Prices] = []
                for v in value {
                    if v != nil {
                        var model = ListModelsResponseBody.Models.Prices()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.prices = tmp
            }
            if let value = dict["provider"] as? String {
                self.provider = value
            }
            if let value = dict["publishedTime"] as? Int64 {
                self.publishedTime = value
            }
        }
    }
    public var code: String?

    public var errorMessage: String?

    public var httpStatusCode: Int64?

    public var maxResults: Int64?

    public var models: [ListModelsResponseBody.Models]?

    public var nextToken: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.models != nil {
            var tmp : [Any] = []
            for k in self.models! {
                tmp.append(k.toMap())
            }
            map["models"] = tmp
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["httpStatusCode"] as? Int64 {
            self.httpStatusCode = value
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["models"] as? [Any?] {
            var tmp : [ListModelsResponseBody.Models] = []
            for v in value {
                if v != nil {
                    var model = ListModelsResponseBody.Models()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.models = tmp
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListModelsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListModelsResponseBody?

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
            var model = ListModelsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListOrganizationMembersRequest : Tea.TeaModel {
    public var hasSeat: Bool?

    public var name: String?

    public var pageNum: Int32?

    public var pageSize: Int32?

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
        if self.hasSeat != nil {
            map["HasSeat"] = self.hasSeat!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["HasSeat"] as? Bool {
            self.hasSeat = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class ListOrganizationMembersResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class PackLimitInfo : Tea.TeaModel {
            public var availableLimit: Double?

            public var cycleEndTime: Int64?

            public var cycleStartTime: Int64?

            public var frozenCredits: Double?

            public var hasShareLimit: Bool?

            public var isAvailable: Bool?

            public var lastConfirmedTime: Int64?

            public var upperLimit: Double?

            public var usedCredits: Double?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.availableLimit != nil {
                    map["AvailableLimit"] = self.availableLimit!
                }
                if self.cycleEndTime != nil {
                    map["CycleEndTime"] = self.cycleEndTime!
                }
                if self.cycleStartTime != nil {
                    map["CycleStartTime"] = self.cycleStartTime!
                }
                if self.frozenCredits != nil {
                    map["FrozenCredits"] = self.frozenCredits!
                }
                if self.hasShareLimit != nil {
                    map["HasShareLimit"] = self.hasShareLimit!
                }
                if self.isAvailable != nil {
                    map["IsAvailable"] = self.isAvailable!
                }
                if self.lastConfirmedTime != nil {
                    map["LastConfirmedTime"] = self.lastConfirmedTime!
                }
                if self.upperLimit != nil {
                    map["UpperLimit"] = self.upperLimit!
                }
                if self.usedCredits != nil {
                    map["UsedCredits"] = self.usedCredits!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AvailableLimit"] as? Double {
                    self.availableLimit = value
                }
                if let value = dict["CycleEndTime"] as? Int64 {
                    self.cycleEndTime = value
                }
                if let value = dict["CycleStartTime"] as? Int64 {
                    self.cycleStartTime = value
                }
                if let value = dict["FrozenCredits"] as? Double {
                    self.frozenCredits = value
                }
                if let value = dict["HasShareLimit"] as? Bool {
                    self.hasShareLimit = value
                }
                if let value = dict["IsAvailable"] as? Bool {
                    self.isAvailable = value
                }
                if let value = dict["LastConfirmedTime"] as? Int64 {
                    self.lastConfirmedTime = value
                }
                if let value = dict["UpperLimit"] as? Double {
                    self.upperLimit = value
                }
                if let value = dict["UsedCredits"] as? Double {
                    self.usedCredits = value
                }
            }
        }
        public class SubscriptionInfo : Tea.TeaModel {
            public class EquityList : Tea.TeaModel {
                public var cycleEndTime: Int64?

                public var cycleStartTime: Int64?

                public var cycleSurplusValue: Double?

                public var cycleTotalValue: Double?

                public var equityType: String?

                public var equityUnit: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.cycleEndTime != nil {
                        map["CycleEndTime"] = self.cycleEndTime!
                    }
                    if self.cycleStartTime != nil {
                        map["CycleStartTime"] = self.cycleStartTime!
                    }
                    if self.cycleSurplusValue != nil {
                        map["CycleSurplusValue"] = self.cycleSurplusValue!
                    }
                    if self.cycleTotalValue != nil {
                        map["CycleTotalValue"] = self.cycleTotalValue!
                    }
                    if self.equityType != nil {
                        map["EquityType"] = self.equityType!
                    }
                    if self.equityUnit != nil {
                        map["EquityUnit"] = self.equityUnit!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CycleEndTime"] as? Int64 {
                        self.cycleEndTime = value
                    }
                    if let value = dict["CycleStartTime"] as? Int64 {
                        self.cycleStartTime = value
                    }
                    if let value = dict["CycleSurplusValue"] as? Double {
                        self.cycleSurplusValue = value
                    }
                    if let value = dict["CycleTotalValue"] as? Double {
                        self.cycleTotalValue = value
                    }
                    if let value = dict["EquityType"] as? String {
                        self.equityType = value
                    }
                    if let value = dict["EquityUnit"] as? String {
                        self.equityUnit = value
                    }
                }
            }
            public var endTime: Int64?

            public var equityList: [ListOrganizationMembersResponseBody.Data.SubscriptionInfo.EquityList]?

            public var instanceCode: String?

            public var payMode: String?

            public var productCode: String?

            public var specType: String?

            public var startTime: Int64?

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
                if self.endTime != nil {
                    map["EndTime"] = self.endTime!
                }
                if self.equityList != nil {
                    var tmp : [Any] = []
                    for k in self.equityList! {
                        tmp.append(k.toMap())
                    }
                    map["EquityList"] = tmp
                }
                if self.instanceCode != nil {
                    map["InstanceCode"] = self.instanceCode!
                }
                if self.payMode != nil {
                    map["PayMode"] = self.payMode!
                }
                if self.productCode != nil {
                    map["ProductCode"] = self.productCode!
                }
                if self.specType != nil {
                    map["SpecType"] = self.specType!
                }
                if self.startTime != nil {
                    map["StartTime"] = self.startTime!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["EndTime"] as? Int64 {
                    self.endTime = value
                }
                if let value = dict["EquityList"] as? [Any?] {
                    var tmp : [ListOrganizationMembersResponseBody.Data.SubscriptionInfo.EquityList] = []
                    for v in value {
                        if v != nil {
                            var model = ListOrganizationMembersResponseBody.Data.SubscriptionInfo.EquityList()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.equityList = tmp
                }
                if let value = dict["InstanceCode"] as? String {
                    self.instanceCode = value
                }
                if let value = dict["PayMode"] as? String {
                    self.payMode = value
                }
                if let value = dict["ProductCode"] as? String {
                    self.productCode = value
                }
                if let value = dict["SpecType"] as? String {
                    self.specType = value
                }
                if let value = dict["StartTime"] as? Int64 {
                    self.startTime = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
            }
        }
        public var accountBizId: String?

        public var accountId: String?

        public var accountName: String?

        public var apiKeyCount: Int32?

        public var apiKeyId: String?

        public var email: String?

        public var gmtCreate: String?

        public var maskedApiKey: String?

        public var orgId: String?

        public var packLimitInfo: ListOrganizationMembersResponseBody.Data.PackLimitInfo?

        public var roles: [String]?

        public var seatId: String?

        public var specType: String?

        public var status: String?

        public var subscriptionInfo: ListOrganizationMembersResponseBody.Data.SubscriptionInfo?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.packLimitInfo?.validate()
            try self.subscriptionInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accountBizId != nil {
                map["AccountBizId"] = self.accountBizId!
            }
            if self.accountId != nil {
                map["AccountId"] = self.accountId!
            }
            if self.accountName != nil {
                map["AccountName"] = self.accountName!
            }
            if self.apiKeyCount != nil {
                map["ApiKeyCount"] = self.apiKeyCount!
            }
            if self.apiKeyId != nil {
                map["ApiKeyId"] = self.apiKeyId!
            }
            if self.email != nil {
                map["Email"] = self.email!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.maskedApiKey != nil {
                map["MaskedApiKey"] = self.maskedApiKey!
            }
            if self.orgId != nil {
                map["OrgId"] = self.orgId!
            }
            if self.packLimitInfo != nil {
                map["PackLimitInfo"] = self.packLimitInfo?.toMap()
            }
            if self.roles != nil {
                map["Roles"] = self.roles!
            }
            if self.seatId != nil {
                map["SeatId"] = self.seatId!
            }
            if self.specType != nil {
                map["SpecType"] = self.specType!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.subscriptionInfo != nil {
                map["SubscriptionInfo"] = self.subscriptionInfo?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccountBizId"] as? String {
                self.accountBizId = value
            }
            if let value = dict["AccountId"] as? String {
                self.accountId = value
            }
            if let value = dict["AccountName"] as? String {
                self.accountName = value
            }
            if let value = dict["ApiKeyCount"] as? Int32 {
                self.apiKeyCount = value
            }
            if let value = dict["ApiKeyId"] as? String {
                self.apiKeyId = value
            }
            if let value = dict["Email"] as? String {
                self.email = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["MaskedApiKey"] as? String {
                self.maskedApiKey = value
            }
            if let value = dict["OrgId"] as? String {
                self.orgId = value
            }
            if let value = dict["PackLimitInfo"] as? [String: Any?] {
                var model = ListOrganizationMembersResponseBody.Data.PackLimitInfo()
                model.fromMap(value)
                self.packLimitInfo = model
            }
            if let value = dict["Roles"] as? [String] {
                self.roles = value
            }
            if let value = dict["SeatId"] as? String {
                self.seatId = value
            }
            if let value = dict["SpecType"] as? String {
                self.specType = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["SubscriptionInfo"] as? [String: Any?] {
                var model = ListOrganizationMembersResponseBody.Data.SubscriptionInfo()
                model.fromMap(value)
                self.subscriptionInfo = model
            }
        }
    }
    public var code: String?

    public var data: [ListOrganizationMembersResponseBody.Data]?

    public var message: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var success: Bool?

    public var total: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListOrganizationMembersResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListOrganizationMembersResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListOrganizationMembersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListOrganizationMembersResponseBody?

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
            var model = ListOrganizationMembersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSubscriptionSharedPackagesRequest : Tea.TeaModel {
    public var pageNo: Int32?

    public var pageSize: Int32?

    public var statusList: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.statusList != nil {
            map["StatusList"] = self.statusList!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["StatusList"] as? [String] {
            self.statusList = value
        }
    }
}

public class ListSubscriptionSharedPackagesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class EquityList : Tea.TeaModel {
                public var cycleEndTime: Int64?

                public var cycleInstanceId: String?

                public var cycleStartTime: Int64?

                public var cycleSurplusValue: Double?

                public var cycleTotalValue: Double?

                public var cycleVersion: Int64?

                public var equityType: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.cycleEndTime != nil {
                        map["CycleEndTime"] = self.cycleEndTime!
                    }
                    if self.cycleInstanceId != nil {
                        map["CycleInstanceId"] = self.cycleInstanceId!
                    }
                    if self.cycleStartTime != nil {
                        map["CycleStartTime"] = self.cycleStartTime!
                    }
                    if self.cycleSurplusValue != nil {
                        map["CycleSurplusValue"] = self.cycleSurplusValue!
                    }
                    if self.cycleTotalValue != nil {
                        map["CycleTotalValue"] = self.cycleTotalValue!
                    }
                    if self.cycleVersion != nil {
                        map["CycleVersion"] = self.cycleVersion!
                    }
                    if self.equityType != nil {
                        map["EquityType"] = self.equityType!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CycleEndTime"] as? Int64 {
                        self.cycleEndTime = value
                    }
                    if let value = dict["CycleInstanceId"] as? String {
                        self.cycleInstanceId = value
                    }
                    if let value = dict["CycleStartTime"] as? Int64 {
                        self.cycleStartTime = value
                    }
                    if let value = dict["CycleSurplusValue"] as? Double {
                        self.cycleSurplusValue = value
                    }
                    if let value = dict["CycleTotalValue"] as? Double {
                        self.cycleTotalValue = value
                    }
                    if let value = dict["CycleVersion"] as? Int64 {
                        self.cycleVersion = value
                    }
                    if let value = dict["EquityType"] as? String {
                        self.equityType = value
                    }
                }
            }
            public var equityList: [ListSubscriptionSharedPackagesResponseBody.Data.Items.EquityList]?

            public var instanceCode: String?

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
                if self.equityList != nil {
                    var tmp : [Any] = []
                    for k in self.equityList! {
                        tmp.append(k.toMap())
                    }
                    map["EquityList"] = tmp
                }
                if self.instanceCode != nil {
                    map["InstanceCode"] = self.instanceCode!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["EquityList"] as? [Any?] {
                    var tmp : [ListSubscriptionSharedPackagesResponseBody.Data.Items.EquityList] = []
                    for v in value {
                        if v != nil {
                            var model = ListSubscriptionSharedPackagesResponseBody.Data.Items.EquityList()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.equityList = tmp
                }
                if let value = dict["InstanceCode"] as? String {
                    self.instanceCode = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
            }
        }
        public var items: [ListSubscriptionSharedPackagesResponseBody.Data.Items]?

        public var pageNo: Int32?

        public var pageSize: Int32?

        public var total: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.items != nil {
                var tmp : [Any] = []
                for k in self.items! {
                    tmp.append(k.toMap())
                }
                map["Items"] = tmp
            }
            if self.pageNo != nil {
                map["PageNo"] = self.pageNo!
            }
            if self.pageSize != nil {
                map["PageSize"] = self.pageSize!
            }
            if self.total != nil {
                map["Total"] = self.total!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListSubscriptionSharedPackagesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListSubscriptionSharedPackagesResponseBody.Data.Items()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.items = tmp
            }
            if let value = dict["PageNo"] as? Int32 {
                self.pageNo = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["Total"] as? Int32 {
                self.total = value
            }
        }
    }
    public var code: String?

    public var data: ListSubscriptionSharedPackagesResponseBody.Data?

    public var message: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListSubscriptionSharedPackagesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class ListSubscriptionSharedPackagesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSubscriptionSharedPackagesResponseBody?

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
            var model = ListSubscriptionSharedPackagesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListWorkspacesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var workspaceId: String?

    public var workspaceName: String?

    public override init() {
        super.init()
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
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        if self.workspaceName != nil {
            map["workspaceName"] = self.workspaceName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["workspaceName"] as? String {
            self.workspaceName = value
        }
    }
}

public class ListWorkspacesResponseBody : Tea.TeaModel {
    public class Workspaces : Tea.TeaModel {
        public var apiHost: String?

        public var gmtCreate: Int64?

        public var region: String?

        public var serviceSite: String?

        public var workspaceId: String?

        public var workspaceName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiHost != nil {
                map["apiHost"] = self.apiHost!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.serviceSite != nil {
                map["serviceSite"] = self.serviceSite!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            if self.workspaceName != nil {
                map["workspaceName"] = self.workspaceName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["apiHost"] as? String {
                self.apiHost = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["serviceSite"] as? String {
                self.serviceSite = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
            if let value = dict["workspaceName"] as? String {
                self.workspaceName = value
            }
        }
    }
    public var code: String?

    public var httpStatusCode: Int32?

    public var maxResults: Int32?

    public var message: String?

    public var nextToken: String?

    public var requestId: String?

    public var success: Bool?

    public var totalCount: Int32?

    public var workspaces: [ListWorkspacesResponseBody.Workspaces]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        if self.workspaces != nil {
            var tmp : [Any] = []
            for k in self.workspaces! {
                tmp.append(k.toMap())
            }
            map["workspaces"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["workspaces"] as? [Any?] {
            var tmp : [ListWorkspacesResponseBody.Workspaces] = []
            for v in value {
                if v != nil {
                    var model = ListWorkspacesResponseBody.Workspaces()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.workspaces = tmp
        }
    }
}

public class ListWorkspacesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListWorkspacesResponseBody?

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
            var model = ListWorkspacesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryPayAsYouGoQuotaRuleRequest : Tea.TeaModel {
    public var accSubObjType: String?

    public var accSubObjValues: [String]?

    public var billTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accSubObjType != nil {
            map["accSubObjType"] = self.accSubObjType!
        }
        if self.accSubObjValues != nil {
            map["accSubObjValues"] = self.accSubObjValues!
        }
        if self.billTime != nil {
            map["billTime"] = self.billTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accSubObjType"] as? String {
            self.accSubObjType = value
        }
        if let value = dict["accSubObjValues"] as? [String] {
            self.accSubObjValues = value
        }
        if let value = dict["billTime"] as? String {
            self.billTime = value
        }
    }
}

public class QueryPayAsYouGoQuotaRuleShrinkRequest : Tea.TeaModel {
    public var accSubObjType: String?

    public var accSubObjValuesShrink: String?

    public var billTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accSubObjType != nil {
            map["accSubObjType"] = self.accSubObjType!
        }
        if self.accSubObjValuesShrink != nil {
            map["accSubObjValues"] = self.accSubObjValuesShrink!
        }
        if self.billTime != nil {
            map["billTime"] = self.billTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accSubObjType"] as? String {
            self.accSubObjType = value
        }
        if let value = dict["accSubObjValues"] as? String {
            self.accSubObjValuesShrink = value
        }
        if let value = dict["billTime"] as? String {
            self.billTime = value
        }
    }
}

public class QueryPayAsYouGoQuotaRuleResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var accSubObjType: String?

        public var accSubObjValue: String?

        public var alertStatus: String?

        public var alertThresholdAmount: Double?

        public var currentAmount: Double?

        public var status: String?

        public var thresholdAmount: Double?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accSubObjType != nil {
                map["accSubObjType"] = self.accSubObjType!
            }
            if self.accSubObjValue != nil {
                map["accSubObjValue"] = self.accSubObjValue!
            }
            if self.alertStatus != nil {
                map["alertStatus"] = self.alertStatus!
            }
            if self.alertThresholdAmount != nil {
                map["alertThresholdAmount"] = self.alertThresholdAmount!
            }
            if self.currentAmount != nil {
                map["currentAmount"] = self.currentAmount!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.thresholdAmount != nil {
                map["thresholdAmount"] = self.thresholdAmount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accSubObjType"] as? String {
                self.accSubObjType = value
            }
            if let value = dict["accSubObjValue"] as? String {
                self.accSubObjValue = value
            }
            if let value = dict["alertStatus"] as? String {
                self.alertStatus = value
            }
            if let value = dict["alertThresholdAmount"] as? Double {
                self.alertThresholdAmount = value
            }
            if let value = dict["currentAmount"] as? Double {
                self.currentAmount = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["thresholdAmount"] as? Double {
                self.thresholdAmount = value
            }
        }
    }
    public var code: String?

    public var data: [QueryPayAsYouGoQuotaRuleResponseBody.Data]?

    public var httpStatusCode: Int32?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["data"] = tmp
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [Any?] {
            var tmp : [QueryPayAsYouGoQuotaRuleResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = QueryPayAsYouGoQuotaRuleResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class QueryPayAsYouGoQuotaRuleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryPayAsYouGoQuotaRuleResponseBody?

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
            var model = QueryPayAsYouGoQuotaRuleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RemoveOrganizationMemberRequest : Tea.TeaModel {
    public var accountIds: [String]?

    public var locale: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accountIds != nil {
            map["AccountIds"] = self.accountIds!
        }
        if self.locale != nil {
            map["Locale"] = self.locale!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccountIds"] as? [String] {
            self.accountIds = value
        }
        if let value = dict["Locale"] as? String {
            self.locale = value
        }
    }
}

public class RemoveOrganizationMemberResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class RemoveOrganizationMemberResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RemoveOrganizationMemberResponseBody?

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
            var model = RemoveOrganizationMemberResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ResetApiKeyRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ResetApiKeyResponseBody : Tea.TeaModel {
    public class ApiKey : Tea.TeaModel {
        public var apiKeyId: Int64?

        public var apiKeyValue: String?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiKeyId != nil {
                map["apiKeyId"] = self.apiKeyId!
            }
            if self.apiKeyValue != nil {
                map["apiKeyValue"] = self.apiKeyValue!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["apiKeyId"] as? Int64 {
                self.apiKeyId = value
            }
            if let value = dict["apiKeyValue"] as? String {
                self.apiKeyValue = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var apiKey: ResetApiKeyResponseBody.ApiKey?

    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        try self.apiKey?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKey != nil {
            map["apiKey"] = self.apiKey?.toMap()
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKey"] as? [String: Any?] {
            var model = ResetApiKeyResponseBody.ApiKey()
            model.fromMap(value)
            self.apiKey = model
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class ResetApiKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ResetApiKeyResponseBody?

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
            var model = ResetApiKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RevokeTokenPlanInviteLinkRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class RevokeTokenPlanInviteLinkResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class RevokeTokenPlanInviteLinkResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RevokeTokenPlanInviteLinkResponseBody?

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
            var model = RevokeTokenPlanInviteLinkResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RotateTokenPlanKeyRequest : Tea.TeaModel {
    public var apiKeyId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKeyId != nil {
            map["ApiKeyId"] = self.apiKeyId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ApiKeyId"] as? String {
            self.apiKeyId = value
        }
    }
}

public class RotateTokenPlanKeyResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var apiKeyId: String?

        public var keyType: String?

        public var maskedApiKey: String?

        public var parentApiKeyId: String?

        public var plainApiKey: String?

        public var resetAt: String?

        public var sourceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiKeyId != nil {
                map["ApiKeyId"] = self.apiKeyId!
            }
            if self.keyType != nil {
                map["KeyType"] = self.keyType!
            }
            if self.maskedApiKey != nil {
                map["MaskedApiKey"] = self.maskedApiKey!
            }
            if self.parentApiKeyId != nil {
                map["ParentApiKeyId"] = self.parentApiKeyId!
            }
            if self.plainApiKey != nil {
                map["PlainApiKey"] = self.plainApiKey!
            }
            if self.resetAt != nil {
                map["ResetAt"] = self.resetAt!
            }
            if self.sourceId != nil {
                map["SourceId"] = self.sourceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ApiKeyId"] as? String {
                self.apiKeyId = value
            }
            if let value = dict["KeyType"] as? String {
                self.keyType = value
            }
            if let value = dict["MaskedApiKey"] as? String {
                self.maskedApiKey = value
            }
            if let value = dict["ParentApiKeyId"] as? String {
                self.parentApiKeyId = value
            }
            if let value = dict["PlainApiKey"] as? String {
                self.plainApiKey = value
            }
            if let value = dict["ResetAt"] as? String {
                self.resetAt = value
            }
            if let value = dict["SourceId"] as? String {
                self.sourceId = value
            }
        }
    }
    public var code: String?

    public var data: RotateTokenPlanKeyResponseBody.Data?

    public var message: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = RotateTokenPlanKeyResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class RotateTokenPlanKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RotateTokenPlanKeyResponseBody?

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
            var model = RotateTokenPlanKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SetPayAsYouGoQuotaRuleRequest : Tea.TeaModel {
    public var accSubObjType: String?

    public var accSubObjValues: [String]?

    public var alertStatus: String?

    public var alertThresholdAmount: Double?

    public var status: String?

    public var thresholdAmount: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accSubObjType != nil {
            map["accSubObjType"] = self.accSubObjType!
        }
        if self.accSubObjValues != nil {
            map["accSubObjValues"] = self.accSubObjValues!
        }
        if self.alertStatus != nil {
            map["alertStatus"] = self.alertStatus!
        }
        if self.alertThresholdAmount != nil {
            map["alertThresholdAmount"] = self.alertThresholdAmount!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.thresholdAmount != nil {
            map["thresholdAmount"] = self.thresholdAmount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accSubObjType"] as? String {
            self.accSubObjType = value
        }
        if let value = dict["accSubObjValues"] as? [String] {
            self.accSubObjValues = value
        }
        if let value = dict["alertStatus"] as? String {
            self.alertStatus = value
        }
        if let value = dict["alertThresholdAmount"] as? Double {
            self.alertThresholdAmount = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["thresholdAmount"] as? Double {
            self.thresholdAmount = value
        }
    }
}

public class SetPayAsYouGoQuotaRuleShrinkRequest : Tea.TeaModel {
    public var accSubObjType: String?

    public var accSubObjValuesShrink: String?

    public var alertStatus: String?

    public var alertThresholdAmount: Double?

    public var status: String?

    public var thresholdAmount: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accSubObjType != nil {
            map["accSubObjType"] = self.accSubObjType!
        }
        if self.accSubObjValuesShrink != nil {
            map["accSubObjValues"] = self.accSubObjValuesShrink!
        }
        if self.alertStatus != nil {
            map["alertStatus"] = self.alertStatus!
        }
        if self.alertThresholdAmount != nil {
            map["alertThresholdAmount"] = self.alertThresholdAmount!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.thresholdAmount != nil {
            map["thresholdAmount"] = self.thresholdAmount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accSubObjType"] as? String {
            self.accSubObjType = value
        }
        if let value = dict["accSubObjValues"] as? String {
            self.accSubObjValuesShrink = value
        }
        if let value = dict["alertStatus"] as? String {
            self.alertStatus = value
        }
        if let value = dict["alertThresholdAmount"] as? Double {
            self.alertThresholdAmount = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["thresholdAmount"] as? Double {
            self.thresholdAmount = value
        }
    }
}

public class SetPayAsYouGoQuotaRuleResponseBody : Tea.TeaModel {
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class SetPayAsYouGoQuotaRuleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SetPayAsYouGoQuotaRuleResponseBody?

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
            var model = SetPayAsYouGoQuotaRuleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SetTokenPlanOrgInviteConfigRequest : Tea.TeaModel {
    public var defaultRoleId: String?

    public var seatAssignStrategy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.defaultRoleId != nil {
            map["DefaultRoleId"] = self.defaultRoleId!
        }
        if self.seatAssignStrategy != nil {
            map["SeatAssignStrategy"] = self.seatAssignStrategy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DefaultRoleId"] as? String {
            self.defaultRoleId = value
        }
        if let value = dict["SeatAssignStrategy"] as? String {
            self.seatAssignStrategy = value
        }
    }
}

public class SetTokenPlanOrgInviteConfigResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class SetTokenPlanOrgInviteConfigResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SetTokenPlanOrgInviteConfigResponseBody?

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
            var model = SetTokenPlanOrgInviteConfigResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateApiKeyRequest : Tea.TeaModel {
    public class Auth : Tea.TeaModel {
        public class ModelAccessScope : Tea.TeaModel {
            public var accessibleModels: [String]?

            public var allowAllModels: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessibleModels != nil {
                    map["accessibleModels"] = self.accessibleModels!
                }
                if self.allowAllModels != nil {
                    map["allowAllModels"] = self.allowAllModels!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accessibleModels"] as? [String] {
                    self.accessibleModels = value
                }
                if let value = dict["allowAllModels"] as? Bool {
                    self.allowAllModels = value
                }
            }
        }
        public var accessIps: [String]?

        public var modelAccessScope: UpdateApiKeyRequest.Auth.ModelAccessScope?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.modelAccessScope?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessIps != nil {
                map["accessIps"] = self.accessIps!
            }
            if self.modelAccessScope != nil {
                map["modelAccessScope"] = self.modelAccessScope?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessIps"] as? [String] {
                self.accessIps = value
            }
            if let value = dict["modelAccessScope"] as? [String: Any?] {
                var model = UpdateApiKeyRequest.Auth.ModelAccessScope()
                model.fromMap(value)
                self.modelAccessScope = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var auth: UpdateApiKeyRequest.Auth?

    public var description_: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.auth?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.auth != nil {
            map["auth"] = self.auth?.toMap()
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["auth"] as? [String: Any?] {
            var model = UpdateApiKeyRequest.Auth()
            model.fromMap(value)
            self.auth = model
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
    }
}

public class UpdateApiKeyResponseBody : Tea.TeaModel {
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class UpdateApiKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateApiKeyResponseBody?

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
            var model = UpdateApiKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateModelLimitsRequest : Tea.TeaModel {
    public class WorkspaceLimits : Tea.TeaModel {
        public var model: String?

        public var operationType: String?

        public var requestLimit: Int64?

        public var requestLimitPeriod: Int64?

        public var usageLimit: Int64?

        public var usageLimitPeriod: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.model != nil {
                map["model"] = self.model!
            }
            if self.operationType != nil {
                map["operationType"] = self.operationType!
            }
            if self.requestLimit != nil {
                map["requestLimit"] = self.requestLimit!
            }
            if self.requestLimitPeriod != nil {
                map["requestLimitPeriod"] = self.requestLimitPeriod!
            }
            if self.usageLimit != nil {
                map["usageLimit"] = self.usageLimit!
            }
            if self.usageLimitPeriod != nil {
                map["usageLimitPeriod"] = self.usageLimitPeriod!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["model"] as? String {
                self.model = value
            }
            if let value = dict["operationType"] as? String {
                self.operationType = value
            }
            if let value = dict["requestLimit"] as? Int64 {
                self.requestLimit = value
            }
            if let value = dict["requestLimitPeriod"] as? Int64 {
                self.requestLimitPeriod = value
            }
            if let value = dict["usageLimit"] as? Int64 {
                self.usageLimit = value
            }
            if let value = dict["usageLimitPeriod"] as? Int64 {
                self.usageLimitPeriod = value
            }
        }
    }
    public var workspaceId: String?

    public var workspaceLimits: [UpdateModelLimitsRequest.WorkspaceLimits]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        if self.workspaceLimits != nil {
            var tmp : [Any] = []
            for k in self.workspaceLimits! {
                tmp.append(k.toMap())
            }
            map["workspaceLimits"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["workspaceLimits"] as? [Any?] {
            var tmp : [UpdateModelLimitsRequest.WorkspaceLimits] = []
            for v in value {
                if v != nil {
                    var model = UpdateModelLimitsRequest.WorkspaceLimits()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.workspaceLimits = tmp
        }
    }
}

public class UpdateModelLimitsShrinkRequest : Tea.TeaModel {
    public var workspaceId: String?

    public var workspaceLimitsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        if self.workspaceLimitsShrink != nil {
            map["workspaceLimits"] = self.workspaceLimitsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["workspaceLimits"] as? String {
            self.workspaceLimitsShrink = value
        }
    }
}

public class UpdateModelLimitsResponseBody : Tea.TeaModel {
    public var code: String?

    public var errorMessage: String?

    public var httpStatusCode: Int32?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class UpdateModelLimitsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateModelLimitsResponseBody?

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
            var model = UpdateModelLimitsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateModelPermissionsRequest : Tea.TeaModel {
    public class Models : Tea.TeaModel {
        public var deploy: Bool?

        public var fineTune: Bool?

        public var inference: Bool?

        public var model: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.deploy != nil {
                map["deploy"] = self.deploy!
            }
            if self.fineTune != nil {
                map["fineTune"] = self.fineTune!
            }
            if self.inference != nil {
                map["inference"] = self.inference!
            }
            if self.model != nil {
                map["model"] = self.model!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["deploy"] as? Bool {
                self.deploy = value
            }
            if let value = dict["fineTune"] as? Bool {
                self.fineTune = value
            }
            if let value = dict["inference"] as? Bool {
                self.inference = value
            }
            if let value = dict["model"] as? String {
                self.model = value
            }
        }
    }
    public var accessAllEntities: String?

    public var models: [UpdateModelPermissionsRequest.Models]?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessAllEntities != nil {
            map["accessAllEntities"] = self.accessAllEntities!
        }
        if self.models != nil {
            var tmp : [Any] = []
            for k in self.models! {
                tmp.append(k.toMap())
            }
            map["models"] = tmp
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accessAllEntities"] as? String {
            self.accessAllEntities = value
        }
        if let value = dict["models"] as? [Any?] {
            var tmp : [UpdateModelPermissionsRequest.Models] = []
            for v in value {
                if v != nil {
                    var model = UpdateModelPermissionsRequest.Models()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.models = tmp
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateModelPermissionsResponseBody : Tea.TeaModel {
    public var code: String?

    public var errorMessage: String?

    public var httpStatusCode: Int64?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["httpStatusCode"] as? Int64 {
            self.httpStatusCode = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class UpdateModelPermissionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateModelPermissionsResponseBody?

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
            var model = UpdateModelPermissionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateOrganizationRequest : Tea.TeaModel {
    public var description_: String?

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
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
    }
}

public class UpdateOrganizationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var description_: String?

        public var gmtCreate: String?

        public var gmtModified: String?

        public var name: String?

        public var namespaceId: String?

        public var orgId: String?

        public var ownerBizAccountId: String?

        public var ownerId: String?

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
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.namespaceId != nil {
                map["NamespaceId"] = self.namespaceId!
            }
            if self.orgId != nil {
                map["OrgId"] = self.orgId!
            }
            if self.ownerBizAccountId != nil {
                map["OwnerBizAccountId"] = self.ownerBizAccountId!
            }
            if self.ownerId != nil {
                map["OwnerId"] = self.ownerId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["NamespaceId"] as? String {
                self.namespaceId = value
            }
            if let value = dict["OrgId"] as? String {
                self.orgId = value
            }
            if let value = dict["OwnerBizAccountId"] as? String {
                self.ownerBizAccountId = value
            }
            if let value = dict["OwnerId"] as? String {
                self.ownerId = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
        }
    }
    public var code: String?

    public var data: UpdateOrganizationResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateOrganizationResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class UpdateOrganizationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateOrganizationResponseBody?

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
            var model = UpdateOrganizationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateOrganizationMemberRequest : Tea.TeaModel {
    public var accountIds: [String]?

    public var newRoleCode: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accountIds != nil {
            map["AccountIds"] = self.accountIds!
        }
        if self.newRoleCode != nil {
            map["NewRoleCode"] = self.newRoleCode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccountIds"] as? [String] {
            self.accountIds = value
        }
        if let value = dict["NewRoleCode"] as? String {
            self.newRoleCode = value
        }
    }
}

public class UpdateOrganizationMemberResponseBody : Tea.TeaModel {
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class UpdateOrganizationMemberResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateOrganizationMemberResponseBody?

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
            var model = UpdateOrganizationMemberResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
