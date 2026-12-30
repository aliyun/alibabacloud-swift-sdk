import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AddUserToOrganizationalUnitsHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class AddUserToOrganizationalUnitsRequest : Tea.TeaModel {
    public var organizationalUnitIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.organizationalUnitIds != nil {
            map["organizationalUnitIds"] = self.organizationalUnitIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["organizationalUnitIds"] as? [String] {
            self.organizationalUnitIds = value
        }
    }
}

public class AddUserToOrganizationalUnitsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class AddUsersToGroupHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class AddUsersToGroupRequest : Tea.TeaModel {
    public var userIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userIds != nil {
            map["userIds"] = self.userIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userIds"] as? [String] {
            self.userIds = value
        }
    }
}

public class AddUsersToGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class CreateGroupHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class CreateGroupRequest : Tea.TeaModel {
    public var groupExternalId: String?

    public var groupName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.groupExternalId != nil {
            map["groupExternalId"] = self.groupExternalId!
        }
        if self.groupName != nil {
            map["groupName"] = self.groupName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["groupExternalId"] as? String {
            self.groupExternalId = value
        }
        if let value = dict["groupName"] as? String {
            self.groupName = value
        }
    }
}

public class CreateGroupResponseBody : Tea.TeaModel {
    public var groupId: String?

    public override init() {
        super.init()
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
            map["groupId"] = self.groupId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["groupId"] as? String {
            self.groupId = value
        }
    }
}

public class CreateGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateGroupResponseBody?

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
            var model = CreateGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateOrganizationalUnitHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class CreateOrganizationalUnitRequest : Tea.TeaModel {
    public var description_: String?

    public var organizationalUnitExternalId: String?

    public var organizationalUnitName: String?

    public var parentId: String?

    public override init() {
        super.init()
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
            map["description"] = self.description_!
        }
        if self.organizationalUnitExternalId != nil {
            map["organizationalUnitExternalId"] = self.organizationalUnitExternalId!
        }
        if self.organizationalUnitName != nil {
            map["organizationalUnitName"] = self.organizationalUnitName!
        }
        if self.parentId != nil {
            map["parentId"] = self.parentId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["organizationalUnitExternalId"] as? String {
            self.organizationalUnitExternalId = value
        }
        if let value = dict["organizationalUnitName"] as? String {
            self.organizationalUnitName = value
        }
        if let value = dict["parentId"] as? String {
            self.parentId = value
        }
    }
}

public class CreateOrganizationalUnitResponseBody : Tea.TeaModel {
    public var organizationalUnitId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.organizationalUnitId != nil {
            map["organizationalUnitId"] = self.organizationalUnitId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["organizationalUnitId"] as? String {
            self.organizationalUnitId = value
        }
    }
}

public class CreateOrganizationalUnitResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateOrganizationalUnitResponseBody?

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
            var model = CreateOrganizationalUnitResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateUserHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class CreateUserRequest : Tea.TeaModel {
    public class CustomFields : Tea.TeaModel {
        public var fieldName: String?

        public var fieldValue: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.fieldName != nil {
                map["fieldName"] = self.fieldName!
            }
            if self.fieldValue != nil {
                map["fieldValue"] = self.fieldValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["fieldName"] as? String {
                self.fieldName = value
            }
            if let value = dict["fieldValue"] as? String {
                self.fieldValue = value
            }
        }
    }
    public class PasswordInitializationConfig : Tea.TeaModel {
        public var passwordForcedUpdateStatus: String?

        public var passwordInitializationPolicyPriority: String?

        public var passwordInitializationType: String?

        public var userNotificationChannels: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.passwordForcedUpdateStatus != nil {
                map["passwordForcedUpdateStatus"] = self.passwordForcedUpdateStatus!
            }
            if self.passwordInitializationPolicyPriority != nil {
                map["passwordInitializationPolicyPriority"] = self.passwordInitializationPolicyPriority!
            }
            if self.passwordInitializationType != nil {
                map["passwordInitializationType"] = self.passwordInitializationType!
            }
            if self.userNotificationChannels != nil {
                map["userNotificationChannels"] = self.userNotificationChannels!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["passwordForcedUpdateStatus"] as? String {
                self.passwordForcedUpdateStatus = value
            }
            if let value = dict["passwordInitializationPolicyPriority"] as? String {
                self.passwordInitializationPolicyPriority = value
            }
            if let value = dict["passwordInitializationType"] as? String {
                self.passwordInitializationType = value
            }
            if let value = dict["userNotificationChannels"] as? [String] {
                self.userNotificationChannels = value
            }
        }
    }
    public var customFields: [CreateUserRequest.CustomFields]?

    public var description_: String?

    public var displayName: String?

    public var email: String?

    public var emailVerified: Bool?

    public var password: String?

    public var passwordInitializationConfig: CreateUserRequest.PasswordInitializationConfig?

    public var phoneNumber: String?

    public var phoneNumberVerified: Bool?

    public var phoneRegion: String?

    public var primaryOrganizationalUnitId: String?

    public var userExternalId: String?

    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.passwordInitializationConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customFields != nil {
            var tmp : [Any] = []
            for k in self.customFields! {
                tmp.append(k.toMap())
            }
            map["customFields"] = tmp
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.email != nil {
            map["email"] = self.email!
        }
        if self.emailVerified != nil {
            map["emailVerified"] = self.emailVerified!
        }
        if self.password != nil {
            map["password"] = self.password!
        }
        if self.passwordInitializationConfig != nil {
            map["passwordInitializationConfig"] = self.passwordInitializationConfig?.toMap()
        }
        if self.phoneNumber != nil {
            map["phoneNumber"] = self.phoneNumber!
        }
        if self.phoneNumberVerified != nil {
            map["phoneNumberVerified"] = self.phoneNumberVerified!
        }
        if self.phoneRegion != nil {
            map["phoneRegion"] = self.phoneRegion!
        }
        if self.primaryOrganizationalUnitId != nil {
            map["primaryOrganizationalUnitId"] = self.primaryOrganizationalUnitId!
        }
        if self.userExternalId != nil {
            map["userExternalId"] = self.userExternalId!
        }
        if self.username != nil {
            map["username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["customFields"] as? [Any?] {
            var tmp : [CreateUserRequest.CustomFields] = []
            for v in value {
                if v != nil {
                    var model = CreateUserRequest.CustomFields()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.customFields = tmp
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["email"] as? String {
            self.email = value
        }
        if let value = dict["emailVerified"] as? Bool {
            self.emailVerified = value
        }
        if let value = dict["password"] as? String {
            self.password = value
        }
        if let value = dict["passwordInitializationConfig"] as? [String: Any?] {
            var model = CreateUserRequest.PasswordInitializationConfig()
            model.fromMap(value)
            self.passwordInitializationConfig = model
        }
        if let value = dict["phoneNumber"] as? String {
            self.phoneNumber = value
        }
        if let value = dict["phoneNumberVerified"] as? Bool {
            self.phoneNumberVerified = value
        }
        if let value = dict["phoneRegion"] as? String {
            self.phoneRegion = value
        }
        if let value = dict["primaryOrganizationalUnitId"] as? String {
            self.primaryOrganizationalUnitId = value
        }
        if let value = dict["userExternalId"] as? String {
            self.userExternalId = value
        }
        if let value = dict["username"] as? String {
            self.username = value
        }
    }
}

public class CreateUserResponseBody : Tea.TeaModel {
    public var userId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
    }
}

public class CreateUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateUserResponseBody?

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
            var model = CreateUserResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateUserExclusiveCredentialHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class CreateUserExclusiveCredentialRequest : Tea.TeaModel {
    public class CredentialContent : Tea.TeaModel {
        public class ApiKeyContent : Tea.TeaModel {
            public var apiKey: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.apiKey != nil {
                    map["apiKey"] = self.apiKey!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["apiKey"] as? String {
                    self.apiKey = value
                }
            }
        }
        public var apiKeyContent: CreateUserExclusiveCredentialRequest.CredentialContent.ApiKeyContent?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.apiKeyContent?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiKeyContent != nil {
                map["apiKeyContent"] = self.apiKeyContent?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["apiKeyContent"] as? [String: Any?] {
                var model = CreateUserExclusiveCredentialRequest.CredentialContent.ApiKeyContent()
                model.fromMap(value)
                self.apiKeyContent = model
            }
        }
    }
    public var credentialContent: CreateUserExclusiveCredentialRequest.CredentialContent?

    public var credentialExternalId: String?

    public var credentialIdentifier: String?

    public var credentialName: String?

    public var credentialScenarioLabel: String?

    public var credentialType: String?

    public var description_: String?

    public var returnCiphertext: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.credentialContent?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.credentialContent != nil {
            map["credentialContent"] = self.credentialContent?.toMap()
        }
        if self.credentialExternalId != nil {
            map["credentialExternalId"] = self.credentialExternalId!
        }
        if self.credentialIdentifier != nil {
            map["credentialIdentifier"] = self.credentialIdentifier!
        }
        if self.credentialName != nil {
            map["credentialName"] = self.credentialName!
        }
        if self.credentialScenarioLabel != nil {
            map["credentialScenarioLabel"] = self.credentialScenarioLabel!
        }
        if self.credentialType != nil {
            map["credentialType"] = self.credentialType!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.returnCiphertext != nil {
            map["returnCiphertext"] = self.returnCiphertext!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["credentialContent"] as? [String: Any?] {
            var model = CreateUserExclusiveCredentialRequest.CredentialContent()
            model.fromMap(value)
            self.credentialContent = model
        }
        if let value = dict["credentialExternalId"] as? String {
            self.credentialExternalId = value
        }
        if let value = dict["credentialIdentifier"] as? String {
            self.credentialIdentifier = value
        }
        if let value = dict["credentialName"] as? String {
            self.credentialName = value
        }
        if let value = dict["credentialScenarioLabel"] as? String {
            self.credentialScenarioLabel = value
        }
        if let value = dict["credentialType"] as? String {
            self.credentialType = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["returnCiphertext"] as? Bool {
            self.returnCiphertext = value
        }
    }
}

public class CreateUserExclusiveCredentialResponseBody : Tea.TeaModel {
    public var credentialCiphertext: String?

    public var credentialId: String?

    public var credentialIdentifier: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.credentialCiphertext != nil {
            map["credentialCiphertext"] = self.credentialCiphertext!
        }
        if self.credentialId != nil {
            map["credentialId"] = self.credentialId!
        }
        if self.credentialIdentifier != nil {
            map["credentialIdentifier"] = self.credentialIdentifier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["credentialCiphertext"] as? String {
            self.credentialCiphertext = value
        }
        if let value = dict["credentialId"] as? String {
            self.credentialId = value
        }
        if let value = dict["credentialIdentifier"] as? String {
            self.credentialIdentifier = value
        }
    }
}

public class CreateUserExclusiveCredentialResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateUserExclusiveCredentialResponseBody?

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
            var model = CreateUserExclusiveCredentialResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteGroupHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class DeleteGroupRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class DeleteOrganizationalUnitHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class DeleteOrganizationalUnitRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteOrganizationalUnitResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class DeleteUserHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class DeleteUserRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class DisableUserHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class DisableUserRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DisableUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class EnableUserHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class EnableUserRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class EnableUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class FetchOAuthAuthenticationTokenHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class FetchOAuthAuthenticationTokenRequest : Tea.TeaModel {
    public var credentialProviderIdentifier: String?

    public var customParameters: [String: String]?

    public var forceAuthentication: Bool?

    public var scope: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.credentialProviderIdentifier != nil {
            map["credentialProviderIdentifier"] = self.credentialProviderIdentifier!
        }
        if self.customParameters != nil {
            map["customParameters"] = self.customParameters!
        }
        if self.forceAuthentication != nil {
            map["forceAuthentication"] = self.forceAuthentication!
        }
        if self.scope != nil {
            map["scope"] = self.scope!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["credentialProviderIdentifier"] as? String {
            self.credentialProviderIdentifier = value
        }
        if let value = dict["customParameters"] as? [String: String] {
            self.customParameters = value
        }
        if let value = dict["forceAuthentication"] as? Bool {
            self.forceAuthentication = value
        }
        if let value = dict["scope"] as? String {
            self.scope = value
        }
    }
}

public class FetchOAuthAuthenticationTokenResponseBody : Tea.TeaModel {
    public class OauthAccessTokenContent : Tea.TeaModel {
        public var accessTokenValue: String?

        public var scope: String?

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
            if self.accessTokenValue != nil {
                map["accessTokenValue"] = self.accessTokenValue!
            }
            if self.scope != nil {
                map["scope"] = self.scope!
            }
            if self.tokenType != nil {
                map["tokenType"] = self.tokenType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessTokenValue"] as? String {
                self.accessTokenValue = value
            }
            if let value = dict["scope"] as? String {
                self.scope = value
            }
            if let value = dict["tokenType"] as? String {
                self.tokenType = value
            }
        }
    }
    public class OauthAuthorizationSession : Tea.TeaModel {
        public var authorizationUrl: String?

        public var sessionId: String?

        public var sessionStatus: String?

        public var sessionUri: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.authorizationUrl != nil {
                map["authorizationUrl"] = self.authorizationUrl!
            }
            if self.sessionId != nil {
                map["sessionId"] = self.sessionId!
            }
            if self.sessionStatus != nil {
                map["sessionStatus"] = self.sessionStatus!
            }
            if self.sessionUri != nil {
                map["sessionUri"] = self.sessionUri!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["authorizationUrl"] as? String {
                self.authorizationUrl = value
            }
            if let value = dict["sessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["sessionStatus"] as? String {
                self.sessionStatus = value
            }
            if let value = dict["sessionUri"] as? String {
                self.sessionUri = value
            }
        }
    }
    public var authenticationTokenId: String?

    public var authenticationTokenType: String?

    public var consumerId: String?

    public var consumerType: String?

    public var createTime: Int64?

    public var creatorId: String?

    public var creatorType: String?

    public var credentialProviderId: String?

    public var expirationTime: Int64?

    public var instanceId: String?

    public var oauthAccessTokenContent: FetchOAuthAuthenticationTokenResponseBody.OauthAccessTokenContent?

    public var oauthAuthorizationSession: FetchOAuthAuthenticationTokenResponseBody.OauthAuthorizationSession?

    public var revoked: Bool?

    public var updateTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.oauthAccessTokenContent?.validate()
        try self.oauthAuthorizationSession?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authenticationTokenId != nil {
            map["authenticationTokenId"] = self.authenticationTokenId!
        }
        if self.authenticationTokenType != nil {
            map["authenticationTokenType"] = self.authenticationTokenType!
        }
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        if self.consumerType != nil {
            map["consumerType"] = self.consumerType!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.creatorId != nil {
            map["creatorId"] = self.creatorId!
        }
        if self.creatorType != nil {
            map["creatorType"] = self.creatorType!
        }
        if self.credentialProviderId != nil {
            map["credentialProviderId"] = self.credentialProviderId!
        }
        if self.expirationTime != nil {
            map["expirationTime"] = self.expirationTime!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.oauthAccessTokenContent != nil {
            map["oauthAccessTokenContent"] = self.oauthAccessTokenContent?.toMap()
        }
        if self.oauthAuthorizationSession != nil {
            map["oauthAuthorizationSession"] = self.oauthAuthorizationSession?.toMap()
        }
        if self.revoked != nil {
            map["revoked"] = self.revoked!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authenticationTokenId"] as? String {
            self.authenticationTokenId = value
        }
        if let value = dict["authenticationTokenType"] as? String {
            self.authenticationTokenType = value
        }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["consumerType"] as? String {
            self.consumerType = value
        }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["creatorId"] as? String {
            self.creatorId = value
        }
        if let value = dict["creatorType"] as? String {
            self.creatorType = value
        }
        if let value = dict["credentialProviderId"] as? String {
            self.credentialProviderId = value
        }
        if let value = dict["expirationTime"] as? Int64 {
            self.expirationTime = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["oauthAccessTokenContent"] as? [String: Any?] {
            var model = FetchOAuthAuthenticationTokenResponseBody.OauthAccessTokenContent()
            model.fromMap(value)
            self.oauthAccessTokenContent = model
        }
        if let value = dict["oauthAuthorizationSession"] as? [String: Any?] {
            var model = FetchOAuthAuthenticationTokenResponseBody.OauthAuthorizationSession()
            model.fromMap(value)
            self.oauthAuthorizationSession = model
        }
        if let value = dict["revoked"] as? Bool {
            self.revoked = value
        }
        if let value = dict["updateTime"] as? Int64 {
            self.updateTime = value
        }
    }
}

public class FetchOAuthAuthenticationTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: FetchOAuthAuthenticationTokenResponseBody?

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
            var model = FetchOAuthAuthenticationTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GenerateDeviceCodeRequest : Tea.TeaModel {
    public var scope: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.scope != nil {
            map["scope"] = self.scope!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["scope"] as? String {
            self.scope = value
        }
    }
}

public class GenerateDeviceCodeResponseBody : Tea.TeaModel {
    public var deviceCode: String?

    public var expiresAt: Int64?

    public var expiresIn: Int64?

    public var interval: Int64?

    public var userCode: String?

    public var verificationUri: String?

    public var verificationUriComplete: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.deviceCode != nil {
            map["device_code"] = self.deviceCode!
        }
        if self.expiresAt != nil {
            map["expires_at"] = self.expiresAt!
        }
        if self.expiresIn != nil {
            map["expires_in"] = self.expiresIn!
        }
        if self.interval != nil {
            map["interval"] = self.interval!
        }
        if self.userCode != nil {
            map["user_code"] = self.userCode!
        }
        if self.verificationUri != nil {
            map["verification_uri"] = self.verificationUri!
        }
        if self.verificationUriComplete != nil {
            map["verification_uri_complete"] = self.verificationUriComplete!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["device_code"] as? String {
            self.deviceCode = value
        }
        if let value = dict["expires_at"] as? Int64 {
            self.expiresAt = value
        }
        if let value = dict["expires_in"] as? Int64 {
            self.expiresIn = value
        }
        if let value = dict["interval"] as? Int64 {
            self.interval = value
        }
        if let value = dict["user_code"] as? String {
            self.userCode = value
        }
        if let value = dict["verification_uri"] as? String {
            self.verificationUri = value
        }
        if let value = dict["verification_uri_complete"] as? String {
            self.verificationUriComplete = value
        }
    }
}

public class GenerateDeviceCodeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GenerateDeviceCodeResponseBody?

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
            var model = GenerateDeviceCodeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GenerateJwtAuthenticationTokenHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GenerateJwtAuthenticationTokenRequest : Tea.TeaModel {
    public var audiences: [String]?

    public var credentialProviderIdentifier: String?

    public var customClaims: [String: Any]?

    public var expiration: Int32?

    public var includeDerivedShortToken: Bool?

    public var issuer: String?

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
        if self.audiences != nil {
            map["audiences"] = self.audiences!
        }
        if self.credentialProviderIdentifier != nil {
            map["credentialProviderIdentifier"] = self.credentialProviderIdentifier!
        }
        if self.customClaims != nil {
            map["customClaims"] = self.customClaims!
        }
        if self.expiration != nil {
            map["expiration"] = self.expiration!
        }
        if self.includeDerivedShortToken != nil {
            map["includeDerivedShortToken"] = self.includeDerivedShortToken!
        }
        if self.issuer != nil {
            map["issuer"] = self.issuer!
        }
        if self.subject != nil {
            map["subject"] = self.subject!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["audiences"] as? [String] {
            self.audiences = value
        }
        if let value = dict["credentialProviderIdentifier"] as? String {
            self.credentialProviderIdentifier = value
        }
        if let value = dict["customClaims"] as? [String: Any] {
            self.customClaims = value
        }
        if let value = dict["expiration"] as? Int32 {
            self.expiration = value
        }
        if let value = dict["includeDerivedShortToken"] as? Bool {
            self.includeDerivedShortToken = value
        }
        if let value = dict["issuer"] as? String {
            self.issuer = value
        }
        if let value = dict["subject"] as? String {
            self.subject = value
        }
    }
}

public class GenerateJwtAuthenticationTokenResponseBody : Tea.TeaModel {
    public class JwtContent : Tea.TeaModel {
        public var derivedShortToken: String?

        public var jwtValue: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.derivedShortToken != nil {
                map["derivedShortToken"] = self.derivedShortToken!
            }
            if self.jwtValue != nil {
                map["jwtValue"] = self.jwtValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["derivedShortToken"] as? String {
                self.derivedShortToken = value
            }
            if let value = dict["jwtValue"] as? String {
                self.jwtValue = value
            }
        }
    }
    public var authenticationTokenId: String?

    public var authenticationTokenType: String?

    public var consumerId: String?

    public var consumerType: String?

    public var createTime: Int64?

    public var creatorId: String?

    public var creatorType: String?

    public var credentialProviderId: String?

    public var expirationTime: Int64?

    public var instanceId: String?

    public var jwtContent: GenerateJwtAuthenticationTokenResponseBody.JwtContent?

    public var revoked: Bool?

    public var updateTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.jwtContent?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authenticationTokenId != nil {
            map["authenticationTokenId"] = self.authenticationTokenId!
        }
        if self.authenticationTokenType != nil {
            map["authenticationTokenType"] = self.authenticationTokenType!
        }
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        if self.consumerType != nil {
            map["consumerType"] = self.consumerType!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.creatorId != nil {
            map["creatorId"] = self.creatorId!
        }
        if self.creatorType != nil {
            map["creatorType"] = self.creatorType!
        }
        if self.credentialProviderId != nil {
            map["credentialProviderId"] = self.credentialProviderId!
        }
        if self.expirationTime != nil {
            map["expirationTime"] = self.expirationTime!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.jwtContent != nil {
            map["jwtContent"] = self.jwtContent?.toMap()
        }
        if self.revoked != nil {
            map["revoked"] = self.revoked!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authenticationTokenId"] as? String {
            self.authenticationTokenId = value
        }
        if let value = dict["authenticationTokenType"] as? String {
            self.authenticationTokenType = value
        }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["consumerType"] as? String {
            self.consumerType = value
        }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["creatorId"] as? String {
            self.creatorId = value
        }
        if let value = dict["creatorType"] as? String {
            self.creatorType = value
        }
        if let value = dict["credentialProviderId"] as? String {
            self.credentialProviderId = value
        }
        if let value = dict["expirationTime"] as? Int64 {
            self.expirationTime = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["jwtContent"] as? [String: Any?] {
            var model = GenerateJwtAuthenticationTokenResponseBody.JwtContent()
            model.fromMap(value)
            self.jwtContent = model
        }
        if let value = dict["revoked"] as? Bool {
            self.revoked = value
        }
        if let value = dict["updateTime"] as? Int64 {
            self.updateTime = value
        }
    }
}

public class GenerateJwtAuthenticationTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GenerateJwtAuthenticationTokenResponseBody?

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
            var model = GenerateJwtAuthenticationTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GenerateTokenRequest : Tea.TeaModel {
    public var clientId: String?

    public var clientSecret: String?

    public var code: String?

    public var codeVerifier: String?

    public var deviceCode: String?

    public var exclusiveTag: String?

    public var grantType: String?

    public var password: String?

    public var redirectUri: String?

    public var refreshToken: String?

    public var scope: String?

    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clientId != nil {
            map["client_id"] = self.clientId!
        }
        if self.clientSecret != nil {
            map["client_secret"] = self.clientSecret!
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.codeVerifier != nil {
            map["code_verifier"] = self.codeVerifier!
        }
        if self.deviceCode != nil {
            map["device_code"] = self.deviceCode!
        }
        if self.exclusiveTag != nil {
            map["exclusive_tag"] = self.exclusiveTag!
        }
        if self.grantType != nil {
            map["grant_type"] = self.grantType!
        }
        if self.password != nil {
            map["password"] = self.password!
        }
        if self.redirectUri != nil {
            map["redirect_uri"] = self.redirectUri!
        }
        if self.refreshToken != nil {
            map["refresh_token"] = self.refreshToken!
        }
        if self.scope != nil {
            map["scope"] = self.scope!
        }
        if self.username != nil {
            map["username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["client_id"] as? String {
            self.clientId = value
        }
        if let value = dict["client_secret"] as? String {
            self.clientSecret = value
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["code_verifier"] as? String {
            self.codeVerifier = value
        }
        if let value = dict["device_code"] as? String {
            self.deviceCode = value
        }
        if let value = dict["exclusive_tag"] as? String {
            self.exclusiveTag = value
        }
        if let value = dict["grant_type"] as? String {
            self.grantType = value
        }
        if let value = dict["password"] as? String {
            self.password = value
        }
        if let value = dict["redirect_uri"] as? String {
            self.redirectUri = value
        }
        if let value = dict["refresh_token"] as? String {
            self.refreshToken = value
        }
        if let value = dict["scope"] as? String {
            self.scope = value
        }
        if let value = dict["username"] as? String {
            self.username = value
        }
    }
}

public class GenerateTokenResponseBody : Tea.TeaModel {
    public var accessToken: String?

    public var expiresAt: Int64?

    public var expiresIn: Int64?

    public var idToken: String?

    public var refreshToken: String?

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
        if self.accessToken != nil {
            map["access_token"] = self.accessToken!
        }
        if self.expiresAt != nil {
            map["expires_at"] = self.expiresAt!
        }
        if self.expiresIn != nil {
            map["expires_in"] = self.expiresIn!
        }
        if self.idToken != nil {
            map["id_token"] = self.idToken!
        }
        if self.refreshToken != nil {
            map["refresh_token"] = self.refreshToken!
        }
        if self.tokenType != nil {
            map["token_type"] = self.tokenType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["access_token"] as? String {
            self.accessToken = value
        }
        if let value = dict["expires_at"] as? Int64 {
            self.expiresAt = value
        }
        if let value = dict["expires_in"] as? Int64 {
            self.expiresIn = value
        }
        if let value = dict["id_token"] as? String {
            self.idToken = value
        }
        if let value = dict["refresh_token"] as? String {
            self.refreshToken = value
        }
        if let value = dict["token_type"] as? String {
            self.tokenType = value
        }
    }
}

public class GenerateTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GenerateTokenResponseBody?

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
            var model = GenerateTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GenerateTokenByAuthorizationServerRequest : Tea.TeaModel {
    public var applicationFederatedCredentialName: String?

    public var clientAssertion: String?

    public var clientAssertionType: String?

    public var clientId: String?

    public var clientSecret: String?

    public var clientX509: String?

    public var clientX509Chain: String?

    public var code: String?

    public var codeVerifier: String?

    public var deviceCode: String?

    public var grantType: String?

    public var password: String?

    public var redirectUri: String?

    public var refreshToken: String?

    public var scope: String?

    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.applicationFederatedCredentialName != nil {
            map["application_federated_credential_name"] = self.applicationFederatedCredentialName!
        }
        if self.clientAssertion != nil {
            map["client_assertion"] = self.clientAssertion!
        }
        if self.clientAssertionType != nil {
            map["client_assertion_type"] = self.clientAssertionType!
        }
        if self.clientId != nil {
            map["client_id"] = self.clientId!
        }
        if self.clientSecret != nil {
            map["client_secret"] = self.clientSecret!
        }
        if self.clientX509 != nil {
            map["client_x509"] = self.clientX509!
        }
        if self.clientX509Chain != nil {
            map["client_x509_chain"] = self.clientX509Chain!
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.codeVerifier != nil {
            map["code_verifier"] = self.codeVerifier!
        }
        if self.deviceCode != nil {
            map["device_code"] = self.deviceCode!
        }
        if self.grantType != nil {
            map["grant_type"] = self.grantType!
        }
        if self.password != nil {
            map["password"] = self.password!
        }
        if self.redirectUri != nil {
            map["redirect_uri"] = self.redirectUri!
        }
        if self.refreshToken != nil {
            map["refresh_token"] = self.refreshToken!
        }
        if self.scope != nil {
            map["scope"] = self.scope!
        }
        if self.username != nil {
            map["username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["application_federated_credential_name"] as? String {
            self.applicationFederatedCredentialName = value
        }
        if let value = dict["client_assertion"] as? String {
            self.clientAssertion = value
        }
        if let value = dict["client_assertion_type"] as? String {
            self.clientAssertionType = value
        }
        if let value = dict["client_id"] as? String {
            self.clientId = value
        }
        if let value = dict["client_secret"] as? String {
            self.clientSecret = value
        }
        if let value = dict["client_x509"] as? String {
            self.clientX509 = value
        }
        if let value = dict["client_x509_chain"] as? String {
            self.clientX509Chain = value
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["code_verifier"] as? String {
            self.codeVerifier = value
        }
        if let value = dict["device_code"] as? String {
            self.deviceCode = value
        }
        if let value = dict["grant_type"] as? String {
            self.grantType = value
        }
        if let value = dict["password"] as? String {
            self.password = value
        }
        if let value = dict["redirect_uri"] as? String {
            self.redirectUri = value
        }
        if let value = dict["refresh_token"] as? String {
            self.refreshToken = value
        }
        if let value = dict["scope"] as? String {
            self.scope = value
        }
        if let value = dict["username"] as? String {
            self.username = value
        }
    }
}

public class GenerateTokenByAuthorizationServerResponseBody : Tea.TeaModel {
    public var accessToken: String?

    public var expiresAt: Int64?

    public var expiresIn: Int64?

    public var idToken: String?

    public var refreshToken: String?

    public var scope: String?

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
        if self.accessToken != nil {
            map["access_token"] = self.accessToken!
        }
        if self.expiresAt != nil {
            map["expires_at"] = self.expiresAt!
        }
        if self.expiresIn != nil {
            map["expires_in"] = self.expiresIn!
        }
        if self.idToken != nil {
            map["id_token"] = self.idToken!
        }
        if self.refreshToken != nil {
            map["refresh_token"] = self.refreshToken!
        }
        if self.scope != nil {
            map["scope"] = self.scope!
        }
        if self.tokenType != nil {
            map["token_type"] = self.tokenType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["access_token"] as? String {
            self.accessToken = value
        }
        if let value = dict["expires_at"] as? Int64 {
            self.expiresAt = value
        }
        if let value = dict["expires_in"] as? Int64 {
            self.expiresIn = value
        }
        if let value = dict["id_token"] as? String {
            self.idToken = value
        }
        if let value = dict["refresh_token"] as? String {
            self.refreshToken = value
        }
        if let value = dict["scope"] as? String {
            self.scope = value
        }
        if let value = dict["token_type"] as? String {
            self.tokenType = value
        }
    }
}

public class GenerateTokenByAuthorizationServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GenerateTokenByAuthorizationServerResponseBody?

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
            var model = GenerateTokenByAuthorizationServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetApplicationProvisioningScopeHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetApplicationProvisioningScopeRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetApplicationProvisioningScopeResponseBody : Tea.TeaModel {
    public var groupIds: [String]?

    public var organizationalUnitIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.groupIds != nil {
            map["groupIds"] = self.groupIds!
        }
        if self.organizationalUnitIds != nil {
            map["organizationalUnitIds"] = self.organizationalUnitIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["groupIds"] as? [String] {
            self.groupIds = value
        }
        if let value = dict["organizationalUnitIds"] as? [String] {
            self.organizationalUnitIds = value
        }
    }
}

public class GetApplicationProvisioningScopeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetApplicationProvisioningScopeResponseBody?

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
            var model = GetApplicationProvisioningScopeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetGroupHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetGroupRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetGroupResponseBody : Tea.TeaModel {
    public var createTime: Int64?

    public var description_: String?

    public var groupExternalId: String?

    public var groupId: String?

    public var groupName: String?

    public var groupSourceId: String?

    public var groupSourceType: String?

    public var instanceId: String?

    public var updateTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.groupExternalId != nil {
            map["groupExternalId"] = self.groupExternalId!
        }
        if self.groupId != nil {
            map["groupId"] = self.groupId!
        }
        if self.groupName != nil {
            map["groupName"] = self.groupName!
        }
        if self.groupSourceId != nil {
            map["groupSourceId"] = self.groupSourceId!
        }
        if self.groupSourceType != nil {
            map["groupSourceType"] = self.groupSourceType!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["groupExternalId"] as? String {
            self.groupExternalId = value
        }
        if let value = dict["groupId"] as? String {
            self.groupId = value
        }
        if let value = dict["groupName"] as? String {
            self.groupName = value
        }
        if let value = dict["groupSourceId"] as? String {
            self.groupSourceId = value
        }
        if let value = dict["groupSourceType"] as? String {
            self.groupSourceType = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["updateTime"] as? Int64 {
            self.updateTime = value
        }
    }
}

public class GetGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetGroupResponseBody?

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
            var model = GetGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetOAuthAuthorizationSessionHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetOAuthAuthorizationSessionRequest : Tea.TeaModel {
    public var sessionUri: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.sessionUri != nil {
            map["sessionUri"] = self.sessionUri!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["sessionUri"] as? String {
            self.sessionUri = value
        }
    }
}

public class GetOAuthAuthorizationSessionResponseBody : Tea.TeaModel {
    public var authenticationTokenId: String?

    public var authorizationUrl: String?

    public var consumerId: String?

    public var consumerType: String?

    public var creatorId: String?

    public var creatorType: String?

    public var credentialProviderIdentifier: String?

    public var errorCode: String?

    public var errorDescription: String?

    public var expirationTime: Int64?

    public var instanceId: String?

    public var sessionId: String?

    public var sessionStatus: String?

    public var sessionUri: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authenticationTokenId != nil {
            map["authenticationTokenId"] = self.authenticationTokenId!
        }
        if self.authorizationUrl != nil {
            map["authorizationUrl"] = self.authorizationUrl!
        }
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        if self.consumerType != nil {
            map["consumerType"] = self.consumerType!
        }
        if self.creatorId != nil {
            map["creatorId"] = self.creatorId!
        }
        if self.creatorType != nil {
            map["creatorType"] = self.creatorType!
        }
        if self.credentialProviderIdentifier != nil {
            map["credentialProviderIdentifier"] = self.credentialProviderIdentifier!
        }
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
        }
        if self.errorDescription != nil {
            map["errorDescription"] = self.errorDescription!
        }
        if self.expirationTime != nil {
            map["expirationTime"] = self.expirationTime!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.sessionId != nil {
            map["sessionId"] = self.sessionId!
        }
        if self.sessionStatus != nil {
            map["sessionStatus"] = self.sessionStatus!
        }
        if self.sessionUri != nil {
            map["sessionUri"] = self.sessionUri!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authenticationTokenId"] as? String {
            self.authenticationTokenId = value
        }
        if let value = dict["authorizationUrl"] as? String {
            self.authorizationUrl = value
        }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["consumerType"] as? String {
            self.consumerType = value
        }
        if let value = dict["creatorId"] as? String {
            self.creatorId = value
        }
        if let value = dict["creatorType"] as? String {
            self.creatorType = value
        }
        if let value = dict["credentialProviderIdentifier"] as? String {
            self.credentialProviderIdentifier = value
        }
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["errorDescription"] as? String {
            self.errorDescription = value
        }
        if let value = dict["expirationTime"] as? Int64 {
            self.expirationTime = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["sessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["sessionStatus"] as? String {
            self.sessionStatus = value
        }
        if let value = dict["sessionUri"] as? String {
            self.sessionUri = value
        }
    }
}

public class GetOAuthAuthorizationSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetOAuthAuthorizationSessionResponseBody?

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
            var model = GetOAuthAuthorizationSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetOrganizationalUnitHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetOrganizationalUnitRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetOrganizationalUnitResponseBody : Tea.TeaModel {
    public var createTime: Int64?

    public var description_: String?

    public var instanceId: String?

    public var organizationalUnitExternalId: String?

    public var organizationalUnitId: String?

    public var organizationalUnitName: String?

    public var organizationalUnitSourceId: String?

    public var organizationalUnitSourceType: String?

    public var parentId: String?

    public var updateTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.organizationalUnitExternalId != nil {
            map["organizationalUnitExternalId"] = self.organizationalUnitExternalId!
        }
        if self.organizationalUnitId != nil {
            map["organizationalUnitId"] = self.organizationalUnitId!
        }
        if self.organizationalUnitName != nil {
            map["organizationalUnitName"] = self.organizationalUnitName!
        }
        if self.organizationalUnitSourceId != nil {
            map["organizationalUnitSourceId"] = self.organizationalUnitSourceId!
        }
        if self.organizationalUnitSourceType != nil {
            map["organizationalUnitSourceType"] = self.organizationalUnitSourceType!
        }
        if self.parentId != nil {
            map["parentId"] = self.parentId!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["organizationalUnitExternalId"] as? String {
            self.organizationalUnitExternalId = value
        }
        if let value = dict["organizationalUnitId"] as? String {
            self.organizationalUnitId = value
        }
        if let value = dict["organizationalUnitName"] as? String {
            self.organizationalUnitName = value
        }
        if let value = dict["organizationalUnitSourceId"] as? String {
            self.organizationalUnitSourceId = value
        }
        if let value = dict["organizationalUnitSourceType"] as? String {
            self.organizationalUnitSourceType = value
        }
        if let value = dict["parentId"] as? String {
            self.parentId = value
        }
        if let value = dict["updateTime"] as? Int64 {
            self.updateTime = value
        }
    }
}

public class GetOrganizationalUnitResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetOrganizationalUnitResponseBody?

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
            var model = GetOrganizationalUnitResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetOrganizationalUnitIdByExternalIdHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetOrganizationalUnitIdByExternalIdRequest : Tea.TeaModel {
    public var organizationalUnitExternalId: String?

    public var organizationalUnitSourceId: String?

    public var organizationalUnitSourceType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.organizationalUnitExternalId != nil {
            map["organizationalUnitExternalId"] = self.organizationalUnitExternalId!
        }
        if self.organizationalUnitSourceId != nil {
            map["organizationalUnitSourceId"] = self.organizationalUnitSourceId!
        }
        if self.organizationalUnitSourceType != nil {
            map["organizationalUnitSourceType"] = self.organizationalUnitSourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["organizationalUnitExternalId"] as? String {
            self.organizationalUnitExternalId = value
        }
        if let value = dict["organizationalUnitSourceId"] as? String {
            self.organizationalUnitSourceId = value
        }
        if let value = dict["organizationalUnitSourceType"] as? String {
            self.organizationalUnitSourceType = value
        }
    }
}

public class GetOrganizationalUnitIdByExternalIdResponseBody : Tea.TeaModel {
    public var organizationalUnitId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.organizationalUnitId != nil {
            map["organizationalUnitId"] = self.organizationalUnitId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["organizationalUnitId"] as? String {
            self.organizationalUnitId = value
        }
    }
}

public class GetOrganizationalUnitIdByExternalIdResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetOrganizationalUnitIdByExternalIdResponseBody?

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
            var model = GetOrganizationalUnitIdByExternalIdResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetUserHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetUserRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetUserResponseBody : Tea.TeaModel {
    public class CustomFields : Tea.TeaModel {
        public var fieldName: String?

        public var fieldValue: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.fieldName != nil {
                map["fieldName"] = self.fieldName!
            }
            if self.fieldValue != nil {
                map["fieldValue"] = self.fieldValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["fieldName"] as? String {
                self.fieldName = value
            }
            if let value = dict["fieldValue"] as? String {
                self.fieldValue = value
            }
        }
    }
    public class Groups : Tea.TeaModel {
        public var description_: String?

        public var groupId: String?

        public var groupName: String?

        public override init() {
            super.init()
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
                map["description"] = self.description_!
            }
            if self.groupId != nil {
                map["groupId"] = self.groupId!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["groupId"] as? String {
                self.groupId = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
        }
    }
    public class OrganizationalUnits : Tea.TeaModel {
        public var organizationalUnitId: String?

        public var organizationalUnitName: String?

        public var primary: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.organizationalUnitId != nil {
                map["organizationalUnitId"] = self.organizationalUnitId!
            }
            if self.organizationalUnitName != nil {
                map["organizationalUnitName"] = self.organizationalUnitName!
            }
            if self.primary != nil {
                map["primary"] = self.primary!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["organizationalUnitId"] as? String {
                self.organizationalUnitId = value
            }
            if let value = dict["organizationalUnitName"] as? String {
                self.organizationalUnitName = value
            }
            if let value = dict["primary"] as? Bool {
                self.primary = value
            }
        }
    }
    public var accountExpireTime: Int64?

    public var createTime: Int64?

    public var customFields: [GetUserResponseBody.CustomFields]?

    public var description_: String?

    public var displayName: String?

    public var email: String?

    public var emailVerified: Bool?

    public var groups: [GetUserResponseBody.Groups]?

    public var instanceId: String?

    public var lockExpireTime: Int64?

    public var organizationalUnits: [GetUserResponseBody.OrganizationalUnits]?

    public var passwordSet: Bool?

    public var phoneNumber: String?

    public var phoneNumberVerified: Bool?

    public var phoneRegion: String?

    public var primaryOrganizationalUnitId: String?

    public var registerTime: Int64?

    public var status: String?

    public var updateTime: Int64?

    public var userExternalId: String?

    public var userId: String?

    public var userSourceId: String?

    public var userSourceType: String?

    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accountExpireTime != nil {
            map["accountExpireTime"] = self.accountExpireTime!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.customFields != nil {
            var tmp : [Any] = []
            for k in self.customFields! {
                tmp.append(k.toMap())
            }
            map["customFields"] = tmp
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.email != nil {
            map["email"] = self.email!
        }
        if self.emailVerified != nil {
            map["emailVerified"] = self.emailVerified!
        }
        if self.groups != nil {
            var tmp : [Any] = []
            for k in self.groups! {
                tmp.append(k.toMap())
            }
            map["groups"] = tmp
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.lockExpireTime != nil {
            map["lockExpireTime"] = self.lockExpireTime!
        }
        if self.organizationalUnits != nil {
            var tmp : [Any] = []
            for k in self.organizationalUnits! {
                tmp.append(k.toMap())
            }
            map["organizationalUnits"] = tmp
        }
        if self.passwordSet != nil {
            map["passwordSet"] = self.passwordSet!
        }
        if self.phoneNumber != nil {
            map["phoneNumber"] = self.phoneNumber!
        }
        if self.phoneNumberVerified != nil {
            map["phoneNumberVerified"] = self.phoneNumberVerified!
        }
        if self.phoneRegion != nil {
            map["phoneRegion"] = self.phoneRegion!
        }
        if self.primaryOrganizationalUnitId != nil {
            map["primaryOrganizationalUnitId"] = self.primaryOrganizationalUnitId!
        }
        if self.registerTime != nil {
            map["registerTime"] = self.registerTime!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        if self.userExternalId != nil {
            map["userExternalId"] = self.userExternalId!
        }
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        if self.userSourceId != nil {
            map["userSourceId"] = self.userSourceId!
        }
        if self.userSourceType != nil {
            map["userSourceType"] = self.userSourceType!
        }
        if self.username != nil {
            map["username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accountExpireTime"] as? Int64 {
            self.accountExpireTime = value
        }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["customFields"] as? [Any?] {
            var tmp : [GetUserResponseBody.CustomFields] = []
            for v in value {
                if v != nil {
                    var model = GetUserResponseBody.CustomFields()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.customFields = tmp
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["email"] as? String {
            self.email = value
        }
        if let value = dict["emailVerified"] as? Bool {
            self.emailVerified = value
        }
        if let value = dict["groups"] as? [Any?] {
            var tmp : [GetUserResponseBody.Groups] = []
            for v in value {
                if v != nil {
                    var model = GetUserResponseBody.Groups()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.groups = tmp
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["lockExpireTime"] as? Int64 {
            self.lockExpireTime = value
        }
        if let value = dict["organizationalUnits"] as? [Any?] {
            var tmp : [GetUserResponseBody.OrganizationalUnits] = []
            for v in value {
                if v != nil {
                    var model = GetUserResponseBody.OrganizationalUnits()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.organizationalUnits = tmp
        }
        if let value = dict["passwordSet"] as? Bool {
            self.passwordSet = value
        }
        if let value = dict["phoneNumber"] as? String {
            self.phoneNumber = value
        }
        if let value = dict["phoneNumberVerified"] as? Bool {
            self.phoneNumberVerified = value
        }
        if let value = dict["phoneRegion"] as? String {
            self.phoneRegion = value
        }
        if let value = dict["primaryOrganizationalUnitId"] as? String {
            self.primaryOrganizationalUnitId = value
        }
        if let value = dict["registerTime"] as? Int64 {
            self.registerTime = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updateTime"] as? Int64 {
            self.updateTime = value
        }
        if let value = dict["userExternalId"] as? String {
            self.userExternalId = value
        }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
        if let value = dict["userSourceId"] as? String {
            self.userSourceId = value
        }
        if let value = dict["userSourceType"] as? String {
            self.userSourceType = value
        }
        if let value = dict["username"] as? String {
            self.username = value
        }
    }
}

public class GetUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetUserResponseBody?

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
            var model = GetUserResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetUserIdByEmailHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetUserIdByEmailRequest : Tea.TeaModel {
    public var email: String?

    public override init() {
        super.init()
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
            map["email"] = self.email!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["email"] as? String {
            self.email = value
        }
    }
}

public class GetUserIdByEmailResponseBody : Tea.TeaModel {
    public var userId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
    }
}

public class GetUserIdByEmailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetUserIdByEmailResponseBody?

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
            var model = GetUserIdByEmailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetUserIdByPhoneNumberHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetUserIdByPhoneNumberRequest : Tea.TeaModel {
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
            map["phoneNumber"] = self.phoneNumber!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["phoneNumber"] as? String {
            self.phoneNumber = value
        }
    }
}

public class GetUserIdByPhoneNumberResponseBody : Tea.TeaModel {
    public var userId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
    }
}

public class GetUserIdByPhoneNumberResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetUserIdByPhoneNumberResponseBody?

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
            var model = GetUserIdByPhoneNumberResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetUserIdByUserExternalIdHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetUserIdByUserExternalIdRequest : Tea.TeaModel {
    public var userExternalId: String?

    public var userSourceId: String?

    public var userSourceType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userExternalId != nil {
            map["userExternalId"] = self.userExternalId!
        }
        if self.userSourceId != nil {
            map["userSourceId"] = self.userSourceId!
        }
        if self.userSourceType != nil {
            map["userSourceType"] = self.userSourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userExternalId"] as? String {
            self.userExternalId = value
        }
        if let value = dict["userSourceId"] as? String {
            self.userSourceId = value
        }
        if let value = dict["userSourceType"] as? String {
            self.userSourceType = value
        }
    }
}

public class GetUserIdByUserExternalIdResponseBody : Tea.TeaModel {
    public var userId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
    }
}

public class GetUserIdByUserExternalIdResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetUserIdByUserExternalIdResponseBody?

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
            var model = GetUserIdByUserExternalIdResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetUserIdByUsernameHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetUserIdByUsernameRequest : Tea.TeaModel {
    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.username != nil {
            map["username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["username"] as? String {
            self.username = value
        }
    }
}

public class GetUserIdByUsernameResponseBody : Tea.TeaModel {
    public var userId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
    }
}

public class GetUserIdByUsernameResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetUserIdByUsernameResponseBody?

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
            var model = GetUserIdByUsernameResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetUserInfoHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class GetUserInfoRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetUserInfoResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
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
            map["body"] = self.body!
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
        if let value = dict["body"] as? [String: Any] {
            self.body = value
        }
    }
}

public class ListAssumableCloudAccountRolesHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ListAssumableCloudAccountRolesRequest : Tea.TeaModel {
    public var includePermissionTemplateRoles: Bool?

    public var maxResults: Int64?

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
        if self.includePermissionTemplateRoles != nil {
            map["includePermissionTemplateRoles"] = self.includePermissionTemplateRoles!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["includePermissionTemplateRoles"] as? Bool {
            self.includePermissionTemplateRoles = value
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListAssumableCloudAccountRolesResponseBody : Tea.TeaModel {
    public class Entities : Tea.TeaModel {
        public var cloudAccountDescription: String?

        public var cloudAccountId: String?

        public var cloudAccountName: String?

        public var cloudAccountRoleDescription: String?

        public var cloudAccountRoleExternalId: String?

        public var cloudAccountRoleId: String?

        public var cloudAccountRoleName: String?

        public var cloudAccountVendorType: String?

        public var cloudPermissionTemplateDescription: String?

        public var cloudPermissionTemplateId: String?

        public var cloudPermissionTemplateName: String?

        public var createdByPermissionTemplate: Bool?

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
            if self.cloudAccountDescription != nil {
                map["cloudAccountDescription"] = self.cloudAccountDescription!
            }
            if self.cloudAccountId != nil {
                map["cloudAccountId"] = self.cloudAccountId!
            }
            if self.cloudAccountName != nil {
                map["cloudAccountName"] = self.cloudAccountName!
            }
            if self.cloudAccountRoleDescription != nil {
                map["cloudAccountRoleDescription"] = self.cloudAccountRoleDescription!
            }
            if self.cloudAccountRoleExternalId != nil {
                map["cloudAccountRoleExternalId"] = self.cloudAccountRoleExternalId!
            }
            if self.cloudAccountRoleId != nil {
                map["cloudAccountRoleId"] = self.cloudAccountRoleId!
            }
            if self.cloudAccountRoleName != nil {
                map["cloudAccountRoleName"] = self.cloudAccountRoleName!
            }
            if self.cloudAccountVendorType != nil {
                map["cloudAccountVendorType"] = self.cloudAccountVendorType!
            }
            if self.cloudPermissionTemplateDescription != nil {
                map["cloudPermissionTemplateDescription"] = self.cloudPermissionTemplateDescription!
            }
            if self.cloudPermissionTemplateId != nil {
                map["cloudPermissionTemplateId"] = self.cloudPermissionTemplateId!
            }
            if self.cloudPermissionTemplateName != nil {
                map["cloudPermissionTemplateName"] = self.cloudPermissionTemplateName!
            }
            if self.createdByPermissionTemplate != nil {
                map["createdByPermissionTemplate"] = self.createdByPermissionTemplate!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cloudAccountDescription"] as? String {
                self.cloudAccountDescription = value
            }
            if let value = dict["cloudAccountId"] as? String {
                self.cloudAccountId = value
            }
            if let value = dict["cloudAccountName"] as? String {
                self.cloudAccountName = value
            }
            if let value = dict["cloudAccountRoleDescription"] as? String {
                self.cloudAccountRoleDescription = value
            }
            if let value = dict["cloudAccountRoleExternalId"] as? String {
                self.cloudAccountRoleExternalId = value
            }
            if let value = dict["cloudAccountRoleId"] as? String {
                self.cloudAccountRoleId = value
            }
            if let value = dict["cloudAccountRoleName"] as? String {
                self.cloudAccountRoleName = value
            }
            if let value = dict["cloudAccountVendorType"] as? String {
                self.cloudAccountVendorType = value
            }
            if let value = dict["cloudPermissionTemplateDescription"] as? String {
                self.cloudPermissionTemplateDescription = value
            }
            if let value = dict["cloudPermissionTemplateId"] as? String {
                self.cloudPermissionTemplateId = value
            }
            if let value = dict["cloudPermissionTemplateName"] as? String {
                self.cloudPermissionTemplateName = value
            }
            if let value = dict["createdByPermissionTemplate"] as? Bool {
                self.createdByPermissionTemplate = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
        }
    }
    public var entities: [ListAssumableCloudAccountRolesResponseBody.Entities]?

    public var maxResults: Int64?

    public var nextToken: String?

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
        if self.entities != nil {
            var tmp : [Any] = []
            for k in self.entities! {
                tmp.append(k.toMap())
            }
            map["entities"] = tmp
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["entities"] as? [Any?] {
            var tmp : [ListAssumableCloudAccountRolesResponseBody.Entities] = []
            for v in value {
                if v != nil {
                    var model = ListAssumableCloudAccountRolesResponseBody.Entities()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.entities = tmp
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListAssumableCloudAccountRolesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAssumableCloudAccountRolesResponseBody?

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
            var model = ListAssumableCloudAccountRolesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAuthenticationTokensHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ListAuthenticationTokensRequest : Tea.TeaModel {
    public var consumerId: String?

    public var credentialProviderIdentifier: String?

    public var expired: Bool?

    public var maxResults: Int64?

    public var nextToken: String?

    public var revoked: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        if self.credentialProviderIdentifier != nil {
            map["credentialProviderIdentifier"] = self.credentialProviderIdentifier!
        }
        if self.expired != nil {
            map["expired"] = self.expired!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.revoked != nil {
            map["revoked"] = self.revoked!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["credentialProviderIdentifier"] as? String {
            self.credentialProviderIdentifier = value
        }
        if let value = dict["expired"] as? Bool {
            self.expired = value
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["revoked"] as? Bool {
            self.revoked = value
        }
    }
}

public class ListAuthenticationTokensResponseBody : Tea.TeaModel {
    public class Entities : Tea.TeaModel {
        public var authenticationTokenId: String?

        public var authenticationTokenType: String?

        public var consumerId: String?

        public var consumerType: String?

        public var createTime: Int64?

        public var creatorId: String?

        public var creatorType: String?

        public var credentialProviderId: String?

        public var expirationTime: Int64?

        public var instanceId: String?

        public var revoked: Bool?

        public var updateTime: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.authenticationTokenId != nil {
                map["authenticationTokenId"] = self.authenticationTokenId!
            }
            if self.authenticationTokenType != nil {
                map["authenticationTokenType"] = self.authenticationTokenType!
            }
            if self.consumerId != nil {
                map["consumerId"] = self.consumerId!
            }
            if self.consumerType != nil {
                map["consumerType"] = self.consumerType!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.creatorId != nil {
                map["creatorId"] = self.creatorId!
            }
            if self.creatorType != nil {
                map["creatorType"] = self.creatorType!
            }
            if self.credentialProviderId != nil {
                map["credentialProviderId"] = self.credentialProviderId!
            }
            if self.expirationTime != nil {
                map["expirationTime"] = self.expirationTime!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.revoked != nil {
                map["revoked"] = self.revoked!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["authenticationTokenId"] as? String {
                self.authenticationTokenId = value
            }
            if let value = dict["authenticationTokenType"] as? String {
                self.authenticationTokenType = value
            }
            if let value = dict["consumerId"] as? String {
                self.consumerId = value
            }
            if let value = dict["consumerType"] as? String {
                self.consumerType = value
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["creatorId"] as? String {
                self.creatorId = value
            }
            if let value = dict["creatorType"] as? String {
                self.creatorType = value
            }
            if let value = dict["credentialProviderId"] as? String {
                self.credentialProviderId = value
            }
            if let value = dict["expirationTime"] as? Int64 {
                self.expirationTime = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["revoked"] as? Bool {
                self.revoked = value
            }
            if let value = dict["updateTime"] as? Int64 {
                self.updateTime = value
            }
        }
    }
    public var entities: [ListAuthenticationTokensResponseBody.Entities]?

    public var maxResults: Int64?

    public var nextToken: String?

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
        if self.entities != nil {
            var tmp : [Any] = []
            for k in self.entities! {
                tmp.append(k.toMap())
            }
            map["entities"] = tmp
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["entities"] as? [Any?] {
            var tmp : [ListAuthenticationTokensResponseBody.Entities] = []
            for v in value {
                if v != nil {
                    var model = ListAuthenticationTokensResponseBody.Entities()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.entities = tmp
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListAuthenticationTokensResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAuthenticationTokensResponseBody?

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
            var model = ListAuthenticationTokensResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListGroupsHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ListGroupsRequest : Tea.TeaModel {
    public var groupNameStartWith: String?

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
        if self.groupNameStartWith != nil {
            map["groupNameStartWith"] = self.groupNameStartWith!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["groupNameStartWith"] as? String {
            self.groupNameStartWith = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListGroupsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var createTime: Int64?

        public var description_: String?

        public var groupExternalId: String?

        public var groupId: String?

        public var groupName: String?

        public var groupSourceId: String?

        public var groupSourceType: String?

        public var instanceId: String?

        public var updateTime: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.groupExternalId != nil {
                map["groupExternalId"] = self.groupExternalId!
            }
            if self.groupId != nil {
                map["groupId"] = self.groupId!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            if self.groupSourceId != nil {
                map["groupSourceId"] = self.groupSourceId!
            }
            if self.groupSourceType != nil {
                map["groupSourceType"] = self.groupSourceType!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["groupExternalId"] as? String {
                self.groupExternalId = value
            }
            if let value = dict["groupId"] as? String {
                self.groupId = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
            if let value = dict["groupSourceId"] as? String {
                self.groupSourceId = value
            }
            if let value = dict["groupSourceType"] as? String {
                self.groupSourceType = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["updateTime"] as? Int64 {
                self.updateTime = value
            }
        }
    }
    public var data: [ListGroupsResponseBody.Data]?

    public var maxResults: Int32?

    public var nextToken: String?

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
            map["data"] = tmp
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [Any?] {
            var tmp : [ListGroupsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListGroupsResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListGroupsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListGroupsResponseBody?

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
            var model = ListGroupsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListGroupsForUserHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ListGroupsForUserRequest : Tea.TeaModel {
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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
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
    }
}

public class ListGroupsForUserResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var groupId: String?

        public var groupMemberRelationSourceId: String?

        public var groupMemberRelationSourceType: String?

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
            if self.groupId != nil {
                map["groupId"] = self.groupId!
            }
            if self.groupMemberRelationSourceId != nil {
                map["groupMemberRelationSourceId"] = self.groupMemberRelationSourceId!
            }
            if self.groupMemberRelationSourceType != nil {
                map["groupMemberRelationSourceType"] = self.groupMemberRelationSourceType!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["groupId"] as? String {
                self.groupId = value
            }
            if let value = dict["groupMemberRelationSourceId"] as? String {
                self.groupMemberRelationSourceId = value
            }
            if let value = dict["groupMemberRelationSourceType"] as? String {
                self.groupMemberRelationSourceType = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
        }
    }
    public var data: [ListGroupsForUserResponseBody.Data]?

    public var maxResults: Int64?

    public var nextToken: String?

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
            map["data"] = tmp
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [Any?] {
            var tmp : [ListGroupsForUserResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListGroupsForUserResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListGroupsForUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListGroupsForUserResponseBody?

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
            var model = ListGroupsForUserResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListOrganizationalUnitParentIdsHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ListOrganizationalUnitParentIdsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ListOrganizationalUnitParentIdsResponseBody : Tea.TeaModel {
    public var parentIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.parentIds != nil {
            map["parentIds"] = self.parentIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["parentIds"] as? [String] {
            self.parentIds = value
        }
    }
}

public class ListOrganizationalUnitParentIdsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListOrganizationalUnitParentIdsResponseBody?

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
            var model = ListOrganizationalUnitParentIdsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListOrganizationalUnitsHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ListOrganizationalUnitsRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var parentId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.pageNumber != nil {
            map["pageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.parentId != nil {
            map["parentId"] = self.parentId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["pageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["parentId"] as? String {
            self.parentId = value
        }
    }
}

public class ListOrganizationalUnitsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var createTime: Int64?

        public var description_: String?

        public var instanceId: String?

        public var organizationalUnitExternalId: String?

        public var organizationalUnitId: String?

        public var organizationalUnitName: String?

        public var organizationalUnitSourceId: String?

        public var organizationalUnitSourceType: String?

        public var parentId: String?

        public var updateTime: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.organizationalUnitExternalId != nil {
                map["organizationalUnitExternalId"] = self.organizationalUnitExternalId!
            }
            if self.organizationalUnitId != nil {
                map["organizationalUnitId"] = self.organizationalUnitId!
            }
            if self.organizationalUnitName != nil {
                map["organizationalUnitName"] = self.organizationalUnitName!
            }
            if self.organizationalUnitSourceId != nil {
                map["organizationalUnitSourceId"] = self.organizationalUnitSourceId!
            }
            if self.organizationalUnitSourceType != nil {
                map["organizationalUnitSourceType"] = self.organizationalUnitSourceType!
            }
            if self.parentId != nil {
                map["parentId"] = self.parentId!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["organizationalUnitExternalId"] as? String {
                self.organizationalUnitExternalId = value
            }
            if let value = dict["organizationalUnitId"] as? String {
                self.organizationalUnitId = value
            }
            if let value = dict["organizationalUnitName"] as? String {
                self.organizationalUnitName = value
            }
            if let value = dict["organizationalUnitSourceId"] as? String {
                self.organizationalUnitSourceId = value
            }
            if let value = dict["organizationalUnitSourceType"] as? String {
                self.organizationalUnitSourceType = value
            }
            if let value = dict["parentId"] as? String {
                self.parentId = value
            }
            if let value = dict["updateTime"] as? Int64 {
                self.updateTime = value
            }
        }
    }
    public var data: [ListOrganizationalUnitsResponseBody.Data]?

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
            map["data"] = tmp
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [Any?] {
            var tmp : [ListOrganizationalUnitsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListOrganizationalUnitsResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListOrganizationalUnitsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListOrganizationalUnitsResponseBody?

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
            var model = ListOrganizationalUnitsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListUsersHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ListUsersRequest : Tea.TeaModel {
    public var organizationalUnitId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.organizationalUnitId != nil {
            map["organizationalUnitId"] = self.organizationalUnitId!
        }
        if self.pageNumber != nil {
            map["pageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["organizationalUnitId"] as? String {
            self.organizationalUnitId = value
        }
        if let value = dict["pageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class ListUsersResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var accountExpireTime: Int64?

        public var createTime: Int64?

        public var description_: String?

        public var displayName: String?

        public var email: String?

        public var emailVerified: Bool?

        public var instanceId: String?

        public var lockExpireTime: Int64?

        public var passwordSet: Bool?

        public var phoneNumber: String?

        public var phoneNumberVerified: Bool?

        public var phoneRegion: String?

        public var registerTime: Int64?

        public var status: String?

        public var updateTime: Int64?

        public var userExternalId: String?

        public var userId: String?

        public var userSourceId: String?

        public var userSourceType: String?

        public var username: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accountExpireTime != nil {
                map["accountExpireTime"] = self.accountExpireTime!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.email != nil {
                map["email"] = self.email!
            }
            if self.emailVerified != nil {
                map["emailVerified"] = self.emailVerified!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.lockExpireTime != nil {
                map["lockExpireTime"] = self.lockExpireTime!
            }
            if self.passwordSet != nil {
                map["passwordSet"] = self.passwordSet!
            }
            if self.phoneNumber != nil {
                map["phoneNumber"] = self.phoneNumber!
            }
            if self.phoneNumberVerified != nil {
                map["phoneNumberVerified"] = self.phoneNumberVerified!
            }
            if self.phoneRegion != nil {
                map["phoneRegion"] = self.phoneRegion!
            }
            if self.registerTime != nil {
                map["registerTime"] = self.registerTime!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            if self.userExternalId != nil {
                map["userExternalId"] = self.userExternalId!
            }
            if self.userId != nil {
                map["userId"] = self.userId!
            }
            if self.userSourceId != nil {
                map["userSourceId"] = self.userSourceId!
            }
            if self.userSourceType != nil {
                map["userSourceType"] = self.userSourceType!
            }
            if self.username != nil {
                map["username"] = self.username!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accountExpireTime"] as? Int64 {
                self.accountExpireTime = value
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["email"] as? String {
                self.email = value
            }
            if let value = dict["emailVerified"] as? Bool {
                self.emailVerified = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["lockExpireTime"] as? Int64 {
                self.lockExpireTime = value
            }
            if let value = dict["passwordSet"] as? Bool {
                self.passwordSet = value
            }
            if let value = dict["phoneNumber"] as? String {
                self.phoneNumber = value
            }
            if let value = dict["phoneNumberVerified"] as? Bool {
                self.phoneNumberVerified = value
            }
            if let value = dict["phoneRegion"] as? String {
                self.phoneRegion = value
            }
            if let value = dict["registerTime"] as? Int64 {
                self.registerTime = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["updateTime"] as? Int64 {
                self.updateTime = value
            }
            if let value = dict["userExternalId"] as? String {
                self.userExternalId = value
            }
            if let value = dict["userId"] as? String {
                self.userId = value
            }
            if let value = dict["userSourceId"] as? String {
                self.userSourceId = value
            }
            if let value = dict["userSourceType"] as? String {
                self.userSourceType = value
            }
            if let value = dict["username"] as? String {
                self.username = value
            }
        }
    }
    public var data: [ListUsersResponseBody.Data]?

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
            map["data"] = tmp
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [Any?] {
            var tmp : [ListUsersResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListUsersResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListUsersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListUsersResponseBody?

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
            var model = ListUsersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListUsersForGroupHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ListUsersForGroupRequest : Tea.TeaModel {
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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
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
    }
}

public class ListUsersForGroupResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var instanceId: String?

        public var userId: String?

        public override init() {
            super.init()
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
            if self.userId != nil {
                map["userId"] = self.userId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["userId"] as? String {
                self.userId = value
            }
        }
    }
    public var data: [ListUsersForGroupResponseBody.Data]?

    public var maxResults: Int32?

    public var nextToken: String?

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
            map["data"] = tmp
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [Any?] {
            var tmp : [ListUsersForGroupResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListUsersForGroupResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListUsersForGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListUsersForGroupResponseBody?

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
            var model = ListUsersForGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ObtainCloudAccountRoleAccessCredentialHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ObtainCloudAccountRoleAccessCredentialRequest : Tea.TeaModel {
    public var cloudAccountRoleExternalId: String?

    public var durationSeconds: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cloudAccountRoleExternalId != nil {
            map["cloudAccountRoleExternalId"] = self.cloudAccountRoleExternalId!
        }
        if self.durationSeconds != nil {
            map["durationSeconds"] = self.durationSeconds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cloudAccountRoleExternalId"] as? String {
            self.cloudAccountRoleExternalId = value
        }
        if let value = dict["durationSeconds"] as? Int32 {
            self.durationSeconds = value
        }
    }
}

public class ObtainCloudAccountRoleAccessCredentialResponseBody : Tea.TeaModel {
    public class CloudAccountRoleAccessCredential : Tea.TeaModel {
        public class AlibabaCloudStsToken : Tea.TeaModel {
            public var accessKeyId: String?

            public var accessKeySecret: String?

            public var expiration: String?

            public var securityToken: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessKeyId != nil {
                    map["accessKeyId"] = self.accessKeyId!
                }
                if self.accessKeySecret != nil {
                    map["accessKeySecret"] = self.accessKeySecret!
                }
                if self.expiration != nil {
                    map["expiration"] = self.expiration!
                }
                if self.securityToken != nil {
                    map["securityToken"] = self.securityToken!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accessKeyId"] as? String {
                    self.accessKeyId = value
                }
                if let value = dict["accessKeySecret"] as? String {
                    self.accessKeySecret = value
                }
                if let value = dict["expiration"] as? String {
                    self.expiration = value
                }
                if let value = dict["securityToken"] as? String {
                    self.securityToken = value
                }
            }
        }
        public class AwsStsToken : Tea.TeaModel {
            public var accessKeyId: String?

            public var expiration: String?

            public var secretAccessKey: String?

            public var sessionToken: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessKeyId != nil {
                    map["accessKeyId"] = self.accessKeyId!
                }
                if self.expiration != nil {
                    map["expiration"] = self.expiration!
                }
                if self.secretAccessKey != nil {
                    map["secretAccessKey"] = self.secretAccessKey!
                }
                if self.sessionToken != nil {
                    map["sessionToken"] = self.sessionToken!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accessKeyId"] as? String {
                    self.accessKeyId = value
                }
                if let value = dict["expiration"] as? String {
                    self.expiration = value
                }
                if let value = dict["secretAccessKey"] as? String {
                    self.secretAccessKey = value
                }
                if let value = dict["sessionToken"] as? String {
                    self.sessionToken = value
                }
            }
        }
        public class TencentCloudStsToken : Tea.TeaModel {
            public var expiration: String?

            public var tmpSecretId: String?

            public var tmpSecretKey: String?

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
                if self.expiration != nil {
                    map["expiration"] = self.expiration!
                }
                if self.tmpSecretId != nil {
                    map["tmpSecretId"] = self.tmpSecretId!
                }
                if self.tmpSecretKey != nil {
                    map["tmpSecretKey"] = self.tmpSecretKey!
                }
                if self.token != nil {
                    map["token"] = self.token!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["expiration"] as? String {
                    self.expiration = value
                }
                if let value = dict["tmpSecretId"] as? String {
                    self.tmpSecretId = value
                }
                if let value = dict["tmpSecretKey"] as? String {
                    self.tmpSecretKey = value
                }
                if let value = dict["token"] as? String {
                    self.token = value
                }
            }
        }
        public var accessCredentialExpiresAt: Int64?

        public var alibabaCloudStsToken: ObtainCloudAccountRoleAccessCredentialResponseBody.CloudAccountRoleAccessCredential.AlibabaCloudStsToken?

        public var awsStsToken: ObtainCloudAccountRoleAccessCredentialResponseBody.CloudAccountRoleAccessCredential.AwsStsToken?

        public var tencentCloudStsToken: ObtainCloudAccountRoleAccessCredentialResponseBody.CloudAccountRoleAccessCredential.TencentCloudStsToken?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.alibabaCloudStsToken?.validate()
            try self.awsStsToken?.validate()
            try self.tencentCloudStsToken?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessCredentialExpiresAt != nil {
                map["accessCredentialExpiresAt"] = self.accessCredentialExpiresAt!
            }
            if self.alibabaCloudStsToken != nil {
                map["alibabaCloudStsToken"] = self.alibabaCloudStsToken?.toMap()
            }
            if self.awsStsToken != nil {
                map["awsStsToken"] = self.awsStsToken?.toMap()
            }
            if self.tencentCloudStsToken != nil {
                map["tencentCloudStsToken"] = self.tencentCloudStsToken?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessCredentialExpiresAt"] as? Int64 {
                self.accessCredentialExpiresAt = value
            }
            if let value = dict["alibabaCloudStsToken"] as? [String: Any?] {
                var model = ObtainCloudAccountRoleAccessCredentialResponseBody.CloudAccountRoleAccessCredential.AlibabaCloudStsToken()
                model.fromMap(value)
                self.alibabaCloudStsToken = model
            }
            if let value = dict["awsStsToken"] as? [String: Any?] {
                var model = ObtainCloudAccountRoleAccessCredentialResponseBody.CloudAccountRoleAccessCredential.AwsStsToken()
                model.fromMap(value)
                self.awsStsToken = model
            }
            if let value = dict["tencentCloudStsToken"] as? [String: Any?] {
                var model = ObtainCloudAccountRoleAccessCredentialResponseBody.CloudAccountRoleAccessCredential.TencentCloudStsToken()
                model.fromMap(value)
                self.tencentCloudStsToken = model
            }
        }
    }
    public var cloudAccountId: String?

    public var cloudAccountRoleAccessCredential: ObtainCloudAccountRoleAccessCredentialResponseBody.CloudAccountRoleAccessCredential?

    public var cloudAccountRoleExternalId: String?

    public var cloudAccountRoleId: String?

    public var cloudAccountRoleName: String?

    public var cloudAccountVendorType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.cloudAccountRoleAccessCredential?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cloudAccountId != nil {
            map["cloudAccountId"] = self.cloudAccountId!
        }
        if self.cloudAccountRoleAccessCredential != nil {
            map["cloudAccountRoleAccessCredential"] = self.cloudAccountRoleAccessCredential?.toMap()
        }
        if self.cloudAccountRoleExternalId != nil {
            map["cloudAccountRoleExternalId"] = self.cloudAccountRoleExternalId!
        }
        if self.cloudAccountRoleId != nil {
            map["cloudAccountRoleId"] = self.cloudAccountRoleId!
        }
        if self.cloudAccountRoleName != nil {
            map["cloudAccountRoleName"] = self.cloudAccountRoleName!
        }
        if self.cloudAccountVendorType != nil {
            map["cloudAccountVendorType"] = self.cloudAccountVendorType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cloudAccountId"] as? String {
            self.cloudAccountId = value
        }
        if let value = dict["cloudAccountRoleAccessCredential"] as? [String: Any?] {
            var model = ObtainCloudAccountRoleAccessCredentialResponseBody.CloudAccountRoleAccessCredential()
            model.fromMap(value)
            self.cloudAccountRoleAccessCredential = model
        }
        if let value = dict["cloudAccountRoleExternalId"] as? String {
            self.cloudAccountRoleExternalId = value
        }
        if let value = dict["cloudAccountRoleId"] as? String {
            self.cloudAccountRoleId = value
        }
        if let value = dict["cloudAccountRoleName"] as? String {
            self.cloudAccountRoleName = value
        }
        if let value = dict["cloudAccountVendorType"] as? String {
            self.cloudAccountVendorType = value
        }
    }
}

public class ObtainCloudAccountRoleAccessCredentialResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ObtainCloudAccountRoleAccessCredentialResponseBody?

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
            var model = ObtainCloudAccountRoleAccessCredentialResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ObtainCredentialHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ObtainCredentialRequest : Tea.TeaModel {
    public var credentialIdentifier: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.credentialIdentifier != nil {
            map["credentialIdentifier"] = self.credentialIdentifier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["credentialIdentifier"] as? String {
            self.credentialIdentifier = value
        }
    }
}

public class ObtainCredentialResponseBody : Tea.TeaModel {
    public class CredentialContent : Tea.TeaModel {
        public class ApiKeyContent : Tea.TeaModel {
            public var apiKey: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.apiKey != nil {
                    map["apiKey"] = self.apiKey!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["apiKey"] as? String {
                    self.apiKey = value
                }
            }
        }
        public class OauthClientContent : Tea.TeaModel {
            public var clientId: String?

            public var clientSecret: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.clientId != nil {
                    map["clientId"] = self.clientId!
                }
                if self.clientSecret != nil {
                    map["clientSecret"] = self.clientSecret!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["clientId"] as? String {
                    self.clientId = value
                }
                if let value = dict["clientSecret"] as? String {
                    self.clientSecret = value
                }
            }
        }
        public var apiKeyContent: ObtainCredentialResponseBody.CredentialContent.ApiKeyContent?

        public var oauthClientContent: ObtainCredentialResponseBody.CredentialContent.OauthClientContent?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.apiKeyContent?.validate()
            try self.oauthClientContent?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiKeyContent != nil {
                map["apiKeyContent"] = self.apiKeyContent?.toMap()
            }
            if self.oauthClientContent != nil {
                map["oauthClientContent"] = self.oauthClientContent?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["apiKeyContent"] as? [String: Any?] {
                var model = ObtainCredentialResponseBody.CredentialContent.ApiKeyContent()
                model.fromMap(value)
                self.apiKeyContent = model
            }
            if let value = dict["oauthClientContent"] as? [String: Any?] {
                var model = ObtainCredentialResponseBody.CredentialContent.OauthClientContent()
                model.fromMap(value)
                self.oauthClientContent = model
            }
        }
    }
    public var createTime: Int64?

    public var credentialContent: ObtainCredentialResponseBody.CredentialContent?

    public var credentialCreationType: String?

    public var credentialExternalId: String?

    public var credentialId: String?

    public var credentialIdentifier: String?

    public var credentialName: String?

    public var credentialScenarioLabel: String?

    public var credentialSharingScope: String?

    public var credentialSubjectId: String?

    public var credentialSubjectType: String?

    public var credentialType: String?

    public var description_: String?

    public var exclusiveUserId: String?

    public var instanceId: String?

    public var status: String?

    public var updateTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.credentialContent?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.credentialContent != nil {
            map["credentialContent"] = self.credentialContent?.toMap()
        }
        if self.credentialCreationType != nil {
            map["credentialCreationType"] = self.credentialCreationType!
        }
        if self.credentialExternalId != nil {
            map["credentialExternalId"] = self.credentialExternalId!
        }
        if self.credentialId != nil {
            map["credentialId"] = self.credentialId!
        }
        if self.credentialIdentifier != nil {
            map["credentialIdentifier"] = self.credentialIdentifier!
        }
        if self.credentialName != nil {
            map["credentialName"] = self.credentialName!
        }
        if self.credentialScenarioLabel != nil {
            map["credentialScenarioLabel"] = self.credentialScenarioLabel!
        }
        if self.credentialSharingScope != nil {
            map["credentialSharingScope"] = self.credentialSharingScope!
        }
        if self.credentialSubjectId != nil {
            map["credentialSubjectId"] = self.credentialSubjectId!
        }
        if self.credentialSubjectType != nil {
            map["credentialSubjectType"] = self.credentialSubjectType!
        }
        if self.credentialType != nil {
            map["credentialType"] = self.credentialType!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.exclusiveUserId != nil {
            map["exclusiveUserId"] = self.exclusiveUserId!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["credentialContent"] as? [String: Any?] {
            var model = ObtainCredentialResponseBody.CredentialContent()
            model.fromMap(value)
            self.credentialContent = model
        }
        if let value = dict["credentialCreationType"] as? String {
            self.credentialCreationType = value
        }
        if let value = dict["credentialExternalId"] as? String {
            self.credentialExternalId = value
        }
        if let value = dict["credentialId"] as? String {
            self.credentialId = value
        }
        if let value = dict["credentialIdentifier"] as? String {
            self.credentialIdentifier = value
        }
        if let value = dict["credentialName"] as? String {
            self.credentialName = value
        }
        if let value = dict["credentialScenarioLabel"] as? String {
            self.credentialScenarioLabel = value
        }
        if let value = dict["credentialSharingScope"] as? String {
            self.credentialSharingScope = value
        }
        if let value = dict["credentialSubjectId"] as? String {
            self.credentialSubjectId = value
        }
        if let value = dict["credentialSubjectType"] as? String {
            self.credentialSubjectType = value
        }
        if let value = dict["credentialType"] as? String {
            self.credentialType = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["exclusiveUserId"] as? String {
            self.exclusiveUserId = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updateTime"] as? Int64 {
            self.updateTime = value
        }
    }
}

public class ObtainCredentialResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ObtainCredentialResponseBody?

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
            var model = ObtainCredentialResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ObtainJwtAuthenticationTokenHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ObtainJwtAuthenticationTokenRequest : Tea.TeaModel {
    public var authenticationTokenId: String?

    public var consumerId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authenticationTokenId != nil {
            map["authenticationTokenId"] = self.authenticationTokenId!
        }
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authenticationTokenId"] as? String {
            self.authenticationTokenId = value
        }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
    }
}

public class ObtainJwtAuthenticationTokenResponseBody : Tea.TeaModel {
    public class JwtContent : Tea.TeaModel {
        public var derivedShortToken: String?

        public var jwtValue: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.derivedShortToken != nil {
                map["derivedShortToken"] = self.derivedShortToken!
            }
            if self.jwtValue != nil {
                map["jwtValue"] = self.jwtValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["derivedShortToken"] as? String {
                self.derivedShortToken = value
            }
            if let value = dict["jwtValue"] as? String {
                self.jwtValue = value
            }
        }
    }
    public var authenticationTokenId: String?

    public var authenticationTokenType: String?

    public var consumerId: String?

    public var consumerType: String?

    public var createTime: Int64?

    public var creatorId: String?

    public var creatorType: String?

    public var credentialProviderId: String?

    public var expirationTime: Int64?

    public var instanceId: String?

    public var jwtContent: ObtainJwtAuthenticationTokenResponseBody.JwtContent?

    public var revoked: Bool?

    public var updateTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.jwtContent?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authenticationTokenId != nil {
            map["authenticationTokenId"] = self.authenticationTokenId!
        }
        if self.authenticationTokenType != nil {
            map["authenticationTokenType"] = self.authenticationTokenType!
        }
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        if self.consumerType != nil {
            map["consumerType"] = self.consumerType!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.creatorId != nil {
            map["creatorId"] = self.creatorId!
        }
        if self.creatorType != nil {
            map["creatorType"] = self.creatorType!
        }
        if self.credentialProviderId != nil {
            map["credentialProviderId"] = self.credentialProviderId!
        }
        if self.expirationTime != nil {
            map["expirationTime"] = self.expirationTime!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.jwtContent != nil {
            map["jwtContent"] = self.jwtContent?.toMap()
        }
        if self.revoked != nil {
            map["revoked"] = self.revoked!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authenticationTokenId"] as? String {
            self.authenticationTokenId = value
        }
        if let value = dict["authenticationTokenType"] as? String {
            self.authenticationTokenType = value
        }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["consumerType"] as? String {
            self.consumerType = value
        }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["creatorId"] as? String {
            self.creatorId = value
        }
        if let value = dict["creatorType"] as? String {
            self.creatorType = value
        }
        if let value = dict["credentialProviderId"] as? String {
            self.credentialProviderId = value
        }
        if let value = dict["expirationTime"] as? Int64 {
            self.expirationTime = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["jwtContent"] as? [String: Any?] {
            var model = ObtainJwtAuthenticationTokenResponseBody.JwtContent()
            model.fromMap(value)
            self.jwtContent = model
        }
        if let value = dict["revoked"] as? Bool {
            self.revoked = value
        }
        if let value = dict["updateTime"] as? Int64 {
            self.updateTime = value
        }
    }
}

public class ObtainJwtAuthenticationTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ObtainJwtAuthenticationTokenResponseBody?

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
            var model = ObtainJwtAuthenticationTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ObtainJwtAuthenticationTokenByDerivedShortTokenRequest : Tea.TeaModel {
    public var derivedShortToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.derivedShortToken != nil {
            map["derivedShortToken"] = self.derivedShortToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["derivedShortToken"] as? String {
            self.derivedShortToken = value
        }
    }
}

public class ObtainJwtAuthenticationTokenByDerivedShortTokenResponseBody : Tea.TeaModel {
    public class JwtContent : Tea.TeaModel {
        public var derivedShortToken: String?

        public var jwtValue: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.derivedShortToken != nil {
                map["derivedShortToken"] = self.derivedShortToken!
            }
            if self.jwtValue != nil {
                map["jwtValue"] = self.jwtValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["derivedShortToken"] as? String {
                self.derivedShortToken = value
            }
            if let value = dict["jwtValue"] as? String {
                self.jwtValue = value
            }
        }
    }
    public var authenticationTokenId: String?

    public var authenticationTokenType: String?

    public var consumerId: String?

    public var consumerType: String?

    public var createTime: Int64?

    public var creatorId: String?

    public var creatorType: String?

    public var credentialProviderId: String?

    public var expirationTime: Int64?

    public var instanceId: String?

    public var jwtContent: ObtainJwtAuthenticationTokenByDerivedShortTokenResponseBody.JwtContent?

    public var revoked: Bool?

    public var updateTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.jwtContent?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authenticationTokenId != nil {
            map["authenticationTokenId"] = self.authenticationTokenId!
        }
        if self.authenticationTokenType != nil {
            map["authenticationTokenType"] = self.authenticationTokenType!
        }
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        if self.consumerType != nil {
            map["consumerType"] = self.consumerType!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.creatorId != nil {
            map["creatorId"] = self.creatorId!
        }
        if self.creatorType != nil {
            map["creatorType"] = self.creatorType!
        }
        if self.credentialProviderId != nil {
            map["credentialProviderId"] = self.credentialProviderId!
        }
        if self.expirationTime != nil {
            map["expirationTime"] = self.expirationTime!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.jwtContent != nil {
            map["jwtContent"] = self.jwtContent?.toMap()
        }
        if self.revoked != nil {
            map["revoked"] = self.revoked!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authenticationTokenId"] as? String {
            self.authenticationTokenId = value
        }
        if let value = dict["authenticationTokenType"] as? String {
            self.authenticationTokenType = value
        }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["consumerType"] as? String {
            self.consumerType = value
        }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["creatorId"] as? String {
            self.creatorId = value
        }
        if let value = dict["creatorType"] as? String {
            self.creatorType = value
        }
        if let value = dict["credentialProviderId"] as? String {
            self.credentialProviderId = value
        }
        if let value = dict["expirationTime"] as? Int64 {
            self.expirationTime = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["jwtContent"] as? [String: Any?] {
            var model = ObtainJwtAuthenticationTokenByDerivedShortTokenResponseBody.JwtContent()
            model.fromMap(value)
            self.jwtContent = model
        }
        if let value = dict["revoked"] as? Bool {
            self.revoked = value
        }
        if let value = dict["updateTime"] as? Int64 {
            self.updateTime = value
        }
    }
}

public class ObtainJwtAuthenticationTokenByDerivedShortTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ObtainJwtAuthenticationTokenByDerivedShortTokenResponseBody?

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
            var model = ObtainJwtAuthenticationTokenByDerivedShortTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PatchGroupHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class PatchGroupRequest : Tea.TeaModel {
    public var groupName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.groupName != nil {
            map["groupName"] = self.groupName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["groupName"] as? String {
            self.groupName = value
        }
    }
}

public class PatchGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class PatchOrganizationalUnitHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class PatchOrganizationalUnitRequest : Tea.TeaModel {
    public var description_: String?

    public var organizationalUnitName: String?

    public override init() {
        super.init()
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
            map["description"] = self.description_!
        }
        if self.organizationalUnitName != nil {
            map["organizationalUnitName"] = self.organizationalUnitName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["organizationalUnitName"] as? String {
            self.organizationalUnitName = value
        }
    }
}

public class PatchOrganizationalUnitResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class PatchOrganizationalUnitParentIdHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class PatchOrganizationalUnitParentIdRequest : Tea.TeaModel {
    public var parentId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.parentId != nil {
            map["parentId"] = self.parentId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["parentId"] as? String {
            self.parentId = value
        }
    }
}

public class PatchOrganizationalUnitParentIdResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class PatchUserHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class PatchUserRequest : Tea.TeaModel {
    public class CustomFields : Tea.TeaModel {
        public var fieldName: String?

        public var fieldValue: String?

        public var operation: String?

        public var operator_: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.fieldName != nil {
                map["fieldName"] = self.fieldName!
            }
            if self.fieldValue != nil {
                map["fieldValue"] = self.fieldValue!
            }
            if self.operation != nil {
                map["operation"] = self.operation!
            }
            if self.operator_ != nil {
                map["operator"] = self.operator_!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["fieldName"] as? String {
                self.fieldName = value
            }
            if let value = dict["fieldValue"] as? String {
                self.fieldValue = value
            }
            if let value = dict["operation"] as? String {
                self.operation = value
            }
            if let value = dict["operator"] as? String {
                self.operator_ = value
            }
        }
    }
    public var customFields: [PatchUserRequest.CustomFields]?

    public var displayName: String?

    public var email: String?

    public var emailVerified: Bool?

    public var phoneNumber: String?

    public var phoneNumberVerified: Bool?

    public var phoneRegion: String?

    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customFields != nil {
            var tmp : [Any] = []
            for k in self.customFields! {
                tmp.append(k.toMap())
            }
            map["customFields"] = tmp
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.email != nil {
            map["email"] = self.email!
        }
        if self.emailVerified != nil {
            map["emailVerified"] = self.emailVerified!
        }
        if self.phoneNumber != nil {
            map["phoneNumber"] = self.phoneNumber!
        }
        if self.phoneNumberVerified != nil {
            map["phoneNumberVerified"] = self.phoneNumberVerified!
        }
        if self.phoneRegion != nil {
            map["phoneRegion"] = self.phoneRegion!
        }
        if self.username != nil {
            map["username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["customFields"] as? [Any?] {
            var tmp : [PatchUserRequest.CustomFields] = []
            for v in value {
                if v != nil {
                    var model = PatchUserRequest.CustomFields()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.customFields = tmp
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["email"] as? String {
            self.email = value
        }
        if let value = dict["emailVerified"] as? Bool {
            self.emailVerified = value
        }
        if let value = dict["phoneNumber"] as? String {
            self.phoneNumber = value
        }
        if let value = dict["phoneNumberVerified"] as? Bool {
            self.phoneNumberVerified = value
        }
        if let value = dict["phoneRegion"] as? String {
            self.phoneRegion = value
        }
        if let value = dict["username"] as? String {
            self.username = value
        }
    }
}

public class PatchUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class ReinstateAuthenticationTokenHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ReinstateAuthenticationTokenRequest : Tea.TeaModel {
    public var token: String?

    public var tokenTypeHint: String?

    public override init() {
        super.init()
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
            map["token"] = self.token!
        }
        if self.tokenTypeHint != nil {
            map["token_type_hint"] = self.tokenTypeHint!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["token_type_hint"] as? String {
            self.tokenTypeHint = value
        }
    }
}

public class ReinstateAuthenticationTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class ReinstateAuthenticationTokenByConsumerHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class ReinstateAuthenticationTokenByConsumerRequest : Tea.TeaModel {
    public var consumerId: String?

    public var credentialProviderIdentifier: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        if self.credentialProviderIdentifier != nil {
            map["credentialProviderIdentifier"] = self.credentialProviderIdentifier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["credentialProviderIdentifier"] as? String {
            self.credentialProviderIdentifier = value
        }
    }
}

public class ReinstateAuthenticationTokenByConsumerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class RemoveUserFromOrganizationalUnitsHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class RemoveUserFromOrganizationalUnitsRequest : Tea.TeaModel {
    public var organizationalUnitIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.organizationalUnitIds != nil {
            map["organizationalUnitIds"] = self.organizationalUnitIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["organizationalUnitIds"] as? [String] {
            self.organizationalUnitIds = value
        }
    }
}

public class RemoveUserFromOrganizationalUnitsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class RemoveUsersFromGroupHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class RemoveUsersFromGroupRequest : Tea.TeaModel {
    public var userIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userIds != nil {
            map["userIds"] = self.userIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userIds"] as? [String] {
            self.userIds = value
        }
    }
}

public class RemoveUsersFromGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class RevokeAuthenticationTokenHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class RevokeAuthenticationTokenRequest : Tea.TeaModel {
    public var token: String?

    public var tokenTypeHint: String?

    public override init() {
        super.init()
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
            map["token"] = self.token!
        }
        if self.tokenTypeHint != nil {
            map["token_type_hint"] = self.tokenTypeHint!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["token_type_hint"] as? String {
            self.tokenTypeHint = value
        }
    }
}

public class RevokeAuthenticationTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class RevokeAuthenticationTokenByConsumerHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class RevokeAuthenticationTokenByConsumerRequest : Tea.TeaModel {
    public var consumerId: String?

    public var credentialProviderIdentifier: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.consumerId != nil {
            map["consumerId"] = self.consumerId!
        }
        if self.credentialProviderIdentifier != nil {
            map["credentialProviderIdentifier"] = self.credentialProviderIdentifier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["credentialProviderIdentifier"] as? String {
            self.credentialProviderIdentifier = value
        }
    }
}

public class RevokeAuthenticationTokenByConsumerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class RevokeTokenRequest : Tea.TeaModel {
    public var clientId: String?

    public var clientSecret: String?

    public var token: String?

    public var tokenTypeHint: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clientId != nil {
            map["client_id"] = self.clientId!
        }
        if self.clientSecret != nil {
            map["client_secret"] = self.clientSecret!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        if self.tokenTypeHint != nil {
            map["token_type_hint"] = self.tokenTypeHint!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["client_id"] as? String {
            self.clientId = value
        }
        if let value = dict["client_secret"] as? String {
            self.clientSecret = value
        }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["token_type_hint"] as? String {
            self.tokenTypeHint = value
        }
    }
}

public class RevokeTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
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
            map["body"] = self.body!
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
        if let value = dict["body"] as? [String: Any] {
            self.body = value
        }
    }
}

public class SetUserPrimaryOrganizationalUnitHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class SetUserPrimaryOrganizationalUnitRequest : Tea.TeaModel {
    public var organizationalUnitId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.organizationalUnitId != nil {
            map["organizationalUnitId"] = self.organizationalUnitId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["organizationalUnitId"] as? String {
            self.organizationalUnitId = value
        }
    }
}

public class SetUserPrimaryOrganizationalUnitResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class UpdateUserPasswordHeaders : Tea.TeaModel {
    public var commonHeaders: [String: String]?

    public var authorization: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commonHeaders != nil {
            map["commonHeaders"] = self.commonHeaders!
        }
        if self.authorization != nil {
            map["Authorization"] = self.authorization!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonHeaders"] as? [String: String] {
            self.commonHeaders = value
        }
        if let value = dict["Authorization"] as? String {
            self.authorization = value
        }
    }
}

public class UpdateUserPasswordRequest : Tea.TeaModel {
    public var password: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.password != nil {
            map["password"] = self.password!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["password"] as? String {
            self.password = value
        }
    }
}

public class UpdateUserPasswordResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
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
    }
}

public class ValidateAuthenticationTokenRequest : Tea.TeaModel {
    public var token: String?

    public var tokenTypeHint: String?

    public override init() {
        super.init()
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
            map["token"] = self.token!
        }
        if self.tokenTypeHint != nil {
            map["token_type_hint"] = self.tokenTypeHint!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["token_type_hint"] as? String {
            self.tokenTypeHint = value
        }
    }
}

public class ValidateAuthenticationTokenResponseBody : Tea.TeaModel {
    public var active: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.active != nil {
            map["active"] = self.active!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["active"] as? Bool {
            self.active = value
        }
    }
}

public class ValidateAuthenticationTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ValidateAuthenticationTokenResponseBody?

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
            var model = ValidateAuthenticationTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
