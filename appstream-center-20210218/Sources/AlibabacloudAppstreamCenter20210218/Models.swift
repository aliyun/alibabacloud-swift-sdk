import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class CreateThirdAppAccessTokenRequest : Tea.TeaModel {
    public class Resource : Tea.TeaModel {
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
            if let value = dict["ResourceId"] as? String {
                self.resourceId = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
        }
    }
    public var authorizerId: String?

    public var businessChannel: String?

    public var endUserId: String?

    public var expiration: Int32?

    public var resource: CreateThirdAppAccessTokenRequest.Resource?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resource?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authorizerId != nil {
            map["AuthorizerId"] = self.authorizerId!
        }
        if self.businessChannel != nil {
            map["BusinessChannel"] = self.businessChannel!
        }
        if self.endUserId != nil {
            map["EndUserId"] = self.endUserId!
        }
        if self.expiration != nil {
            map["Expiration"] = self.expiration!
        }
        if self.resource != nil {
            map["Resource"] = self.resource?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AuthorizerId"] as? String {
            self.authorizerId = value
        }
        if let value = dict["BusinessChannel"] as? String {
            self.businessChannel = value
        }
        if let value = dict["EndUserId"] as? String {
            self.endUserId = value
        }
        if let value = dict["Expiration"] as? Int32 {
            self.expiration = value
        }
        if let value = dict["Resource"] as? [String: Any?] {
            var model = CreateThirdAppAccessTokenRequest.Resource()
            model.fromMap(value)
            self.resource = model
        }
    }
}

public class CreateThirdAppAccessTokenShrinkRequest : Tea.TeaModel {
    public var authorizerId: String?

    public var businessChannel: String?

    public var endUserId: String?

    public var expiration: Int32?

    public var resourceShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authorizerId != nil {
            map["AuthorizerId"] = self.authorizerId!
        }
        if self.businessChannel != nil {
            map["BusinessChannel"] = self.businessChannel!
        }
        if self.endUserId != nil {
            map["EndUserId"] = self.endUserId!
        }
        if self.expiration != nil {
            map["Expiration"] = self.expiration!
        }
        if self.resourceShrink != nil {
            map["Resource"] = self.resourceShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AuthorizerId"] as? String {
            self.authorizerId = value
        }
        if let value = dict["BusinessChannel"] as? String {
            self.businessChannel = value
        }
        if let value = dict["EndUserId"] as? String {
            self.endUserId = value
        }
        if let value = dict["Expiration"] as? Int32 {
            self.expiration = value
        }
        if let value = dict["Resource"] as? String {
            self.resourceShrink = value
        }
    }
}

public class CreateThirdAppAccessTokenResponseBody : Tea.TeaModel {
    public var accessToken: String?

    public var expiresAt: Int64?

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
        if self.accessToken != nil {
            map["AccessToken"] = self.accessToken!
        }
        if self.expiresAt != nil {
            map["ExpiresAt"] = self.expiresAt!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessToken"] as? String {
            self.accessToken = value
        }
        if let value = dict["ExpiresAt"] as? Int64 {
            self.expiresAt = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateThirdAppAccessTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateThirdAppAccessTokenResponseBody?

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
            var model = CreateThirdAppAccessTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ExpireLoginTokenRequest : Tea.TeaModel {
    public var endUserId: String?

    public var loginToken: String?

    public var officeSiteId: String?

    public var sessionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.endUserId != nil {
            map["EndUserId"] = self.endUserId!
        }
        if self.loginToken != nil {
            map["LoginToken"] = self.loginToken!
        }
        if self.officeSiteId != nil {
            map["OfficeSiteId"] = self.officeSiteId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndUserId"] as? String {
            self.endUserId = value
        }
        if let value = dict["LoginToken"] as? String {
            self.loginToken = value
        }
        if let value = dict["OfficeSiteId"] as? String {
            self.officeSiteId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
    }
}

public class ExpireLoginTokenResponseBody : Tea.TeaModel {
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

public class ExpireLoginTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ExpireLoginTokenResponseBody?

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
            var model = ExpireLoginTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAuthCodeRequest : Tea.TeaModel {
    public var accountType: String?

    public var adDomain: String?

    public var adPassword: String?

    public var autoCreateUser: Bool?

    public var endUserId: String?

    public var externalUserId: String?

    public var policy: String?

    public var tokenType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accountType != nil {
            map["AccountType"] = self.accountType!
        }
        if self.adDomain != nil {
            map["AdDomain"] = self.adDomain!
        }
        if self.adPassword != nil {
            map["AdPassword"] = self.adPassword!
        }
        if self.autoCreateUser != nil {
            map["AutoCreateUser"] = self.autoCreateUser!
        }
        if self.endUserId != nil {
            map["EndUserId"] = self.endUserId!
        }
        if self.externalUserId != nil {
            map["ExternalUserId"] = self.externalUserId!
        }
        if self.policy != nil {
            map["Policy"] = self.policy!
        }
        if self.tokenType != nil {
            map["TokenType"] = self.tokenType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccountType"] as? String {
            self.accountType = value
        }
        if let value = dict["AdDomain"] as? String {
            self.adDomain = value
        }
        if let value = dict["AdPassword"] as? String {
            self.adPassword = value
        }
        if let value = dict["AutoCreateUser"] as? Bool {
            self.autoCreateUser = value
        }
        if let value = dict["EndUserId"] as? String {
            self.endUserId = value
        }
        if let value = dict["ExternalUserId"] as? String {
            self.externalUserId = value
        }
        if let value = dict["Policy"] as? String {
            self.policy = value
        }
        if let value = dict["TokenType"] as? String {
            self.tokenType = value
        }
    }
}

public class GetAuthCodeResponseBody : Tea.TeaModel {
    public class AuthModel : Tea.TeaModel {
        public var authCode: String?

        public var endUserId: String?

        public var expireTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.authCode != nil {
                map["AuthCode"] = self.authCode!
            }
            if self.endUserId != nil {
                map["EndUserId"] = self.endUserId!
            }
            if self.expireTime != nil {
                map["ExpireTime"] = self.expireTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AuthCode"] as? String {
                self.authCode = value
            }
            if let value = dict["EndUserId"] as? String {
                self.endUserId = value
            }
            if let value = dict["ExpireTime"] as? String {
                self.expireTime = value
            }
        }
    }
    public var authModel: GetAuthCodeResponseBody.AuthModel?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.authModel?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authModel != nil {
            map["AuthModel"] = self.authModel?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AuthModel"] as? [String: Any?] {
            var model = GetAuthCodeResponseBody.AuthModel()
            model.fromMap(value)
            self.authModel = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetAuthCodeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAuthCodeResponseBody?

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
            var model = GetAuthCodeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetLatestThirdAppAccessTokenRequest : Tea.TeaModel {
    public class Resource : Tea.TeaModel {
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
            if let value = dict["ResourceId"] as? String {
                self.resourceId = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
        }
    }
    public var authorizerId: String?

    public var businessChannel: String?

    public var endUserId: String?

    public var resource: GetLatestThirdAppAccessTokenRequest.Resource?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resource?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authorizerId != nil {
            map["AuthorizerId"] = self.authorizerId!
        }
        if self.businessChannel != nil {
            map["BusinessChannel"] = self.businessChannel!
        }
        if self.endUserId != nil {
            map["EndUserId"] = self.endUserId!
        }
        if self.resource != nil {
            map["Resource"] = self.resource?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AuthorizerId"] as? String {
            self.authorizerId = value
        }
        if let value = dict["BusinessChannel"] as? String {
            self.businessChannel = value
        }
        if let value = dict["EndUserId"] as? String {
            self.endUserId = value
        }
        if let value = dict["Resource"] as? [String: Any?] {
            var model = GetLatestThirdAppAccessTokenRequest.Resource()
            model.fromMap(value)
            self.resource = model
        }
    }
}

public class GetLatestThirdAppAccessTokenShrinkRequest : Tea.TeaModel {
    public var authorizerId: String?

    public var businessChannel: String?

    public var endUserId: String?

    public var resourceShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authorizerId != nil {
            map["AuthorizerId"] = self.authorizerId!
        }
        if self.businessChannel != nil {
            map["BusinessChannel"] = self.businessChannel!
        }
        if self.endUserId != nil {
            map["EndUserId"] = self.endUserId!
        }
        if self.resourceShrink != nil {
            map["Resource"] = self.resourceShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AuthorizerId"] as? String {
            self.authorizerId = value
        }
        if let value = dict["BusinessChannel"] as? String {
            self.businessChannel = value
        }
        if let value = dict["EndUserId"] as? String {
            self.endUserId = value
        }
        if let value = dict["Resource"] as? String {
            self.resourceShrink = value
        }
    }
}

public class GetLatestThirdAppAccessTokenResponseBody : Tea.TeaModel {
    public var accessToken: String?

    public var expiresAt: Int64?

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
        if self.accessToken != nil {
            map["AccessToken"] = self.accessToken!
        }
        if self.expiresAt != nil {
            map["ExpiresAt"] = self.expiresAt!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessToken"] as? String {
            self.accessToken = value
        }
        if let value = dict["ExpiresAt"] as? Int64 {
            self.expiresAt = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetLatestThirdAppAccessTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetLatestThirdAppAccessTokenResponseBody?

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
            var model = GetLatestThirdAppAccessTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetStsTokenRequest : Tea.TeaModel {
    public var endUserId: String?

    public var expiration: Int64?

    public var externalId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.endUserId != nil {
            map["EndUserId"] = self.endUserId!
        }
        if self.expiration != nil {
            map["Expiration"] = self.expiration!
        }
        if self.externalId != nil {
            map["ExternalId"] = self.externalId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndUserId"] as? String {
            self.endUserId = value
        }
        if let value = dict["Expiration"] as? Int64 {
            self.expiration = value
        }
        if let value = dict["ExternalId"] as? String {
            self.externalId = value
        }
    }
}

public class GetStsTokenResponseBody : Tea.TeaModel {
    public class StsTokenModel : Tea.TeaModel {
        public var aliUid: Int64?

        public var sessionId: String?

        public var stsToken: String?

        public var tenantId: Int64?

        public override init() {
            super.init()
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
            if self.sessionId != nil {
                map["SessionId"] = self.sessionId!
            }
            if self.stsToken != nil {
                map["StsToken"] = self.stsToken!
            }
            if self.tenantId != nil {
                map["TenantId"] = self.tenantId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AliUid"] as? Int64 {
                self.aliUid = value
            }
            if let value = dict["SessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["StsToken"] as? String {
                self.stsToken = value
            }
            if let value = dict["TenantId"] as? Int64 {
                self.tenantId = value
            }
        }
    }
    public var requestId: String?

    public var stsTokenModel: GetStsTokenResponseBody.StsTokenModel?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.stsTokenModel?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.stsTokenModel != nil {
            map["StsTokenModel"] = self.stsTokenModel?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["StsTokenModel"] as? [String: Any?] {
            var model = GetStsTokenResponseBody.StsTokenModel()
            model.fromMap(value)
            self.stsTokenModel = model
        }
    }
}

public class GetStsTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetStsTokenResponseBody?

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
            var model = GetStsTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
