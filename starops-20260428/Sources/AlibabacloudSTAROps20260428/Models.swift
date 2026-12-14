import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AutoPassPolicy : Tea.TeaModel {
    public var commandPrefix: [String]?

    public var fullCommand: String?

    public var version: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commandPrefix != nil {
            map["commandPrefix"] = self.commandPrefix!
        }
        if self.fullCommand != nil {
            map["fullCommand"] = self.fullCommand!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commandPrefix"] as? [String] {
            self.commandPrefix = value
        }
        if let value = dict["fullCommand"] as? String {
            self.fullCommand = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class ConnectorAuthentication : Tea.TeaModel {
    public class Basic : Tea.TeaModel {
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
    public class BotToken : Tea.TeaModel {
        public var botId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.botId != nil {
                map["botId"] = self.botId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["botId"] as? String {
                self.botId = value
            }
        }
    }
    public class Oauth : Tea.TeaModel {
        public var clientId: String?

        public override init() {
            super.init()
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["clientId"] as? String {
                self.clientId = value
            }
        }
    }
    public class Role : Tea.TeaModel {
        public var roleArn: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.roleArn != nil {
                map["roleArn"] = self.roleArn!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["roleArn"] as? String {
                self.roleArn = value
            }
        }
    }
    public class Satellite : Tea.TeaModel {
        public var bindingName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bindingName != nil {
                map["bindingName"] = self.bindingName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bindingName"] as? String {
                self.bindingName = value
            }
        }
    }
    public var basic: ConnectorAuthentication.Basic?

    public var botToken: ConnectorAuthentication.BotToken?

    public var oauth: ConnectorAuthentication.Oauth?

    public var role: ConnectorAuthentication.Role?

    public var satellite: ConnectorAuthentication.Satellite?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.basic?.validate()
        try self.botToken?.validate()
        try self.oauth?.validate()
        try self.role?.validate()
        try self.satellite?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.basic != nil {
            map["basic"] = self.basic?.toMap()
        }
        if self.botToken != nil {
            map["botToken"] = self.botToken?.toMap()
        }
        if self.oauth != nil {
            map["oauth"] = self.oauth?.toMap()
        }
        if self.role != nil {
            map["role"] = self.role?.toMap()
        }
        if self.satellite != nil {
            map["satellite"] = self.satellite?.toMap()
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["basic"] as? [String: Any?] {
            var model = ConnectorAuthentication.Basic()
            model.fromMap(value)
            self.basic = model
        }
        if let value = dict["botToken"] as? [String: Any?] {
            var model = ConnectorAuthentication.BotToken()
            model.fromMap(value)
            self.botToken = model
        }
        if let value = dict["oauth"] as? [String: Any?] {
            var model = ConnectorAuthentication.Oauth()
            model.fromMap(value)
            self.oauth = model
        }
        if let value = dict["role"] as? [String: Any?] {
            var model = ConnectorAuthentication.Role()
            model.fromMap(value)
            self.role = model
        }
        if let value = dict["satellite"] as? [String: Any?] {
            var model = ConnectorAuthentication.Satellite()
            model.fromMap(value)
            self.satellite = model
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class ConnectorAuthenticationInput : Tea.TeaModel {
    public class Basic : Tea.TeaModel {
        public var password: String?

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
            if self.password != nil {
                map["password"] = self.password!
            }
            if self.username != nil {
                map["username"] = self.username!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["password"] as? String {
                self.password = value
            }
            if let value = dict["username"] as? String {
                self.username = value
            }
        }
    }
    public class BotToken : Tea.TeaModel {
        public var botToken: String?

        public var signingSecret: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.botToken != nil {
                map["botToken"] = self.botToken!
            }
            if self.signingSecret != nil {
                map["signingSecret"] = self.signingSecret!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["botToken"] as? String {
                self.botToken = value
            }
            if let value = dict["signingSecret"] as? String {
                self.signingSecret = value
            }
        }
    }
    public class Oauth : Tea.TeaModel {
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
    public class PatToken : Tea.TeaModel {
        public var patToken: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.patToken != nil {
                map["patToken"] = self.patToken!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["patToken"] as? String {
                self.patToken = value
            }
        }
    }
    public class Role : Tea.TeaModel {
        public var roleArn: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.roleArn != nil {
                map["roleArn"] = self.roleArn!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["roleArn"] as? String {
                self.roleArn = value
            }
        }
    }
    public class Satellite : Tea.TeaModel {
        public var bindingName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bindingName != nil {
                map["bindingName"] = self.bindingName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bindingName"] as? String {
                self.bindingName = value
            }
        }
    }
    public var basic: ConnectorAuthenticationInput.Basic?

    public var botToken: ConnectorAuthenticationInput.BotToken?

    public var oauth: ConnectorAuthenticationInput.Oauth?

    public var patToken: ConnectorAuthenticationInput.PatToken?

    public var role: ConnectorAuthenticationInput.Role?

    public var satellite: ConnectorAuthenticationInput.Satellite?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.basic?.validate()
        try self.botToken?.validate()
        try self.oauth?.validate()
        try self.patToken?.validate()
        try self.role?.validate()
        try self.satellite?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.basic != nil {
            map["basic"] = self.basic?.toMap()
        }
        if self.botToken != nil {
            map["botToken"] = self.botToken?.toMap()
        }
        if self.oauth != nil {
            map["oauth"] = self.oauth?.toMap()
        }
        if self.patToken != nil {
            map["patToken"] = self.patToken?.toMap()
        }
        if self.role != nil {
            map["role"] = self.role?.toMap()
        }
        if self.satellite != nil {
            map["satellite"] = self.satellite?.toMap()
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["basic"] as? [String: Any?] {
            var model = ConnectorAuthenticationInput.Basic()
            model.fromMap(value)
            self.basic = model
        }
        if let value = dict["botToken"] as? [String: Any?] {
            var model = ConnectorAuthenticationInput.BotToken()
            model.fromMap(value)
            self.botToken = model
        }
        if let value = dict["oauth"] as? [String: Any?] {
            var model = ConnectorAuthenticationInput.Oauth()
            model.fromMap(value)
            self.oauth = model
        }
        if let value = dict["patToken"] as? [String: Any?] {
            var model = ConnectorAuthenticationInput.PatToken()
            model.fromMap(value)
            self.patToken = model
        }
        if let value = dict["role"] as? [String: Any?] {
            var model = ConnectorAuthenticationInput.Role()
            model.fromMap(value)
            self.role = model
        }
        if let value = dict["satellite"] as? [String: Any?] {
            var model = ConnectorAuthenticationInput.Satellite()
            model.fromMap(value)
            self.satellite = model
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class ConnectorAuthenticationUpdateInput : Tea.TeaModel {
    public class Basic : Tea.TeaModel {
        public var password: String?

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
            if self.password != nil {
                map["password"] = self.password!
            }
            if self.username != nil {
                map["username"] = self.username!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["password"] as? String {
                self.password = value
            }
            if let value = dict["username"] as? String {
                self.username = value
            }
        }
    }
    public class BotToken : Tea.TeaModel {
        public var botToken: String?

        public var signingSecret: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.botToken != nil {
                map["botToken"] = self.botToken!
            }
            if self.signingSecret != nil {
                map["signingSecret"] = self.signingSecret!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["botToken"] as? String {
                self.botToken = value
            }
            if let value = dict["signingSecret"] as? String {
                self.signingSecret = value
            }
        }
    }
    public class Oauth : Tea.TeaModel {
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
    public class PatToken : Tea.TeaModel {
        public var patToken: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.patToken != nil {
                map["patToken"] = self.patToken!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["patToken"] as? String {
                self.patToken = value
            }
        }
    }
    public class Role : Tea.TeaModel {
        public var roleArn: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.roleArn != nil {
                map["roleArn"] = self.roleArn!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["roleArn"] as? String {
                self.roleArn = value
            }
        }
    }
    public class Satellite : Tea.TeaModel {
        public var bindingName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bindingName != nil {
                map["bindingName"] = self.bindingName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bindingName"] as? String {
                self.bindingName = value
            }
        }
    }
    public var basic: ConnectorAuthenticationUpdateInput.Basic?

    public var botToken: ConnectorAuthenticationUpdateInput.BotToken?

    public var oauth: ConnectorAuthenticationUpdateInput.Oauth?

    public var patToken: ConnectorAuthenticationUpdateInput.PatToken?

    public var role: ConnectorAuthenticationUpdateInput.Role?

    public var satellite: ConnectorAuthenticationUpdateInput.Satellite?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.basic?.validate()
        try self.botToken?.validate()
        try self.oauth?.validate()
        try self.patToken?.validate()
        try self.role?.validate()
        try self.satellite?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.basic != nil {
            map["basic"] = self.basic?.toMap()
        }
        if self.botToken != nil {
            map["botToken"] = self.botToken?.toMap()
        }
        if self.oauth != nil {
            map["oauth"] = self.oauth?.toMap()
        }
        if self.patToken != nil {
            map["patToken"] = self.patToken?.toMap()
        }
        if self.role != nil {
            map["role"] = self.role?.toMap()
        }
        if self.satellite != nil {
            map["satellite"] = self.satellite?.toMap()
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["basic"] as? [String: Any?] {
            var model = ConnectorAuthenticationUpdateInput.Basic()
            model.fromMap(value)
            self.basic = model
        }
        if let value = dict["botToken"] as? [String: Any?] {
            var model = ConnectorAuthenticationUpdateInput.BotToken()
            model.fromMap(value)
            self.botToken = model
        }
        if let value = dict["oauth"] as? [String: Any?] {
            var model = ConnectorAuthenticationUpdateInput.Oauth()
            model.fromMap(value)
            self.oauth = model
        }
        if let value = dict["patToken"] as? [String: Any?] {
            var model = ConnectorAuthenticationUpdateInput.PatToken()
            model.fromMap(value)
            self.patToken = model
        }
        if let value = dict["role"] as? [String: Any?] {
            var model = ConnectorAuthenticationUpdateInput.Role()
            model.fromMap(value)
            self.role = model
        }
        if let value = dict["satellite"] as? [String: Any?] {
            var model = ConnectorAuthenticationUpdateInput.Satellite()
            model.fromMap(value)
            self.satellite = model
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class ConnectorCreateInput : Tea.TeaModel {
    public var authentication: ConnectorAuthenticationInput?

    public var capabilityGrants: [[String: Any]]?

    public var clientToken: String?

    public var configuration: [String: Any]?

    public var connectorName: String?

    public var description_: String?

    public var displayName: String?

    public var enabled: Bool?

    public var policy: [String: Any]?

    public var provider: String?

    public var runtime: ConnectorRuntime?

    public var target: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.authentication?.validate()
        try self.runtime?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authentication != nil {
            map["authentication"] = self.authentication?.toMap()
        }
        if self.capabilityGrants != nil {
            map["capabilityGrants"] = self.capabilityGrants!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration!
        }
        if self.connectorName != nil {
            map["connectorName"] = self.connectorName!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.policy != nil {
            map["policy"] = self.policy!
        }
        if self.provider != nil {
            map["provider"] = self.provider!
        }
        if self.runtime != nil {
            map["runtime"] = self.runtime?.toMap()
        }
        if self.target != nil {
            map["target"] = self.target!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authentication"] as? [String: Any?] {
            var model = ConnectorAuthenticationInput()
            model.fromMap(value)
            self.authentication = model
        }
        if let value = dict["capabilityGrants"] as? [[String: Any]] {
            self.capabilityGrants = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["configuration"] as? [String: Any] {
            self.configuration = value
        }
        if let value = dict["connectorName"] as? String {
            self.connectorName = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["policy"] as? [String: Any] {
            self.policy = value
        }
        if let value = dict["provider"] as? String {
            self.provider = value
        }
        if let value = dict["runtime"] as? [String: Any?] {
            var model = ConnectorRuntime()
            model.fromMap(value)
            self.runtime = model
        }
        if let value = dict["target"] as? [String: Any] {
            self.target = value
        }
    }
}

public class ConnectorInfo : Tea.TeaModel {
    public var authentication: ConnectorAuthentication?

    public var capabilityGrants: [[String: Any]]?

    public var configuration: [String: Any]?

    public var connectorName: String?

    public var createTime: String?

    public var description_: String?

    public var displayName: String?

    public var enabled: Bool?

    public var etag: String?

    public var name: String?

    public var policy: [String: Any]?

    public var provider: String?

    public var revision: Int64?

    public var runtime: ConnectorRuntime?

    public var status: [String: Any]?

    public var target: [String: Any]?

    public var updateTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.authentication?.validate()
        try self.runtime?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authentication != nil {
            map["authentication"] = self.authentication?.toMap()
        }
        if self.capabilityGrants != nil {
            map["capabilityGrants"] = self.capabilityGrants!
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration!
        }
        if self.connectorName != nil {
            map["connectorName"] = self.connectorName!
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
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.etag != nil {
            map["etag"] = self.etag!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.policy != nil {
            map["policy"] = self.policy!
        }
        if self.provider != nil {
            map["provider"] = self.provider!
        }
        if self.revision != nil {
            map["revision"] = self.revision!
        }
        if self.runtime != nil {
            map["runtime"] = self.runtime?.toMap()
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.target != nil {
            map["target"] = self.target!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authentication"] as? [String: Any?] {
            var model = ConnectorAuthentication()
            model.fromMap(value)
            self.authentication = model
        }
        if let value = dict["capabilityGrants"] as? [[String: Any]] {
            self.capabilityGrants = value
        }
        if let value = dict["configuration"] as? [String: Any] {
            self.configuration = value
        }
        if let value = dict["connectorName"] as? String {
            self.connectorName = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["etag"] as? String {
            self.etag = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["policy"] as? [String: Any] {
            self.policy = value
        }
        if let value = dict["provider"] as? String {
            self.provider = value
        }
        if let value = dict["revision"] as? Int64 {
            self.revision = value
        }
        if let value = dict["runtime"] as? [String: Any?] {
            var model = ConnectorRuntime()
            model.fromMap(value)
            self.runtime = model
        }
        if let value = dict["status"] as? [String: Any] {
            self.status = value
        }
        if let value = dict["target"] as? [String: Any] {
            self.target = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class ConnectorRuntime : Tea.TeaModel {
    public var capabilityId: String?

    public var extensionName: String?

    public var mode: String?

    public var pluginId: String?

    public var satelliteId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.capabilityId != nil {
            map["capabilityId"] = self.capabilityId!
        }
        if self.extensionName != nil {
            map["extensionName"] = self.extensionName!
        }
        if self.mode != nil {
            map["mode"] = self.mode!
        }
        if self.pluginId != nil {
            map["pluginId"] = self.pluginId!
        }
        if self.satelliteId != nil {
            map["satelliteId"] = self.satelliteId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["capabilityId"] as? String {
            self.capabilityId = value
        }
        if let value = dict["extensionName"] as? String {
            self.extensionName = value
        }
        if let value = dict["mode"] as? String {
            self.mode = value
        }
        if let value = dict["pluginId"] as? String {
            self.pluginId = value
        }
        if let value = dict["satelliteId"] as? String {
            self.satelliteId = value
        }
    }
}

public class ConnectorUpdateInput : Tea.TeaModel {
    public var authentication: ConnectorAuthenticationUpdateInput?

    public var capabilityGrants: [[String: Any]]?

    public var configuration: [String: Any]?

    public var description_: String?

    public var displayName: String?

    public var enabled: Bool?

    public var policy: [String: Any]?

    public var runtime: ConnectorRuntime?

    public var target: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.authentication?.validate()
        try self.runtime?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authentication != nil {
            map["authentication"] = self.authentication?.toMap()
        }
        if self.capabilityGrants != nil {
            map["capabilityGrants"] = self.capabilityGrants!
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.policy != nil {
            map["policy"] = self.policy!
        }
        if self.runtime != nil {
            map["runtime"] = self.runtime?.toMap()
        }
        if self.target != nil {
            map["target"] = self.target!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authentication"] as? [String: Any?] {
            var model = ConnectorAuthenticationUpdateInput()
            model.fromMap(value)
            self.authentication = model
        }
        if let value = dict["capabilityGrants"] as? [[String: Any]] {
            self.capabilityGrants = value
        }
        if let value = dict["configuration"] as? [String: Any] {
            self.configuration = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["policy"] as? [String: Any] {
            self.policy = value
        }
        if let value = dict["runtime"] as? [String: Any?] {
            var model = ConnectorRuntime()
            model.fromMap(value)
            self.runtime = model
        }
        if let value = dict["target"] as? [String: Any] {
            self.target = value
        }
    }
}

public class Hook : Tea.TeaModel {
    public class Execution : Tea.TeaModel {
        public var failResult: String?

        public var instruction: String?

        public var maxRetry: Int64?

        public var timeoutSeconds: Int64?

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
            if self.failResult != nil {
                map["failResult"] = self.failResult!
            }
            if self.instruction != nil {
                map["instruction"] = self.instruction!
            }
            if self.maxRetry != nil {
                map["maxRetry"] = self.maxRetry!
            }
            if self.timeoutSeconds != nil {
                map["timeoutSeconds"] = self.timeoutSeconds!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["failResult"] as? String {
                self.failResult = value
            }
            if let value = dict["instruction"] as? String {
                self.instruction = value
            }
            if let value = dict["maxRetry"] as? Int64 {
                self.maxRetry = value
            }
            if let value = dict["timeoutSeconds"] as? Int64 {
                self.timeoutSeconds = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var debug: Bool?

    public var description_: String?

    public var enable: Bool?

    public var event: String?

    public var execution: Hook.Execution?

    public var invisible: Bool?

    public var match: [String]?

    public var name: String?

    public var schemaVersion: String?

    public var scope: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.execution?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.debug != nil {
            map["debug"] = self.debug!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.enable != nil {
            map["enable"] = self.enable!
        }
        if self.event != nil {
            map["event"] = self.event!
        }
        if self.execution != nil {
            map["execution"] = self.execution?.toMap()
        }
        if self.invisible != nil {
            map["invisible"] = self.invisible!
        }
        if self.match != nil {
            map["match"] = self.match!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.schemaVersion != nil {
            map["schemaVersion"] = self.schemaVersion!
        }
        if self.scope != nil {
            map["scope"] = self.scope!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["debug"] as? Bool {
            self.debug = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["enable"] as? Bool {
            self.enable = value
        }
        if let value = dict["event"] as? String {
            self.event = value
        }
        if let value = dict["execution"] as? [String: Any?] {
            var model = Hook.Execution()
            model.fromMap(value)
            self.execution = model
        }
        if let value = dict["invisible"] as? Bool {
            self.invisible = value
        }
        if let value = dict["match"] as? [String] {
            self.match = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["schemaVersion"] as? String {
            self.schemaVersion = value
        }
        if let value = dict["scope"] as? String {
            self.scope = value
        }
    }
}

public class MissionConnectorTarget : Tea.TeaModel {
    public var displayName: String?

    public var id: String?

    public var targetType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.targetType != nil {
            map["targetType"] = self.targetType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["targetType"] as? String {
            self.targetType = value
        }
    }
}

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
            map["key"] = self.key!
        }
        if self.value != nil {
            map["value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["key"] as? String {
            self.key = value
        }
        if let value = dict["value"] as? String {
            self.value = value
        }
    }
}

public class CreateArtifactUploadTokenRequest : Tea.TeaModel {
    public var artifactPath: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.artifactPath != nil {
            map["artifactPath"] = self.artifactPath!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["artifactPath"] as? String {
            self.artifactPath = value
        }
    }
}

public class CreateArtifactUploadTokenResponseBody : Tea.TeaModel {
    public var accessId: String?

    public var artifactPath: String?

    public var dir: String?

    public var expire: Int64?

    public var host: String?

    public var maxSize: Int64?

    public var policy: String?

    public var requestId: String?

    public var signature: String?

    public var successActionStatus: String?

    public override init() {
        super.init()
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
            map["accessId"] = self.accessId!
        }
        if self.artifactPath != nil {
            map["artifactPath"] = self.artifactPath!
        }
        if self.dir != nil {
            map["dir"] = self.dir!
        }
        if self.expire != nil {
            map["expire"] = self.expire!
        }
        if self.host != nil {
            map["host"] = self.host!
        }
        if self.maxSize != nil {
            map["maxSize"] = self.maxSize!
        }
        if self.policy != nil {
            map["policy"] = self.policy!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.signature != nil {
            map["signature"] = self.signature!
        }
        if self.successActionStatus != nil {
            map["successActionStatus"] = self.successActionStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accessId"] as? String {
            self.accessId = value
        }
        if let value = dict["artifactPath"] as? String {
            self.artifactPath = value
        }
        if let value = dict["dir"] as? String {
            self.dir = value
        }
        if let value = dict["expire"] as? Int64 {
            self.expire = value
        }
        if let value = dict["host"] as? String {
            self.host = value
        }
        if let value = dict["maxSize"] as? Int64 {
            self.maxSize = value
        }
        if let value = dict["policy"] as? String {
            self.policy = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["signature"] as? String {
            self.signature = value
        }
        if let value = dict["successActionStatus"] as? String {
            self.successActionStatus = value
        }
    }
}

public class CreateArtifactUploadTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateArtifactUploadTokenResponseBody?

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
            var model = CreateArtifactUploadTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateChatRequest : Tea.TeaModel {
    public class Messages : Tea.TeaModel {
        public class Contents : Tea.TeaModel {
            public var type: String?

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
                if self.type != nil {
                    map["type"] = self.type!
                }
                if self.value != nil {
                    map["value"] = self.value!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["type"] as? String {
                    self.type = value
                }
                if let value = dict["value"] as? String {
                    self.value = value
                }
            }
        }
        public var contents: [CreateChatRequest.Messages.Contents]?

        public var messageId: String?

        public var role: String?

        public var tools: [[String: Any]]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.contents != nil {
                var tmp : [Any] = []
                for k in self.contents! {
                    tmp.append(k.toMap())
                }
                map["contents"] = tmp
            }
            if self.messageId != nil {
                map["messageId"] = self.messageId!
            }
            if self.role != nil {
                map["role"] = self.role!
            }
            if self.tools != nil {
                map["tools"] = self.tools!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["contents"] as? [Any?] {
                var tmp : [CreateChatRequest.Messages.Contents] = []
                for v in value {
                    if v != nil {
                        var model = CreateChatRequest.Messages.Contents()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.contents = tmp
            }
            if let value = dict["messageId"] as? String {
                self.messageId = value
            }
            if let value = dict["role"] as? String {
                self.role = value
            }
            if let value = dict["tools"] as? [[String: Any]] {
                self.tools = value
            }
        }
    }
    public var action: String?

    public var digitalEmployeeName: String?

    public var messages: [CreateChatRequest.Messages]?

    public var threadId: String?

    public var variables: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.action != nil {
            map["action"] = self.action!
        }
        if self.digitalEmployeeName != nil {
            map["digitalEmployeeName"] = self.digitalEmployeeName!
        }
        if self.messages != nil {
            var tmp : [Any] = []
            for k in self.messages! {
                tmp.append(k.toMap())
            }
            map["messages"] = tmp
        }
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        if self.variables != nil {
            map["variables"] = self.variables!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["digitalEmployeeName"] as? String {
            self.digitalEmployeeName = value
        }
        if let value = dict["messages"] as? [Any?] {
            var tmp : [CreateChatRequest.Messages] = []
            for v in value {
                if v != nil {
                    var model = CreateChatRequest.Messages()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.messages = tmp
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
        if let value = dict["variables"] as? [String: Any] {
            self.variables = value
        }
    }
}

public class CreateChatResponseBody : Tea.TeaModel {
    public class Messages : Tea.TeaModel {
        public var agents: [[String: Any]]?

        public var artifacts: [[String: Any]]?

        public var callId: String?

        public var contents: [[String: Any]]?

        public var detail: String?

        public var events: [[String: Any]]?

        public var parentCallId: String?

        public var role: String?

        public var seq: Int32?

        public var timestamp: String?

        public var tools: [[String: Any]]?

        public var type: String?

        public var version: String?

        public override init() {
            super.init()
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
                map["agents"] = self.agents!
            }
            if self.artifacts != nil {
                map["artifacts"] = self.artifacts!
            }
            if self.callId != nil {
                map["callId"] = self.callId!
            }
            if self.contents != nil {
                map["contents"] = self.contents!
            }
            if self.detail != nil {
                map["detail"] = self.detail!
            }
            if self.events != nil {
                map["events"] = self.events!
            }
            if self.parentCallId != nil {
                map["parentCallId"] = self.parentCallId!
            }
            if self.role != nil {
                map["role"] = self.role!
            }
            if self.seq != nil {
                map["seq"] = self.seq!
            }
            if self.timestamp != nil {
                map["timestamp"] = self.timestamp!
            }
            if self.tools != nil {
                map["tools"] = self.tools!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.version != nil {
                map["version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["agents"] as? [[String: Any]] {
                self.agents = value
            }
            if let value = dict["artifacts"] as? [[String: Any]] {
                self.artifacts = value
            }
            if let value = dict["callId"] as? String {
                self.callId = value
            }
            if let value = dict["contents"] as? [[String: Any]] {
                self.contents = value
            }
            if let value = dict["detail"] as? String {
                self.detail = value
            }
            if let value = dict["events"] as? [[String: Any]] {
                self.events = value
            }
            if let value = dict["parentCallId"] as? String {
                self.parentCallId = value
            }
            if let value = dict["role"] as? String {
                self.role = value
            }
            if let value = dict["seq"] as? Int32 {
                self.seq = value
            }
            if let value = dict["timestamp"] as? String {
                self.timestamp = value
            }
            if let value = dict["tools"] as? [[String: Any]] {
                self.tools = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["version"] as? String {
                self.version = value
            }
        }
    }
    public var messages: [CreateChatResponseBody.Messages]?

    public var requestId: String?

    public var traceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.messages != nil {
            var tmp : [Any] = []
            for k in self.messages! {
                tmp.append(k.toMap())
            }
            map["messages"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.traceId != nil {
            map["traceId"] = self.traceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["messages"] as? [Any?] {
            var tmp : [CreateChatResponseBody.Messages] = []
            for v in value {
                if v != nil {
                    var model = CreateChatResponseBody.Messages()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.messages = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["traceId"] as? String {
            self.traceId = value
        }
    }
}

public class CreateChatResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateChatResponseBody?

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
            var model = CreateChatResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDigitalEmployeeRequest : Tea.TeaModel {
    public class Knowledges : Tea.TeaModel {
        public class Bailian : Tea.TeaModel {
            public var attributes: String?

            public var indexId: String?

            public var region: String?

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
                if self.attributes != nil {
                    map["attributes"] = self.attributes!
                }
                if self.indexId != nil {
                    map["indexId"] = self.indexId!
                }
                if self.region != nil {
                    map["region"] = self.region!
                }
                if self.workspaceId != nil {
                    map["workspaceId"] = self.workspaceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["attributes"] as? String {
                    self.attributes = value
                }
                if let value = dict["indexId"] as? String {
                    self.indexId = value
                }
                if let value = dict["region"] as? String {
                    self.region = value
                }
                if let value = dict["workspaceId"] as? String {
                    self.workspaceId = value
                }
            }
        }
        public var bailian: [CreateDigitalEmployeeRequest.Knowledges.Bailian]?

        public var sop: [[String: Any]]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bailian != nil {
                var tmp : [Any] = []
                for k in self.bailian! {
                    tmp.append(k.toMap())
                }
                map["bailian"] = tmp
            }
            if self.sop != nil {
                map["sop"] = self.sop!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bailian"] as? [Any?] {
                var tmp : [CreateDigitalEmployeeRequest.Knowledges.Bailian] = []
                for v in value {
                    if v != nil {
                        var model = CreateDigitalEmployeeRequest.Knowledges.Bailian()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.bailian = tmp
            }
            if let value = dict["sop"] as? [[String: Any]] {
                self.sop = value
            }
        }
    }
    public class SandboxNetworkPolicy : Tea.TeaModel {
        public var allowCidrs: [String]?

        public var allowFqdns: [String]?

        public var enableAcl: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.allowCidrs != nil {
                map["allowCidrs"] = self.allowCidrs!
            }
            if self.allowFqdns != nil {
                map["allowFqdns"] = self.allowFqdns!
            }
            if self.enableAcl != nil {
                map["enableAcl"] = self.enableAcl!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["allowCidrs"] as? [String] {
                self.allowCidrs = value
            }
            if let value = dict["allowFqdns"] as? [String] {
                self.allowFqdns = value
            }
            if let value = dict["enableAcl"] as? Bool {
                self.enableAcl = value
            }
        }
    }
    public class ToolPolicy : Tea.TeaModel {
        public class Aliyun : Tea.TeaModel {
            public class Statements : Tea.TeaModel {
                public var actions: [String]?

                public var apiVersion: String?

                public var decision: String?

                public var product: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.actions != nil {
                        map["actions"] = self.actions!
                    }
                    if self.apiVersion != nil {
                        map["apiVersion"] = self.apiVersion!
                    }
                    if self.decision != nil {
                        map["decision"] = self.decision!
                    }
                    if self.product != nil {
                        map["product"] = self.product!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["actions"] as? [String] {
                        self.actions = value
                    }
                    if let value = dict["apiVersion"] as? String {
                        self.apiVersion = value
                    }
                    if let value = dict["decision"] as? String {
                        self.decision = value
                    }
                    if let value = dict["product"] as? String {
                        self.product = value
                    }
                }
            }
            public var autoPassPolicy: [String]?

            public var denyPolicy: [String]?

            public var enable: Bool?

            public var statements: [CreateDigitalEmployeeRequest.ToolPolicy.Aliyun.Statements]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.autoPassPolicy != nil {
                    map["autoPassPolicy"] = self.autoPassPolicy!
                }
                if self.denyPolicy != nil {
                    map["denyPolicy"] = self.denyPolicy!
                }
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.statements != nil {
                    var tmp : [Any] = []
                    for k in self.statements! {
                        tmp.append(k.toMap())
                    }
                    map["statements"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["autoPassPolicy"] as? [String] {
                    self.autoPassPolicy = value
                }
                if let value = dict["denyPolicy"] as? [String] {
                    self.denyPolicy = value
                }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["statements"] as? [Any?] {
                    var tmp : [CreateDigitalEmployeeRequest.ToolPolicy.Aliyun.Statements] = []
                    for v in value {
                        if v != nil {
                            var model = CreateDigitalEmployeeRequest.ToolPolicy.Aliyun.Statements()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.statements = tmp
                }
            }
        }
        public class Global : Tea.TeaModel {
            public var autoPassPolicy: [AutoPassPolicy]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.autoPassPolicy != nil {
                    var tmp : [Any] = []
                    for k in self.autoPassPolicy! {
                        tmp.append(k.toMap())
                    }
                    map["autoPassPolicy"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["autoPassPolicy"] as? [Any?] {
                    var tmp : [AutoPassPolicy] = []
                    for v in value {
                        if v != nil {
                            var model = AutoPassPolicy()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.autoPassPolicy = tmp
                }
            }
        }
        public var aliyun: CreateDigitalEmployeeRequest.ToolPolicy.Aliyun?

        public var global: CreateDigitalEmployeeRequest.ToolPolicy.Global?

        public var hooks: [Hook]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.aliyun?.validate()
            try self.global?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aliyun != nil {
                map["aliyun"] = self.aliyun?.toMap()
            }
            if self.global != nil {
                map["global"] = self.global?.toMap()
            }
            if self.hooks != nil {
                var tmp : [Any] = []
                for k in self.hooks! {
                    tmp.append(k.toMap())
                }
                map["hooks"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["aliyun"] as? [String: Any?] {
                var model = CreateDigitalEmployeeRequest.ToolPolicy.Aliyun()
                model.fromMap(value)
                self.aliyun = model
            }
            if let value = dict["global"] as? [String: Any?] {
                var model = CreateDigitalEmployeeRequest.ToolPolicy.Global()
                model.fromMap(value)
                self.global = model
            }
            if let value = dict["hooks"] as? [Any?] {
                var tmp : [Hook] = []
                for v in value {
                    if v != nil {
                        var model = Hook()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.hooks = tmp
            }
        }
    }
    public var attributes: [String: String]?

    public var channel: String?

    public var defaultRule: String?

    public var description_: String?

    public var displayName: String?

    public var knowledges: CreateDigitalEmployeeRequest.Knowledges?

    public var name: String?

    public var resourceGroupId: String?

    public var roleArn: String?

    public var sandboxNetworkPolicy: CreateDigitalEmployeeRequest.SandboxNetworkPolicy?

    public var tags: [Tag]?

    public var toolPolicy: CreateDigitalEmployeeRequest.ToolPolicy?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.knowledges?.validate()
        try self.sandboxNetworkPolicy?.validate()
        try self.toolPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.attributes != nil {
            map["attributes"] = self.attributes!
        }
        if self.channel != nil {
            map["channel"] = self.channel!
        }
        if self.defaultRule != nil {
            map["defaultRule"] = self.defaultRule!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.knowledges != nil {
            map["knowledges"] = self.knowledges?.toMap()
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.roleArn != nil {
            map["roleArn"] = self.roleArn!
        }
        if self.sandboxNetworkPolicy != nil {
            map["sandboxNetworkPolicy"] = self.sandboxNetworkPolicy?.toMap()
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        if self.toolPolicy != nil {
            map["toolPolicy"] = self.toolPolicy?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["attributes"] as? [String: String] {
            self.attributes = value
        }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["defaultRule"] as? String {
            self.defaultRule = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["knowledges"] as? [String: Any?] {
            var model = CreateDigitalEmployeeRequest.Knowledges()
            model.fromMap(value)
            self.knowledges = model
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["roleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["sandboxNetworkPolicy"] as? [String: Any?] {
            var model = CreateDigitalEmployeeRequest.SandboxNetworkPolicy()
            model.fromMap(value)
            self.sandboxNetworkPolicy = model
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [Tag] = []
            for v in value {
                if v != nil {
                    var model = Tag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["toolPolicy"] as? [String: Any?] {
            var model = CreateDigitalEmployeeRequest.ToolPolicy()
            model.fromMap(value)
            self.toolPolicy = model
        }
    }
}

public class CreateDigitalEmployeeResponseBody : Tea.TeaModel {
    public var name: String?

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
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateDigitalEmployeeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDigitalEmployeeResponseBody?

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
            var model = CreateDigitalEmployeeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDigitalEmployeeSkillRequest : Tea.TeaModel {
    public class Files : Tea.TeaModel {
        public var content: String?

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
            if self.content != nil {
                map["content"] = self.content!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["content"] as? String {
                self.content = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
        }
    }
    public var description_: String?

    public var displayName: String?

    public var enable: Bool?

    public var files: [CreateDigitalEmployeeSkillRequest.Files]?

    public var remark: String?

    public var skillName: String?

    public override init() {
        super.init()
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
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enable != nil {
            map["enable"] = self.enable!
        }
        if self.files != nil {
            var tmp : [Any] = []
            for k in self.files! {
                tmp.append(k.toMap())
            }
            map["files"] = tmp
        }
        if self.remark != nil {
            map["remark"] = self.remark!
        }
        if self.skillName != nil {
            map["skillName"] = self.skillName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enable"] as? Bool {
            self.enable = value
        }
        if let value = dict["files"] as? [Any?] {
            var tmp : [CreateDigitalEmployeeSkillRequest.Files] = []
            for v in value {
                if v != nil {
                    var model = CreateDigitalEmployeeSkillRequest.Files()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.files = tmp
        }
        if let value = dict["remark"] as? String {
            self.remark = value
        }
        if let value = dict["skillName"] as? String {
            self.skillName = value
        }
    }
}

public class CreateDigitalEmployeeSkillResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var skillName: String?

    public override init() {
        super.init()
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
            map["requestId"] = self.requestId!
        }
        if self.skillName != nil {
            map["skillName"] = self.skillName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["skillName"] as? String {
            self.skillName = value
        }
    }
}

public class CreateDigitalEmployeeSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDigitalEmployeeSkillResponseBody?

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
            var model = CreateDigitalEmployeeSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateMcpServiceRequest : Tea.TeaModel {
    public class Connection : Tea.TeaModel {
        public class Auth : Tea.TeaModel {
            public var keyInfo: [String: String]?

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
                if self.keyInfo != nil {
                    map["keyInfo"] = self.keyInfo!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["keyInfo"] as? [String: String] {
                    self.keyInfo = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var auth: CreateMcpServiceRequest.Connection.Auth?

        public var endpoint: String?

        public var headers: [String: String]?

        public var platform: String?

        public var timeout: Int64?

        public var transport: String?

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
            if self.endpoint != nil {
                map["endpoint"] = self.endpoint!
            }
            if self.headers != nil {
                map["headers"] = self.headers!
            }
            if self.platform != nil {
                map["platform"] = self.platform!
            }
            if self.timeout != nil {
                map["timeout"] = self.timeout!
            }
            if self.transport != nil {
                map["transport"] = self.transport!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["auth"] as? [String: Any?] {
                var model = CreateMcpServiceRequest.Connection.Auth()
                model.fromMap(value)
                self.auth = model
            }
            if let value = dict["endpoint"] as? String {
                self.endpoint = value
            }
            if let value = dict["headers"] as? [String: String] {
                self.headers = value
            }
            if let value = dict["platform"] as? String {
                self.platform = value
            }
            if let value = dict["timeout"] as? Int64 {
                self.timeout = value
            }
            if let value = dict["transport"] as? String {
                self.transport = value
            }
        }
    }
    public class Network : Tea.TeaModel {
        public var accessIp: String?

        public var accessPort: Int64?

        public var gatewayId: String?

        public var mcpServerId: String?

        public var mode: String?

        public var region: String?

        public var securityGroupId: String?

        public var vpcId: String?

        public var vswId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessIp != nil {
                map["accessIp"] = self.accessIp!
            }
            if self.accessPort != nil {
                map["accessPort"] = self.accessPort!
            }
            if self.gatewayId != nil {
                map["gatewayId"] = self.gatewayId!
            }
            if self.mcpServerId != nil {
                map["mcpServerId"] = self.mcpServerId!
            }
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.securityGroupId != nil {
                map["securityGroupId"] = self.securityGroupId!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            if self.vswId != nil {
                map["vswId"] = self.vswId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessIp"] as? String {
                self.accessIp = value
            }
            if let value = dict["accessPort"] as? Int64 {
                self.accessPort = value
            }
            if let value = dict["gatewayId"] as? String {
                self.gatewayId = value
            }
            if let value = dict["mcpServerId"] as? String {
                self.mcpServerId = value
            }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["securityGroupId"] as? String {
                self.securityGroupId = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
            if let value = dict["vswId"] as? String {
                self.vswId = value
            }
        }
    }
    public class Tools : Tea.TeaModel {
        public var annotations: [String: Any]?

        public var confirm: Bool?

        public var description_: String?

        public var displayName: String?

        public var enable: Bool?

        public var execution: [String: Any]?

        public var icons: [[String: Any]]?

        public var inputSchema: [String: Any]?

        public var name: String?

        public var outputSchema: [String: Any]?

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
            if self.annotations != nil {
                map["annotations"] = self.annotations!
            }
            if self.confirm != nil {
                map["confirm"] = self.confirm!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.execution != nil {
                map["execution"] = self.execution!
            }
            if self.icons != nil {
                map["icons"] = self.icons!
            }
            if self.inputSchema != nil {
                map["inputSchema"] = self.inputSchema!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.outputSchema != nil {
                map["outputSchema"] = self.outputSchema!
            }
            if self.title != nil {
                map["title"] = self.title!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["annotations"] as? [String: Any] {
                self.annotations = value
            }
            if let value = dict["confirm"] as? Bool {
                self.confirm = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["execution"] as? [String: Any] {
                self.execution = value
            }
            if let value = dict["icons"] as? [[String: Any]] {
                self.icons = value
            }
            if let value = dict["inputSchema"] as? [String: Any] {
                self.inputSchema = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["outputSchema"] as? [String: Any] {
                self.outputSchema = value
            }
            if let value = dict["title"] as? String {
                self.title = value
            }
        }
    }
    public var connection: CreateMcpServiceRequest.Connection?

    public var description_: String?

    public var displayName: String?

    public var enable: Bool?

    public var mcpServiceName: String?

    public var network: CreateMcpServiceRequest.Network?

    public var tools: [CreateMcpServiceRequest.Tools]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.connection?.validate()
        try self.network?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.connection != nil {
            map["connection"] = self.connection?.toMap()
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enable != nil {
            map["enable"] = self.enable!
        }
        if self.mcpServiceName != nil {
            map["mcpServiceName"] = self.mcpServiceName!
        }
        if self.network != nil {
            map["network"] = self.network?.toMap()
        }
        if self.tools != nil {
            var tmp : [Any] = []
            for k in self.tools! {
                tmp.append(k.toMap())
            }
            map["tools"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["connection"] as? [String: Any?] {
            var model = CreateMcpServiceRequest.Connection()
            model.fromMap(value)
            self.connection = model
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enable"] as? Bool {
            self.enable = value
        }
        if let value = dict["mcpServiceName"] as? String {
            self.mcpServiceName = value
        }
        if let value = dict["network"] as? [String: Any?] {
            var model = CreateMcpServiceRequest.Network()
            model.fromMap(value)
            self.network = model
        }
        if let value = dict["tools"] as? [Any?] {
            var tmp : [CreateMcpServiceRequest.Tools] = []
            for v in value {
                if v != nil {
                    var model = CreateMcpServiceRequest.Tools()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tools = tmp
        }
    }
}

public class CreateMcpServiceResponseBody : Tea.TeaModel {
    public var mcpServiceName: String?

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
        if self.mcpServiceName != nil {
            map["mcpServiceName"] = self.mcpServiceName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["mcpServiceName"] as? String {
            self.mcpServiceName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateMcpServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateMcpServiceResponseBody?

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
            var model = CreateMcpServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateMissionRequest : Tea.TeaModel {
    public class Blueprint : Tea.TeaModel {
        public class Calendar : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var delay: Int32?

            public var description_: String?

            public var displayName: String?

            public var id: String?

            public var priority: Int32?

            public var prompt: String?

            public var rrule: String?

            public var runImmediately: Bool?

            public var timeZone: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.delay != nil {
                    map["delay"] = self.delay!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.rrule != nil {
                    map["rrule"] = self.rrule!
                }
                if self.runImmediately != nil {
                    map["runImmediately"] = self.runImmediately!
                }
                if self.timeZone != nil {
                    map["timeZone"] = self.timeZone!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["delay"] as? Int32 {
                    self.delay = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["rrule"] as? String {
                    self.rrule = value
                }
                if let value = dict["runImmediately"] as? Bool {
                    self.runImmediately = value
                }
                if let value = dict["timeZone"] as? String {
                    self.timeZone = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
            }
        }
        public class Cron : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var cronExpression: String?

            public var delay: Int32?

            public var description_: String?

            public var displayName: String?

            public var id: String?

            public var priority: Int32?

            public var prompt: String?

            public var runImmediately: Bool?

            public var timeZone: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.cronExpression != nil {
                    map["cronExpression"] = self.cronExpression!
                }
                if self.delay != nil {
                    map["delay"] = self.delay!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.runImmediately != nil {
                    map["runImmediately"] = self.runImmediately!
                }
                if self.timeZone != nil {
                    map["timeZone"] = self.timeZone!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["cronExpression"] as? String {
                    self.cronExpression = value
                }
                if let value = dict["delay"] as? Int32 {
                    self.delay = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["runImmediately"] as? Bool {
                    self.runImmediately = value
                }
                if let value = dict["timeZone"] as? String {
                    self.timeZone = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
            }
        }
        public class Event : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var debounceSeconds: Int32?

            public var description_: String?

            public var displayName: String?

            public var id: String?

            public var logstore: String?

            public var maxConcurrency: Int32?

            public var priority: Int32?

            public var project: String?

            public var prompt: String?

            public var spl: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public var workspace: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.debounceSeconds != nil {
                    map["debounceSeconds"] = self.debounceSeconds!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.logstore != nil {
                    map["logstore"] = self.logstore!
                }
                if self.maxConcurrency != nil {
                    map["maxConcurrency"] = self.maxConcurrency!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.project != nil {
                    map["project"] = self.project!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.spl != nil {
                    map["spl"] = self.spl!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                if self.workspace != nil {
                    map["workspace"] = self.workspace!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["debounceSeconds"] as? Int32 {
                    self.debounceSeconds = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["logstore"] as? String {
                    self.logstore = value
                }
                if let value = dict["maxConcurrency"] as? Int32 {
                    self.maxConcurrency = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["project"] as? String {
                    self.project = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["spl"] as? String {
                    self.spl = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
                if let value = dict["workspace"] as? String {
                    self.workspace = value
                }
            }
        }
        public var calendar: [CreateMissionRequest.Blueprint.Calendar]?

        public var cron: [CreateMissionRequest.Blueprint.Cron]?

        public var event: [CreateMissionRequest.Blueprint.Event]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.calendar != nil {
                var tmp : [Any] = []
                for k in self.calendar! {
                    tmp.append(k.toMap())
                }
                map["calendar"] = tmp
            }
            if self.cron != nil {
                var tmp : [Any] = []
                for k in self.cron! {
                    tmp.append(k.toMap())
                }
                map["cron"] = tmp
            }
            if self.event != nil {
                var tmp : [Any] = []
                for k in self.event! {
                    tmp.append(k.toMap())
                }
                map["event"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["calendar"] as? [Any?] {
                var tmp : [CreateMissionRequest.Blueprint.Calendar] = []
                for v in value {
                    if v != nil {
                        var model = CreateMissionRequest.Blueprint.Calendar()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.calendar = tmp
            }
            if let value = dict["cron"] as? [Any?] {
                var tmp : [CreateMissionRequest.Blueprint.Cron] = []
                for v in value {
                    if v != nil {
                        var model = CreateMissionRequest.Blueprint.Cron()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.cron = tmp
            }
            if let value = dict["event"] as? [Any?] {
                var tmp : [CreateMissionRequest.Blueprint.Event] = []
                for v in value {
                    if v != nil {
                        var model = CreateMissionRequest.Blueprint.Event()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.event = tmp
            }
        }
    }
    public class Configuration : Tea.TeaModel {
        public var credits: Int32?

        public var customConfig: [String: Any]?

        public var enableShareToken: Bool?

        public var modelConfig: String?

        public var plan: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.credits != nil {
                map["credits"] = self.credits!
            }
            if self.customConfig != nil {
                map["customConfig"] = self.customConfig!
            }
            if self.enableShareToken != nil {
                map["enableShareToken"] = self.enableShareToken!
            }
            if self.modelConfig != nil {
                map["modelConfig"] = self.modelConfig!
            }
            if self.plan != nil {
                map["plan"] = self.plan!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["credits"] as? Int32 {
                self.credits = value
            }
            if let value = dict["customConfig"] as? [String: Any] {
                self.customConfig = value
            }
            if let value = dict["enableShareToken"] as? Bool {
                self.enableShareToken = value
            }
            if let value = dict["modelConfig"] as? String {
                self.modelConfig = value
            }
            if let value = dict["plan"] as? String {
                self.plan = value
            }
        }
    }
    public class Notification : Tea.TeaModel {
        public var call: [String]?

        public var connector: [String: [MissionConnectorTarget]]?

        public var contactGroup: [String]?

        public var dingtalk: [String]?

        public var email: [String]?

        public var feishu: [String]?

        public var slack: [String]?

        public var sms: [String]?

        public var webhook: [String]?

        public var wechat: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.call != nil {
                map["call"] = self.call!
            }
            if self.connector != nil {
                var tmp : [String: Any] = [:]
                for (k, v) in self.connector! {
                    var l1 : [Any] = []
                    for k1 in v {
                        l1.append(k1.toMap())
                    }
                    tmp[k] = l1
                }
                map["connector"] = tmp
            }
            if self.contactGroup != nil {
                map["contactGroup"] = self.contactGroup!
            }
            if self.dingtalk != nil {
                map["dingtalk"] = self.dingtalk!
            }
            if self.email != nil {
                map["email"] = self.email!
            }
            if self.feishu != nil {
                map["feishu"] = self.feishu!
            }
            if self.slack != nil {
                map["slack"] = self.slack!
            }
            if self.sms != nil {
                map["sms"] = self.sms!
            }
            if self.webhook != nil {
                map["webhook"] = self.webhook!
            }
            if self.wechat != nil {
                map["wechat"] = self.wechat!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["call"] as? [String] {
                self.call = value
            }
            if let value = dict["connector"] as? [String: Any?] {
                var tmp : [String: [MissionConnectorTarget]] = [:]
                for (k, v) in value {
                    var l1 : [MissionConnectorTarget] = []
                    for v1 in v as! [Any?] {
                        if v1 != nil {
                            var model = MissionConnectorTarget()
                            if v1 != nil {
                                model.fromMap(v1 as? [String: Any?])
                            }
                            l1.append(model)
                        }
                    }
                    tmp[k] = l1
                }
                self.connector = tmp
            }
            if let value = dict["contactGroup"] as? [String] {
                self.contactGroup = value
            }
            if let value = dict["dingtalk"] as? [String] {
                self.dingtalk = value
            }
            if let value = dict["email"] as? [String] {
                self.email = value
            }
            if let value = dict["feishu"] as? [String] {
                self.feishu = value
            }
            if let value = dict["slack"] as? [String] {
                self.slack = value
            }
            if let value = dict["sms"] as? [String] {
                self.sms = value
            }
            if let value = dict["webhook"] as? [String] {
                self.webhook = value
            }
            if let value = dict["wechat"] as? [String] {
                self.wechat = value
            }
        }
    }
    public class NotificationPolicy : Tea.TeaModel {
        public var hilChannels: [String: [MissionConnectorTarget]]?

        public var region: String?

        public var workspace: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.hilChannels != nil {
                var tmp : [String: Any] = [:]
                for (k, v) in self.hilChannels! {
                    var l1 : [Any] = []
                    for k1 in v {
                        l1.append(k1.toMap())
                    }
                    tmp[k] = l1
                }
                map["hilChannels"] = tmp
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.workspace != nil {
                map["workspace"] = self.workspace!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["hilChannels"] as? [String: Any?] {
                var tmp : [String: [MissionConnectorTarget]] = [:]
                for (k, v) in value {
                    var l1 : [MissionConnectorTarget] = []
                    for v1 in v as! [Any?] {
                        if v1 != nil {
                            var model = MissionConnectorTarget()
                            if v1 != nil {
                                model.fromMap(v1 as? [String: Any?])
                            }
                            l1.append(model)
                        }
                    }
                    tmp[k] = l1
                }
                self.hilChannels = tmp
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["workspace"] as? String {
                self.workspace = value
            }
        }
    }
    public var blueprint: CreateMissionRequest.Blueprint?

    public var configuration: CreateMissionRequest.Configuration?

    public var description_: String?

    public var digitalEmployeeName: String?

    public var displayName: String?

    public var enabled: Bool?

    public var name: String?

    public var notification: CreateMissionRequest.Notification?

    public var notificationPolicy: CreateMissionRequest.NotificationPolicy?

    public var variables: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.blueprint?.validate()
        try self.configuration?.validate()
        try self.notification?.validate()
        try self.notificationPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.blueprint != nil {
            map["blueprint"] = self.blueprint?.toMap()
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration?.toMap()
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.digitalEmployeeName != nil {
            map["digitalEmployeeName"] = self.digitalEmployeeName!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.notification != nil {
            map["notification"] = self.notification?.toMap()
        }
        if self.notificationPolicy != nil {
            map["notificationPolicy"] = self.notificationPolicy?.toMap()
        }
        if self.variables != nil {
            map["variables"] = self.variables!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["blueprint"] as? [String: Any?] {
            var model = CreateMissionRequest.Blueprint()
            model.fromMap(value)
            self.blueprint = model
        }
        if let value = dict["configuration"] as? [String: Any?] {
            var model = CreateMissionRequest.Configuration()
            model.fromMap(value)
            self.configuration = model
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["digitalEmployeeName"] as? String {
            self.digitalEmployeeName = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["notification"] as? [String: Any?] {
            var model = CreateMissionRequest.Notification()
            model.fromMap(value)
            self.notification = model
        }
        if let value = dict["notificationPolicy"] as? [String: Any?] {
            var model = CreateMissionRequest.NotificationPolicy()
            model.fromMap(value)
            self.notificationPolicy = model
        }
        if let value = dict["variables"] as? [String: Any] {
            self.variables = value
        }
    }
}

public class CreateMissionResponseBody : Tea.TeaModel {
    public var name: String?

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
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateMissionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateMissionResponseBody?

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
            var model = CreateMissionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSatelliteRequest : Tea.TeaModel {
    public var description_: String?

    public var satelliteName: String?

    public override init() {
        super.init()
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
        if self.satelliteName != nil {
            map["satelliteName"] = self.satelliteName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["satelliteName"] as? String {
            self.satelliteName = value
        }
    }
}

public class CreateSatelliteResponseBody : Tea.TeaModel {
    public class Satellite : Tea.TeaModel {
        public var createTime: String?

        public var description_: String?

        public var satelliteId: String?

        public var satelliteName: String?

        public var token: String?

        public var updateTime: String?

        public override init() {
            super.init()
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
            if self.satelliteId != nil {
                map["satelliteId"] = self.satelliteId!
            }
            if self.satelliteName != nil {
                map["satelliteName"] = self.satelliteName!
            }
            if self.token != nil {
                map["token"] = self.token!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["satelliteId"] as? String {
                self.satelliteId = value
            }
            if let value = dict["satelliteName"] as? String {
                self.satelliteName = value
            }
            if let value = dict["token"] as? String {
                self.token = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var requestId: String?

    public var satellite: CreateSatelliteResponseBody.Satellite?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.satellite?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.satellite != nil {
            map["satellite"] = self.satellite?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["satellite"] as? [String: Any?] {
            var model = CreateSatelliteResponseBody.Satellite()
            model.fromMap(value)
            self.satellite = model
        }
    }
}

public class CreateSatelliteResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSatelliteResponseBody?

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
            var model = CreateSatelliteResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSatelliteExtensionRequest : Tea.TeaModel {
    public class Mcp : Tea.TeaModel {
        public class Auth : Tea.TeaModel {
            public var keyInfo: [String: String]?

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
                if self.keyInfo != nil {
                    map["keyInfo"] = self.keyInfo!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["keyInfo"] as? [String: String] {
                    self.keyInfo = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var auth: CreateSatelliteExtensionRequest.Mcp.Auth?

        public var headers: [String: String]?

        public var url: String?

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
            if self.headers != nil {
                map["headers"] = self.headers!
            }
            if self.url != nil {
                map["url"] = self.url!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["auth"] as? [String: Any?] {
                var model = CreateSatelliteExtensionRequest.Mcp.Auth()
                model.fromMap(value)
                self.auth = model
            }
            if let value = dict["headers"] as? [String: String] {
                self.headers = value
            }
            if let value = dict["url"] as? String {
                self.url = value
            }
        }
    }
    public class ToolPolicies : Tea.TeaModel {
        public var mode: String?

        public var toolName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.toolName != nil {
                map["toolName"] = self.toolName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["toolName"] as? String {
                self.toolName = value
            }
        }
    }
    public var defaultToolMode: String?

    public var description_: String?

    public var displayName: String?

    public var enabled: Bool?

    public var extensionName: String?

    public var mcp: CreateSatelliteExtensionRequest.Mcp?

    public var toolPolicies: [CreateSatelliteExtensionRequest.ToolPolicies]?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.mcp?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.defaultToolMode != nil {
            map["defaultToolMode"] = self.defaultToolMode!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.extensionName != nil {
            map["extensionName"] = self.extensionName!
        }
        if self.mcp != nil {
            map["mcp"] = self.mcp?.toMap()
        }
        if self.toolPolicies != nil {
            var tmp : [Any] = []
            for k in self.toolPolicies! {
                tmp.append(k.toMap())
            }
            map["toolPolicies"] = tmp
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["defaultToolMode"] as? String {
            self.defaultToolMode = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["extensionName"] as? String {
            self.extensionName = value
        }
        if let value = dict["mcp"] as? [String: Any?] {
            var model = CreateSatelliteExtensionRequest.Mcp()
            model.fromMap(value)
            self.mcp = model
        }
        if let value = dict["toolPolicies"] as? [Any?] {
            var tmp : [CreateSatelliteExtensionRequest.ToolPolicies] = []
            for v in value {
                if v != nil {
                    var model = CreateSatelliteExtensionRequest.ToolPolicies()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolPolicies = tmp
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class CreateSatelliteExtensionResponseBody : Tea.TeaModel {
    public class Extension_ : Tea.TeaModel {
        public class Mcp : Tea.TeaModel {
            public class Auth : Tea.TeaModel {
                public var keyInfo: [String: String]?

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
                    if self.keyInfo != nil {
                        map["keyInfo"] = self.keyInfo!
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["keyInfo"] as? [String: String] {
                        self.keyInfo = value
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public var auth: CreateSatelliteExtensionResponseBody.Extension_.Mcp.Auth?

            public var headers: [String: String]?

            public var url: String?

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
                if self.headers != nil {
                    map["headers"] = self.headers!
                }
                if self.url != nil {
                    map["url"] = self.url!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["auth"] as? [String: Any?] {
                    var model = CreateSatelliteExtensionResponseBody.Extension_.Mcp.Auth()
                    model.fromMap(value)
                    self.auth = model
                }
                if let value = dict["headers"] as? [String: String] {
                    self.headers = value
                }
                if let value = dict["url"] as? String {
                    self.url = value
                }
            }
        }
        public class ToolPolicies : Tea.TeaModel {
            public var mode: String?

            public var toolName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.toolName != nil {
                    map["toolName"] = self.toolName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["toolName"] as? String {
                    self.toolName = value
                }
            }
        }
        public var createTime: String?

        public var defaultToolMode: String?

        public var description_: String?

        public var displayName: String?

        public var enabled: Bool?

        public var extensionName: String?

        public var mcp: CreateSatelliteExtensionResponseBody.Extension_.Mcp?

        public var toolPolicies: [CreateSatelliteExtensionResponseBody.Extension_.ToolPolicies]?

        public var type: String?

        public var updateTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.mcp?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.defaultToolMode != nil {
                map["defaultToolMode"] = self.defaultToolMode!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enabled != nil {
                map["enabled"] = self.enabled!
            }
            if self.extensionName != nil {
                map["extensionName"] = self.extensionName!
            }
            if self.mcp != nil {
                map["mcp"] = self.mcp?.toMap()
            }
            if self.toolPolicies != nil {
                var tmp : [Any] = []
                for k in self.toolPolicies! {
                    tmp.append(k.toMap())
                }
                map["toolPolicies"] = tmp
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["defaultToolMode"] as? String {
                self.defaultToolMode = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enabled"] as? Bool {
                self.enabled = value
            }
            if let value = dict["extensionName"] as? String {
                self.extensionName = value
            }
            if let value = dict["mcp"] as? [String: Any?] {
                var model = CreateSatelliteExtensionResponseBody.Extension_.Mcp()
                model.fromMap(value)
                self.mcp = model
            }
            if let value = dict["toolPolicies"] as? [Any?] {
                var tmp : [CreateSatelliteExtensionResponseBody.Extension_.ToolPolicies] = []
                for v in value {
                    if v != nil {
                        var model = CreateSatelliteExtensionResponseBody.Extension_.ToolPolicies()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.toolPolicies = tmp
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var configRevision: Int64?

    public var extension_: CreateSatelliteExtensionResponseBody.Extension_?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.extension_?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.configRevision != nil {
            map["configRevision"] = self.configRevision!
        }
        if self.extension_ != nil {
            map["extension"] = self.extension_?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["configRevision"] as? Int64 {
            self.configRevision = value
        }
        if let value = dict["extension"] as? [String: Any?] {
            var model = CreateSatelliteExtensionResponseBody.Extension_()
            model.fromMap(value)
            self.extension_ = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateSatelliteExtensionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSatelliteExtensionResponseBody?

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
            var model = CreateSatelliteExtensionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateThreadRequest : Tea.TeaModel {
    public class Variables : Tea.TeaModel {
        public var project: String?

        public var workspace: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.project != nil {
                map["project"] = self.project!
            }
            if self.workspace != nil {
                map["workspace"] = self.workspace!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["project"] as? String {
                self.project = value
            }
            if let value = dict["workspace"] as? String {
                self.workspace = value
            }
        }
    }
    public var attributes: [String: String]?

    public var title: String?

    public var variables: CreateThreadRequest.Variables?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.variables?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.attributes != nil {
            map["attributes"] = self.attributes!
        }
        if self.title != nil {
            map["title"] = self.title!
        }
        if self.variables != nil {
            map["variables"] = self.variables?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["attributes"] as? [String: String] {
            self.attributes = value
        }
        if let value = dict["title"] as? String {
            self.title = value
        }
        if let value = dict["variables"] as? [String: Any?] {
            var model = CreateThreadRequest.Variables()
            model.fromMap(value)
            self.variables = model
        }
    }
}

public class CreateThreadResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var threadId: String?

    public override init() {
        super.init()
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
            map["requestId"] = self.requestId!
        }
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
    }
}

public class CreateThreadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateThreadResponseBody?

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
            var model = CreateThreadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTicketRequest : Tea.TeaModel {
    public var accessTokenExpirationTime: Int64?

    public var expirationTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessTokenExpirationTime != nil {
            map["accessTokenExpirationTime"] = self.accessTokenExpirationTime!
        }
        if self.expirationTime != nil {
            map["expirationTime"] = self.expirationTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accessTokenExpirationTime"] as? Int64 {
            self.accessTokenExpirationTime = value
        }
        if let value = dict["expirationTime"] as? Int64 {
            self.expirationTime = value
        }
    }
}

public class CreateTicketResponseBody : Tea.TeaModel {
    public var ticket: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ticket != nil {
            map["ticket"] = self.ticket!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ticket"] as? String {
            self.ticket = value
        }
    }
}

public class CreateTicketResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateTicketResponseBody?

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
            var model = CreateTicketResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDigitalEmployeeRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteDigitalEmployeeResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteDigitalEmployeeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDigitalEmployeeResponseBody?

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
            var model = DeleteDigitalEmployeeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDigitalEmployeeSkillRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteDigitalEmployeeSkillResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteDigitalEmployeeSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDigitalEmployeeSkillResponseBody?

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
            var model = DeleteDigitalEmployeeSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDigitalEmployeeUmodelCommonSchemaRefRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteDigitalEmployeeUmodelCommonSchemaRefResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteDigitalEmployeeUmodelCommonSchemaRefResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDigitalEmployeeUmodelCommonSchemaRefResponseBody?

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
            var model = DeleteDigitalEmployeeUmodelCommonSchemaRefResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteMcpServiceRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteMcpServiceResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteMcpServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteMcpServiceResponseBody?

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
            var model = DeleteMcpServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteMissionRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteMissionResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteMissionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteMissionResponseBody?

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
            var model = DeleteMissionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteSatelliteRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteSatelliteResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteSatelliteResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteSatelliteResponseBody?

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
            var model = DeleteSatelliteResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteSatelliteExtensionRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteSatelliteExtensionResponseBody : Tea.TeaModel {
    public var configRevision: Int64?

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
        if self.configRevision != nil {
            map["configRevision"] = self.configRevision!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["configRevision"] as? Int64 {
            self.configRevision = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteSatelliteExtensionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteSatelliteExtensionResponseBody?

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
            var model = DeleteSatelliteExtensionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteThreadRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteThreadResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteThreadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteThreadResponseBody?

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
            var model = DeleteThreadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class FetchRemoteMcpToolsRequest : Tea.TeaModel {
    public class Connection : Tea.TeaModel {
        public class Auth : Tea.TeaModel {
            public var keyInfo: [String: String]?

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
                if self.keyInfo != nil {
                    map["keyInfo"] = self.keyInfo!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["keyInfo"] as? [String: String] {
                    self.keyInfo = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var auth: FetchRemoteMcpToolsRequest.Connection.Auth?

        public var endpoint: String?

        public var headers: [String: String]?

        public var platform: String?

        public var timeout: Int64?

        public var transport: String?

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
            if self.endpoint != nil {
                map["endpoint"] = self.endpoint!
            }
            if self.headers != nil {
                map["headers"] = self.headers!
            }
            if self.platform != nil {
                map["platform"] = self.platform!
            }
            if self.timeout != nil {
                map["timeout"] = self.timeout!
            }
            if self.transport != nil {
                map["transport"] = self.transport!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["auth"] as? [String: Any?] {
                var model = FetchRemoteMcpToolsRequest.Connection.Auth()
                model.fromMap(value)
                self.auth = model
            }
            if let value = dict["endpoint"] as? String {
                self.endpoint = value
            }
            if let value = dict["headers"] as? [String: String] {
                self.headers = value
            }
            if let value = dict["platform"] as? String {
                self.platform = value
            }
            if let value = dict["timeout"] as? Int64 {
                self.timeout = value
            }
            if let value = dict["transport"] as? String {
                self.transport = value
            }
        }
    }
    public class Network : Tea.TeaModel {
        public var accessIp: String?

        public var accessPort: Int64?

        public var gatewayId: String?

        public var mcpServerId: String?

        public var mode: String?

        public var region: String?

        public var securityGroupId: String?

        public var vpcId: String?

        public var vswId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessIp != nil {
                map["accessIp"] = self.accessIp!
            }
            if self.accessPort != nil {
                map["accessPort"] = self.accessPort!
            }
            if self.gatewayId != nil {
                map["gatewayId"] = self.gatewayId!
            }
            if self.mcpServerId != nil {
                map["mcpServerId"] = self.mcpServerId!
            }
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.securityGroupId != nil {
                map["securityGroupId"] = self.securityGroupId!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            if self.vswId != nil {
                map["vswId"] = self.vswId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessIp"] as? String {
                self.accessIp = value
            }
            if let value = dict["accessPort"] as? Int64 {
                self.accessPort = value
            }
            if let value = dict["gatewayId"] as? String {
                self.gatewayId = value
            }
            if let value = dict["mcpServerId"] as? String {
                self.mcpServerId = value
            }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["securityGroupId"] as? String {
                self.securityGroupId = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
            if let value = dict["vswId"] as? String {
                self.vswId = value
            }
        }
    }
    public var connection: FetchRemoteMcpToolsRequest.Connection?

    public var network: FetchRemoteMcpToolsRequest.Network?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.connection?.validate()
        try self.network?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.connection != nil {
            map["connection"] = self.connection?.toMap()
        }
        if self.network != nil {
            map["network"] = self.network?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["connection"] as? [String: Any?] {
            var model = FetchRemoteMcpToolsRequest.Connection()
            model.fromMap(value)
            self.connection = model
        }
        if let value = dict["network"] as? [String: Any?] {
            var model = FetchRemoteMcpToolsRequest.Network()
            model.fromMap(value)
            self.network = model
        }
    }
}

public class FetchRemoteMcpToolsResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var tools: String?

    public override init() {
        super.init()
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
            map["requestId"] = self.requestId!
        }
        if self.tools != nil {
            map["tools"] = self.tools!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["tools"] as? String {
            self.tools = value
        }
    }
}

public class FetchRemoteMcpToolsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: FetchRemoteMcpToolsResponseBody?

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
            var model = FetchRemoteMcpToolsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class FetchSatelliteExtensionToolsRequest : Tea.TeaModel {
    public class Mcp : Tea.TeaModel {
        public class Auth : Tea.TeaModel {
            public var keyInfo: [String: String]?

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
                if self.keyInfo != nil {
                    map["keyInfo"] = self.keyInfo!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["keyInfo"] as? [String: String] {
                    self.keyInfo = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var auth: FetchSatelliteExtensionToolsRequest.Mcp.Auth?

        public var headers: [String: String]?

        public var url: String?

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
            if self.headers != nil {
                map["headers"] = self.headers!
            }
            if self.url != nil {
                map["url"] = self.url!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["auth"] as? [String: Any?] {
                var model = FetchSatelliteExtensionToolsRequest.Mcp.Auth()
                model.fromMap(value)
                self.auth = model
            }
            if let value = dict["headers"] as? [String: String] {
                self.headers = value
            }
            if let value = dict["url"] as? String {
                self.url = value
            }
        }
    }
    public var mcp: FetchSatelliteExtensionToolsRequest.Mcp?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.mcp?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.mcp != nil {
            map["mcp"] = self.mcp?.toMap()
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["mcp"] as? [String: Any?] {
            var model = FetchSatelliteExtensionToolsRequest.Mcp()
            model.fromMap(value)
            self.mcp = model
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class FetchSatelliteExtensionToolsResponseBody : Tea.TeaModel {
    public class Mcp : Tea.TeaModel {
        public class ServerInfo : Tea.TeaModel {
            public var name: String?

            public var version: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.version != nil {
                    map["version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["version"] as? String {
                    self.version = value
                }
            }
        }
        public var protocolVersion: String?

        public var serverInfo: FetchSatelliteExtensionToolsResponseBody.Mcp.ServerInfo?

        public var transport: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.serverInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.protocolVersion != nil {
                map["protocolVersion"] = self.protocolVersion!
            }
            if self.serverInfo != nil {
                map["serverInfo"] = self.serverInfo?.toMap()
            }
            if self.transport != nil {
                map["transport"] = self.transport!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["protocolVersion"] as? String {
                self.protocolVersion = value
            }
            if let value = dict["serverInfo"] as? [String: Any?] {
                var model = FetchSatelliteExtensionToolsResponseBody.Mcp.ServerInfo()
                model.fromMap(value)
                self.serverInfo = model
            }
            if let value = dict["transport"] as? String {
                self.transport = value
            }
        }
    }
    public class SkippedTools : Tea.TeaModel {
        public var name: String?

        public var reason: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.reason != nil {
                map["reason"] = self.reason!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["reason"] as? String {
                self.reason = value
            }
        }
    }
    public class Tools : Tea.TeaModel {
        public var name: String?

        public var toolJson: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.toolJson != nil {
                map["toolJson"] = self.toolJson!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["toolJson"] as? String {
                self.toolJson = value
            }
        }
    }
    public var errorCode: String?

    public var errorMessage: String?

    public var machineId: String?

    public var mcp: FetchSatelliteExtensionToolsResponseBody.Mcp?

    public var requestId: String?

    public var skippedTools: [FetchSatelliteExtensionToolsResponseBody.SkippedTools]?

    public var stage: String?

    public var status: String?

    public var tools: [FetchSatelliteExtensionToolsResponseBody.Tools]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.mcp?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.machineId != nil {
            map["machineId"] = self.machineId!
        }
        if self.mcp != nil {
            map["mcp"] = self.mcp?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.skippedTools != nil {
            var tmp : [Any] = []
            for k in self.skippedTools! {
                tmp.append(k.toMap())
            }
            map["skippedTools"] = tmp
        }
        if self.stage != nil {
            map["stage"] = self.stage!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tools != nil {
            var tmp : [Any] = []
            for k in self.tools! {
                tmp.append(k.toMap())
            }
            map["tools"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["machineId"] as? String {
            self.machineId = value
        }
        if let value = dict["mcp"] as? [String: Any?] {
            var model = FetchSatelliteExtensionToolsResponseBody.Mcp()
            model.fromMap(value)
            self.mcp = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["skippedTools"] as? [Any?] {
            var tmp : [FetchSatelliteExtensionToolsResponseBody.SkippedTools] = []
            for v in value {
                if v != nil {
                    var model = FetchSatelliteExtensionToolsResponseBody.SkippedTools()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.skippedTools = tmp
        }
        if let value = dict["stage"] as? String {
            self.stage = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tools"] as? [Any?] {
            var tmp : [FetchSatelliteExtensionToolsResponseBody.Tools] = []
            for v in value {
                if v != nil {
                    var model = FetchSatelliteExtensionToolsResponseBody.Tools()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tools = tmp
        }
    }
}

public class FetchSatelliteExtensionToolsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: FetchSatelliteExtensionToolsResponseBody?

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
            var model = FetchSatelliteExtensionToolsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetArtifactRequest : Tea.TeaModel {
    public var artifactPath: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.artifactPath != nil {
            map["artifactPath"] = self.artifactPath!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["artifactPath"] as? String {
            self.artifactPath = value
        }
    }
}

public class GetArtifactResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: InputStream?

    public override init() {
        super.init()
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
        if let value = dict["body"] as? InputStream {
            self.body = value
        }
    }
}

public class GetArtifactDownloadUrlRequest : Tea.TeaModel {
    public var artifactPath: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.artifactPath != nil {
            map["artifactPath"] = self.artifactPath!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["artifactPath"] as? String {
            self.artifactPath = value
        }
    }
}

public class GetArtifactDownloadUrlResponseBody : Tea.TeaModel {
    public var expire: Int64?

    public var requestId: String?

    public var url: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expire != nil {
            map["expire"] = self.expire!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.url != nil {
            map["url"] = self.url!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["expire"] as? Int64 {
            self.expire = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["url"] as? String {
            self.url = value
        }
    }
}

public class GetArtifactDownloadUrlResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetArtifactDownloadUrlResponseBody?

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
            var model = GetArtifactDownloadUrlResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDigitalEmployeeRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetDigitalEmployeeResponseBody : Tea.TeaModel {
    public class Knowledges : Tea.TeaModel {
        public class Bailian : Tea.TeaModel {
            public var attributes: String?

            public var indexId: String?

            public var region: String?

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
                if self.attributes != nil {
                    map["attributes"] = self.attributes!
                }
                if self.indexId != nil {
                    map["indexId"] = self.indexId!
                }
                if self.region != nil {
                    map["region"] = self.region!
                }
                if self.workspaceId != nil {
                    map["workspaceId"] = self.workspaceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["attributes"] as? String {
                    self.attributes = value
                }
                if let value = dict["indexId"] as? String {
                    self.indexId = value
                }
                if let value = dict["region"] as? String {
                    self.region = value
                }
                if let value = dict["workspaceId"] as? String {
                    self.workspaceId = value
                }
            }
        }
        public var bailian: [GetDigitalEmployeeResponseBody.Knowledges.Bailian]?

        public var sop: [[String: Any]]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bailian != nil {
                var tmp : [Any] = []
                for k in self.bailian! {
                    tmp.append(k.toMap())
                }
                map["bailian"] = tmp
            }
            if self.sop != nil {
                map["sop"] = self.sop!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bailian"] as? [Any?] {
                var tmp : [GetDigitalEmployeeResponseBody.Knowledges.Bailian] = []
                for v in value {
                    if v != nil {
                        var model = GetDigitalEmployeeResponseBody.Knowledges.Bailian()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.bailian = tmp
            }
            if let value = dict["sop"] as? [[String: Any]] {
                self.sop = value
            }
        }
    }
    public class SandboxNetworkPolicy : Tea.TeaModel {
        public var allowCidrs: [String]?

        public var allowFqdns: [String]?

        public var enableAcl: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.allowCidrs != nil {
                map["allowCidrs"] = self.allowCidrs!
            }
            if self.allowFqdns != nil {
                map["allowFqdns"] = self.allowFqdns!
            }
            if self.enableAcl != nil {
                map["enableAcl"] = self.enableAcl!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["allowCidrs"] as? [String] {
                self.allowCidrs = value
            }
            if let value = dict["allowFqdns"] as? [String] {
                self.allowFqdns = value
            }
            if let value = dict["enableAcl"] as? Bool {
                self.enableAcl = value
            }
        }
    }
    public class ToolPolicy : Tea.TeaModel {
        public class Aliyun : Tea.TeaModel {
            public class Statements : Tea.TeaModel {
                public var actions: [String]?

                public var apiVersion: String?

                public var decision: String?

                public var product: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.actions != nil {
                        map["actions"] = self.actions!
                    }
                    if self.apiVersion != nil {
                        map["apiVersion"] = self.apiVersion!
                    }
                    if self.decision != nil {
                        map["decision"] = self.decision!
                    }
                    if self.product != nil {
                        map["product"] = self.product!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["actions"] as? [String] {
                        self.actions = value
                    }
                    if let value = dict["apiVersion"] as? String {
                        self.apiVersion = value
                    }
                    if let value = dict["decision"] as? String {
                        self.decision = value
                    }
                    if let value = dict["product"] as? String {
                        self.product = value
                    }
                }
            }
            public var autoPassPolicy: [String]?

            public var denyPolicy: [String]?

            public var enable: Bool?

            public var statements: [GetDigitalEmployeeResponseBody.ToolPolicy.Aliyun.Statements]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.autoPassPolicy != nil {
                    map["autoPassPolicy"] = self.autoPassPolicy!
                }
                if self.denyPolicy != nil {
                    map["denyPolicy"] = self.denyPolicy!
                }
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.statements != nil {
                    var tmp : [Any] = []
                    for k in self.statements! {
                        tmp.append(k.toMap())
                    }
                    map["statements"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["autoPassPolicy"] as? [String] {
                    self.autoPassPolicy = value
                }
                if let value = dict["denyPolicy"] as? [String] {
                    self.denyPolicy = value
                }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["statements"] as? [Any?] {
                    var tmp : [GetDigitalEmployeeResponseBody.ToolPolicy.Aliyun.Statements] = []
                    for v in value {
                        if v != nil {
                            var model = GetDigitalEmployeeResponseBody.ToolPolicy.Aliyun.Statements()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.statements = tmp
                }
            }
        }
        public class Global : Tea.TeaModel {
            public var autoPassPolicy: [AutoPassPolicy]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.autoPassPolicy != nil {
                    var tmp : [Any] = []
                    for k in self.autoPassPolicy! {
                        tmp.append(k.toMap())
                    }
                    map["autoPassPolicy"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["autoPassPolicy"] as? [Any?] {
                    var tmp : [AutoPassPolicy] = []
                    for v in value {
                        if v != nil {
                            var model = AutoPassPolicy()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.autoPassPolicy = tmp
                }
            }
        }
        public var aliyun: GetDigitalEmployeeResponseBody.ToolPolicy.Aliyun?

        public var global: GetDigitalEmployeeResponseBody.ToolPolicy.Global?

        public var hooks: [Hook]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.aliyun?.validate()
            try self.global?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aliyun != nil {
                map["aliyun"] = self.aliyun?.toMap()
            }
            if self.global != nil {
                map["global"] = self.global?.toMap()
            }
            if self.hooks != nil {
                var tmp : [Any] = []
                for k in self.hooks! {
                    tmp.append(k.toMap())
                }
                map["hooks"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["aliyun"] as? [String: Any?] {
                var model = GetDigitalEmployeeResponseBody.ToolPolicy.Aliyun()
                model.fromMap(value)
                self.aliyun = model
            }
            if let value = dict["global"] as? [String: Any?] {
                var model = GetDigitalEmployeeResponseBody.ToolPolicy.Global()
                model.fromMap(value)
                self.global = model
            }
            if let value = dict["hooks"] as? [Any?] {
                var tmp : [Hook] = []
                for v in value {
                    if v != nil {
                        var model = Hook()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.hooks = tmp
            }
        }
    }
    public var attributes: [String: String]?

    public var channel: String?

    public var createTime: String?

    public var defaultRule: String?

    public var description_: String?

    public var displayName: String?

    public var employeeType: String?

    public var knowledges: GetDigitalEmployeeResponseBody.Knowledges?

    public var name: String?

    public var regionId: String?

    public var requestId: String?

    public var resourceGroupId: String?

    public var roleArn: String?

    public var sandboxNetworkPolicy: GetDigitalEmployeeResponseBody.SandboxNetworkPolicy?

    public var status: Int32?

    public var tags: [Tag]?

    public var toolPolicy: GetDigitalEmployeeResponseBody.ToolPolicy?

    public var updateTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.knowledges?.validate()
        try self.sandboxNetworkPolicy?.validate()
        try self.toolPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.attributes != nil {
            map["attributes"] = self.attributes!
        }
        if self.channel != nil {
            map["channel"] = self.channel!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.defaultRule != nil {
            map["defaultRule"] = self.defaultRule!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.employeeType != nil {
            map["employeeType"] = self.employeeType!
        }
        if self.knowledges != nil {
            map["knowledges"] = self.knowledges?.toMap()
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.roleArn != nil {
            map["roleArn"] = self.roleArn!
        }
        if self.sandboxNetworkPolicy != nil {
            map["sandboxNetworkPolicy"] = self.sandboxNetworkPolicy?.toMap()
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        if self.toolPolicy != nil {
            map["toolPolicy"] = self.toolPolicy?.toMap()
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["attributes"] as? [String: String] {
            self.attributes = value
        }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["defaultRule"] as? String {
            self.defaultRule = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["employeeType"] as? String {
            self.employeeType = value
        }
        if let value = dict["knowledges"] as? [String: Any?] {
            var model = GetDigitalEmployeeResponseBody.Knowledges()
            model.fromMap(value)
            self.knowledges = model
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["roleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["sandboxNetworkPolicy"] as? [String: Any?] {
            var model = GetDigitalEmployeeResponseBody.SandboxNetworkPolicy()
            model.fromMap(value)
            self.sandboxNetworkPolicy = model
        }
        if let value = dict["status"] as? Int32 {
            self.status = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [Tag] = []
            for v in value {
                if v != nil {
                    var model = Tag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["toolPolicy"] as? [String: Any?] {
            var model = GetDigitalEmployeeResponseBody.ToolPolicy()
            model.fromMap(value)
            self.toolPolicy = model
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class GetDigitalEmployeeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDigitalEmployeeResponseBody?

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
            var model = GetDigitalEmployeeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDigitalEmployeeEntityDataRequest : Tea.TeaModel {
    public var from: Int64?

    public var query: String?

    public var to: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.from != nil {
            map["from"] = self.from!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        if self.to != nil {
            map["to"] = self.to!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["from"] as? Int64 {
            self.from = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
        if let value = dict["to"] as? Int64 {
            self.to = value
        }
    }
}

public class GetDigitalEmployeeEntityDataResponseBody : Tea.TeaModel {
    public class ResponseStatus : Tea.TeaModel {
        public class StatusItem : Tea.TeaModel {
            public var code: String?

            public var level: String?

            public var message: String?

            public var suggestion: String?

            public override init() {
                super.init()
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
                if self.level != nil {
                    map["level"] = self.level!
                }
                if self.message != nil {
                    map["message"] = self.message!
                }
                if self.suggestion != nil {
                    map["suggestion"] = self.suggestion!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["code"] as? String {
                    self.code = value
                }
                if let value = dict["level"] as? String {
                    self.level = value
                }
                if let value = dict["message"] as? String {
                    self.message = value
                }
                if let value = dict["suggestion"] as? String {
                    self.suggestion = value
                }
            }
        }
        public var level: String?

        public var result: String?

        public var retryPolicy: String?

        public var statusItem: [GetDigitalEmployeeEntityDataResponseBody.ResponseStatus.StatusItem]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.level != nil {
                map["level"] = self.level!
            }
            if self.result != nil {
                map["result"] = self.result!
            }
            if self.retryPolicy != nil {
                map["retryPolicy"] = self.retryPolicy!
            }
            if self.statusItem != nil {
                var tmp : [Any] = []
                for k in self.statusItem! {
                    tmp.append(k.toMap())
                }
                map["statusItem"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["level"] as? String {
                self.level = value
            }
            if let value = dict["result"] as? String {
                self.result = value
            }
            if let value = dict["retryPolicy"] as? String {
                self.retryPolicy = value
            }
            if let value = dict["statusItem"] as? [Any?] {
                var tmp : [GetDigitalEmployeeEntityDataResponseBody.ResponseStatus.StatusItem] = []
                for v in value {
                    if v != nil {
                        var model = GetDigitalEmployeeEntityDataResponseBody.ResponseStatus.StatusItem()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.statusItem = tmp
            }
        }
    }
    public var data: [[String]]?

    public var header: [String]?

    public var requestId: String?

    public var responseStatus: GetDigitalEmployeeEntityDataResponseBody.ResponseStatus?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.responseStatus?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.data != nil {
            map["data"] = self.data!
        }
        if self.header != nil {
            map["header"] = self.header!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.responseStatus != nil {
            map["responseStatus"] = self.responseStatus?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [[String]] {
            self.data = value
        }
        if let value = dict["header"] as? [String] {
            self.header = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["responseStatus"] as? [String: Any?] {
            var model = GetDigitalEmployeeEntityDataResponseBody.ResponseStatus()
            model.fromMap(value)
            self.responseStatus = model
        }
    }
}

public class GetDigitalEmployeeEntityDataResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDigitalEmployeeEntityDataResponseBody?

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
            var model = GetDigitalEmployeeEntityDataResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDigitalEmployeeSkillRequest : Tea.TeaModel {
    public var version: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class GetDigitalEmployeeSkillResponseBody : Tea.TeaModel {
    public class Files : Tea.TeaModel {
        public var content: String?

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
            if self.content != nil {
                map["content"] = self.content!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["content"] as? String {
                self.content = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
        }
    }
    public var createTime: String?

    public var description_: String?

    public var displayName: String?

    public var enable: Bool?

    public var files: [GetDigitalEmployeeSkillResponseBody.Files]?

    public var remark: String?

    public var requestId: String?

    public var skillName: String?

    public var updateTime: String?

    public var version: String?

    public override init() {
        super.init()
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
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enable != nil {
            map["enable"] = self.enable!
        }
        if self.files != nil {
            var tmp : [Any] = []
            for k in self.files! {
                tmp.append(k.toMap())
            }
            map["files"] = tmp
        }
        if self.remark != nil {
            map["remark"] = self.remark!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.skillName != nil {
            map["skillName"] = self.skillName!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enable"] as? Bool {
            self.enable = value
        }
        if let value = dict["files"] as? [Any?] {
            var tmp : [GetDigitalEmployeeSkillResponseBody.Files] = []
            for v in value {
                if v != nil {
                    var model = GetDigitalEmployeeSkillResponseBody.Files()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.files = tmp
        }
        if let value = dict["remark"] as? String {
            self.remark = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["skillName"] as? String {
            self.skillName = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class GetDigitalEmployeeSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDigitalEmployeeSkillResponseBody?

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
            var model = GetDigitalEmployeeSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDigitalEmployeeUmodelRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetDigitalEmployeeUmodelResponseBody : Tea.TeaModel {
    public class CommonSchemaRef : Tea.TeaModel {
        public var group: String?

        public var version: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.group != nil {
                map["group"] = self.group!
            }
            if self.version != nil {
                map["version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["group"] as? String {
                self.group = value
            }
            if let value = dict["version"] as? String {
                self.version = value
            }
        }
    }
    public var commonSchemaRef: [GetDigitalEmployeeUmodelResponseBody.CommonSchemaRef]?

    public var description_: String?

    public var name: String?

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
        if self.commonSchemaRef != nil {
            var tmp : [Any] = []
            for k in self.commonSchemaRef! {
                tmp.append(k.toMap())
            }
            map["commonSchemaRef"] = tmp
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["commonSchemaRef"] as? [Any?] {
            var tmp : [GetDigitalEmployeeUmodelResponseBody.CommonSchemaRef] = []
            for v in value {
                if v != nil {
                    var model = GetDigitalEmployeeUmodelResponseBody.CommonSchemaRef()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.commonSchemaRef = tmp
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetDigitalEmployeeUmodelResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDigitalEmployeeUmodelResponseBody?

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
            var model = GetDigitalEmployeeUmodelResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetMcpServiceRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetMcpServiceResponseBody : Tea.TeaModel {
    public class McpService : Tea.TeaModel {
        public class Connection : Tea.TeaModel {
            public class Auth : Tea.TeaModel {
                public var keyInfo: [String: String]?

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
                    if self.keyInfo != nil {
                        map["keyInfo"] = self.keyInfo!
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["keyInfo"] as? [String: String] {
                        self.keyInfo = value
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public var auth: GetMcpServiceResponseBody.McpService.Connection.Auth?

            public var endpoint: String?

            public var headers: [String: String]?

            public var platform: String?

            public var timeout: Int64?

            public var transport: String?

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
                if self.endpoint != nil {
                    map["endpoint"] = self.endpoint!
                }
                if self.headers != nil {
                    map["headers"] = self.headers!
                }
                if self.platform != nil {
                    map["platform"] = self.platform!
                }
                if self.timeout != nil {
                    map["timeout"] = self.timeout!
                }
                if self.transport != nil {
                    map["transport"] = self.transport!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["auth"] as? [String: Any?] {
                    var model = GetMcpServiceResponseBody.McpService.Connection.Auth()
                    model.fromMap(value)
                    self.auth = model
                }
                if let value = dict["endpoint"] as? String {
                    self.endpoint = value
                }
                if let value = dict["headers"] as? [String: String] {
                    self.headers = value
                }
                if let value = dict["platform"] as? String {
                    self.platform = value
                }
                if let value = dict["timeout"] as? Int64 {
                    self.timeout = value
                }
                if let value = dict["transport"] as? String {
                    self.transport = value
                }
            }
        }
        public class Network : Tea.TeaModel {
            public var accessIp: String?

            public var accessPort: Int64?

            public var gatewayId: String?

            public var mcpServerId: String?

            public var mode: String?

            public var region: String?

            public var securityGroupId: String?

            public var vpcId: String?

            public var vswId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessIp != nil {
                    map["accessIp"] = self.accessIp!
                }
                if self.accessPort != nil {
                    map["accessPort"] = self.accessPort!
                }
                if self.gatewayId != nil {
                    map["gatewayId"] = self.gatewayId!
                }
                if self.mcpServerId != nil {
                    map["mcpServerId"] = self.mcpServerId!
                }
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.region != nil {
                    map["region"] = self.region!
                }
                if self.securityGroupId != nil {
                    map["securityGroupId"] = self.securityGroupId!
                }
                if self.vpcId != nil {
                    map["vpcId"] = self.vpcId!
                }
                if self.vswId != nil {
                    map["vswId"] = self.vswId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accessIp"] as? String {
                    self.accessIp = value
                }
                if let value = dict["accessPort"] as? Int64 {
                    self.accessPort = value
                }
                if let value = dict["gatewayId"] as? String {
                    self.gatewayId = value
                }
                if let value = dict["mcpServerId"] as? String {
                    self.mcpServerId = value
                }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["region"] as? String {
                    self.region = value
                }
                if let value = dict["securityGroupId"] as? String {
                    self.securityGroupId = value
                }
                if let value = dict["vpcId"] as? String {
                    self.vpcId = value
                }
                if let value = dict["vswId"] as? String {
                    self.vswId = value
                }
            }
        }
        public class Tools : Tea.TeaModel {
            public var annotations: [String: Any]?

            public var confirm: Bool?

            public var description_: String?

            public var displayName: String?

            public var enable: Bool?

            public var execution: [String: Any]?

            public var icons: [[String: Any]]?

            public var inputSchema: [String: Any]?

            public var name: String?

            public var outputSchema: [String: Any]?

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
                if self.annotations != nil {
                    map["annotations"] = self.annotations!
                }
                if self.confirm != nil {
                    map["confirm"] = self.confirm!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.execution != nil {
                    map["execution"] = self.execution!
                }
                if self.icons != nil {
                    map["icons"] = self.icons!
                }
                if self.inputSchema != nil {
                    map["inputSchema"] = self.inputSchema!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.outputSchema != nil {
                    map["outputSchema"] = self.outputSchema!
                }
                if self.title != nil {
                    map["title"] = self.title!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["annotations"] as? [String: Any] {
                    self.annotations = value
                }
                if let value = dict["confirm"] as? Bool {
                    self.confirm = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["execution"] as? [String: Any] {
                    self.execution = value
                }
                if let value = dict["icons"] as? [[String: Any]] {
                    self.icons = value
                }
                if let value = dict["inputSchema"] as? [String: Any] {
                    self.inputSchema = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["outputSchema"] as? [String: Any] {
                    self.outputSchema = value
                }
                if let value = dict["title"] as? String {
                    self.title = value
                }
            }
        }
        public var connection: GetMcpServiceResponseBody.McpService.Connection?

        public var description_: String?

        public var displayName: String?

        public var enable: Bool?

        public var mcpServiceName: String?

        public var network: GetMcpServiceResponseBody.McpService.Network?

        public var tools: [GetMcpServiceResponseBody.McpService.Tools]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.connection?.validate()
            try self.network?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.connection != nil {
                map["connection"] = self.connection?.toMap()
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.mcpServiceName != nil {
                map["mcpServiceName"] = self.mcpServiceName!
            }
            if self.network != nil {
                map["network"] = self.network?.toMap()
            }
            if self.tools != nil {
                var tmp : [Any] = []
                for k in self.tools! {
                    tmp.append(k.toMap())
                }
                map["tools"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["connection"] as? [String: Any?] {
                var model = GetMcpServiceResponseBody.McpService.Connection()
                model.fromMap(value)
                self.connection = model
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["mcpServiceName"] as? String {
                self.mcpServiceName = value
            }
            if let value = dict["network"] as? [String: Any?] {
                var model = GetMcpServiceResponseBody.McpService.Network()
                model.fromMap(value)
                self.network = model
            }
            if let value = dict["tools"] as? [Any?] {
                var tmp : [GetMcpServiceResponseBody.McpService.Tools] = []
                for v in value {
                    if v != nil {
                        var model = GetMcpServiceResponseBody.McpService.Tools()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tools = tmp
            }
        }
    }
    public var mcpService: GetMcpServiceResponseBody.McpService?

    public var regionId: String?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.mcpService?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.mcpService != nil {
            map["mcpService"] = self.mcpService?.toMap()
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["mcpService"] as? [String: Any?] {
            var model = GetMcpServiceResponseBody.McpService()
            model.fromMap(value)
            self.mcpService = model
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetMcpServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetMcpServiceResponseBody?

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
            var model = GetMcpServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetMissionRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetMissionResponseBody : Tea.TeaModel {
    public class Blueprint : Tea.TeaModel {
        public class Calendar : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var delay: Int32?

            public var description_: String?

            public var displayName: String?

            public var enabled: Bool?

            public var id: String?

            public var priority: Int32?

            public var prompt: String?

            public var rrule: String?

            public var runImmediately: Bool?

            public var timeZone: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.delay != nil {
                    map["delay"] = self.delay!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.rrule != nil {
                    map["rrule"] = self.rrule!
                }
                if self.runImmediately != nil {
                    map["runImmediately"] = self.runImmediately!
                }
                if self.timeZone != nil {
                    map["timeZone"] = self.timeZone!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["delay"] as? Int32 {
                    self.delay = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["rrule"] as? String {
                    self.rrule = value
                }
                if let value = dict["runImmediately"] as? Bool {
                    self.runImmediately = value
                }
                if let value = dict["timeZone"] as? String {
                    self.timeZone = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
            }
        }
        public class Cron : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var cronExpression: String?

            public var delay: Int32?

            public var description_: String?

            public var displayName: String?

            public var enabled: Bool?

            public var id: String?

            public var priority: Int32?

            public var prompt: String?

            public var runImmediately: Bool?

            public var timeZone: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.cronExpression != nil {
                    map["cronExpression"] = self.cronExpression!
                }
                if self.delay != nil {
                    map["delay"] = self.delay!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.runImmediately != nil {
                    map["runImmediately"] = self.runImmediately!
                }
                if self.timeZone != nil {
                    map["timeZone"] = self.timeZone!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["cronExpression"] as? String {
                    self.cronExpression = value
                }
                if let value = dict["delay"] as? Int32 {
                    self.delay = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["runImmediately"] as? Bool {
                    self.runImmediately = value
                }
                if let value = dict["timeZone"] as? String {
                    self.timeZone = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
            }
        }
        public class Event : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var debounceSeconds: Int32?

            public var description_: String?

            public var displayName: String?

            public var enabled: Bool?

            public var id: String?

            public var logstore: String?

            public var maxConcurrency: Int32?

            public var priority: Int32?

            public var project: String?

            public var prompt: String?

            public var spl: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public var workspace: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.debounceSeconds != nil {
                    map["debounceSeconds"] = self.debounceSeconds!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.logstore != nil {
                    map["logstore"] = self.logstore!
                }
                if self.maxConcurrency != nil {
                    map["maxConcurrency"] = self.maxConcurrency!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.project != nil {
                    map["project"] = self.project!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.spl != nil {
                    map["spl"] = self.spl!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                if self.workspace != nil {
                    map["workspace"] = self.workspace!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["debounceSeconds"] as? Int32 {
                    self.debounceSeconds = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["logstore"] as? String {
                    self.logstore = value
                }
                if let value = dict["maxConcurrency"] as? Int32 {
                    self.maxConcurrency = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["project"] as? String {
                    self.project = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["spl"] as? String {
                    self.spl = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
                if let value = dict["workspace"] as? String {
                    self.workspace = value
                }
            }
        }
        public var calendar: [GetMissionResponseBody.Blueprint.Calendar]?

        public var cron: [GetMissionResponseBody.Blueprint.Cron]?

        public var event: [GetMissionResponseBody.Blueprint.Event]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.calendar != nil {
                var tmp : [Any] = []
                for k in self.calendar! {
                    tmp.append(k.toMap())
                }
                map["calendar"] = tmp
            }
            if self.cron != nil {
                var tmp : [Any] = []
                for k in self.cron! {
                    tmp.append(k.toMap())
                }
                map["cron"] = tmp
            }
            if self.event != nil {
                var tmp : [Any] = []
                for k in self.event! {
                    tmp.append(k.toMap())
                }
                map["event"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["calendar"] as? [Any?] {
                var tmp : [GetMissionResponseBody.Blueprint.Calendar] = []
                for v in value {
                    if v != nil {
                        var model = GetMissionResponseBody.Blueprint.Calendar()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.calendar = tmp
            }
            if let value = dict["cron"] as? [Any?] {
                var tmp : [GetMissionResponseBody.Blueprint.Cron] = []
                for v in value {
                    if v != nil {
                        var model = GetMissionResponseBody.Blueprint.Cron()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.cron = tmp
            }
            if let value = dict["event"] as? [Any?] {
                var tmp : [GetMissionResponseBody.Blueprint.Event] = []
                for v in value {
                    if v != nil {
                        var model = GetMissionResponseBody.Blueprint.Event()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.event = tmp
            }
        }
    }
    public class Configuration : Tea.TeaModel {
        public var credits: Int32?

        public var customConfig: [String: Any]?

        public var enableShareToken: Bool?

        public var modelConfig: String?

        public var plan: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.credits != nil {
                map["credits"] = self.credits!
            }
            if self.customConfig != nil {
                map["customConfig"] = self.customConfig!
            }
            if self.enableShareToken != nil {
                map["enableShareToken"] = self.enableShareToken!
            }
            if self.modelConfig != nil {
                map["modelConfig"] = self.modelConfig!
            }
            if self.plan != nil {
                map["plan"] = self.plan!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["credits"] as? Int32 {
                self.credits = value
            }
            if let value = dict["customConfig"] as? [String: Any] {
                self.customConfig = value
            }
            if let value = dict["enableShareToken"] as? Bool {
                self.enableShareToken = value
            }
            if let value = dict["modelConfig"] as? String {
                self.modelConfig = value
            }
            if let value = dict["plan"] as? String {
                self.plan = value
            }
        }
    }
    public class Notification : Tea.TeaModel {
        public var call: [String]?

        public var connector: [String: [MissionConnectorTarget]]?

        public var contactGroup: [String]?

        public var dingtalk: [String]?

        public var email: [String]?

        public var feishu: [String]?

        public var slack: [String]?

        public var sms: [String]?

        public var webhook: [String]?

        public var wechat: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.call != nil {
                map["call"] = self.call!
            }
            if self.connector != nil {
                var tmp : [String: Any] = [:]
                for (k, v) in self.connector! {
                    var l1 : [Any] = []
                    for k1 in v {
                        l1.append(k1.toMap())
                    }
                    tmp[k] = l1
                }
                map["connector"] = tmp
            }
            if self.contactGroup != nil {
                map["contactGroup"] = self.contactGroup!
            }
            if self.dingtalk != nil {
                map["dingtalk"] = self.dingtalk!
            }
            if self.email != nil {
                map["email"] = self.email!
            }
            if self.feishu != nil {
                map["feishu"] = self.feishu!
            }
            if self.slack != nil {
                map["slack"] = self.slack!
            }
            if self.sms != nil {
                map["sms"] = self.sms!
            }
            if self.webhook != nil {
                map["webhook"] = self.webhook!
            }
            if self.wechat != nil {
                map["wechat"] = self.wechat!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["call"] as? [String] {
                self.call = value
            }
            if let value = dict["connector"] as? [String: Any?] {
                var tmp : [String: [MissionConnectorTarget]] = [:]
                for (k, v) in value {
                    var l1 : [MissionConnectorTarget] = []
                    for v1 in v as! [Any?] {
                        if v1 != nil {
                            var model = MissionConnectorTarget()
                            if v1 != nil {
                                model.fromMap(v1 as? [String: Any?])
                            }
                            l1.append(model)
                        }
                    }
                    tmp[k] = l1
                }
                self.connector = tmp
            }
            if let value = dict["contactGroup"] as? [String] {
                self.contactGroup = value
            }
            if let value = dict["dingtalk"] as? [String] {
                self.dingtalk = value
            }
            if let value = dict["email"] as? [String] {
                self.email = value
            }
            if let value = dict["feishu"] as? [String] {
                self.feishu = value
            }
            if let value = dict["slack"] as? [String] {
                self.slack = value
            }
            if let value = dict["sms"] as? [String] {
                self.sms = value
            }
            if let value = dict["webhook"] as? [String] {
                self.webhook = value
            }
            if let value = dict["wechat"] as? [String] {
                self.wechat = value
            }
        }
    }
    public class NotificationPolicy : Tea.TeaModel {
        public var hilChannels: [String: [MissionConnectorTarget]]?

        public var region: String?

        public var workspace: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.hilChannels != nil {
                var tmp : [String: Any] = [:]
                for (k, v) in self.hilChannels! {
                    var l1 : [Any] = []
                    for k1 in v {
                        l1.append(k1.toMap())
                    }
                    tmp[k] = l1
                }
                map["hilChannels"] = tmp
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.workspace != nil {
                map["workspace"] = self.workspace!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["hilChannels"] as? [String: Any?] {
                var tmp : [String: [MissionConnectorTarget]] = [:]
                for (k, v) in value {
                    var l1 : [MissionConnectorTarget] = []
                    for v1 in v as! [Any?] {
                        if v1 != nil {
                            var model = MissionConnectorTarget()
                            if v1 != nil {
                                model.fromMap(v1 as? [String: Any?])
                            }
                            l1.append(model)
                        }
                    }
                    tmp[k] = l1
                }
                self.hilChannels = tmp
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["workspace"] as? String {
                self.workspace = value
            }
        }
    }
    public var blueprint: GetMissionResponseBody.Blueprint?

    public var configuration: GetMissionResponseBody.Configuration?

    public var createTime: String?

    public var description_: String?

    public var digitalEmployeeName: String?

    public var displayName: String?

    public var enabled: Bool?

    public var name: String?

    public var notification: GetMissionResponseBody.Notification?

    public var notificationPolicy: GetMissionResponseBody.NotificationPolicy?

    public var requestId: String?

    public var updateTime: String?

    public var variables: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.blueprint?.validate()
        try self.configuration?.validate()
        try self.notification?.validate()
        try self.notificationPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.blueprint != nil {
            map["blueprint"] = self.blueprint?.toMap()
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration?.toMap()
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.digitalEmployeeName != nil {
            map["digitalEmployeeName"] = self.digitalEmployeeName!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.notification != nil {
            map["notification"] = self.notification?.toMap()
        }
        if self.notificationPolicy != nil {
            map["notificationPolicy"] = self.notificationPolicy?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        if self.variables != nil {
            map["variables"] = self.variables!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["blueprint"] as? [String: Any?] {
            var model = GetMissionResponseBody.Blueprint()
            model.fromMap(value)
            self.blueprint = model
        }
        if let value = dict["configuration"] as? [String: Any?] {
            var model = GetMissionResponseBody.Configuration()
            model.fromMap(value)
            self.configuration = model
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["digitalEmployeeName"] as? String {
            self.digitalEmployeeName = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["notification"] as? [String: Any?] {
            var model = GetMissionResponseBody.Notification()
            model.fromMap(value)
            self.notification = model
        }
        if let value = dict["notificationPolicy"] as? [String: Any?] {
            var model = GetMissionResponseBody.NotificationPolicy()
            model.fromMap(value)
            self.notificationPolicy = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
        if let value = dict["variables"] as? [String: Any] {
            self.variables = value
        }
    }
}

public class GetMissionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetMissionResponseBody?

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
            var model = GetMissionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSatelliteRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetSatelliteResponseBody : Tea.TeaModel {
    public class Satellite : Tea.TeaModel {
        public var createTime: String?

        public var description_: String?

        public var satelliteId: String?

        public var satelliteName: String?

        public var token: String?

        public var updateTime: String?

        public override init() {
            super.init()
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
            if self.satelliteId != nil {
                map["satelliteId"] = self.satelliteId!
            }
            if self.satelliteName != nil {
                map["satelliteName"] = self.satelliteName!
            }
            if self.token != nil {
                map["token"] = self.token!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["satelliteId"] as? String {
                self.satelliteId = value
            }
            if let value = dict["satelliteName"] as? String {
                self.satelliteName = value
            }
            if let value = dict["token"] as? String {
                self.token = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var requestId: String?

    public var satellite: GetSatelliteResponseBody.Satellite?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.satellite?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.satellite != nil {
            map["satellite"] = self.satellite?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["satellite"] as? [String: Any?] {
            var model = GetSatelliteResponseBody.Satellite()
            model.fromMap(value)
            self.satellite = model
        }
    }
}

public class GetSatelliteResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSatelliteResponseBody?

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
            var model = GetSatelliteResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSatelliteExtensionRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetSatelliteExtensionResponseBody : Tea.TeaModel {
    public class Extension_ : Tea.TeaModel {
        public class Mcp : Tea.TeaModel {
            public class Auth : Tea.TeaModel {
                public var keyInfo: [String: String]?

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
                    if self.keyInfo != nil {
                        map["keyInfo"] = self.keyInfo!
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["keyInfo"] as? [String: String] {
                        self.keyInfo = value
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public var auth: GetSatelliteExtensionResponseBody.Extension_.Mcp.Auth?

            public var headers: [String: String]?

            public var url: String?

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
                if self.headers != nil {
                    map["headers"] = self.headers!
                }
                if self.url != nil {
                    map["url"] = self.url!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["auth"] as? [String: Any?] {
                    var model = GetSatelliteExtensionResponseBody.Extension_.Mcp.Auth()
                    model.fromMap(value)
                    self.auth = model
                }
                if let value = dict["headers"] as? [String: String] {
                    self.headers = value
                }
                if let value = dict["url"] as? String {
                    self.url = value
                }
            }
        }
        public class State : Tea.TeaModel {
            public class Mcp : Tea.TeaModel {
                public class ServerInfo : Tea.TeaModel {
                    public var name: String?

                    public var version: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.name != nil {
                            map["name"] = self.name!
                        }
                        if self.version != nil {
                            map["version"] = self.version!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["name"] as? String {
                            self.name = value
                        }
                        if let value = dict["version"] as? String {
                            self.version = value
                        }
                    }
                }
                public var protocolVersion: String?

                public var serverInfo: GetSatelliteExtensionResponseBody.Extension_.State.Mcp.ServerInfo?

                public var transport: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.serverInfo?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.protocolVersion != nil {
                        map["protocolVersion"] = self.protocolVersion!
                    }
                    if self.serverInfo != nil {
                        map["serverInfo"] = self.serverInfo?.toMap()
                    }
                    if self.transport != nil {
                        map["transport"] = self.transport!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["protocolVersion"] as? String {
                        self.protocolVersion = value
                    }
                    if let value = dict["serverInfo"] as? [String: Any?] {
                        var model = GetSatelliteExtensionResponseBody.Extension_.State.Mcp.ServerInfo()
                        model.fromMap(value)
                        self.serverInfo = model
                    }
                    if let value = dict["transport"] as? String {
                        self.transport = value
                    }
                }
            }
            public class SkippedTools : Tea.TeaModel {
                public var name: String?

                public var reason: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    if self.reason != nil {
                        map["reason"] = self.reason!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                    if let value = dict["reason"] as? String {
                        self.reason = value
                    }
                }
            }
            public class Tools : Tea.TeaModel {
                public var effectiveMode: String?

                public var name: String?

                public var toolJson: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.effectiveMode != nil {
                        map["effectiveMode"] = self.effectiveMode!
                    }
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    if self.toolJson != nil {
                        map["toolJson"] = self.toolJson!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["effectiveMode"] as? String {
                        self.effectiveMode = value
                    }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                    if let value = dict["toolJson"] as? String {
                        self.toolJson = value
                    }
                }
            }
            public var catalogAt: String?

            public var errorCode: String?

            public var errorMessage: String?

            public var mcp: GetSatelliteExtensionResponseBody.Extension_.State.Mcp?

            public var skippedTools: [GetSatelliteExtensionResponseBody.Extension_.State.SkippedTools]?

            public var stage: String?

            public var status: String?

            public var tools: [GetSatelliteExtensionResponseBody.Extension_.State.Tools]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.mcp?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.catalogAt != nil {
                    map["catalogAt"] = self.catalogAt!
                }
                if self.errorCode != nil {
                    map["errorCode"] = self.errorCode!
                }
                if self.errorMessage != nil {
                    map["errorMessage"] = self.errorMessage!
                }
                if self.mcp != nil {
                    map["mcp"] = self.mcp?.toMap()
                }
                if self.skippedTools != nil {
                    var tmp : [Any] = []
                    for k in self.skippedTools! {
                        tmp.append(k.toMap())
                    }
                    map["skippedTools"] = tmp
                }
                if self.stage != nil {
                    map["stage"] = self.stage!
                }
                if self.status != nil {
                    map["status"] = self.status!
                }
                if self.tools != nil {
                    var tmp : [Any] = []
                    for k in self.tools! {
                        tmp.append(k.toMap())
                    }
                    map["tools"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["catalogAt"] as? String {
                    self.catalogAt = value
                }
                if let value = dict["errorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["errorMessage"] as? String {
                    self.errorMessage = value
                }
                if let value = dict["mcp"] as? [String: Any?] {
                    var model = GetSatelliteExtensionResponseBody.Extension_.State.Mcp()
                    model.fromMap(value)
                    self.mcp = model
                }
                if let value = dict["skippedTools"] as? [Any?] {
                    var tmp : [GetSatelliteExtensionResponseBody.Extension_.State.SkippedTools] = []
                    for v in value {
                        if v != nil {
                            var model = GetSatelliteExtensionResponseBody.Extension_.State.SkippedTools()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.skippedTools = tmp
                }
                if let value = dict["stage"] as? String {
                    self.stage = value
                }
                if let value = dict["status"] as? String {
                    self.status = value
                }
                if let value = dict["tools"] as? [Any?] {
                    var tmp : [GetSatelliteExtensionResponseBody.Extension_.State.Tools] = []
                    for v in value {
                        if v != nil {
                            var model = GetSatelliteExtensionResponseBody.Extension_.State.Tools()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.tools = tmp
                }
            }
        }
        public class ToolPolicies : Tea.TeaModel {
            public var mode: String?

            public var toolName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.toolName != nil {
                    map["toolName"] = self.toolName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["toolName"] as? String {
                    self.toolName = value
                }
            }
        }
        public var createTime: String?

        public var defaultToolMode: String?

        public var description_: String?

        public var displayName: String?

        public var enabled: Bool?

        public var extensionName: String?

        public var mcp: GetSatelliteExtensionResponseBody.Extension_.Mcp?

        public var state: GetSatelliteExtensionResponseBody.Extension_.State?

        public var toolPolicies: [GetSatelliteExtensionResponseBody.Extension_.ToolPolicies]?

        public var type: String?

        public var updateTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.mcp?.validate()
            try self.state?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.defaultToolMode != nil {
                map["defaultToolMode"] = self.defaultToolMode!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enabled != nil {
                map["enabled"] = self.enabled!
            }
            if self.extensionName != nil {
                map["extensionName"] = self.extensionName!
            }
            if self.mcp != nil {
                map["mcp"] = self.mcp?.toMap()
            }
            if self.state != nil {
                map["state"] = self.state?.toMap()
            }
            if self.toolPolicies != nil {
                var tmp : [Any] = []
                for k in self.toolPolicies! {
                    tmp.append(k.toMap())
                }
                map["toolPolicies"] = tmp
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["defaultToolMode"] as? String {
                self.defaultToolMode = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enabled"] as? Bool {
                self.enabled = value
            }
            if let value = dict["extensionName"] as? String {
                self.extensionName = value
            }
            if let value = dict["mcp"] as? [String: Any?] {
                var model = GetSatelliteExtensionResponseBody.Extension_.Mcp()
                model.fromMap(value)
                self.mcp = model
            }
            if let value = dict["state"] as? [String: Any?] {
                var model = GetSatelliteExtensionResponseBody.Extension_.State()
                model.fromMap(value)
                self.state = model
            }
            if let value = dict["toolPolicies"] as? [Any?] {
                var tmp : [GetSatelliteExtensionResponseBody.Extension_.ToolPolicies] = []
                for v in value {
                    if v != nil {
                        var model = GetSatelliteExtensionResponseBody.Extension_.ToolPolicies()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.toolPolicies = tmp
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var appliedConfigRevision: Int64?

    public var configRevision: Int64?

    public var extension_: GetSatelliteExtensionResponseBody.Extension_?

    public var machineId: String?

    public var machinePresence: String?

    public var reportedAt: String?

    public var requestId: String?

    public var syncStatus: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.extension_?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appliedConfigRevision != nil {
            map["appliedConfigRevision"] = self.appliedConfigRevision!
        }
        if self.configRevision != nil {
            map["configRevision"] = self.configRevision!
        }
        if self.extension_ != nil {
            map["extension"] = self.extension_?.toMap()
        }
        if self.machineId != nil {
            map["machineId"] = self.machineId!
        }
        if self.machinePresence != nil {
            map["machinePresence"] = self.machinePresence!
        }
        if self.reportedAt != nil {
            map["reportedAt"] = self.reportedAt!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.syncStatus != nil {
            map["syncStatus"] = self.syncStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["appliedConfigRevision"] as? Int64 {
            self.appliedConfigRevision = value
        }
        if let value = dict["configRevision"] as? Int64 {
            self.configRevision = value
        }
        if let value = dict["extension"] as? [String: Any?] {
            var model = GetSatelliteExtensionResponseBody.Extension_()
            model.fromMap(value)
            self.extension_ = model
        }
        if let value = dict["machineId"] as? String {
            self.machineId = value
        }
        if let value = dict["machinePresence"] as? String {
            self.machinePresence = value
        }
        if let value = dict["reportedAt"] as? String {
            self.reportedAt = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["syncStatus"] as? String {
            self.syncStatus = value
        }
    }
}

public class GetSatelliteExtensionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSatelliteExtensionResponseBody?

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
            var model = GetSatelliteExtensionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetThreadRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetThreadResponseBody : Tea.TeaModel {
    public class Variables : Tea.TeaModel {
        public var project: String?

        public var workspace: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.project != nil {
                map["project"] = self.project!
            }
            if self.workspace != nil {
                map["workspace"] = self.workspace!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["project"] as? String {
                self.project = value
            }
            if let value = dict["workspace"] as? String {
                self.workspace = value
            }
        }
    }
    public var attributes: [String: String]?

    public var createTime: String?

    public var digitalEmployeeName: String?

    public var requestId: String?

    public var status: String?

    public var threadId: String?

    public var title: String?

    public var updateTime: String?

    public var variables: GetThreadResponseBody.Variables?

    public var version: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.variables?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.attributes != nil {
            map["attributes"] = self.attributes!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.digitalEmployeeName != nil {
            map["digitalEmployeeName"] = self.digitalEmployeeName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        if self.title != nil {
            map["title"] = self.title!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        if self.variables != nil {
            map["variables"] = self.variables?.toMap()
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["attributes"] as? [String: String] {
            self.attributes = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["digitalEmployeeName"] as? String {
            self.digitalEmployeeName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
        if let value = dict["title"] as? String {
            self.title = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
        if let value = dict["variables"] as? [String: Any?] {
            var model = GetThreadResponseBody.Variables()
            model.fromMap(value)
            self.variables = model
        }
        if let value = dict["version"] as? Int64 {
            self.version = value
        }
    }
}

public class GetThreadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetThreadResponseBody?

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
            var model = GetThreadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetThreadDataRequest : Tea.TeaModel {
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
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class GetThreadDataResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Messages : Tea.TeaModel {
            public var agents: [[String: Any]]?

            public var artifacts: [[String: Any]]?

            public var callId: String?

            public var contents: [[String: Any]]?

            public var detail: String?

            public var events: [[String: Any]]?

            public var parentCallId: String?

            public var role: String?

            public var seq: Int32?

            public var timestamp: String?

            public var tools: [[String: Any]]?

            public var type: String?

            public var version: String?

            public override init() {
                super.init()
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
                    map["agents"] = self.agents!
                }
                if self.artifacts != nil {
                    map["artifacts"] = self.artifacts!
                }
                if self.callId != nil {
                    map["callId"] = self.callId!
                }
                if self.contents != nil {
                    map["contents"] = self.contents!
                }
                if self.detail != nil {
                    map["detail"] = self.detail!
                }
                if self.events != nil {
                    map["events"] = self.events!
                }
                if self.parentCallId != nil {
                    map["parentCallId"] = self.parentCallId!
                }
                if self.role != nil {
                    map["role"] = self.role!
                }
                if self.seq != nil {
                    map["seq"] = self.seq!
                }
                if self.timestamp != nil {
                    map["timestamp"] = self.timestamp!
                }
                if self.tools != nil {
                    map["tools"] = self.tools!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                if self.version != nil {
                    map["version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["agents"] as? [[String: Any]] {
                    self.agents = value
                }
                if let value = dict["artifacts"] as? [[String: Any]] {
                    self.artifacts = value
                }
                if let value = dict["callId"] as? String {
                    self.callId = value
                }
                if let value = dict["contents"] as? [[String: Any]] {
                    self.contents = value
                }
                if let value = dict["detail"] as? String {
                    self.detail = value
                }
                if let value = dict["events"] as? [[String: Any]] {
                    self.events = value
                }
                if let value = dict["parentCallId"] as? String {
                    self.parentCallId = value
                }
                if let value = dict["role"] as? String {
                    self.role = value
                }
                if let value = dict["seq"] as? Int32 {
                    self.seq = value
                }
                if let value = dict["timestamp"] as? String {
                    self.timestamp = value
                }
                if let value = dict["tools"] as? [[String: Any]] {
                    self.tools = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
                if let value = dict["version"] as? String {
                    self.version = value
                }
            }
        }
        public var messages: [GetThreadDataResponseBody.Data.Messages]?

        public var requestId: String?

        public var traceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.messages != nil {
                var tmp : [Any] = []
                for k in self.messages! {
                    tmp.append(k.toMap())
                }
                map["messages"] = tmp
            }
            if self.requestId != nil {
                map["requestId"] = self.requestId!
            }
            if self.traceId != nil {
                map["traceId"] = self.traceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["messages"] as? [Any?] {
                var tmp : [GetThreadDataResponseBody.Data.Messages] = []
                for v in value {
                    if v != nil {
                        var model = GetThreadDataResponseBody.Data.Messages()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.messages = tmp
            }
            if let value = dict["requestId"] as? String {
                self.requestId = value
            }
            if let value = dict["traceId"] as? String {
                self.traceId = value
            }
        }
    }
    public var data: [GetThreadDataResponseBody.Data]?

    public var digitalEmployeeName: String?

    public var maxResults: Int64?

    public var nextToken: String?

    public var requestId: String?

    public var threadId: String?

    public override init() {
        super.init()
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
        if self.digitalEmployeeName != nil {
            map["digitalEmployeeName"] = self.digitalEmployeeName!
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
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [Any?] {
            var tmp : [GetThreadDataResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = GetThreadDataResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["digitalEmployeeName"] as? String {
            self.digitalEmployeeName = value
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
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
    }
}

public class GetThreadDataResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetThreadDataResponseBody?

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
            var model = GetThreadDataResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListArtifactsRequest : Tea.TeaModel {
    public var artifactPath: String?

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
        if self.artifactPath != nil {
            map["artifactPath"] = self.artifactPath!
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
        if let value = dict["artifactPath"] as? String {
            self.artifactPath = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListArtifactsResponseBody : Tea.TeaModel {
    public class Artifacts : Tea.TeaModel {
        public var isDirectory: Bool?

        public var lastModified: String?

        public var path: String?

        public var size: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.isDirectory != nil {
                map["isDirectory"] = self.isDirectory!
            }
            if self.lastModified != nil {
                map["lastModified"] = self.lastModified!
            }
            if self.path != nil {
                map["path"] = self.path!
            }
            if self.size != nil {
                map["size"] = self.size!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["isDirectory"] as? Bool {
                self.isDirectory = value
            }
            if let value = dict["lastModified"] as? String {
                self.lastModified = value
            }
            if let value = dict["path"] as? String {
                self.path = value
            }
            if let value = dict["size"] as? Int64 {
                self.size = value
            }
        }
    }
    public var artifacts: [ListArtifactsResponseBody.Artifacts]?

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
        if self.artifacts != nil {
            var tmp : [Any] = []
            for k in self.artifacts! {
                tmp.append(k.toMap())
            }
            map["artifacts"] = tmp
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["artifacts"] as? [Any?] {
            var tmp : [ListArtifactsResponseBody.Artifacts] = []
            for v in value {
                if v != nil {
                    var model = ListArtifactsResponseBody.Artifacts()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.artifacts = tmp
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
    }
}

public class ListArtifactsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListArtifactsResponseBody?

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
            var model = ListArtifactsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDigitalEmployeeSkillVersionsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ListDigitalEmployeeSkillVersionsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var createTime: String?

        public var description_: String?

        public var displayName: String?

        public var enable: Bool?

        public var remark: String?

        public var skillName: String?

        public var updateTime: String?

        public var version: String?

        public override init() {
            super.init()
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
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.remark != nil {
                map["remark"] = self.remark!
            }
            if self.skillName != nil {
                map["skillName"] = self.skillName!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            if self.version != nil {
                map["version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["remark"] as? String {
                self.remark = value
            }
            if let value = dict["skillName"] as? String {
                self.skillName = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
            if let value = dict["version"] as? String {
                self.version = value
            }
        }
    }
    public var data: [ListDigitalEmployeeSkillVersionsResponseBody.Data]?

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
            map["data"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [Any?] {
            var tmp : [ListDigitalEmployeeSkillVersionsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListDigitalEmployeeSkillVersionsResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListDigitalEmployeeSkillVersionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDigitalEmployeeSkillVersionsResponseBody?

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
            var model = ListDigitalEmployeeSkillVersionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDigitalEmployeeSkillsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var skillName: String?

    public override init() {
        super.init()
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
        if self.skillName != nil {
            map["skillName"] = self.skillName!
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
        if let value = dict["skillName"] as? String {
            self.skillName = value
        }
    }
}

public class ListDigitalEmployeeSkillsResponseBody : Tea.TeaModel {
    public class Skills : Tea.TeaModel {
        public var createTime: String?

        public var description_: String?

        public var displayName: String?

        public var enable: Bool?

        public var skillName: String?

        public var updateTime: String?

        public override init() {
            super.init()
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
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.skillName != nil {
                map["skillName"] = self.skillName!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["skillName"] as? String {
                self.skillName = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var skills: [ListDigitalEmployeeSkillsResponseBody.Skills]?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.skills != nil {
            var tmp : [Any] = []
            for k in self.skills! {
                tmp.append(k.toMap())
            }
            map["skills"] = tmp
        }
        if self.total != nil {
            map["total"] = self.total!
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
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["skills"] as? [Any?] {
            var tmp : [ListDigitalEmployeeSkillsResponseBody.Skills] = []
            for v in value {
                if v != nil {
                    var model = ListDigitalEmployeeSkillsResponseBody.Skills()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.skills = tmp
        }
        if let value = dict["total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListDigitalEmployeeSkillsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDigitalEmployeeSkillsResponseBody?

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
            var model = ListDigitalEmployeeSkillsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDigitalEmployeesRequest : Tea.TeaModel {
    public var channel: String?

    public var displayName: String?

    public var employeeType: String?

    public var maxResults: Int32?

    public var name: String?

    public var nextToken: String?

    public var resourceGroupId: String?

    public var tags: [Tag]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.channel != nil {
            map["channel"] = self.channel!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.employeeType != nil {
            map["employeeType"] = self.employeeType!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["employeeType"] as? String {
            self.employeeType = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [Tag] = []
            for v in value {
                if v != nil {
                    var model = Tag()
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

public class ListDigitalEmployeesShrinkRequest : Tea.TeaModel {
    public var channel: String?

    public var displayName: String?

    public var employeeType: String?

    public var maxResults: Int32?

    public var name: String?

    public var nextToken: String?

    public var resourceGroupId: String?

    public var tagsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.channel != nil {
            map["channel"] = self.channel!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.employeeType != nil {
            map["employeeType"] = self.employeeType!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.tagsShrink != nil {
            map["tags"] = self.tagsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["employeeType"] as? String {
            self.employeeType = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["tags"] as? String {
            self.tagsShrink = value
        }
    }
}

public class ListDigitalEmployeesResponseBody : Tea.TeaModel {
    public class DigitalEmployees : Tea.TeaModel {
        public class Knowledges : Tea.TeaModel {
            public class Bailian : Tea.TeaModel {
                public var attributes: String?

                public var indexId: String?

                public var region: String?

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
                    if self.attributes != nil {
                        map["attributes"] = self.attributes!
                    }
                    if self.indexId != nil {
                        map["indexId"] = self.indexId!
                    }
                    if self.region != nil {
                        map["region"] = self.region!
                    }
                    if self.workspaceId != nil {
                        map["workspaceId"] = self.workspaceId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["attributes"] as? String {
                        self.attributes = value
                    }
                    if let value = dict["indexId"] as? String {
                        self.indexId = value
                    }
                    if let value = dict["region"] as? String {
                        self.region = value
                    }
                    if let value = dict["workspaceId"] as? String {
                        self.workspaceId = value
                    }
                }
            }
            public var bailian: [ListDigitalEmployeesResponseBody.DigitalEmployees.Knowledges.Bailian]?

            public var sop: [[String: Any]]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bailian != nil {
                    var tmp : [Any] = []
                    for k in self.bailian! {
                        tmp.append(k.toMap())
                    }
                    map["bailian"] = tmp
                }
                if self.sop != nil {
                    map["sop"] = self.sop!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["bailian"] as? [Any?] {
                    var tmp : [ListDigitalEmployeesResponseBody.DigitalEmployees.Knowledges.Bailian] = []
                    for v in value {
                        if v != nil {
                            var model = ListDigitalEmployeesResponseBody.DigitalEmployees.Knowledges.Bailian()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.bailian = tmp
                }
                if let value = dict["sop"] as? [[String: Any]] {
                    self.sop = value
                }
            }
        }
        public var attributes: [String: String]?

        public var channel: String?

        public var createTime: String?

        public var defaultRule: String?

        public var description_: String?

        public var displayName: String?

        public var employeeType: String?

        public var knowledges: ListDigitalEmployeesResponseBody.DigitalEmployees.Knowledges?

        public var name: String?

        public var resourceGroupId: String?

        public var roleArn: String?

        public var status: Int32?

        public var tags: [Tag]?

        public var updateTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.knowledges?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.attributes != nil {
                map["attributes"] = self.attributes!
            }
            if self.channel != nil {
                map["channel"] = self.channel!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.defaultRule != nil {
                map["defaultRule"] = self.defaultRule!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.employeeType != nil {
                map["employeeType"] = self.employeeType!
            }
            if self.knowledges != nil {
                map["knowledges"] = self.knowledges?.toMap()
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.resourceGroupId != nil {
                map["resourceGroupId"] = self.resourceGroupId!
            }
            if self.roleArn != nil {
                map["roleArn"] = self.roleArn!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.tags != nil {
                var tmp : [Any] = []
                for k in self.tags! {
                    tmp.append(k.toMap())
                }
                map["tags"] = tmp
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["attributes"] as? [String: String] {
                self.attributes = value
            }
            if let value = dict["channel"] as? String {
                self.channel = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["defaultRule"] as? String {
                self.defaultRule = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["employeeType"] as? String {
                self.employeeType = value
            }
            if let value = dict["knowledges"] as? [String: Any?] {
                var model = ListDigitalEmployeesResponseBody.DigitalEmployees.Knowledges()
                model.fromMap(value)
                self.knowledges = model
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["resourceGroupId"] as? String {
                self.resourceGroupId = value
            }
            if let value = dict["roleArn"] as? String {
                self.roleArn = value
            }
            if let value = dict["status"] as? Int32 {
                self.status = value
            }
            if let value = dict["tags"] as? [Any?] {
                var tmp : [Tag] = []
                for v in value {
                    if v != nil {
                        var model = Tag()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tags = tmp
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var digitalEmployees: [ListDigitalEmployeesResponseBody.DigitalEmployees]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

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
        if self.digitalEmployees != nil {
            var tmp : [Any] = []
            for k in self.digitalEmployees! {
                tmp.append(k.toMap())
            }
            map["digitalEmployees"] = tmp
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
        if self.total != nil {
            map["total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["digitalEmployees"] as? [Any?] {
            var tmp : [ListDigitalEmployeesResponseBody.DigitalEmployees] = []
            for v in value {
                if v != nil {
                    var model = ListDigitalEmployeesResponseBody.DigitalEmployees()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.digitalEmployees = tmp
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
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListDigitalEmployeesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDigitalEmployeesResponseBody?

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
            var model = ListDigitalEmployeesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListMcpServicesRequest : Tea.TeaModel {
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

public class ListMcpServicesResponseBody : Tea.TeaModel {
    public class McpServices : Tea.TeaModel {
        public class McpServiceList : Tea.TeaModel {
            public class Connection : Tea.TeaModel {
                public class Auth : Tea.TeaModel {
                    public var keyInfo: [String: String]?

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
                        if self.keyInfo != nil {
                            map["keyInfo"] = self.keyInfo!
                        }
                        if self.type != nil {
                            map["type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["keyInfo"] as? [String: String] {
                            self.keyInfo = value
                        }
                        if let value = dict["type"] as? String {
                            self.type = value
                        }
                    }
                }
                public var auth: ListMcpServicesResponseBody.McpServices.McpServiceList.Connection.Auth?

                public var endpoint: String?

                public var headers: [String: String]?

                public var platform: String?

                public var timeout: Int64?

                public var transport: String?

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
                    if self.endpoint != nil {
                        map["endpoint"] = self.endpoint!
                    }
                    if self.headers != nil {
                        map["headers"] = self.headers!
                    }
                    if self.platform != nil {
                        map["platform"] = self.platform!
                    }
                    if self.timeout != nil {
                        map["timeout"] = self.timeout!
                    }
                    if self.transport != nil {
                        map["transport"] = self.transport!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["auth"] as? [String: Any?] {
                        var model = ListMcpServicesResponseBody.McpServices.McpServiceList.Connection.Auth()
                        model.fromMap(value)
                        self.auth = model
                    }
                    if let value = dict["endpoint"] as? String {
                        self.endpoint = value
                    }
                    if let value = dict["headers"] as? [String: String] {
                        self.headers = value
                    }
                    if let value = dict["platform"] as? String {
                        self.platform = value
                    }
                    if let value = dict["timeout"] as? Int64 {
                        self.timeout = value
                    }
                    if let value = dict["transport"] as? String {
                        self.transport = value
                    }
                }
            }
            public class Network : Tea.TeaModel {
                public var accessIp: String?

                public var accessPort: Int64?

                public var gatewayId: String?

                public var mcpServerId: String?

                public var mode: String?

                public var region: String?

                public var securityGroupId: String?

                public var vpcId: String?

                public var vswId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.accessIp != nil {
                        map["accessIp"] = self.accessIp!
                    }
                    if self.accessPort != nil {
                        map["accessPort"] = self.accessPort!
                    }
                    if self.gatewayId != nil {
                        map["gatewayId"] = self.gatewayId!
                    }
                    if self.mcpServerId != nil {
                        map["mcpServerId"] = self.mcpServerId!
                    }
                    if self.mode != nil {
                        map["mode"] = self.mode!
                    }
                    if self.region != nil {
                        map["region"] = self.region!
                    }
                    if self.securityGroupId != nil {
                        map["securityGroupId"] = self.securityGroupId!
                    }
                    if self.vpcId != nil {
                        map["vpcId"] = self.vpcId!
                    }
                    if self.vswId != nil {
                        map["vswId"] = self.vswId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["accessIp"] as? String {
                        self.accessIp = value
                    }
                    if let value = dict["accessPort"] as? Int64 {
                        self.accessPort = value
                    }
                    if let value = dict["gatewayId"] as? String {
                        self.gatewayId = value
                    }
                    if let value = dict["mcpServerId"] as? String {
                        self.mcpServerId = value
                    }
                    if let value = dict["mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["region"] as? String {
                        self.region = value
                    }
                    if let value = dict["securityGroupId"] as? String {
                        self.securityGroupId = value
                    }
                    if let value = dict["vpcId"] as? String {
                        self.vpcId = value
                    }
                    if let value = dict["vswId"] as? String {
                        self.vswId = value
                    }
                }
            }
            public class Tools : Tea.TeaModel {
                public var annotations: [String: Any]?

                public var confirm: Bool?

                public var description_: String?

                public var displayName: String?

                public var enable: Bool?

                public var execution: [String: Any]?

                public var icons: [[String: Any]]?

                public var inputSchema: [String: Any]?

                public var name: String?

                public var outputSchema: [String: Any]?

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
                    if self.annotations != nil {
                        map["annotations"] = self.annotations!
                    }
                    if self.confirm != nil {
                        map["confirm"] = self.confirm!
                    }
                    if self.description_ != nil {
                        map["description"] = self.description_!
                    }
                    if self.displayName != nil {
                        map["displayName"] = self.displayName!
                    }
                    if self.enable != nil {
                        map["enable"] = self.enable!
                    }
                    if self.execution != nil {
                        map["execution"] = self.execution!
                    }
                    if self.icons != nil {
                        map["icons"] = self.icons!
                    }
                    if self.inputSchema != nil {
                        map["inputSchema"] = self.inputSchema!
                    }
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    if self.outputSchema != nil {
                        map["outputSchema"] = self.outputSchema!
                    }
                    if self.title != nil {
                        map["title"] = self.title!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["annotations"] as? [String: Any] {
                        self.annotations = value
                    }
                    if let value = dict["confirm"] as? Bool {
                        self.confirm = value
                    }
                    if let value = dict["description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["displayName"] as? String {
                        self.displayName = value
                    }
                    if let value = dict["enable"] as? Bool {
                        self.enable = value
                    }
                    if let value = dict["execution"] as? [String: Any] {
                        self.execution = value
                    }
                    if let value = dict["icons"] as? [[String: Any]] {
                        self.icons = value
                    }
                    if let value = dict["inputSchema"] as? [String: Any] {
                        self.inputSchema = value
                    }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                    if let value = dict["outputSchema"] as? [String: Any] {
                        self.outputSchema = value
                    }
                    if let value = dict["title"] as? String {
                        self.title = value
                    }
                }
            }
            public var connection: ListMcpServicesResponseBody.McpServices.McpServiceList.Connection?

            public var description_: String?

            public var displayName: String?

            public var enable: Bool?

            public var mcpServiceName: String?

            public var network: ListMcpServicesResponseBody.McpServices.McpServiceList.Network?

            public var tools: [ListMcpServicesResponseBody.McpServices.McpServiceList.Tools]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.connection?.validate()
                try self.network?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.connection != nil {
                    map["connection"] = self.connection?.toMap()
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.mcpServiceName != nil {
                    map["mcpServiceName"] = self.mcpServiceName!
                }
                if self.network != nil {
                    map["network"] = self.network?.toMap()
                }
                if self.tools != nil {
                    var tmp : [Any] = []
                    for k in self.tools! {
                        tmp.append(k.toMap())
                    }
                    map["tools"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["connection"] as? [String: Any?] {
                    var model = ListMcpServicesResponseBody.McpServices.McpServiceList.Connection()
                    model.fromMap(value)
                    self.connection = model
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["mcpServiceName"] as? String {
                    self.mcpServiceName = value
                }
                if let value = dict["network"] as? [String: Any?] {
                    var model = ListMcpServicesResponseBody.McpServices.McpServiceList.Network()
                    model.fromMap(value)
                    self.network = model
                }
                if let value = dict["tools"] as? [Any?] {
                    var tmp : [ListMcpServicesResponseBody.McpServices.McpServiceList.Tools] = []
                    for v in value {
                        if v != nil {
                            var model = ListMcpServicesResponseBody.McpServices.McpServiceList.Tools()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.tools = tmp
                }
            }
        }
        public var mcpServiceList: [ListMcpServicesResponseBody.McpServices.McpServiceList]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.mcpServiceList != nil {
                var tmp : [Any] = []
                for k in self.mcpServiceList! {
                    tmp.append(k.toMap())
                }
                map["mcpServiceList"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["mcpServiceList"] as? [Any?] {
                var tmp : [ListMcpServicesResponseBody.McpServices.McpServiceList] = []
                for v in value {
                    if v != nil {
                        var model = ListMcpServicesResponseBody.McpServices.McpServiceList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mcpServiceList = tmp
            }
        }
    }
    public var maxResults: Int32?

    public var mcpServices: ListMcpServicesResponseBody.McpServices?

    public var nextToken: String?

    public var requestId: String?

    public var total: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.mcpServices?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.mcpServices != nil {
            map["mcpServices"] = self.mcpServices?.toMap()
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.total != nil {
            map["total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["mcpServices"] as? [String: Any?] {
            var model = ListMcpServicesResponseBody.McpServices()
            model.fromMap(value)
            self.mcpServices = model
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListMcpServicesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListMcpServicesResponseBody?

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
            var model = ListMcpServicesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListMissionsRequest : Tea.TeaModel {
    public var digitalEmployeeName: String?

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
        if self.digitalEmployeeName != nil {
            map["digitalEmployeeName"] = self.digitalEmployeeName!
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
        if let value = dict["digitalEmployeeName"] as? String {
            self.digitalEmployeeName = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListMissionsResponseBody : Tea.TeaModel {
    public class Missions : Tea.TeaModel {
        public class NotificationPolicy : Tea.TeaModel {
            public var hilChannels: [String: [MissionConnectorTarget]]?

            public var region: String?

            public var workspace: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.hilChannels != nil {
                    var tmp : [String: Any] = [:]
                    for (k, v) in self.hilChannels! {
                        var l1 : [Any] = []
                        for k1 in v {
                            l1.append(k1.toMap())
                        }
                        tmp[k] = l1
                    }
                    map["hilChannels"] = tmp
                }
                if self.region != nil {
                    map["region"] = self.region!
                }
                if self.workspace != nil {
                    map["workspace"] = self.workspace!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["hilChannels"] as? [String: Any?] {
                    var tmp : [String: [MissionConnectorTarget]] = [:]
                    for (k, v) in value {
                        var l1 : [MissionConnectorTarget] = []
                        for v1 in v as! [Any?] {
                            if v1 != nil {
                                var model = MissionConnectorTarget()
                                if v1 != nil {
                                    model.fromMap(v1 as? [String: Any?])
                                }
                                l1.append(model)
                            }
                        }
                        tmp[k] = l1
                    }
                    self.hilChannels = tmp
                }
                if let value = dict["region"] as? String {
                    self.region = value
                }
                if let value = dict["workspace"] as? String {
                    self.workspace = value
                }
            }
        }
        public var cloudProduct: String?

        public var createTime: String?

        public var digitalEmployeeName: String?

        public var displayName: String?

        public var enabled: Bool?

        public var name: String?

        public var notificationPolicy: ListMissionsResponseBody.Missions.NotificationPolicy?

        public var updateTime: String?

        public var variables: [String: Any]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.notificationPolicy?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cloudProduct != nil {
                map["cloudProduct"] = self.cloudProduct!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.digitalEmployeeName != nil {
                map["digitalEmployeeName"] = self.digitalEmployeeName!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enabled != nil {
                map["enabled"] = self.enabled!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.notificationPolicy != nil {
                map["notificationPolicy"] = self.notificationPolicy?.toMap()
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            if self.variables != nil {
                map["variables"] = self.variables!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cloudProduct"] as? String {
                self.cloudProduct = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["digitalEmployeeName"] as? String {
                self.digitalEmployeeName = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enabled"] as? Bool {
                self.enabled = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["notificationPolicy"] as? [String: Any?] {
                var model = ListMissionsResponseBody.Missions.NotificationPolicy()
                model.fromMap(value)
                self.notificationPolicy = model
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
            if let value = dict["variables"] as? [String: Any] {
                self.variables = value
            }
        }
    }
    public var maxResults: Int32?

    public var missions: [ListMissionsResponseBody.Missions]?

    public var nextToken: String?

    public var requestId: String?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.missions != nil {
            var tmp : [Any] = []
            for k in self.missions! {
                tmp.append(k.toMap())
            }
            map["missions"] = tmp
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.total != nil {
            map["total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["missions"] as? [Any?] {
            var tmp : [ListMissionsResponseBody.Missions] = []
            for v in value {
                if v != nil {
                    var model = ListMissionsResponseBody.Missions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.missions = tmp
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListMissionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListMissionsResponseBody?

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
            var model = ListMissionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSatelliteExtensionsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ListSatelliteExtensionsResponseBody : Tea.TeaModel {
    public class Extensions : Tea.TeaModel {
        public class Mcp : Tea.TeaModel {
            public class Auth : Tea.TeaModel {
                public var keyInfo: [String: String]?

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
                    if self.keyInfo != nil {
                        map["keyInfo"] = self.keyInfo!
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["keyInfo"] as? [String: String] {
                        self.keyInfo = value
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public var auth: ListSatelliteExtensionsResponseBody.Extensions.Mcp.Auth?

            public var headers: [String: String]?

            public var url: String?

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
                if self.headers != nil {
                    map["headers"] = self.headers!
                }
                if self.url != nil {
                    map["url"] = self.url!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["auth"] as? [String: Any?] {
                    var model = ListSatelliteExtensionsResponseBody.Extensions.Mcp.Auth()
                    model.fromMap(value)
                    self.auth = model
                }
                if let value = dict["headers"] as? [String: String] {
                    self.headers = value
                }
                if let value = dict["url"] as? String {
                    self.url = value
                }
            }
        }
        public class State : Tea.TeaModel {
            public class Mcp : Tea.TeaModel {
                public class ServerInfo : Tea.TeaModel {
                    public var name: String?

                    public var version: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.name != nil {
                            map["name"] = self.name!
                        }
                        if self.version != nil {
                            map["version"] = self.version!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["name"] as? String {
                            self.name = value
                        }
                        if let value = dict["version"] as? String {
                            self.version = value
                        }
                    }
                }
                public var protocolVersion: String?

                public var serverInfo: ListSatelliteExtensionsResponseBody.Extensions.State.Mcp.ServerInfo?

                public var transport: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.serverInfo?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.protocolVersion != nil {
                        map["protocolVersion"] = self.protocolVersion!
                    }
                    if self.serverInfo != nil {
                        map["serverInfo"] = self.serverInfo?.toMap()
                    }
                    if self.transport != nil {
                        map["transport"] = self.transport!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["protocolVersion"] as? String {
                        self.protocolVersion = value
                    }
                    if let value = dict["serverInfo"] as? [String: Any?] {
                        var model = ListSatelliteExtensionsResponseBody.Extensions.State.Mcp.ServerInfo()
                        model.fromMap(value)
                        self.serverInfo = model
                    }
                    if let value = dict["transport"] as? String {
                        self.transport = value
                    }
                }
            }
            public class SkippedTools : Tea.TeaModel {
                public var name: String?

                public var reason: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    if self.reason != nil {
                        map["reason"] = self.reason!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                    if let value = dict["reason"] as? String {
                        self.reason = value
                    }
                }
            }
            public class Tools : Tea.TeaModel {
                public var effectiveMode: String?

                public var name: String?

                public var toolJson: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.effectiveMode != nil {
                        map["effectiveMode"] = self.effectiveMode!
                    }
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    if self.toolJson != nil {
                        map["toolJson"] = self.toolJson!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["effectiveMode"] as? String {
                        self.effectiveMode = value
                    }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                    if let value = dict["toolJson"] as? String {
                        self.toolJson = value
                    }
                }
            }
            public var catalogAt: String?

            public var errorCode: String?

            public var errorMessage: String?

            public var mcp: ListSatelliteExtensionsResponseBody.Extensions.State.Mcp?

            public var skippedTools: [ListSatelliteExtensionsResponseBody.Extensions.State.SkippedTools]?

            public var stage: String?

            public var status: String?

            public var tools: [ListSatelliteExtensionsResponseBody.Extensions.State.Tools]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.mcp?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.catalogAt != nil {
                    map["catalogAt"] = self.catalogAt!
                }
                if self.errorCode != nil {
                    map["errorCode"] = self.errorCode!
                }
                if self.errorMessage != nil {
                    map["errorMessage"] = self.errorMessage!
                }
                if self.mcp != nil {
                    map["mcp"] = self.mcp?.toMap()
                }
                if self.skippedTools != nil {
                    var tmp : [Any] = []
                    for k in self.skippedTools! {
                        tmp.append(k.toMap())
                    }
                    map["skippedTools"] = tmp
                }
                if self.stage != nil {
                    map["stage"] = self.stage!
                }
                if self.status != nil {
                    map["status"] = self.status!
                }
                if self.tools != nil {
                    var tmp : [Any] = []
                    for k in self.tools! {
                        tmp.append(k.toMap())
                    }
                    map["tools"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["catalogAt"] as? String {
                    self.catalogAt = value
                }
                if let value = dict["errorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["errorMessage"] as? String {
                    self.errorMessage = value
                }
                if let value = dict["mcp"] as? [String: Any?] {
                    var model = ListSatelliteExtensionsResponseBody.Extensions.State.Mcp()
                    model.fromMap(value)
                    self.mcp = model
                }
                if let value = dict["skippedTools"] as? [Any?] {
                    var tmp : [ListSatelliteExtensionsResponseBody.Extensions.State.SkippedTools] = []
                    for v in value {
                        if v != nil {
                            var model = ListSatelliteExtensionsResponseBody.Extensions.State.SkippedTools()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.skippedTools = tmp
                }
                if let value = dict["stage"] as? String {
                    self.stage = value
                }
                if let value = dict["status"] as? String {
                    self.status = value
                }
                if let value = dict["tools"] as? [Any?] {
                    var tmp : [ListSatelliteExtensionsResponseBody.Extensions.State.Tools] = []
                    for v in value {
                        if v != nil {
                            var model = ListSatelliteExtensionsResponseBody.Extensions.State.Tools()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.tools = tmp
                }
            }
        }
        public class ToolPolicies : Tea.TeaModel {
            public var mode: String?

            public var toolName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.toolName != nil {
                    map["toolName"] = self.toolName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["toolName"] as? String {
                    self.toolName = value
                }
            }
        }
        public var createTime: String?

        public var defaultToolMode: String?

        public var description_: String?

        public var displayName: String?

        public var enabled: Bool?

        public var extensionName: String?

        public var mcp: ListSatelliteExtensionsResponseBody.Extensions.Mcp?

        public var state: ListSatelliteExtensionsResponseBody.Extensions.State?

        public var toolPolicies: [ListSatelliteExtensionsResponseBody.Extensions.ToolPolicies]?

        public var type: String?

        public var updateTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.mcp?.validate()
            try self.state?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.defaultToolMode != nil {
                map["defaultToolMode"] = self.defaultToolMode!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enabled != nil {
                map["enabled"] = self.enabled!
            }
            if self.extensionName != nil {
                map["extensionName"] = self.extensionName!
            }
            if self.mcp != nil {
                map["mcp"] = self.mcp?.toMap()
            }
            if self.state != nil {
                map["state"] = self.state?.toMap()
            }
            if self.toolPolicies != nil {
                var tmp : [Any] = []
                for k in self.toolPolicies! {
                    tmp.append(k.toMap())
                }
                map["toolPolicies"] = tmp
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["defaultToolMode"] as? String {
                self.defaultToolMode = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enabled"] as? Bool {
                self.enabled = value
            }
            if let value = dict["extensionName"] as? String {
                self.extensionName = value
            }
            if let value = dict["mcp"] as? [String: Any?] {
                var model = ListSatelliteExtensionsResponseBody.Extensions.Mcp()
                model.fromMap(value)
                self.mcp = model
            }
            if let value = dict["state"] as? [String: Any?] {
                var model = ListSatelliteExtensionsResponseBody.Extensions.State()
                model.fromMap(value)
                self.state = model
            }
            if let value = dict["toolPolicies"] as? [Any?] {
                var tmp : [ListSatelliteExtensionsResponseBody.Extensions.ToolPolicies] = []
                for v in value {
                    if v != nil {
                        var model = ListSatelliteExtensionsResponseBody.Extensions.ToolPolicies()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.toolPolicies = tmp
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var appliedConfigRevision: Int64?

    public var configRevision: Int64?

    public var extensions: [ListSatelliteExtensionsResponseBody.Extensions]?

    public var machineId: String?

    public var machinePresence: String?

    public var reportedAt: String?

    public var requestId: String?

    public var syncStatus: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appliedConfigRevision != nil {
            map["appliedConfigRevision"] = self.appliedConfigRevision!
        }
        if self.configRevision != nil {
            map["configRevision"] = self.configRevision!
        }
        if self.extensions != nil {
            var tmp : [Any] = []
            for k in self.extensions! {
                tmp.append(k.toMap())
            }
            map["extensions"] = tmp
        }
        if self.machineId != nil {
            map["machineId"] = self.machineId!
        }
        if self.machinePresence != nil {
            map["machinePresence"] = self.machinePresence!
        }
        if self.reportedAt != nil {
            map["reportedAt"] = self.reportedAt!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.syncStatus != nil {
            map["syncStatus"] = self.syncStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["appliedConfigRevision"] as? Int64 {
            self.appliedConfigRevision = value
        }
        if let value = dict["configRevision"] as? Int64 {
            self.configRevision = value
        }
        if let value = dict["extensions"] as? [Any?] {
            var tmp : [ListSatelliteExtensionsResponseBody.Extensions] = []
            for v in value {
                if v != nil {
                    var model = ListSatelliteExtensionsResponseBody.Extensions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.extensions = tmp
        }
        if let value = dict["machineId"] as? String {
            self.machineId = value
        }
        if let value = dict["machinePresence"] as? String {
            self.machinePresence = value
        }
        if let value = dict["reportedAt"] as? String {
            self.reportedAt = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["syncStatus"] as? String {
            self.syncStatus = value
        }
    }
}

public class ListSatelliteExtensionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSatelliteExtensionsResponseBody?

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
            var model = ListSatelliteExtensionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSatelliteMachinesRequest : Tea.TeaModel {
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

public class ListSatelliteMachinesResponseBody : Tea.TeaModel {
    public class Machines : Tea.TeaModel {
        public var boundAt: String?

        public var capabilities: [[String: Any]]?

        public var lastSeenTime: String?

        public var machineId: String?

        public var machineInfo: [String: String]?

        public var offlineReason: String?

        public var online: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.boundAt != nil {
                map["boundAt"] = self.boundAt!
            }
            if self.capabilities != nil {
                map["capabilities"] = self.capabilities!
            }
            if self.lastSeenTime != nil {
                map["lastSeenTime"] = self.lastSeenTime!
            }
            if self.machineId != nil {
                map["machineId"] = self.machineId!
            }
            if self.machineInfo != nil {
                map["machineInfo"] = self.machineInfo!
            }
            if self.offlineReason != nil {
                map["offlineReason"] = self.offlineReason!
            }
            if self.online != nil {
                map["online"] = self.online!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["boundAt"] as? String {
                self.boundAt = value
            }
            if let value = dict["capabilities"] as? [[String: Any]] {
                self.capabilities = value
            }
            if let value = dict["lastSeenTime"] as? String {
                self.lastSeenTime = value
            }
            if let value = dict["machineId"] as? String {
                self.machineId = value
            }
            if let value = dict["machineInfo"] as? [String: String] {
                self.machineInfo = value
            }
            if let value = dict["offlineReason"] as? String {
                self.offlineReason = value
            }
            if let value = dict["online"] as? Bool {
                self.online = value
            }
        }
    }
    public var machines: [ListSatelliteMachinesResponseBody.Machines]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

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
        if self.machines != nil {
            var tmp : [Any] = []
            for k in self.machines! {
                tmp.append(k.toMap())
            }
            map["machines"] = tmp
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
        if self.total != nil {
            map["total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["machines"] as? [Any?] {
            var tmp : [ListSatelliteMachinesResponseBody.Machines] = []
            for v in value {
                if v != nil {
                    var model = ListSatelliteMachinesResponseBody.Machines()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.machines = tmp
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
        if let value = dict["total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListSatelliteMachinesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSatelliteMachinesResponseBody?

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
            var model = ListSatelliteMachinesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSatellitesRequest : Tea.TeaModel {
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

public class ListSatellitesResponseBody : Tea.TeaModel {
    public class Satellites : Tea.TeaModel {
        public var createTime: String?

        public var description_: String?

        public var satelliteId: String?

        public var satelliteName: String?

        public var updateTime: String?

        public override init() {
            super.init()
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
            if self.satelliteId != nil {
                map["satelliteId"] = self.satelliteId!
            }
            if self.satelliteName != nil {
                map["satelliteName"] = self.satelliteName!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["satelliteId"] as? String {
                self.satelliteId = value
            }
            if let value = dict["satelliteName"] as? String {
                self.satelliteName = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var satellites: [ListSatellitesResponseBody.Satellites]?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.satellites != nil {
            var tmp : [Any] = []
            for k in self.satellites! {
                tmp.append(k.toMap())
            }
            map["satellites"] = tmp
        }
        if self.total != nil {
            map["total"] = self.total!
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
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["satellites"] as? [Any?] {
            var tmp : [ListSatellitesResponseBody.Satellites] = []
            for v in value {
                if v != nil {
                    var model = ListSatellitesResponseBody.Satellites()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.satellites = tmp
        }
        if let value = dict["total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListSatellitesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSatellitesResponseBody?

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
            var model = ListSatellitesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTasksRequest : Tea.TeaModel {
    public var blueprintId: String?

    public var endTime: Int64?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.blueprintId != nil {
            map["blueprintId"] = self.blueprintId!
        }
        if self.endTime != nil {
            map["endTime"] = self.endTime!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["blueprintId"] as? String {
            self.blueprintId = value
        }
        if let value = dict["endTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class ListTasksResponseBody : Tea.TeaModel {
    public class StatusCounts : Tea.TeaModel {
        public var cancelled: Int64?

        public var completed: Int64?

        public var failed: Int64?

        public var ready: Int64?

        public var running: Int64?

        public var suspended: Int64?

        public var timeout: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cancelled != nil {
                map["cancelled"] = self.cancelled!
            }
            if self.completed != nil {
                map["completed"] = self.completed!
            }
            if self.failed != nil {
                map["failed"] = self.failed!
            }
            if self.ready != nil {
                map["ready"] = self.ready!
            }
            if self.running != nil {
                map["running"] = self.running!
            }
            if self.suspended != nil {
                map["suspended"] = self.suspended!
            }
            if self.timeout != nil {
                map["timeout"] = self.timeout!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cancelled"] as? Int64 {
                self.cancelled = value
            }
            if let value = dict["completed"] as? Int64 {
                self.completed = value
            }
            if let value = dict["failed"] as? Int64 {
                self.failed = value
            }
            if let value = dict["ready"] as? Int64 {
                self.ready = value
            }
            if let value = dict["running"] as? Int64 {
                self.running = value
            }
            if let value = dict["suspended"] as? Int64 {
                self.suspended = value
            }
            if let value = dict["timeout"] as? Int64 {
                self.timeout = value
            }
        }
    }
    public class Tasks : Tea.TeaModel {
        public var artifacts: String?

        public var blueprintId: String?

        public var blueprintType: String?

        public var endTime: String?

        public var errorMessage: String?

        public var missionName: String?

        public var region: String?

        public var startTime: String?

        public var status: String?

        public var taskId: String?

        public var threadId: String?

        public var title: String?

        public var triggerTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.artifacts != nil {
                map["artifacts"] = self.artifacts!
            }
            if self.blueprintId != nil {
                map["blueprintId"] = self.blueprintId!
            }
            if self.blueprintType != nil {
                map["blueprintType"] = self.blueprintType!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.errorMessage != nil {
                map["errorMessage"] = self.errorMessage!
            }
            if self.missionName != nil {
                map["missionName"] = self.missionName!
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.taskId != nil {
                map["taskId"] = self.taskId!
            }
            if self.threadId != nil {
                map["threadId"] = self.threadId!
            }
            if self.title != nil {
                map["title"] = self.title!
            }
            if self.triggerTime != nil {
                map["triggerTime"] = self.triggerTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["artifacts"] as? String {
                self.artifacts = value
            }
            if let value = dict["blueprintId"] as? String {
                self.blueprintId = value
            }
            if let value = dict["blueprintType"] as? String {
                self.blueprintType = value
            }
            if let value = dict["endTime"] as? String {
                self.endTime = value
            }
            if let value = dict["errorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["missionName"] as? String {
                self.missionName = value
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["startTime"] as? String {
                self.startTime = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["taskId"] as? String {
                self.taskId = value
            }
            if let value = dict["threadId"] as? String {
                self.threadId = value
            }
            if let value = dict["title"] as? String {
                self.title = value
            }
            if let value = dict["triggerTime"] as? String {
                self.triggerTime = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var statusCounts: ListTasksResponseBody.StatusCounts?

    public var tasks: [ListTasksResponseBody.Tasks]?

    public var total: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.statusCounts?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.statusCounts != nil {
            map["statusCounts"] = self.statusCounts?.toMap()
        }
        if self.tasks != nil {
            var tmp : [Any] = []
            for k in self.tasks! {
                tmp.append(k.toMap())
            }
            map["tasks"] = tmp
        }
        if self.total != nil {
            map["total"] = self.total!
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
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["statusCounts"] as? [String: Any?] {
            var model = ListTasksResponseBody.StatusCounts()
            model.fromMap(value)
            self.statusCounts = model
        }
        if let value = dict["tasks"] as? [Any?] {
            var tmp : [ListTasksResponseBody.Tasks] = []
            for v in value {
                if v != nil {
                    var model = ListTasksResponseBody.Tasks()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tasks = tmp
        }
        if let value = dict["total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListTasksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTasksResponseBody?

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
            var model = ListTasksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListThreadsRequest : Tea.TeaModel {
    public class Filter : Tea.TeaModel {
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
                map["key"] = self.key!
            }
            if self.value != nil {
                map["value"] = self.value!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["key"] as? String {
                self.key = value
            }
            if let value = dict["value"] as? String {
                self.value = value
            }
        }
    }
    public var filter: [ListThreadsRequest.Filter]?

    public var includeMission: Bool?

    public var maxResults: Int64?

    public var nextToken: String?

    public var status: String?

    public var threadId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.filter != nil {
            var tmp : [Any] = []
            for k in self.filter! {
                tmp.append(k.toMap())
            }
            map["filter"] = tmp
        }
        if self.includeMission != nil {
            map["includeMission"] = self.includeMission!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["filter"] as? [Any?] {
            var tmp : [ListThreadsRequest.Filter] = []
            for v in value {
                if v != nil {
                    var model = ListThreadsRequest.Filter()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.filter = tmp
        }
        if let value = dict["includeMission"] as? Bool {
            self.includeMission = value
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
    }
}

public class ListThreadsShrinkRequest : Tea.TeaModel {
    public var filterShrink: String?

    public var includeMission: Bool?

    public var maxResults: Int64?

    public var nextToken: String?

    public var status: String?

    public var threadId: String?

    public override init() {
        super.init()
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
        if self.includeMission != nil {
            map["includeMission"] = self.includeMission!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["filter"] as? String {
            self.filterShrink = value
        }
        if let value = dict["includeMission"] as? Bool {
            self.includeMission = value
        }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
    }
}

public class ListThreadsResponseBody : Tea.TeaModel {
    public class Threads : Tea.TeaModel {
        public class Variables : Tea.TeaModel {
            public var project: String?

            public var workspace: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.project != nil {
                    map["project"] = self.project!
                }
                if self.workspace != nil {
                    map["workspace"] = self.workspace!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["project"] as? String {
                    self.project = value
                }
                if let value = dict["workspace"] as? String {
                    self.workspace = value
                }
            }
        }
        public var attributes: [String: String]?

        public var createTime: String?

        public var digitalEmployeeName: String?

        public var status: String?

        public var threadId: String?

        public var title: String?

        public var updateTime: String?

        public var variables: ListThreadsResponseBody.Threads.Variables?

        public var version: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.variables?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.attributes != nil {
                map["attributes"] = self.attributes!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.digitalEmployeeName != nil {
                map["digitalEmployeeName"] = self.digitalEmployeeName!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.threadId != nil {
                map["threadId"] = self.threadId!
            }
            if self.title != nil {
                map["title"] = self.title!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            if self.variables != nil {
                map["variables"] = self.variables?.toMap()
            }
            if self.version != nil {
                map["version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["attributes"] as? [String: String] {
                self.attributes = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["digitalEmployeeName"] as? String {
                self.digitalEmployeeName = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["threadId"] as? String {
                self.threadId = value
            }
            if let value = dict["title"] as? String {
                self.title = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
            if let value = dict["variables"] as? [String: Any?] {
                var model = ListThreadsResponseBody.Threads.Variables()
                model.fromMap(value)
                self.variables = model
            }
            if let value = dict["version"] as? Int64 {
                self.version = value
            }
        }
    }
    public var maxResults: Int64?

    public var nextToken: String?

    public var requestId: String?

    public var threadId: String?

    public var threads: [ListThreadsResponseBody.Threads]?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        if self.threads != nil {
            var tmp : [Any] = []
            for k in self.threads! {
                tmp.append(k.toMap())
            }
            map["threads"] = tmp
        }
        if self.total != nil {
            map["total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
        if let value = dict["threads"] as? [Any?] {
            var tmp : [ListThreadsResponseBody.Threads] = []
            for v in value {
                if v != nil {
                    var model = ListThreadsResponseBody.Threads()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.threads = tmp
        }
        if let value = dict["total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListThreadsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListThreadsResponseBody?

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
            var model = ListThreadsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RecheckSatelliteExtensionRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class RecheckSatelliteExtensionResponseBody : Tea.TeaModel {
    public var configRevision: Int64?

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
        if self.configRevision != nil {
            map["configRevision"] = self.configRevision!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["configRevision"] as? Int64 {
            self.configRevision = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class RecheckSatelliteExtensionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RecheckSatelliteExtensionResponseBody?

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
            var model = RecheckSatelliteExtensionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RunMissionTaskRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class RunMissionTaskResponseBody : Tea.TeaModel {
    public var digitalEmployeeName: String?

    public var requestId: String?

    public var taskId: String?

    public var threadId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.digitalEmployeeName != nil {
            map["digitalEmployeeName"] = self.digitalEmployeeName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.taskId != nil {
            map["taskId"] = self.taskId!
        }
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["digitalEmployeeName"] as? String {
            self.digitalEmployeeName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
    }
}

public class RunMissionTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RunMissionTaskResponseBody?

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
            var model = RunMissionTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UnbindSatelliteMachineRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class UnbindSatelliteMachineResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UnbindSatelliteMachineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UnbindSatelliteMachineResponseBody?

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
            var model = UnbindSatelliteMachineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDigitalEmployeeRequest : Tea.TeaModel {
    public class Knowledges : Tea.TeaModel {
        public class Bailian : Tea.TeaModel {
            public var attributes: String?

            public var indexId: String?

            public var region: String?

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
                if self.attributes != nil {
                    map["attributes"] = self.attributes!
                }
                if self.indexId != nil {
                    map["indexId"] = self.indexId!
                }
                if self.region != nil {
                    map["region"] = self.region!
                }
                if self.workspaceId != nil {
                    map["workspaceId"] = self.workspaceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["attributes"] as? String {
                    self.attributes = value
                }
                if let value = dict["indexId"] as? String {
                    self.indexId = value
                }
                if let value = dict["region"] as? String {
                    self.region = value
                }
                if let value = dict["workspaceId"] as? String {
                    self.workspaceId = value
                }
            }
        }
        public var bailian: [UpdateDigitalEmployeeRequest.Knowledges.Bailian]?

        public var sop: [[String: Any]]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bailian != nil {
                var tmp : [Any] = []
                for k in self.bailian! {
                    tmp.append(k.toMap())
                }
                map["bailian"] = tmp
            }
            if self.sop != nil {
                map["sop"] = self.sop!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bailian"] as? [Any?] {
                var tmp : [UpdateDigitalEmployeeRequest.Knowledges.Bailian] = []
                for v in value {
                    if v != nil {
                        var model = UpdateDigitalEmployeeRequest.Knowledges.Bailian()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.bailian = tmp
            }
            if let value = dict["sop"] as? [[String: Any]] {
                self.sop = value
            }
        }
    }
    public class SandboxNetworkPolicy : Tea.TeaModel {
        public var allowCidrs: [String]?

        public var allowFqdns: [String]?

        public var enableAcl: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.allowCidrs != nil {
                map["allowCidrs"] = self.allowCidrs!
            }
            if self.allowFqdns != nil {
                map["allowFqdns"] = self.allowFqdns!
            }
            if self.enableAcl != nil {
                map["enableAcl"] = self.enableAcl!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["allowCidrs"] as? [String] {
                self.allowCidrs = value
            }
            if let value = dict["allowFqdns"] as? [String] {
                self.allowFqdns = value
            }
            if let value = dict["enableAcl"] as? Bool {
                self.enableAcl = value
            }
        }
    }
    public class ToolPolicy : Tea.TeaModel {
        public class Aliyun : Tea.TeaModel {
            public class Statements : Tea.TeaModel {
                public var actions: [String]?

                public var apiVersion: String?

                public var decision: String?

                public var product: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.actions != nil {
                        map["actions"] = self.actions!
                    }
                    if self.apiVersion != nil {
                        map["apiVersion"] = self.apiVersion!
                    }
                    if self.decision != nil {
                        map["decision"] = self.decision!
                    }
                    if self.product != nil {
                        map["product"] = self.product!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["actions"] as? [String] {
                        self.actions = value
                    }
                    if let value = dict["apiVersion"] as? String {
                        self.apiVersion = value
                    }
                    if let value = dict["decision"] as? String {
                        self.decision = value
                    }
                    if let value = dict["product"] as? String {
                        self.product = value
                    }
                }
            }
            public var autoPassPolicy: [String]?

            public var denyPolicy: [String]?

            public var enable: Bool?

            public var statements: [UpdateDigitalEmployeeRequest.ToolPolicy.Aliyun.Statements]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.autoPassPolicy != nil {
                    map["autoPassPolicy"] = self.autoPassPolicy!
                }
                if self.denyPolicy != nil {
                    map["denyPolicy"] = self.denyPolicy!
                }
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.statements != nil {
                    var tmp : [Any] = []
                    for k in self.statements! {
                        tmp.append(k.toMap())
                    }
                    map["statements"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["autoPassPolicy"] as? [String] {
                    self.autoPassPolicy = value
                }
                if let value = dict["denyPolicy"] as? [String] {
                    self.denyPolicy = value
                }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["statements"] as? [Any?] {
                    var tmp : [UpdateDigitalEmployeeRequest.ToolPolicy.Aliyun.Statements] = []
                    for v in value {
                        if v != nil {
                            var model = UpdateDigitalEmployeeRequest.ToolPolicy.Aliyun.Statements()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.statements = tmp
                }
            }
        }
        public class Global : Tea.TeaModel {
            public var autoPassPolicy: [AutoPassPolicy]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.autoPassPolicy != nil {
                    var tmp : [Any] = []
                    for k in self.autoPassPolicy! {
                        tmp.append(k.toMap())
                    }
                    map["autoPassPolicy"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["autoPassPolicy"] as? [Any?] {
                    var tmp : [AutoPassPolicy] = []
                    for v in value {
                        if v != nil {
                            var model = AutoPassPolicy()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.autoPassPolicy = tmp
                }
            }
        }
        public var aliyun: UpdateDigitalEmployeeRequest.ToolPolicy.Aliyun?

        public var global: UpdateDigitalEmployeeRequest.ToolPolicy.Global?

        public var hooks: [Hook]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.aliyun?.validate()
            try self.global?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aliyun != nil {
                map["aliyun"] = self.aliyun?.toMap()
            }
            if self.global != nil {
                map["global"] = self.global?.toMap()
            }
            if self.hooks != nil {
                var tmp : [Any] = []
                for k in self.hooks! {
                    tmp.append(k.toMap())
                }
                map["hooks"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["aliyun"] as? [String: Any?] {
                var model = UpdateDigitalEmployeeRequest.ToolPolicy.Aliyun()
                model.fromMap(value)
                self.aliyun = model
            }
            if let value = dict["global"] as? [String: Any?] {
                var model = UpdateDigitalEmployeeRequest.ToolPolicy.Global()
                model.fromMap(value)
                self.global = model
            }
            if let value = dict["hooks"] as? [Any?] {
                var tmp : [Hook] = []
                for v in value {
                    if v != nil {
                        var model = Hook()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.hooks = tmp
            }
        }
    }
    public var attributes: [String: String]?

    public var defaultRule: String?

    public var description_: String?

    public var displayName: String?

    public var knowledges: UpdateDigitalEmployeeRequest.Knowledges?

    public var roleArn: String?

    public var sandboxNetworkPolicy: UpdateDigitalEmployeeRequest.SandboxNetworkPolicy?

    public var toolPolicy: UpdateDigitalEmployeeRequest.ToolPolicy?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.knowledges?.validate()
        try self.sandboxNetworkPolicy?.validate()
        try self.toolPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.attributes != nil {
            map["attributes"] = self.attributes!
        }
        if self.defaultRule != nil {
            map["defaultRule"] = self.defaultRule!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.knowledges != nil {
            map["knowledges"] = self.knowledges?.toMap()
        }
        if self.roleArn != nil {
            map["roleArn"] = self.roleArn!
        }
        if self.sandboxNetworkPolicy != nil {
            map["sandboxNetworkPolicy"] = self.sandboxNetworkPolicy?.toMap()
        }
        if self.toolPolicy != nil {
            map["toolPolicy"] = self.toolPolicy?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["attributes"] as? [String: String] {
            self.attributes = value
        }
        if let value = dict["defaultRule"] as? String {
            self.defaultRule = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["knowledges"] as? [String: Any?] {
            var model = UpdateDigitalEmployeeRequest.Knowledges()
            model.fromMap(value)
            self.knowledges = model
        }
        if let value = dict["roleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["sandboxNetworkPolicy"] as? [String: Any?] {
            var model = UpdateDigitalEmployeeRequest.SandboxNetworkPolicy()
            model.fromMap(value)
            self.sandboxNetworkPolicy = model
        }
        if let value = dict["toolPolicy"] as? [String: Any?] {
            var model = UpdateDigitalEmployeeRequest.ToolPolicy()
            model.fromMap(value)
            self.toolPolicy = model
        }
    }
}

public class UpdateDigitalEmployeeResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateDigitalEmployeeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDigitalEmployeeResponseBody?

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
            var model = UpdateDigitalEmployeeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDigitalEmployeeSkillRequest : Tea.TeaModel {
    public class Files : Tea.TeaModel {
        public var content: String?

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
            if self.content != nil {
                map["content"] = self.content!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["content"] as? String {
                self.content = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
        }
    }
    public var description_: String?

    public var displayName: String?

    public var enable: Bool?

    public var files: [UpdateDigitalEmployeeSkillRequest.Files]?

    public var remark: String?

    public override init() {
        super.init()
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
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enable != nil {
            map["enable"] = self.enable!
        }
        if self.files != nil {
            var tmp : [Any] = []
            for k in self.files! {
                tmp.append(k.toMap())
            }
            map["files"] = tmp
        }
        if self.remark != nil {
            map["remark"] = self.remark!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enable"] as? Bool {
            self.enable = value
        }
        if let value = dict["files"] as? [Any?] {
            var tmp : [UpdateDigitalEmployeeSkillRequest.Files] = []
            for v in value {
                if v != nil {
                    var model = UpdateDigitalEmployeeSkillRequest.Files()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.files = tmp
        }
        if let value = dict["remark"] as? String {
            self.remark = value
        }
    }
}

public class UpdateDigitalEmployeeSkillResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateDigitalEmployeeSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDigitalEmployeeSkillResponseBody?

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
            var model = UpdateDigitalEmployeeSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDigitalEmployeeUmodelRequest : Tea.TeaModel {
    public var description_: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
    }
}

public class UpdateDigitalEmployeeUmodelResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateDigitalEmployeeUmodelResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDigitalEmployeeUmodelResponseBody?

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
            var model = UpdateDigitalEmployeeUmodelResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMcpServiceRequest : Tea.TeaModel {
    public class Connection : Tea.TeaModel {
        public class Auth : Tea.TeaModel {
            public var keyInfo: [String: String]?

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
                if self.keyInfo != nil {
                    map["keyInfo"] = self.keyInfo!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["keyInfo"] as? [String: String] {
                    self.keyInfo = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var auth: UpdateMcpServiceRequest.Connection.Auth?

        public var endpoint: String?

        public var headers: [String: String]?

        public var platform: String?

        public var timeout: Int64?

        public var transport: String?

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
            if self.endpoint != nil {
                map["endpoint"] = self.endpoint!
            }
            if self.headers != nil {
                map["headers"] = self.headers!
            }
            if self.platform != nil {
                map["platform"] = self.platform!
            }
            if self.timeout != nil {
                map["timeout"] = self.timeout!
            }
            if self.transport != nil {
                map["transport"] = self.transport!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["auth"] as? [String: Any?] {
                var model = UpdateMcpServiceRequest.Connection.Auth()
                model.fromMap(value)
                self.auth = model
            }
            if let value = dict["endpoint"] as? String {
                self.endpoint = value
            }
            if let value = dict["headers"] as? [String: String] {
                self.headers = value
            }
            if let value = dict["platform"] as? String {
                self.platform = value
            }
            if let value = dict["timeout"] as? Int64 {
                self.timeout = value
            }
            if let value = dict["transport"] as? String {
                self.transport = value
            }
        }
    }
    public class Network : Tea.TeaModel {
        public var accessIp: String?

        public var accessPort: Int64?

        public var gatewayId: String?

        public var mcpServerId: String?

        public var mode: String?

        public var region: String?

        public var securityGroupId: String?

        public var vpcId: String?

        public var vswId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessIp != nil {
                map["accessIp"] = self.accessIp!
            }
            if self.accessPort != nil {
                map["accessPort"] = self.accessPort!
            }
            if self.gatewayId != nil {
                map["gatewayId"] = self.gatewayId!
            }
            if self.mcpServerId != nil {
                map["mcpServerId"] = self.mcpServerId!
            }
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.securityGroupId != nil {
                map["securityGroupId"] = self.securityGroupId!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            if self.vswId != nil {
                map["vswId"] = self.vswId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessIp"] as? String {
                self.accessIp = value
            }
            if let value = dict["accessPort"] as? Int64 {
                self.accessPort = value
            }
            if let value = dict["gatewayId"] as? String {
                self.gatewayId = value
            }
            if let value = dict["mcpServerId"] as? String {
                self.mcpServerId = value
            }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["securityGroupId"] as? String {
                self.securityGroupId = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
            if let value = dict["vswId"] as? String {
                self.vswId = value
            }
        }
    }
    public class Tools : Tea.TeaModel {
        public var annotations: [String: Any]?

        public var confirm: Bool?

        public var description_: String?

        public var displayName: String?

        public var enable: Bool?

        public var execution: [String: Any]?

        public var icons: [[String: Any]]?

        public var inputSchema: [String: Any]?

        public var name: String?

        public var outputSchema: [String: Any]?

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
            if self.annotations != nil {
                map["annotations"] = self.annotations!
            }
            if self.confirm != nil {
                map["confirm"] = self.confirm!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.execution != nil {
                map["execution"] = self.execution!
            }
            if self.icons != nil {
                map["icons"] = self.icons!
            }
            if self.inputSchema != nil {
                map["inputSchema"] = self.inputSchema!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.outputSchema != nil {
                map["outputSchema"] = self.outputSchema!
            }
            if self.title != nil {
                map["title"] = self.title!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["annotations"] as? [String: Any] {
                self.annotations = value
            }
            if let value = dict["confirm"] as? Bool {
                self.confirm = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["execution"] as? [String: Any] {
                self.execution = value
            }
            if let value = dict["icons"] as? [[String: Any]] {
                self.icons = value
            }
            if let value = dict["inputSchema"] as? [String: Any] {
                self.inputSchema = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["outputSchema"] as? [String: Any] {
                self.outputSchema = value
            }
            if let value = dict["title"] as? String {
                self.title = value
            }
        }
    }
    public var connection: UpdateMcpServiceRequest.Connection?

    public var description_: String?

    public var displayName: String?

    public var enable: Bool?

    public var network: UpdateMcpServiceRequest.Network?

    public var tools: [UpdateMcpServiceRequest.Tools]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.connection?.validate()
        try self.network?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.connection != nil {
            map["connection"] = self.connection?.toMap()
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enable != nil {
            map["enable"] = self.enable!
        }
        if self.network != nil {
            map["network"] = self.network?.toMap()
        }
        if self.tools != nil {
            var tmp : [Any] = []
            for k in self.tools! {
                tmp.append(k.toMap())
            }
            map["tools"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["connection"] as? [String: Any?] {
            var model = UpdateMcpServiceRequest.Connection()
            model.fromMap(value)
            self.connection = model
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enable"] as? Bool {
            self.enable = value
        }
        if let value = dict["network"] as? [String: Any?] {
            var model = UpdateMcpServiceRequest.Network()
            model.fromMap(value)
            self.network = model
        }
        if let value = dict["tools"] as? [Any?] {
            var tmp : [UpdateMcpServiceRequest.Tools] = []
            for v in value {
                if v != nil {
                    var model = UpdateMcpServiceRequest.Tools()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tools = tmp
        }
    }
}

public class UpdateMcpServiceResponseBody : Tea.TeaModel {
    public var mcpServiceName: String?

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
        if self.mcpServiceName != nil {
            map["mcpServiceName"] = self.mcpServiceName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["mcpServiceName"] as? String {
            self.mcpServiceName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateMcpServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMcpServiceResponseBody?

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
            var model = UpdateMcpServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMissionRequest : Tea.TeaModel {
    public class Blueprint : Tea.TeaModel {
        public class Calendar : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var delay: Int32?

            public var description_: String?

            public var displayName: String?

            public var id: String?

            public var priority: Int32?

            public var prompt: String?

            public var rrule: String?

            public var runImmediately: Bool?

            public var timeZone: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.delay != nil {
                    map["delay"] = self.delay!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.rrule != nil {
                    map["rrule"] = self.rrule!
                }
                if self.runImmediately != nil {
                    map["runImmediately"] = self.runImmediately!
                }
                if self.timeZone != nil {
                    map["timeZone"] = self.timeZone!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["delay"] as? Int32 {
                    self.delay = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["rrule"] as? String {
                    self.rrule = value
                }
                if let value = dict["runImmediately"] as? Bool {
                    self.runImmediately = value
                }
                if let value = dict["timeZone"] as? String {
                    self.timeZone = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
            }
        }
        public class Cron : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var cronExpression: String?

            public var delay: Int32?

            public var description_: String?

            public var displayName: String?

            public var id: String?

            public var priority: Int32?

            public var prompt: String?

            public var runImmediately: Bool?

            public var timeZone: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.cronExpression != nil {
                    map["cronExpression"] = self.cronExpression!
                }
                if self.delay != nil {
                    map["delay"] = self.delay!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.runImmediately != nil {
                    map["runImmediately"] = self.runImmediately!
                }
                if self.timeZone != nil {
                    map["timeZone"] = self.timeZone!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["cronExpression"] as? String {
                    self.cronExpression = value
                }
                if let value = dict["delay"] as? Int32 {
                    self.delay = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["runImmediately"] as? Bool {
                    self.runImmediately = value
                }
                if let value = dict["timeZone"] as? String {
                    self.timeZone = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
            }
        }
        public class Event : Tea.TeaModel {
            public var concurrencyPolicy: String?

            public var debounceSeconds: Int32?

            public var description_: String?

            public var displayName: String?

            public var id: String?

            public var logstore: String?

            public var maxConcurrency: Int32?

            public var priority: Int32?

            public var project: String?

            public var prompt: String?

            public var spl: String?

            public var timeoutSeconds: Int32?

            public var variables: [String: Any]?

            public var workspace: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.concurrencyPolicy != nil {
                    map["concurrencyPolicy"] = self.concurrencyPolicy!
                }
                if self.debounceSeconds != nil {
                    map["debounceSeconds"] = self.debounceSeconds!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.logstore != nil {
                    map["logstore"] = self.logstore!
                }
                if self.maxConcurrency != nil {
                    map["maxConcurrency"] = self.maxConcurrency!
                }
                if self.priority != nil {
                    map["priority"] = self.priority!
                }
                if self.project != nil {
                    map["project"] = self.project!
                }
                if self.prompt != nil {
                    map["prompt"] = self.prompt!
                }
                if self.spl != nil {
                    map["spl"] = self.spl!
                }
                if self.timeoutSeconds != nil {
                    map["timeoutSeconds"] = self.timeoutSeconds!
                }
                if self.variables != nil {
                    map["variables"] = self.variables!
                }
                if self.workspace != nil {
                    map["workspace"] = self.workspace!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["concurrencyPolicy"] as? String {
                    self.concurrencyPolicy = value
                }
                if let value = dict["debounceSeconds"] as? Int32 {
                    self.debounceSeconds = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["logstore"] as? String {
                    self.logstore = value
                }
                if let value = dict["maxConcurrency"] as? Int32 {
                    self.maxConcurrency = value
                }
                if let value = dict["priority"] as? Int32 {
                    self.priority = value
                }
                if let value = dict["project"] as? String {
                    self.project = value
                }
                if let value = dict["prompt"] as? String {
                    self.prompt = value
                }
                if let value = dict["spl"] as? String {
                    self.spl = value
                }
                if let value = dict["timeoutSeconds"] as? Int32 {
                    self.timeoutSeconds = value
                }
                if let value = dict["variables"] as? [String: Any] {
                    self.variables = value
                }
                if let value = dict["workspace"] as? String {
                    self.workspace = value
                }
            }
        }
        public var calendar: [UpdateMissionRequest.Blueprint.Calendar]?

        public var cron: [UpdateMissionRequest.Blueprint.Cron]?

        public var event: [UpdateMissionRequest.Blueprint.Event]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.calendar != nil {
                var tmp : [Any] = []
                for k in self.calendar! {
                    tmp.append(k.toMap())
                }
                map["calendar"] = tmp
            }
            if self.cron != nil {
                var tmp : [Any] = []
                for k in self.cron! {
                    tmp.append(k.toMap())
                }
                map["cron"] = tmp
            }
            if self.event != nil {
                var tmp : [Any] = []
                for k in self.event! {
                    tmp.append(k.toMap())
                }
                map["event"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["calendar"] as? [Any?] {
                var tmp : [UpdateMissionRequest.Blueprint.Calendar] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMissionRequest.Blueprint.Calendar()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.calendar = tmp
            }
            if let value = dict["cron"] as? [Any?] {
                var tmp : [UpdateMissionRequest.Blueprint.Cron] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMissionRequest.Blueprint.Cron()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.cron = tmp
            }
            if let value = dict["event"] as? [Any?] {
                var tmp : [UpdateMissionRequest.Blueprint.Event] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMissionRequest.Blueprint.Event()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.event = tmp
            }
        }
    }
    public class Configuration : Tea.TeaModel {
        public var credits: Int32?

        public var customConfig: [String: Any]?

        public var enableShareToken: Bool?

        public var modelConfig: String?

        public var plan: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.credits != nil {
                map["credits"] = self.credits!
            }
            if self.customConfig != nil {
                map["customConfig"] = self.customConfig!
            }
            if self.enableShareToken != nil {
                map["enableShareToken"] = self.enableShareToken!
            }
            if self.modelConfig != nil {
                map["modelConfig"] = self.modelConfig!
            }
            if self.plan != nil {
                map["plan"] = self.plan!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["credits"] as? Int32 {
                self.credits = value
            }
            if let value = dict["customConfig"] as? [String: Any] {
                self.customConfig = value
            }
            if let value = dict["enableShareToken"] as? Bool {
                self.enableShareToken = value
            }
            if let value = dict["modelConfig"] as? String {
                self.modelConfig = value
            }
            if let value = dict["plan"] as? String {
                self.plan = value
            }
        }
    }
    public class Notification : Tea.TeaModel {
        public var call: [String]?

        public var connector: [String: [MissionConnectorTarget]]?

        public var contactGroup: [String]?

        public var dingtalk: [String]?

        public var email: [String]?

        public var feishu: [String]?

        public var slack: [String]?

        public var sms: [String]?

        public var webhook: [String]?

        public var wechat: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.call != nil {
                map["call"] = self.call!
            }
            if self.connector != nil {
                var tmp : [String: Any] = [:]
                for (k, v) in self.connector! {
                    var l1 : [Any] = []
                    for k1 in v {
                        l1.append(k1.toMap())
                    }
                    tmp[k] = l1
                }
                map["connector"] = tmp
            }
            if self.contactGroup != nil {
                map["contactGroup"] = self.contactGroup!
            }
            if self.dingtalk != nil {
                map["dingtalk"] = self.dingtalk!
            }
            if self.email != nil {
                map["email"] = self.email!
            }
            if self.feishu != nil {
                map["feishu"] = self.feishu!
            }
            if self.slack != nil {
                map["slack"] = self.slack!
            }
            if self.sms != nil {
                map["sms"] = self.sms!
            }
            if self.webhook != nil {
                map["webhook"] = self.webhook!
            }
            if self.wechat != nil {
                map["wechat"] = self.wechat!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["call"] as? [String] {
                self.call = value
            }
            if let value = dict["connector"] as? [String: Any?] {
                var tmp : [String: [MissionConnectorTarget]] = [:]
                for (k, v) in value {
                    var l1 : [MissionConnectorTarget] = []
                    for v1 in v as! [Any?] {
                        if v1 != nil {
                            var model = MissionConnectorTarget()
                            if v1 != nil {
                                model.fromMap(v1 as? [String: Any?])
                            }
                            l1.append(model)
                        }
                    }
                    tmp[k] = l1
                }
                self.connector = tmp
            }
            if let value = dict["contactGroup"] as? [String] {
                self.contactGroup = value
            }
            if let value = dict["dingtalk"] as? [String] {
                self.dingtalk = value
            }
            if let value = dict["email"] as? [String] {
                self.email = value
            }
            if let value = dict["feishu"] as? [String] {
                self.feishu = value
            }
            if let value = dict["slack"] as? [String] {
                self.slack = value
            }
            if let value = dict["sms"] as? [String] {
                self.sms = value
            }
            if let value = dict["webhook"] as? [String] {
                self.webhook = value
            }
            if let value = dict["wechat"] as? [String] {
                self.wechat = value
            }
        }
    }
    public class NotificationPolicy : Tea.TeaModel {
        public var hilChannels: [String: [MissionConnectorTarget]]?

        public var region: String?

        public var workspace: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.hilChannels != nil {
                var tmp : [String: Any] = [:]
                for (k, v) in self.hilChannels! {
                    var l1 : [Any] = []
                    for k1 in v {
                        l1.append(k1.toMap())
                    }
                    tmp[k] = l1
                }
                map["hilChannels"] = tmp
            }
            if self.region != nil {
                map["region"] = self.region!
            }
            if self.workspace != nil {
                map["workspace"] = self.workspace!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["hilChannels"] as? [String: Any?] {
                var tmp : [String: [MissionConnectorTarget]] = [:]
                for (k, v) in value {
                    var l1 : [MissionConnectorTarget] = []
                    for v1 in v as! [Any?] {
                        if v1 != nil {
                            var model = MissionConnectorTarget()
                            if v1 != nil {
                                model.fromMap(v1 as? [String: Any?])
                            }
                            l1.append(model)
                        }
                    }
                    tmp[k] = l1
                }
                self.hilChannels = tmp
            }
            if let value = dict["region"] as? String {
                self.region = value
            }
            if let value = dict["workspace"] as? String {
                self.workspace = value
            }
        }
    }
    public var blueprint: UpdateMissionRequest.Blueprint?

    public var configuration: UpdateMissionRequest.Configuration?

    public var description_: String?

    public var digitalEmployeeName: String?

    public var displayName: String?

    public var enabled: Bool?

    public var notification: UpdateMissionRequest.Notification?

    public var notificationPolicy: UpdateMissionRequest.NotificationPolicy?

    public var variables: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.blueprint?.validate()
        try self.configuration?.validate()
        try self.notification?.validate()
        try self.notificationPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.blueprint != nil {
            map["blueprint"] = self.blueprint?.toMap()
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration?.toMap()
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.digitalEmployeeName != nil {
            map["digitalEmployeeName"] = self.digitalEmployeeName!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.notification != nil {
            map["notification"] = self.notification?.toMap()
        }
        if self.notificationPolicy != nil {
            map["notificationPolicy"] = self.notificationPolicy?.toMap()
        }
        if self.variables != nil {
            map["variables"] = self.variables!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["blueprint"] as? [String: Any?] {
            var model = UpdateMissionRequest.Blueprint()
            model.fromMap(value)
            self.blueprint = model
        }
        if let value = dict["configuration"] as? [String: Any?] {
            var model = UpdateMissionRequest.Configuration()
            model.fromMap(value)
            self.configuration = model
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["digitalEmployeeName"] as? String {
            self.digitalEmployeeName = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["notification"] as? [String: Any?] {
            var model = UpdateMissionRequest.Notification()
            model.fromMap(value)
            self.notification = model
        }
        if let value = dict["notificationPolicy"] as? [String: Any?] {
            var model = UpdateMissionRequest.NotificationPolicy()
            model.fromMap(value)
            self.notificationPolicy = model
        }
        if let value = dict["variables"] as? [String: Any] {
            self.variables = value
        }
    }
}

public class UpdateMissionResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateMissionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMissionResponseBody?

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
            var model = UpdateMissionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateSatelliteRequest : Tea.TeaModel {
    public var description_: String?

    public var satelliteName: String?

    public override init() {
        super.init()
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
        if self.satelliteName != nil {
            map["satelliteName"] = self.satelliteName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["satelliteName"] as? String {
            self.satelliteName = value
        }
    }
}

public class UpdateSatelliteResponseBody : Tea.TeaModel {
    public class Satellite : Tea.TeaModel {
        public var createTime: String?

        public var description_: String?

        public var satelliteId: String?

        public var satelliteName: String?

        public var token: String?

        public var updateTime: String?

        public override init() {
            super.init()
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
            if self.satelliteId != nil {
                map["satelliteId"] = self.satelliteId!
            }
            if self.satelliteName != nil {
                map["satelliteName"] = self.satelliteName!
            }
            if self.token != nil {
                map["token"] = self.token!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["satelliteId"] as? String {
                self.satelliteId = value
            }
            if let value = dict["satelliteName"] as? String {
                self.satelliteName = value
            }
            if let value = dict["token"] as? String {
                self.token = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var requestId: String?

    public var satellite: UpdateSatelliteResponseBody.Satellite?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.satellite?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.satellite != nil {
            map["satellite"] = self.satellite?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["satellite"] as? [String: Any?] {
            var model = UpdateSatelliteResponseBody.Satellite()
            model.fromMap(value)
            self.satellite = model
        }
    }
}

public class UpdateSatelliteResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateSatelliteResponseBody?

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
            var model = UpdateSatelliteResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateSatelliteExtensionRequest : Tea.TeaModel {
    public class Mcp : Tea.TeaModel {
        public class Auth : Tea.TeaModel {
            public var keyInfo: [String: String]?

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
                if self.keyInfo != nil {
                    map["keyInfo"] = self.keyInfo!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["keyInfo"] as? [String: String] {
                    self.keyInfo = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var auth: UpdateSatelliteExtensionRequest.Mcp.Auth?

        public var headers: [String: String]?

        public var url: String?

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
            if self.headers != nil {
                map["headers"] = self.headers!
            }
            if self.url != nil {
                map["url"] = self.url!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["auth"] as? [String: Any?] {
                var model = UpdateSatelliteExtensionRequest.Mcp.Auth()
                model.fromMap(value)
                self.auth = model
            }
            if let value = dict["headers"] as? [String: String] {
                self.headers = value
            }
            if let value = dict["url"] as? String {
                self.url = value
            }
        }
    }
    public class ToolPolicies : Tea.TeaModel {
        public var mode: String?

        public var toolName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.toolName != nil {
                map["toolName"] = self.toolName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["toolName"] as? String {
                self.toolName = value
            }
        }
    }
    public var defaultToolMode: String?

    public var description_: String?

    public var displayName: String?

    public var enabled: Bool?

    public var extensionName: String?

    public var mcp: UpdateSatelliteExtensionRequest.Mcp?

    public var toolPolicies: [UpdateSatelliteExtensionRequest.ToolPolicies]?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.mcp?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.defaultToolMode != nil {
            map["defaultToolMode"] = self.defaultToolMode!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.extensionName != nil {
            map["extensionName"] = self.extensionName!
        }
        if self.mcp != nil {
            map["mcp"] = self.mcp?.toMap()
        }
        if self.toolPolicies != nil {
            var tmp : [Any] = []
            for k in self.toolPolicies! {
                tmp.append(k.toMap())
            }
            map["toolPolicies"] = tmp
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["defaultToolMode"] as? String {
            self.defaultToolMode = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["extensionName"] as? String {
            self.extensionName = value
        }
        if let value = dict["mcp"] as? [String: Any?] {
            var model = UpdateSatelliteExtensionRequest.Mcp()
            model.fromMap(value)
            self.mcp = model
        }
        if let value = dict["toolPolicies"] as? [Any?] {
            var tmp : [UpdateSatelliteExtensionRequest.ToolPolicies] = []
            for v in value {
                if v != nil {
                    var model = UpdateSatelliteExtensionRequest.ToolPolicies()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolPolicies = tmp
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class UpdateSatelliteExtensionResponseBody : Tea.TeaModel {
    public class Extension_ : Tea.TeaModel {
        public class Mcp : Tea.TeaModel {
            public class Auth : Tea.TeaModel {
                public var keyInfo: [String: String]?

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
                    if self.keyInfo != nil {
                        map["keyInfo"] = self.keyInfo!
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["keyInfo"] as? [String: String] {
                        self.keyInfo = value
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public var auth: UpdateSatelliteExtensionResponseBody.Extension_.Mcp.Auth?

            public var headers: [String: String]?

            public var url: String?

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
                if self.headers != nil {
                    map["headers"] = self.headers!
                }
                if self.url != nil {
                    map["url"] = self.url!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["auth"] as? [String: Any?] {
                    var model = UpdateSatelliteExtensionResponseBody.Extension_.Mcp.Auth()
                    model.fromMap(value)
                    self.auth = model
                }
                if let value = dict["headers"] as? [String: String] {
                    self.headers = value
                }
                if let value = dict["url"] as? String {
                    self.url = value
                }
            }
        }
        public class ToolPolicies : Tea.TeaModel {
            public var mode: String?

            public var toolName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.toolName != nil {
                    map["toolName"] = self.toolName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["toolName"] as? String {
                    self.toolName = value
                }
            }
        }
        public var createTime: String?

        public var defaultToolMode: String?

        public var description_: String?

        public var displayName: String?

        public var enabled: Bool?

        public var extensionName: String?

        public var mcp: UpdateSatelliteExtensionResponseBody.Extension_.Mcp?

        public var toolPolicies: [UpdateSatelliteExtensionResponseBody.Extension_.ToolPolicies]?

        public var type: String?

        public var updateTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.mcp?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.defaultToolMode != nil {
                map["defaultToolMode"] = self.defaultToolMode!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enabled != nil {
                map["enabled"] = self.enabled!
            }
            if self.extensionName != nil {
                map["extensionName"] = self.extensionName!
            }
            if self.mcp != nil {
                map["mcp"] = self.mcp?.toMap()
            }
            if self.toolPolicies != nil {
                var tmp : [Any] = []
                for k in self.toolPolicies! {
                    tmp.append(k.toMap())
                }
                map["toolPolicies"] = tmp
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["defaultToolMode"] as? String {
                self.defaultToolMode = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enabled"] as? Bool {
                self.enabled = value
            }
            if let value = dict["extensionName"] as? String {
                self.extensionName = value
            }
            if let value = dict["mcp"] as? [String: Any?] {
                var model = UpdateSatelliteExtensionResponseBody.Extension_.Mcp()
                model.fromMap(value)
                self.mcp = model
            }
            if let value = dict["toolPolicies"] as? [Any?] {
                var tmp : [UpdateSatelliteExtensionResponseBody.Extension_.ToolPolicies] = []
                for v in value {
                    if v != nil {
                        var model = UpdateSatelliteExtensionResponseBody.Extension_.ToolPolicies()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.toolPolicies = tmp
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var configRevision: Int64?

    public var extension_: UpdateSatelliteExtensionResponseBody.Extension_?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.extension_?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.configRevision != nil {
            map["configRevision"] = self.configRevision!
        }
        if self.extension_ != nil {
            map["extension"] = self.extension_?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["configRevision"] as? Int64 {
            self.configRevision = value
        }
        if let value = dict["extension"] as? [String: Any?] {
            var model = UpdateSatelliteExtensionResponseBody.Extension_()
            model.fromMap(value)
            self.extension_ = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateSatelliteExtensionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateSatelliteExtensionResponseBody?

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
            var model = UpdateSatelliteExtensionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateThreadRequest : Tea.TeaModel {
    public var attributes: [String: String]?

    public var status: String?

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
        if self.attributes != nil {
            map["attributes"] = self.attributes!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.title != nil {
            map["title"] = self.title!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["attributes"] as? [String: String] {
            self.attributes = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["title"] as? String {
            self.title = value
        }
    }
}

public class UpdateThreadResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var threadId: String?

    public var version: Int64?

    public override init() {
        super.init()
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
            map["requestId"] = self.requestId!
        }
        if self.threadId != nil {
            map["threadId"] = self.threadId!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
        if let value = dict["version"] as? Int64 {
            self.version = value
        }
    }
}

public class UpdateThreadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateThreadResponseBody?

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
            var model = UpdateThreadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpsertDigitalEmployeeUmodelCommonSchemaRefRequest : Tea.TeaModel {
    public var version: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class UpsertDigitalEmployeeUmodelCommonSchemaRefResponseBody : Tea.TeaModel {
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
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpsertDigitalEmployeeUmodelCommonSchemaRefResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpsertDigitalEmployeeUmodelCommonSchemaRefResponseBody?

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
            var model = UpsertDigitalEmployeeUmodelCommonSchemaRefResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
