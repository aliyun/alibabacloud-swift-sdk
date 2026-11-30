import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AgenticBucketVolumeConfig : Tea.TeaModel {
    public var agenticBucket: String?

    public var bucketName: String?

    public var bucketPath: String?

    public var endpoint: String?

    public var readOnly: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agenticBucket != nil {
            map["agenticBucket"] = self.agenticBucket!
        }
        if self.bucketName != nil {
            map["bucketName"] = self.bucketName!
        }
        if self.bucketPath != nil {
            map["bucketPath"] = self.bucketPath!
        }
        if self.endpoint != nil {
            map["endpoint"] = self.endpoint!
        }
        if self.readOnly != nil {
            map["readOnly"] = self.readOnly!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agenticBucket"] as? String {
            self.agenticBucket = value
        }
        if let value = dict["bucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["bucketPath"] as? String {
            self.bucketPath = value
        }
        if let value = dict["endpoint"] as? String {
            self.endpoint = value
        }
        if let value = dict["readOnly"] as? Bool {
            self.readOnly = value
        }
    }
}

public class AgenticFSVolumeConfig : Tea.TeaModel {
    public var accessPointID: String?

    public var agenticSpaceID: String?

    public var fileSystemID: String?

    public var groupID: Int32?

    public var serverAddr: String?

    public var userID: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessPointID != nil {
            map["accessPointID"] = self.accessPointID!
        }
        if self.agenticSpaceID != nil {
            map["agenticSpaceID"] = self.agenticSpaceID!
        }
        if self.fileSystemID != nil {
            map["fileSystemID"] = self.fileSystemID!
        }
        if self.groupID != nil {
            map["groupID"] = self.groupID!
        }
        if self.serverAddr != nil {
            map["serverAddr"] = self.serverAddr!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accessPointID"] as? String {
            self.accessPointID = value
        }
        if let value = dict["agenticSpaceID"] as? String {
            self.agenticSpaceID = value
        }
        if let value = dict["fileSystemID"] as? String {
            self.fileSystemID = value
        }
        if let value = dict["groupID"] as? Int32 {
            self.groupID = value
        }
        if let value = dict["serverAddr"] as? String {
            self.serverAddr = value
        }
        if let value = dict["userID"] as? Int32 {
            self.userID = value
        }
    }
}

public class ApiKey : Tea.TeaModel {
    public var apiKeyID: String?

    public var apiKeyMask: String?

    public var apiKeyName: String?

    public var apiKeyValue: String?

    public var createdTime: String?

    public var expireTime: String?

    public var ipBlacklist: [IPConfig]?

    public var ipWhitelist: [IPConfig]?

    public var lastUsedTime: String?

    public var resourceGroupID: String?

    public var source: String?

    public var status: String?

    public var teamID: String?

    public var teamName: String?

    public var teamPlan: String?

    public var userID: String?

    public var username: String?

    public var vpcBindings: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKeyID != nil {
            map["apiKeyID"] = self.apiKeyID!
        }
        if self.apiKeyMask != nil {
            map["apiKeyMask"] = self.apiKeyMask!
        }
        if self.apiKeyName != nil {
            map["apiKeyName"] = self.apiKeyName!
        }
        if self.apiKeyValue != nil {
            map["apiKeyValue"] = self.apiKeyValue!
        }
        if self.createdTime != nil {
            map["createdTime"] = self.createdTime!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.ipBlacklist != nil {
            var tmp : [Any] = []
            for k in self.ipBlacklist! {
                tmp.append(k.toMap())
            }
            map["ipBlacklist"] = tmp
        }
        if self.ipWhitelist != nil {
            var tmp : [Any] = []
            for k in self.ipWhitelist! {
                tmp.append(k.toMap())
            }
            map["ipWhitelist"] = tmp
        }
        if self.lastUsedTime != nil {
            map["lastUsedTime"] = self.lastUsedTime!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.source != nil {
            map["source"] = self.source!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.teamPlan != nil {
            map["teamPlan"] = self.teamPlan!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        if self.username != nil {
            map["username"] = self.username!
        }
        if self.vpcBindings != nil {
            map["vpcBindings"] = self.vpcBindings!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKeyID"] as? String {
            self.apiKeyID = value
        }
        if let value = dict["apiKeyMask"] as? String {
            self.apiKeyMask = value
        }
        if let value = dict["apiKeyName"] as? String {
            self.apiKeyName = value
        }
        if let value = dict["apiKeyValue"] as? String {
            self.apiKeyValue = value
        }
        if let value = dict["createdTime"] as? String {
            self.createdTime = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["ipBlacklist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipBlacklist = tmp
        }
        if let value = dict["ipWhitelist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipWhitelist = tmp
        }
        if let value = dict["lastUsedTime"] as? String {
            self.lastUsedTime = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["source"] as? String {
            self.source = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["teamPlan"] as? String {
            self.teamPlan = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
        if let value = dict["username"] as? String {
            self.username = value
        }
        if let value = dict["vpcBindings"] as? [String] {
            self.vpcBindings = value
        }
    }
}

public class CertConfig : Tea.TeaModel {
    public var certName: String?

    public var certificate: String?

    public var privateKey: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.certName != nil {
            map["certName"] = self.certName!
        }
        if self.certificate != nil {
            map["certificate"] = self.certificate!
        }
        if self.privateKey != nil {
            map["privateKey"] = self.privateKey!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["certName"] as? String {
            self.certName = value
        }
        if let value = dict["certificate"] as? String {
            self.certificate = value
        }
        if let value = dict["privateKey"] as? String {
            self.privateKey = value
        }
    }
}

public class ContainerConfiguration : Tea.TeaModel {
    public class RegistryCredential : Tea.TeaModel {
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
    public var acrInstanceId: String?

    public var image: String?

    public var registryCredential: ContainerConfiguration.RegistryCredential?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.registryCredential?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acrInstanceId != nil {
            map["acrInstanceId"] = self.acrInstanceId!
        }
        if self.image != nil {
            map["image"] = self.image!
        }
        if self.registryCredential != nil {
            map["registryCredential"] = self.registryCredential?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["acrInstanceId"] as? String {
            self.acrInstanceId = value
        }
        if let value = dict["image"] as? String {
            self.image = value
        }
        if let value = dict["registryCredential"] as? [String: Any?] {
            var model = ContainerConfiguration.RegistryCredential()
            model.fromMap(value)
            self.registryCredential = model
        }
    }
}

public class CreateApiKeyInput : Tea.TeaModel {
    public var apiKeyName: String?

    public var expireTime: String?

    public var ipBlacklist: [IPConfig]?

    public var ipWhitelist: [IPConfig]?

    public var teamID: String?

    public var vpcBindings: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKeyName != nil {
            map["apiKeyName"] = self.apiKeyName!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.ipBlacklist != nil {
            var tmp : [Any] = []
            for k in self.ipBlacklist! {
                tmp.append(k.toMap())
            }
            map["ipBlacklist"] = tmp
        }
        if self.ipWhitelist != nil {
            var tmp : [Any] = []
            for k in self.ipWhitelist! {
                tmp.append(k.toMap())
            }
            map["ipWhitelist"] = tmp
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.vpcBindings != nil {
            map["vpcBindings"] = self.vpcBindings!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKeyName"] as? String {
            self.apiKeyName = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["ipBlacklist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipBlacklist = tmp
        }
        if let value = dict["ipWhitelist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipWhitelist = tmp
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["vpcBindings"] as? [String] {
            self.vpcBindings = value
        }
    }
}

public class CreateCustomDomainInput : Tea.TeaModel {
    public var certConfig: CertConfig?

    public var description_: String?

    public var domainName: String?

    public var tlsConfig: TLSConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.certConfig?.validate()
        try self.tlsConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.certConfig != nil {
            map["certConfig"] = self.certConfig?.toMap()
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.domainName != nil {
            map["domainName"] = self.domainName!
        }
        if self.tlsConfig != nil {
            map["tlsConfig"] = self.tlsConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["certConfig"] as? [String: Any?] {
            var model = CertConfig()
            model.fromMap(value)
            self.certConfig = model
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["domainName"] as? String {
            self.domainName = value
        }
        if let value = dict["tlsConfig"] as? [String: Any?] {
            var model = TLSConfig()
            model.fromMap(value)
            self.tlsConfig = model
        }
    }
}

public class CreateSnapshotInput : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
    public var name: String?

    public var resourceTags: [CreateSnapshotInput.ResourceTags]?

    public var sandboxID: String?

    public var teamID: String?

    public override init() {
        super.init()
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
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [CreateSnapshotInput.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = CreateSnapshotInput.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class CreateTeamInput : Tea.TeaModel {
    public var description_: String?

    public var plan: String?

    public var resourceGroupID: String?

    public var teamName: String?

    public override init() {
        super.init()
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
        if self.plan != nil {
            map["plan"] = self.plan!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["plan"] as? String {
            self.plan = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
    }
}

public class CreateTemplateBuildConfig : Tea.TeaModel {
    public var copy: CreateTemplateCopyAction?

    public var envdInject: CreateTemplateEnvdInjectAction?

    public var installStorageClients: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.copy?.validate()
        try self.envdInject?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.copy != nil {
            map["copy"] = self.copy?.toMap()
        }
        if self.envdInject != nil {
            map["envdInject"] = self.envdInject?.toMap()
        }
        if self.installStorageClients != nil {
            map["installStorageClients"] = self.installStorageClients!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["copy"] as? [String: Any?] {
            var model = CreateTemplateCopyAction()
            model.fromMap(value)
            self.copy = model
        }
        if let value = dict["envdInject"] as? [String: Any?] {
            var model = CreateTemplateEnvdInjectAction()
            model.fromMap(value)
            self.envdInject = model
        }
        if let value = dict["installStorageClients"] as? Bool {
            self.installStorageClients = value
        }
    }
}

public class CreateTemplateCacheInput : Tea.TeaModel {
    public var teamID: String?

    public var templateID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class CreateTemplateCopyAction : Tea.TeaModel {
    public var acrInstanceId: String?

    public var enabled: Bool?

    public var image: String?

    public var registryConfig: CreateTemplateRegistryConfig?

    public var registryType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.registryConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acrInstanceId != nil {
            map["acrInstanceId"] = self.acrInstanceId!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.image != nil {
            map["image"] = self.image!
        }
        if self.registryConfig != nil {
            map["registryConfig"] = self.registryConfig?.toMap()
        }
        if self.registryType != nil {
            map["registryType"] = self.registryType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["acrInstanceId"] as? String {
            self.acrInstanceId = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["image"] as? String {
            self.image = value
        }
        if let value = dict["registryConfig"] as? [String: Any?] {
            var model = CreateTemplateRegistryConfig()
            model.fromMap(value)
            self.registryConfig = model
        }
        if let value = dict["registryType"] as? String {
            self.registryType = value
        }
    }
}

public class CreateTemplateEnvdInjectAction : Tea.TeaModel {
    public var enabled: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
    }
}

public class CreateTemplateInput : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
    public var buildConfig: CreateTemplateBuildConfig?

    public var name: String?

    public var resourceTags: [CreateTemplateInput.ResourceTags]?

    public var runtimeConfig: CreateTemplateRuntimeConfig?

    public var teamID: String?

    public var templateType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.buildConfig?.validate()
        try self.runtimeConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.buildConfig != nil {
            map["buildConfig"] = self.buildConfig?.toMap()
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.runtimeConfig != nil {
            map["runtimeConfig"] = self.runtimeConfig?.toMap()
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateType != nil {
            map["templateType"] = self.templateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["buildConfig"] as? [String: Any?] {
            var model = CreateTemplateBuildConfig()
            model.fromMap(value)
            self.buildConfig = model
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [CreateTemplateInput.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = CreateTemplateInput.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["runtimeConfig"] as? [String: Any?] {
            var model = CreateTemplateRuntimeConfig()
            model.fromMap(value)
            self.runtimeConfig = model
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateType"] as? String {
            self.templateType = value
        }
    }
}

public class CreateTemplateLogConfig : Tea.TeaModel {
    public var logstore: String?

    public var project: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.logstore != nil {
            map["logstore"] = self.logstore!
        }
        if self.project != nil {
            map["project"] = self.project!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["logstore"] as? String {
            self.logstore = value
        }
        if let value = dict["project"] as? String {
            self.project = value
        }
    }
}

public class CreateTemplateRegistryAuthConfig : Tea.TeaModel {
    public var password: String?

    public var userName: String?

    public override init() {
        super.init()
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
        if self.userName != nil {
            map["userName"] = self.userName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["password"] as? String {
            self.password = value
        }
        if let value = dict["userName"] as? String {
            self.userName = value
        }
    }
}

public class CreateTemplateRegistryCertConfig : Tea.TeaModel {
    public var insecure: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.insecure != nil {
            map["insecure"] = self.insecure!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["insecure"] as? Bool {
            self.insecure = value
        }
    }
}

public class CreateTemplateRegistryConfig : Tea.TeaModel {
    public var authConfig: CreateTemplateRegistryAuthConfig?

    public var certConfig: CreateTemplateRegistryCertConfig?

    public var networkConfig: CreateTemplateRegistryNetworkConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.authConfig?.validate()
        try self.certConfig?.validate()
        try self.networkConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authConfig != nil {
            map["authConfig"] = self.authConfig?.toMap()
        }
        if self.certConfig != nil {
            map["certConfig"] = self.certConfig?.toMap()
        }
        if self.networkConfig != nil {
            map["networkConfig"] = self.networkConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authConfig"] as? [String: Any?] {
            var model = CreateTemplateRegistryAuthConfig()
            model.fromMap(value)
            self.authConfig = model
        }
        if let value = dict["certConfig"] as? [String: Any?] {
            var model = CreateTemplateRegistryCertConfig()
            model.fromMap(value)
            self.certConfig = model
        }
        if let value = dict["networkConfig"] as? [String: Any?] {
            var model = CreateTemplateRegistryNetworkConfig()
            model.fromMap(value)
            self.networkConfig = model
        }
    }
}

public class CreateTemplateRegistryNetworkConfig : Tea.TeaModel {
    public var securityGroupId: String?

    public var vSwitchId: String?

    public var vpcId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityGroupId != nil {
            map["securityGroupId"] = self.securityGroupId!
        }
        if self.vSwitchId != nil {
            map["vSwitchId"] = self.vSwitchId!
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["securityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["vSwitchId"] as? String {
            self.vSwitchId = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class CreateTemplateRuntimeConfig : Tea.TeaModel {
    public var cpu: Double?

    public var diskSize: Int32?

    public var internetAccess: Bool?

    public var logConfig: CreateTemplateLogConfig?

    public var memorySize: Int32?

    public var sandboxConfig: CreateTemplateSandboxConfig?

    public var vpcBindings: [String]?

    public var vpcConfig: CreateTemplateVPCConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.logConfig?.validate()
        try self.sandboxConfig?.validate()
        try self.vpcConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cpu != nil {
            map["cpu"] = self.cpu!
        }
        if self.diskSize != nil {
            map["diskSize"] = self.diskSize!
        }
        if self.internetAccess != nil {
            map["internetAccess"] = self.internetAccess!
        }
        if self.logConfig != nil {
            map["logConfig"] = self.logConfig?.toMap()
        }
        if self.memorySize != nil {
            map["memorySize"] = self.memorySize!
        }
        if self.sandboxConfig != nil {
            map["sandboxConfig"] = self.sandboxConfig?.toMap()
        }
        if self.vpcBindings != nil {
            map["vpcBindings"] = self.vpcBindings!
        }
        if self.vpcConfig != nil {
            map["vpcConfig"] = self.vpcConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cpu"] as? Double {
            self.cpu = value
        }
        if let value = dict["diskSize"] as? Int32 {
            self.diskSize = value
        }
        if let value = dict["internetAccess"] as? Bool {
            self.internetAccess = value
        }
        if let value = dict["logConfig"] as? [String: Any?] {
            var model = CreateTemplateLogConfig()
            model.fromMap(value)
            self.logConfig = model
        }
        if let value = dict["memorySize"] as? Int32 {
            self.memorySize = value
        }
        if let value = dict["sandboxConfig"] as? [String: Any?] {
            var model = CreateTemplateSandboxConfig()
            model.fromMap(value)
            self.sandboxConfig = model
        }
        if let value = dict["vpcBindings"] as? [String] {
            self.vpcBindings = value
        }
        if let value = dict["vpcConfig"] as? [String: Any?] {
            var model = CreateTemplateVPCConfig()
            model.fromMap(value)
            self.vpcConfig = model
        }
    }
}

public class CreateTemplateSandboxConfig : Tea.TeaModel {
    public var acrInstanceId: String?

    public var generation: Int32?

    public var image: String?

    public var osType: String?

    public var readyCommand: String?

    public var registryConfig: CreateTemplateRegistryConfig?

    public var registryType: String?

    public var startCommand: String?

    public var steps: [CreateTemplateStep]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.registryConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acrInstanceId != nil {
            map["acrInstanceId"] = self.acrInstanceId!
        }
        if self.generation != nil {
            map["generation"] = self.generation!
        }
        if self.image != nil {
            map["image"] = self.image!
        }
        if self.osType != nil {
            map["osType"] = self.osType!
        }
        if self.readyCommand != nil {
            map["readyCommand"] = self.readyCommand!
        }
        if self.registryConfig != nil {
            map["registryConfig"] = self.registryConfig?.toMap()
        }
        if self.registryType != nil {
            map["registryType"] = self.registryType!
        }
        if self.startCommand != nil {
            map["startCommand"] = self.startCommand!
        }
        if self.steps != nil {
            var tmp : [Any] = []
            for k in self.steps! {
                tmp.append(k.toMap())
            }
            map["steps"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["acrInstanceId"] as? String {
            self.acrInstanceId = value
        }
        if let value = dict["generation"] as? Int32 {
            self.generation = value
        }
        if let value = dict["image"] as? String {
            self.image = value
        }
        if let value = dict["osType"] as? String {
            self.osType = value
        }
        if let value = dict["readyCommand"] as? String {
            self.readyCommand = value
        }
        if let value = dict["registryConfig"] as? [String: Any?] {
            var model = CreateTemplateRegistryConfig()
            model.fromMap(value)
            self.registryConfig = model
        }
        if let value = dict["registryType"] as? String {
            self.registryType = value
        }
        if let value = dict["startCommand"] as? String {
            self.startCommand = value
        }
        if let value = dict["steps"] as? [Any?] {
            var tmp : [CreateTemplateStep] = []
            for v in value {
                if v != nil {
                    var model = CreateTemplateStep()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.steps = tmp
        }
    }
}

public class CreateTemplateStep : Tea.TeaModel {
    public var args: [String]?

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
        if self.args != nil {
            map["args"] = self.args!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["args"] as? [String] {
            self.args = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class CreateTemplateVPCConfig : Tea.TeaModel {
    public var role: String?

    public var securityGroupId: String?

    public var vSwitchIds: [String]?

    public var vpcId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.role != nil {
            map["role"] = self.role!
        }
        if self.securityGroupId != nil {
            map["securityGroupId"] = self.securityGroupId!
        }
        if self.vSwitchIds != nil {
            map["vSwitchIds"] = self.vSwitchIds!
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["role"] as? String {
            self.role = value
        }
        if let value = dict["securityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["vSwitchIds"] as? [String] {
            self.vSwitchIds = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class CreateVolumeInput : Tea.TeaModel {
    public class AgenticFSVolumeConfig : Tea.TeaModel {
        public var groupID: Int32?

        public var serverAddr: String?

        public var userID: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.groupID != nil {
                map["groupID"] = self.groupID!
            }
            if self.serverAddr != nil {
                map["serverAddr"] = self.serverAddr!
            }
            if self.userID != nil {
                map["userID"] = self.userID!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["groupID"] as? Int32 {
                self.groupID = value
            }
            if let value = dict["serverAddr"] as? String {
                self.serverAddr = value
            }
            if let value = dict["userID"] as? Int32 {
                self.userID = value
            }
        }
    }
    public class MountConfig : Tea.TeaModel {
        public class VpcConfig : Tea.TeaModel {
            public var securityGroupId: String?

            public var vSwitchIds: [String]?

            public var vpcId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.securityGroupId != nil {
                    map["securityGroupId"] = self.securityGroupId!
                }
                if self.vSwitchIds != nil {
                    map["vSwitchIds"] = self.vSwitchIds!
                }
                if self.vpcId != nil {
                    map["vpcId"] = self.vpcId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["securityGroupId"] as? String {
                    self.securityGroupId = value
                }
                if let value = dict["vSwitchIds"] as? [String] {
                    self.vSwitchIds = value
                }
                if let value = dict["vpcId"] as? String {
                    self.vpcId = value
                }
            }
        }
        public var role: String?

        public var vpcConfig: CreateVolumeInput.MountConfig.VpcConfig?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.vpcConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.role != nil {
                map["role"] = self.role!
            }
            if self.vpcConfig != nil {
                map["vpcConfig"] = self.vpcConfig?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["role"] as? String {
                self.role = value
            }
            if let value = dict["vpcConfig"] as? [String: Any?] {
                var model = CreateVolumeInput.MountConfig.VpcConfig()
                model.fromMap(value)
                self.vpcConfig = model
            }
        }
    }
    public var agenticBucketVolumeConfig: AgenticBucketVolumeConfig?

    public var agenticFSVolumeConfig: CreateVolumeInput.AgenticFSVolumeConfig?

    public var juiceFSVolumeConfig: JuiceFSVolumeConfig?

    public var mountConfig: CreateVolumeInput.MountConfig?

    public var ossVolumeConfig: OSSVolumeConfig?

    public var teamID: String?

    public var volumeName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.agenticBucketVolumeConfig?.validate()
        try self.agenticFSVolumeConfig?.validate()
        try self.juiceFSVolumeConfig?.validate()
        try self.mountConfig?.validate()
        try self.ossVolumeConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agenticBucketVolumeConfig != nil {
            map["agenticBucketVolumeConfig"] = self.agenticBucketVolumeConfig?.toMap()
        }
        if self.agenticFSVolumeConfig != nil {
            map["agenticFSVolumeConfig"] = self.agenticFSVolumeConfig?.toMap()
        }
        if self.juiceFSVolumeConfig != nil {
            map["juiceFSVolumeConfig"] = self.juiceFSVolumeConfig?.toMap()
        }
        if self.mountConfig != nil {
            map["mountConfig"] = self.mountConfig?.toMap()
        }
        if self.ossVolumeConfig != nil {
            map["ossVolumeConfig"] = self.ossVolumeConfig?.toMap()
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.volumeName != nil {
            map["volumeName"] = self.volumeName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agenticBucketVolumeConfig"] as? [String: Any?] {
            var model = AgenticBucketVolumeConfig()
            model.fromMap(value)
            self.agenticBucketVolumeConfig = model
        }
        if let value = dict["agenticFSVolumeConfig"] as? [String: Any?] {
            var model = CreateVolumeInput.AgenticFSVolumeConfig()
            model.fromMap(value)
            self.agenticFSVolumeConfig = model
        }
        if let value = dict["juiceFSVolumeConfig"] as? [String: Any?] {
            var model = JuiceFSVolumeConfig()
            model.fromMap(value)
            self.juiceFSVolumeConfig = model
        }
        if let value = dict["mountConfig"] as? [String: Any?] {
            var model = CreateVolumeInput.MountConfig()
            model.fromMap(value)
            self.mountConfig = model
        }
        if let value = dict["ossVolumeConfig"] as? [String: Any?] {
            var model = OSSVolumeConfig()
            model.fromMap(value)
            self.ossVolumeConfig = model
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["volumeName"] as? String {
            self.volumeName = value
        }
    }
}

public class CreateWarmPoolInput : Tea.TeaModel {
    public var capacityPolicy: WarmPoolCapacityPolicyInput?

    public var templateID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.capacityPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.capacityPolicy != nil {
            map["capacityPolicy"] = self.capacityPolicy?.toMap()
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["capacityPolicy"] as? [String: Any?] {
            var model = WarmPoolCapacityPolicyInput()
            model.fromMap(value)
            self.capacityPolicy = model
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class CustomDomainResp : Tea.TeaModel {
    public var certConfig: CertConfig?

    public var createdAt: Int64?

    public var description_: String?

    public var domainName: String?

    public var tlsConfig: TLSConfig?

    public var updatedAt: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.certConfig?.validate()
        try self.tlsConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.certConfig != nil {
            map["certConfig"] = self.certConfig?.toMap()
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.domainName != nil {
            map["domainName"] = self.domainName!
        }
        if self.tlsConfig != nil {
            map["tlsConfig"] = self.tlsConfig?.toMap()
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["certConfig"] as? [String: Any?] {
            var model = CertConfig()
            model.fromMap(value)
            self.certConfig = model
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["domainName"] as? String {
            self.domainName = value
        }
        if let value = dict["tlsConfig"] as? [String: Any?] {
            var model = TLSConfig()
            model.fromMap(value)
            self.tlsConfig = model
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class E2BLifecycle : Tea.TeaModel {
    public var autoResume: Bool?

    public var onTimeout: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoResume != nil {
            map["autoResume"] = self.autoResume!
        }
        if self.onTimeout != nil {
            map["onTimeout"] = self.onTimeout!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["autoResume"] as? Bool {
            self.autoResume = value
        }
        if let value = dict["onTimeout"] as? String {
            self.onTimeout = value
        }
    }
}

public class E2BListedSandbox : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
                map["tagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["tagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["tagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var cpuCount: Int32?

    public var diskSizeMB: Int32?

    public var endAt: String?

    public var generation: Int32?

    public var memoryMB: Int32?

    public var metadata: [String: String]?

    public var resourceGroupID: String?

    public var resourceTags: [E2BListedSandbox.ResourceTags]?

    public var sandboxID: String?

    public var snapshotID: String?

    public var startedAt: String?

    public var state: String?

    public var teamID: String?

    public var teamName: String?

    public var teamPlan: String?

    public var templateID: String?

    public var templateName: String?

    public var userID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cpuCount != nil {
            map["cpuCount"] = self.cpuCount!
        }
        if self.diskSizeMB != nil {
            map["diskSizeMB"] = self.diskSizeMB!
        }
        if self.endAt != nil {
            map["endAt"] = self.endAt!
        }
        if self.generation != nil {
            map["generation"] = self.generation!
        }
        if self.memoryMB != nil {
            map["memoryMB"] = self.memoryMB!
        }
        if self.metadata != nil {
            map["metadata"] = self.metadata!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.snapshotID != nil {
            map["snapshotID"] = self.snapshotID!
        }
        if self.startedAt != nil {
            map["startedAt"] = self.startedAt!
        }
        if self.state != nil {
            map["state"] = self.state!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.teamPlan != nil {
            map["teamPlan"] = self.teamPlan!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.templateName != nil {
            map["templateName"] = self.templateName!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cpuCount"] as? Int32 {
            self.cpuCount = value
        }
        if let value = dict["diskSizeMB"] as? Int32 {
            self.diskSizeMB = value
        }
        if let value = dict["endAt"] as? String {
            self.endAt = value
        }
        if let value = dict["generation"] as? Int32 {
            self.generation = value
        }
        if let value = dict["memoryMB"] as? Int32 {
            self.memoryMB = value
        }
        if let value = dict["metadata"] as? [String: String] {
            self.metadata = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [E2BListedSandbox.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = E2BListedSandbox.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["snapshotID"] as? String {
            self.snapshotID = value
        }
        if let value = dict["startedAt"] as? String {
            self.startedAt = value
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["teamPlan"] as? String {
            self.teamPlan = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["templateName"] as? String {
            self.templateName = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
    }
}

public class E2BListedTemplate : Tea.TeaModel {
    public var buildStatus: String?

    public var category: String?

    public var containerConfiguration: ContainerConfiguration?

    public var cpuCount: Int32?

    public var createdAt: String?

    public var functionName: String?

    public var logConfiguration: LogConfiguration?

    public var memoryMB: Int32?

    public var names: [String]?

    public var public_: Bool?

    public var resourceGroupID: String?

    public var statusReason: String?

    public var tags: [E2BTemplateTag]?

    public var teamID: String?

    public var teamName: String?

    public var teamPlan: String?

    public var templateID: String?

    public var updatedAt: String?

    public var userID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.containerConfiguration?.validate()
        try self.logConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.buildStatus != nil {
            map["buildStatus"] = self.buildStatus!
        }
        if self.category != nil {
            map["category"] = self.category!
        }
        if self.containerConfiguration != nil {
            map["containerConfiguration"] = self.containerConfiguration?.toMap()
        }
        if self.cpuCount != nil {
            map["cpuCount"] = self.cpuCount!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.functionName != nil {
            map["functionName"] = self.functionName!
        }
        if self.logConfiguration != nil {
            map["logConfiguration"] = self.logConfiguration?.toMap()
        }
        if self.memoryMB != nil {
            map["memoryMB"] = self.memoryMB!
        }
        if self.names != nil {
            map["names"] = self.names!
        }
        if self.public_ != nil {
            map["public"] = self.public_!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.statusReason != nil {
            map["statusReason"] = self.statusReason!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.teamPlan != nil {
            map["teamPlan"] = self.teamPlan!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["buildStatus"] as? String {
            self.buildStatus = value
        }
        if let value = dict["category"] as? String {
            self.category = value
        }
        if let value = dict["containerConfiguration"] as? [String: Any?] {
            var model = ContainerConfiguration()
            model.fromMap(value)
            self.containerConfiguration = model
        }
        if let value = dict["cpuCount"] as? Int32 {
            self.cpuCount = value
        }
        if let value = dict["createdAt"] as? String {
            self.createdAt = value
        }
        if let value = dict["functionName"] as? String {
            self.functionName = value
        }
        if let value = dict["logConfiguration"] as? [String: Any?] {
            var model = LogConfiguration()
            model.fromMap(value)
            self.logConfiguration = model
        }
        if let value = dict["memoryMB"] as? Int32 {
            self.memoryMB = value
        }
        if let value = dict["names"] as? [String] {
            self.names = value
        }
        if let value = dict["public"] as? Bool {
            self.public_ = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["statusReason"] as? String {
            self.statusReason = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [E2BTemplateTag] = []
            for v in value {
                if v != nil {
                    var model = E2BTemplateTag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["teamPlan"] as? String {
            self.teamPlan = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["updatedAt"] as? String {
            self.updatedAt = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
    }
}

public class E2BNetwork : Tea.TeaModel {
    public var allowOut: [String]?

    public var allowPublicTraffic: Bool?

    public var denyOut: [String]?

    public var maskRequestHost: String?

    public var rules: [String: [[String: Any]]]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.allowOut != nil {
            map["allowOut"] = self.allowOut!
        }
        if self.allowPublicTraffic != nil {
            map["allowPublicTraffic"] = self.allowPublicTraffic!
        }
        if self.denyOut != nil {
            map["denyOut"] = self.denyOut!
        }
        if self.maskRequestHost != nil {
            map["maskRequestHost"] = self.maskRequestHost!
        }
        if self.rules != nil {
            map["rules"] = self.rules!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["allowOut"] as? [String] {
            self.allowOut = value
        }
        if let value = dict["allowPublicTraffic"] as? Bool {
            self.allowPublicTraffic = value
        }
        if let value = dict["denyOut"] as? [String] {
            self.denyOut = value
        }
        if let value = dict["maskRequestHost"] as? String {
            self.maskRequestHost = value
        }
        if let value = dict["rules"] as? [String: [[String: Any]]] {
            self.rules = value
        }
    }
}

public class E2BSandbox : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
                map["tagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["tagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["tagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var accessEndpoint: String?

    public var allowInternetAccess: Bool?

    public var cpuCount: Int32?

    public var diskSizeMB: Int32?

    public var domain: String?

    public var endAt: String?

    public var envVars: [String: String]?

    public var envdAccessToken: String?

    public var fcFunctionName: String?

    public var fcInstanceID: String?

    public var fcSessionID: String?

    public var generation: Int32?

    public var memoryMB: Int32?

    public var metadata: [String: String]?

    public var network: E2BNetwork?

    public var resourceGroupID: String?

    public var resourceTags: [E2BSandbox.ResourceTags]?

    public var runtime: InnerSandboxRuntimeConfig?

    public var sandboxID: String?

    public var snapshotID: String?

    public var startedAt: String?

    public var state: String?

    public var teamID: String?

    public var teamName: String?

    public var teamPlan: String?

    public var templateID: String?

    public var templateName: String?

    public var userID: String?

    public var volumeMounts: InnerSandboxVolumeMount?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.network?.validate()
        try self.runtime?.validate()
        try self.volumeMounts?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessEndpoint != nil {
            map["accessEndpoint"] = self.accessEndpoint!
        }
        if self.allowInternetAccess != nil {
            map["allowInternetAccess"] = self.allowInternetAccess!
        }
        if self.cpuCount != nil {
            map["cpuCount"] = self.cpuCount!
        }
        if self.diskSizeMB != nil {
            map["diskSizeMB"] = self.diskSizeMB!
        }
        if self.domain != nil {
            map["domain"] = self.domain!
        }
        if self.endAt != nil {
            map["endAt"] = self.endAt!
        }
        if self.envVars != nil {
            map["envVars"] = self.envVars!
        }
        if self.envdAccessToken != nil {
            map["envdAccessToken"] = self.envdAccessToken!
        }
        if self.fcFunctionName != nil {
            map["fcFunctionName"] = self.fcFunctionName!
        }
        if self.fcInstanceID != nil {
            map["fcInstanceID"] = self.fcInstanceID!
        }
        if self.fcSessionID != nil {
            map["fcSessionID"] = self.fcSessionID!
        }
        if self.generation != nil {
            map["generation"] = self.generation!
        }
        if self.memoryMB != nil {
            map["memoryMB"] = self.memoryMB!
        }
        if self.metadata != nil {
            map["metadata"] = self.metadata!
        }
        if self.network != nil {
            map["network"] = self.network?.toMap()
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.runtime != nil {
            map["runtime"] = self.runtime?.toMap()
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.snapshotID != nil {
            map["snapshotID"] = self.snapshotID!
        }
        if self.startedAt != nil {
            map["startedAt"] = self.startedAt!
        }
        if self.state != nil {
            map["state"] = self.state!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.teamPlan != nil {
            map["teamPlan"] = self.teamPlan!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.templateName != nil {
            map["templateName"] = self.templateName!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        if self.volumeMounts != nil {
            map["volumeMounts"] = self.volumeMounts?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accessEndpoint"] as? String {
            self.accessEndpoint = value
        }
        if let value = dict["allowInternetAccess"] as? Bool {
            self.allowInternetAccess = value
        }
        if let value = dict["cpuCount"] as? Int32 {
            self.cpuCount = value
        }
        if let value = dict["diskSizeMB"] as? Int32 {
            self.diskSizeMB = value
        }
        if let value = dict["domain"] as? String {
            self.domain = value
        }
        if let value = dict["endAt"] as? String {
            self.endAt = value
        }
        if let value = dict["envVars"] as? [String: String] {
            self.envVars = value
        }
        if let value = dict["envdAccessToken"] as? String {
            self.envdAccessToken = value
        }
        if let value = dict["fcFunctionName"] as? String {
            self.fcFunctionName = value
        }
        if let value = dict["fcInstanceID"] as? String {
            self.fcInstanceID = value
        }
        if let value = dict["fcSessionID"] as? String {
            self.fcSessionID = value
        }
        if let value = dict["generation"] as? Int32 {
            self.generation = value
        }
        if let value = dict["memoryMB"] as? Int32 {
            self.memoryMB = value
        }
        if let value = dict["metadata"] as? [String: String] {
            self.metadata = value
        }
        if let value = dict["network"] as? [String: Any?] {
            var model = E2BNetwork()
            model.fromMap(value)
            self.network = model
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [E2BSandbox.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = E2BSandbox.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["runtime"] as? [String: Any?] {
            var model = InnerSandboxRuntimeConfig()
            model.fromMap(value)
            self.runtime = model
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["snapshotID"] as? String {
            self.snapshotID = value
        }
        if let value = dict["startedAt"] as? String {
            self.startedAt = value
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["teamPlan"] as? String {
            self.teamPlan = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["templateName"] as? String {
            self.templateName = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
        if let value = dict["volumeMounts"] as? [String: Any?] {
            var model = InnerSandboxVolumeMount()
            model.fromMap(value)
            self.volumeMounts = model
        }
    }
}

public class E2BSnapshot : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
                map["tagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["tagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["tagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var cpuCount: Double?

    public var createdTime: String?

    public var expiredTime: String?

    public var memoryMB: Int32?

    public var name: String?

    public var resourceGroupID: String?

    public var resourceTags: [E2BSnapshot.ResourceTags]?

    public var snapshotID: String?

    public var sourceSandboxID: String?

    public var status: String?

    public var tag: String?

    public var teamID: String?

    public var teamName: String?

    public var userID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cpuCount != nil {
            map["cpuCount"] = self.cpuCount!
        }
        if self.createdTime != nil {
            map["createdTime"] = self.createdTime!
        }
        if self.expiredTime != nil {
            map["expiredTime"] = self.expiredTime!
        }
        if self.memoryMB != nil {
            map["memoryMB"] = self.memoryMB!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.snapshotID != nil {
            map["snapshotID"] = self.snapshotID!
        }
        if self.sourceSandboxID != nil {
            map["sourceSandboxID"] = self.sourceSandboxID!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tag != nil {
            map["tag"] = self.tag!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cpuCount"] as? Double {
            self.cpuCount = value
        }
        if let value = dict["createdTime"] as? String {
            self.createdTime = value
        }
        if let value = dict["expiredTime"] as? String {
            self.expiredTime = value
        }
        if let value = dict["memoryMB"] as? Int32 {
            self.memoryMB = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [E2BSnapshot.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = E2BSnapshot.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["snapshotID"] as? String {
            self.snapshotID = value
        }
        if let value = dict["sourceSandboxID"] as? String {
            self.sourceSandboxID = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tag"] as? String {
            self.tag = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
    }
}

public class E2BTeam : Tea.TeaModel {
    public var allowUpdateTeamName: Bool?

    public var createdTime: String?

    public var description_: String?

    public var plan: String?

    public var readOnly: Bool?

    public var resourceGroupID: String?

    public var status: String?

    public var teamID: String?

    public var teamName: String?

    public var userID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.allowUpdateTeamName != nil {
            map["allowUpdateTeamName"] = self.allowUpdateTeamName!
        }
        if self.createdTime != nil {
            map["createdTime"] = self.createdTime!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.plan != nil {
            map["plan"] = self.plan!
        }
        if self.readOnly != nil {
            map["readOnly"] = self.readOnly!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["allowUpdateTeamName"] as? Bool {
            self.allowUpdateTeamName = value
        }
        if let value = dict["createdTime"] as? String {
            self.createdTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["plan"] as? String {
            self.plan = value
        }
        if let value = dict["readOnly"] as? Bool {
            self.readOnly = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
    }
}

public class E2BTemplate : Tea.TeaModel {
    public var buildStatus: String?

    public var category: String?

    public var containerConfiguration: ContainerConfiguration?

    public var cpuCount: Int32?

    public var createdAt: String?

    public var logConfiguration: LogConfiguration?

    public var memoryMB: Int32?

    public var names: [String]?

    public var networkConfiguration: NetworkConfiguration?

    public var public_: Bool?

    public var resourceGroupID: String?

    public var statusReason: String?

    public var tags: [E2BTemplateTag]?

    public var teamID: String?

    public var teamName: String?

    public var teamPlan: String?

    public var templateID: String?

    public var updatedAt: String?

    public var userID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.containerConfiguration?.validate()
        try self.logConfiguration?.validate()
        try self.networkConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.buildStatus != nil {
            map["buildStatus"] = self.buildStatus!
        }
        if self.category != nil {
            map["category"] = self.category!
        }
        if self.containerConfiguration != nil {
            map["containerConfiguration"] = self.containerConfiguration?.toMap()
        }
        if self.cpuCount != nil {
            map["cpuCount"] = self.cpuCount!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.logConfiguration != nil {
            map["logConfiguration"] = self.logConfiguration?.toMap()
        }
        if self.memoryMB != nil {
            map["memoryMB"] = self.memoryMB!
        }
        if self.names != nil {
            map["names"] = self.names!
        }
        if self.networkConfiguration != nil {
            map["networkConfiguration"] = self.networkConfiguration?.toMap()
        }
        if self.public_ != nil {
            map["public"] = self.public_!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.statusReason != nil {
            map["statusReason"] = self.statusReason!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.teamPlan != nil {
            map["teamPlan"] = self.teamPlan!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["buildStatus"] as? String {
            self.buildStatus = value
        }
        if let value = dict["category"] as? String {
            self.category = value
        }
        if let value = dict["containerConfiguration"] as? [String: Any?] {
            var model = ContainerConfiguration()
            model.fromMap(value)
            self.containerConfiguration = model
        }
        if let value = dict["cpuCount"] as? Int32 {
            self.cpuCount = value
        }
        if let value = dict["createdAt"] as? String {
            self.createdAt = value
        }
        if let value = dict["logConfiguration"] as? [String: Any?] {
            var model = LogConfiguration()
            model.fromMap(value)
            self.logConfiguration = model
        }
        if let value = dict["memoryMB"] as? Int32 {
            self.memoryMB = value
        }
        if let value = dict["names"] as? [String] {
            self.names = value
        }
        if let value = dict["networkConfiguration"] as? [String: Any?] {
            var model = NetworkConfiguration()
            model.fromMap(value)
            self.networkConfiguration = model
        }
        if let value = dict["public"] as? Bool {
            self.public_ = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["statusReason"] as? String {
            self.statusReason = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [E2BTemplateTag] = []
            for v in value {
                if v != nil {
                    var model = E2BTemplateTag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["teamPlan"] as? String {
            self.teamPlan = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["updatedAt"] as? String {
            self.updatedAt = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
    }
}

public class E2BTemplateBuild : Tea.TeaModel {
    public var buildID: String?

    public var cpuCount: Int32?

    public var createdAt: String?

    public var diskSizeMB: Int32?

    public var envdVersion: String?

    public var finishedAt: String?

    public var memoryMB: Int32?

    public var status: String?

    public var updatedAt: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.buildID != nil {
            map["buildID"] = self.buildID!
        }
        if self.cpuCount != nil {
            map["cpuCount"] = self.cpuCount!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.diskSizeMB != nil {
            map["diskSizeMB"] = self.diskSizeMB!
        }
        if self.envdVersion != nil {
            map["envdVersion"] = self.envdVersion!
        }
        if self.finishedAt != nil {
            map["finishedAt"] = self.finishedAt!
        }
        if self.memoryMB != nil {
            map["memoryMB"] = self.memoryMB!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["buildID"] as? String {
            self.buildID = value
        }
        if let value = dict["cpuCount"] as? Int32 {
            self.cpuCount = value
        }
        if let value = dict["createdAt"] as? String {
            self.createdAt = value
        }
        if let value = dict["diskSizeMB"] as? Int32 {
            self.diskSizeMB = value
        }
        if let value = dict["envdVersion"] as? String {
            self.envdVersion = value
        }
        if let value = dict["finishedAt"] as? String {
            self.finishedAt = value
        }
        if let value = dict["memoryMB"] as? Int32 {
            self.memoryMB = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updatedAt"] as? String {
            self.updatedAt = value
        }
    }
}

public class E2BTemplateTag : Tea.TeaModel {
    public var buildID: String?

    public var createdAt: String?

    public var tag: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.buildID != nil {
            map["buildID"] = self.buildID!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.tag != nil {
            map["tag"] = self.tag!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["buildID"] as? String {
            self.buildID = value
        }
        if let value = dict["createdAt"] as? String {
            self.createdAt = value
        }
        if let value = dict["tag"] as? String {
            self.tag = value
        }
    }
}

public class E2BVolume : Tea.TeaModel {
    public var agenticBucketVolumeConfig: AgenticBucketVolumeConfig?

    public var agenticFSVolumeConfig: AgenticFSVolumeConfig?

    public var createdAt: String?

    public var juiceFSVolumeConfig: JuiceFSVolumeConfig?

    public var mountConfig: VolumeMountConfig?

    public var ossVolumeConfig: OSSVolumeConfig?

    public var resourceGroupID: String?

    public var status: String?

    public var statusReason: String?

    public var storageClass: String?

    public var teamID: String?

    public var updatedAt: String?

    public var userID: String?

    public var volumeID: String?

    public var volumeName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.agenticBucketVolumeConfig?.validate()
        try self.agenticFSVolumeConfig?.validate()
        try self.juiceFSVolumeConfig?.validate()
        try self.mountConfig?.validate()
        try self.ossVolumeConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agenticBucketVolumeConfig != nil {
            map["agenticBucketVolumeConfig"] = self.agenticBucketVolumeConfig?.toMap()
        }
        if self.agenticFSVolumeConfig != nil {
            map["agenticFSVolumeConfig"] = self.agenticFSVolumeConfig?.toMap()
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.juiceFSVolumeConfig != nil {
            map["juiceFSVolumeConfig"] = self.juiceFSVolumeConfig?.toMap()
        }
        if self.mountConfig != nil {
            map["mountConfig"] = self.mountConfig?.toMap()
        }
        if self.ossVolumeConfig != nil {
            map["ossVolumeConfig"] = self.ossVolumeConfig?.toMap()
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.statusReason != nil {
            map["statusReason"] = self.statusReason!
        }
        if self.storageClass != nil {
            map["storageClass"] = self.storageClass!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        if self.volumeID != nil {
            map["volumeID"] = self.volumeID!
        }
        if self.volumeName != nil {
            map["volumeName"] = self.volumeName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agenticBucketVolumeConfig"] as? [String: Any?] {
            var model = AgenticBucketVolumeConfig()
            model.fromMap(value)
            self.agenticBucketVolumeConfig = model
        }
        if let value = dict["agenticFSVolumeConfig"] as? [String: Any?] {
            var model = AgenticFSVolumeConfig()
            model.fromMap(value)
            self.agenticFSVolumeConfig = model
        }
        if let value = dict["createdAt"] as? String {
            self.createdAt = value
        }
        if let value = dict["juiceFSVolumeConfig"] as? [String: Any?] {
            var model = JuiceFSVolumeConfig()
            model.fromMap(value)
            self.juiceFSVolumeConfig = model
        }
        if let value = dict["mountConfig"] as? [String: Any?] {
            var model = VolumeMountConfig()
            model.fromMap(value)
            self.mountConfig = model
        }
        if let value = dict["ossVolumeConfig"] as? [String: Any?] {
            var model = OSSVolumeConfig()
            model.fromMap(value)
            self.ossVolumeConfig = model
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["statusReason"] as? String {
            self.statusReason = value
        }
        if let value = dict["storageClass"] as? String {
            self.storageClass = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["updatedAt"] as? String {
            self.updatedAt = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
        if let value = dict["volumeID"] as? String {
            self.volumeID = value
        }
        if let value = dict["volumeName"] as? String {
            self.volumeName = value
        }
    }
}

public class E2BVolumeMount : Tea.TeaModel {
    public var name: String?

    public var path: String?

    public override init() {
        super.init()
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
        if self.path != nil {
            map["path"] = self.path!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["path"] as? String {
            self.path = value
        }
    }
}

public class IPConfig : Tea.TeaModel {
    public var description_: String?

    public var ipAddress: String?

    public override init() {
        super.init()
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
        if self.ipAddress != nil {
            map["ipAddress"] = self.ipAddress!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["ipAddress"] as? String {
            self.ipAddress = value
        }
    }
}

public class ImportApiKeyInput : Tea.TeaModel {
    public var apiKeyName: String?

    public var apiKeyValue: String?

    public var expireTime: String?

    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKeyName != nil {
            map["apiKeyName"] = self.apiKeyName!
        }
        if self.apiKeyValue != nil {
            map["apiKeyValue"] = self.apiKeyValue!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKeyName"] as? String {
            self.apiKeyName = value
        }
        if let value = dict["apiKeyValue"] as? String {
            self.apiKeyValue = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class InnerCreateSandboxInput : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
    public var allowInternetAccess: Bool?

    public var autoPause: Bool?

    public var autoResume: Bool?

    public var envVars: [String: String]?

    public var metadata: [String: String]?

    public var network: E2BNetwork?

    public var resourceTags: [InnerCreateSandboxInput.ResourceTags]?

    public var runtime: InnerSandboxRuntimeConfig?

    public var secure: Bool?

    public var snapshotID: String?

    public var snapshotName: String?

    public var teamID: String?

    public var templateID: String?

    public var timeout: Int32?

    public var volumeMounts: InnerCreateSandboxVolumeMounts?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.network?.validate()
        try self.runtime?.validate()
        try self.volumeMounts?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.allowInternetAccess != nil {
            map["allowInternetAccess"] = self.allowInternetAccess!
        }
        if self.autoPause != nil {
            map["autoPause"] = self.autoPause!
        }
        if self.autoResume != nil {
            map["autoResume"] = self.autoResume!
        }
        if self.envVars != nil {
            map["envVars"] = self.envVars!
        }
        if self.metadata != nil {
            map["metadata"] = self.metadata!
        }
        if self.network != nil {
            map["network"] = self.network?.toMap()
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.runtime != nil {
            map["runtime"] = self.runtime?.toMap()
        }
        if self.secure != nil {
            map["secure"] = self.secure!
        }
        if self.snapshotID != nil {
            map["snapshotID"] = self.snapshotID!
        }
        if self.snapshotName != nil {
            map["snapshotName"] = self.snapshotName!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.timeout != nil {
            map["timeout"] = self.timeout!
        }
        if self.volumeMounts != nil {
            map["volumeMounts"] = self.volumeMounts?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["allowInternetAccess"] as? Bool {
            self.allowInternetAccess = value
        }
        if let value = dict["autoPause"] as? Bool {
            self.autoPause = value
        }
        if let value = dict["autoResume"] as? Bool {
            self.autoResume = value
        }
        if let value = dict["envVars"] as? [String: String] {
            self.envVars = value
        }
        if let value = dict["metadata"] as? [String: String] {
            self.metadata = value
        }
        if let value = dict["network"] as? [String: Any?] {
            var model = E2BNetwork()
            model.fromMap(value)
            self.network = model
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [InnerCreateSandboxInput.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = InnerCreateSandboxInput.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["runtime"] as? [String: Any?] {
            var model = InnerSandboxRuntimeConfig()
            model.fromMap(value)
            self.runtime = model
        }
        if let value = dict["secure"] as? Bool {
            self.secure = value
        }
        if let value = dict["snapshotID"] as? String {
            self.snapshotID = value
        }
        if let value = dict["snapshotName"] as? String {
            self.snapshotName = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["timeout"] as? Int32 {
            self.timeout = value
        }
        if let value = dict["volumeMounts"] as? [String: Any?] {
            var model = InnerCreateSandboxVolumeMounts()
            model.fromMap(value)
            self.volumeMounts = model
        }
    }
}

public class InnerCreateSandboxVolumeMounts : Tea.TeaModel {
    public class AgenticFs : Tea.TeaModel {
        public class MountPoints : Tea.TeaModel {
            public var mountDir: String?

            public var serverAddr: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mountDir != nil {
                    map["mountDir"] = self.mountDir!
                }
                if self.serverAddr != nil {
                    map["serverAddr"] = self.serverAddr!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["mountDir"] as? String {
                    self.mountDir = value
                }
                if let value = dict["serverAddr"] as? String {
                    self.serverAddr = value
                }
            }
        }
        public var groupID: Int32?

        public var mountPoints: [InnerCreateSandboxVolumeMounts.AgenticFs.MountPoints]?

        public var userID: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.groupID != nil {
                map["groupID"] = self.groupID!
            }
            if self.mountPoints != nil {
                var tmp : [Any] = []
                for k in self.mountPoints! {
                    tmp.append(k.toMap())
                }
                map["mountPoints"] = tmp
            }
            if self.userID != nil {
                map["userID"] = self.userID!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["groupID"] as? Int32 {
                self.groupID = value
            }
            if let value = dict["mountPoints"] as? [Any?] {
                var tmp : [InnerCreateSandboxVolumeMounts.AgenticFs.MountPoints] = []
                for v in value {
                    if v != nil {
                        var model = InnerCreateSandboxVolumeMounts.AgenticFs.MountPoints()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mountPoints = tmp
            }
            if let value = dict["userID"] as? Int32 {
                self.userID = value
            }
        }
    }
    public class Named : Tea.TeaModel {
        public class MountPoints : Tea.TeaModel {
            public var mountDir: String?

            public var volumeName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mountDir != nil {
                    map["mountDir"] = self.mountDir!
                }
                if self.volumeName != nil {
                    map["volumeName"] = self.volumeName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["mountDir"] as? String {
                    self.mountDir = value
                }
                if let value = dict["volumeName"] as? String {
                    self.volumeName = value
                }
            }
        }
        public var mountPoints: [InnerCreateSandboxVolumeMounts.Named.MountPoints]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.mountPoints != nil {
                var tmp : [Any] = []
                for k in self.mountPoints! {
                    tmp.append(k.toMap())
                }
                map["mountPoints"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["mountPoints"] as? [Any?] {
                var tmp : [InnerCreateSandboxVolumeMounts.Named.MountPoints] = []
                for v in value {
                    if v != nil {
                        var model = InnerCreateSandboxVolumeMounts.Named.MountPoints()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mountPoints = tmp
            }
        }
    }
    public class Oss : Tea.TeaModel {
        public class MountPoints : Tea.TeaModel {
            public var bucketName: String?

            public var bucketPath: String?

            public var endpoint: String?

            public var mountDir: String?

            public var readOnly: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bucketName != nil {
                    map["bucketName"] = self.bucketName!
                }
                if self.bucketPath != nil {
                    map["bucketPath"] = self.bucketPath!
                }
                if self.endpoint != nil {
                    map["endpoint"] = self.endpoint!
                }
                if self.mountDir != nil {
                    map["mountDir"] = self.mountDir!
                }
                if self.readOnly != nil {
                    map["readOnly"] = self.readOnly!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["bucketName"] as? String {
                    self.bucketName = value
                }
                if let value = dict["bucketPath"] as? String {
                    self.bucketPath = value
                }
                if let value = dict["endpoint"] as? String {
                    self.endpoint = value
                }
                if let value = dict["mountDir"] as? String {
                    self.mountDir = value
                }
                if let value = dict["readOnly"] as? Bool {
                    self.readOnly = value
                }
            }
        }
        public var mountPoints: [InnerCreateSandboxVolumeMounts.Oss.MountPoints]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.mountPoints != nil {
                var tmp : [Any] = []
                for k in self.mountPoints! {
                    tmp.append(k.toMap())
                }
                map["mountPoints"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["mountPoints"] as? [Any?] {
                var tmp : [InnerCreateSandboxVolumeMounts.Oss.MountPoints] = []
                for v in value {
                    if v != nil {
                        var model = InnerCreateSandboxVolumeMounts.Oss.MountPoints()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mountPoints = tmp
            }
        }
    }
    public var agenticFs: InnerCreateSandboxVolumeMounts.AgenticFs?

    public var named: InnerCreateSandboxVolumeMounts.Named?

    public var oss: InnerCreateSandboxVolumeMounts.Oss?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.agenticFs?.validate()
        try self.named?.validate()
        try self.oss?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agenticFs != nil {
            map["agenticFs"] = self.agenticFs?.toMap()
        }
        if self.named != nil {
            map["named"] = self.named?.toMap()
        }
        if self.oss != nil {
            map["oss"] = self.oss?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agenticFs"] as? [String: Any?] {
            var model = InnerCreateSandboxVolumeMounts.AgenticFs()
            model.fromMap(value)
            self.agenticFs = model
        }
        if let value = dict["named"] as? [String: Any?] {
            var model = InnerCreateSandboxVolumeMounts.Named()
            model.fromMap(value)
            self.named = model
        }
        if let value = dict["oss"] as? [String: Any?] {
            var model = InnerCreateSandboxVolumeMounts.Oss()
            model.fromMap(value)
            self.oss = model
        }
    }
}

public class InnerSandboxRuntimeConfig : Tea.TeaModel {
    public class VpcConfig : Tea.TeaModel {
        public var securityGroupId: String?

        public var vSwitchIds: [String]?

        public var vpcId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.securityGroupId != nil {
                map["securityGroupId"] = self.securityGroupId!
            }
            if self.vSwitchIds != nil {
                map["vSwitchIds"] = self.vSwitchIds!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["securityGroupId"] as? String {
                self.securityGroupId = value
            }
            if let value = dict["vSwitchIds"] as? [String] {
                self.vSwitchIds = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
        }
    }
    public var role: String?

    public var vpcConfig: InnerSandboxRuntimeConfig.VpcConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.vpcConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.role != nil {
            map["role"] = self.role!
        }
        if self.vpcConfig != nil {
            map["vpcConfig"] = self.vpcConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["role"] as? String {
            self.role = value
        }
        if let value = dict["vpcConfig"] as? [String: Any?] {
            var model = InnerSandboxRuntimeConfig.VpcConfig()
            model.fromMap(value)
            self.vpcConfig = model
        }
    }
}

public class InnerSandboxVolumeMount : Tea.TeaModel {
    public class AgenticFs : Tea.TeaModel {
        public class MountPoints : Tea.TeaModel {
            public var accessPointID: String?

            public var agenticSpaceID: String?

            public var fileSystemID: String?

            public var mountDir: String?

            public var serverAddr: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessPointID != nil {
                    map["accessPointID"] = self.accessPointID!
                }
                if self.agenticSpaceID != nil {
                    map["agenticSpaceID"] = self.agenticSpaceID!
                }
                if self.fileSystemID != nil {
                    map["fileSystemID"] = self.fileSystemID!
                }
                if self.mountDir != nil {
                    map["mountDir"] = self.mountDir!
                }
                if self.serverAddr != nil {
                    map["serverAddr"] = self.serverAddr!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accessPointID"] as? String {
                    self.accessPointID = value
                }
                if let value = dict["agenticSpaceID"] as? String {
                    self.agenticSpaceID = value
                }
                if let value = dict["fileSystemID"] as? String {
                    self.fileSystemID = value
                }
                if let value = dict["mountDir"] as? String {
                    self.mountDir = value
                }
                if let value = dict["serverAddr"] as? String {
                    self.serverAddr = value
                }
            }
        }
        public var groupID: Int32?

        public var mountPoints: [InnerSandboxVolumeMount.AgenticFs.MountPoints]?

        public var userID: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.groupID != nil {
                map["groupID"] = self.groupID!
            }
            if self.mountPoints != nil {
                var tmp : [Any] = []
                for k in self.mountPoints! {
                    tmp.append(k.toMap())
                }
                map["mountPoints"] = tmp
            }
            if self.userID != nil {
                map["userID"] = self.userID!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["groupID"] as? Int32 {
                self.groupID = value
            }
            if let value = dict["mountPoints"] as? [Any?] {
                var tmp : [InnerSandboxVolumeMount.AgenticFs.MountPoints] = []
                for v in value {
                    if v != nil {
                        var model = InnerSandboxVolumeMount.AgenticFs.MountPoints()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mountPoints = tmp
            }
            if let value = dict["userID"] as? Int32 {
                self.userID = value
            }
        }
    }
    public class Named : Tea.TeaModel {
        public class MountPoints : Tea.TeaModel {
            public var mountDir: String?

            public var volumeName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mountDir != nil {
                    map["mountDir"] = self.mountDir!
                }
                if self.volumeName != nil {
                    map["volumeName"] = self.volumeName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["mountDir"] as? String {
                    self.mountDir = value
                }
                if let value = dict["volumeName"] as? String {
                    self.volumeName = value
                }
            }
        }
        public var mountPoints: [InnerSandboxVolumeMount.Named.MountPoints]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.mountPoints != nil {
                var tmp : [Any] = []
                for k in self.mountPoints! {
                    tmp.append(k.toMap())
                }
                map["mountPoints"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["mountPoints"] as? [Any?] {
                var tmp : [InnerSandboxVolumeMount.Named.MountPoints] = []
                for v in value {
                    if v != nil {
                        var model = InnerSandboxVolumeMount.Named.MountPoints()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mountPoints = tmp
            }
        }
    }
    public class Oss : Tea.TeaModel {
        public class MountPoints : Tea.TeaModel {
            public var bucketName: String?

            public var bucketPath: String?

            public var endpoint: String?

            public var mountDir: String?

            public var readOnly: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bucketName != nil {
                    map["bucketName"] = self.bucketName!
                }
                if self.bucketPath != nil {
                    map["bucketPath"] = self.bucketPath!
                }
                if self.endpoint != nil {
                    map["endpoint"] = self.endpoint!
                }
                if self.mountDir != nil {
                    map["mountDir"] = self.mountDir!
                }
                if self.readOnly != nil {
                    map["readOnly"] = self.readOnly!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["bucketName"] as? String {
                    self.bucketName = value
                }
                if let value = dict["bucketPath"] as? String {
                    self.bucketPath = value
                }
                if let value = dict["endpoint"] as? String {
                    self.endpoint = value
                }
                if let value = dict["mountDir"] as? String {
                    self.mountDir = value
                }
                if let value = dict["readOnly"] as? Bool {
                    self.readOnly = value
                }
            }
        }
        public var mountPoints: [InnerSandboxVolumeMount.Oss.MountPoints]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.mountPoints != nil {
                var tmp : [Any] = []
                for k in self.mountPoints! {
                    tmp.append(k.toMap())
                }
                map["mountPoints"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["mountPoints"] as? [Any?] {
                var tmp : [InnerSandboxVolumeMount.Oss.MountPoints] = []
                for v in value {
                    if v != nil {
                        var model = InnerSandboxVolumeMount.Oss.MountPoints()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mountPoints = tmp
            }
        }
    }
    public var agenticFs: InnerSandboxVolumeMount.AgenticFs?

    public var named: InnerSandboxVolumeMount.Named?

    public var oss: InnerSandboxVolumeMount.Oss?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.agenticFs?.validate()
        try self.named?.validate()
        try self.oss?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agenticFs != nil {
            map["agenticFs"] = self.agenticFs?.toMap()
        }
        if self.named != nil {
            map["named"] = self.named?.toMap()
        }
        if self.oss != nil {
            map["oss"] = self.oss?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agenticFs"] as? [String: Any?] {
            var model = InnerSandboxVolumeMount.AgenticFs()
            model.fromMap(value)
            self.agenticFs = model
        }
        if let value = dict["named"] as? [String: Any?] {
            var model = InnerSandboxVolumeMount.Named()
            model.fromMap(value)
            self.named = model
        }
        if let value = dict["oss"] as? [String: Any?] {
            var model = InnerSandboxVolumeMount.Oss()
            model.fromMap(value)
            self.oss = model
        }
    }
}

public class InnerUpdateSandboxNetworkInput : Tea.TeaModel {
    public var allowInternetAccess: Bool?

    public var allowOut: [String]?

    public var denyOut: [String]?

    public var rules: [String: [[String: Any]]]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.allowInternetAccess != nil {
            map["allowInternetAccess"] = self.allowInternetAccess!
        }
        if self.allowOut != nil {
            map["allowOut"] = self.allowOut!
        }
        if self.denyOut != nil {
            map["denyOut"] = self.denyOut!
        }
        if self.rules != nil {
            map["rules"] = self.rules!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["allowInternetAccess"] as? Bool {
            self.allowInternetAccess = value
        }
        if let value = dict["allowOut"] as? [String] {
            self.allowOut = value
        }
        if let value = dict["denyOut"] as? [String] {
            self.denyOut = value
        }
        if let value = dict["rules"] as? [String: [[String: Any]]] {
            self.rules = value
        }
    }
}

public class JuiceFSVolumeConfig : Tea.TeaModel {
    public var args: [String]?

    public var baseURL: String?

    public var remoteDir: String?

    public var token: String?

    public var volumeName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.args != nil {
            map["args"] = self.args!
        }
        if self.baseURL != nil {
            map["baseURL"] = self.baseURL!
        }
        if self.remoteDir != nil {
            map["remoteDir"] = self.remoteDir!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        if self.volumeName != nil {
            map["volumeName"] = self.volumeName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["args"] as? [String] {
            self.args = value
        }
        if let value = dict["baseURL"] as? String {
            self.baseURL = value
        }
        if let value = dict["remoteDir"] as? String {
            self.remoteDir = value
        }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["volumeName"] as? String {
            self.volumeName = value
        }
    }
}

public class LogConfiguration : Tea.TeaModel {
    public var logstore: String?

    public var project: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.logstore != nil {
            map["logstore"] = self.logstore!
        }
        if self.project != nil {
            map["project"] = self.project!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["logstore"] as? String {
            self.logstore = value
        }
        if let value = dict["project"] as? String {
            self.project = value
        }
    }
}

public class MetricData : Tea.TeaModel {
    public class Results : Tea.TeaModel {
        public class Series : Tea.TeaModel {
            public class Points : Tea.TeaModel {
                public var timestamp: String?

                public var value: Double?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.timestamp != nil {
                        map["timestamp"] = self.timestamp!
                    }
                    if self.value != nil {
                        map["value"] = self.value!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["timestamp"] as? String {
                        self.timestamp = value
                    }
                    if let value = dict["value"] as? Double {
                        self.value = value
                    }
                }
            }
            public var dimensions: [String: String]?

            public var points: [MetricData.Results.Series.Points]?

            public override init() {
                super.init()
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
                    map["dimensions"] = self.dimensions!
                }
                if self.points != nil {
                    var tmp : [Any] = []
                    for k in self.points! {
                        tmp.append(k.toMap())
                    }
                    map["points"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dimensions"] as? [String: String] {
                    self.dimensions = value
                }
                if let value = dict["points"] as? [Any?] {
                    var tmp : [MetricData.Results.Series.Points] = []
                    for v in value {
                        if v != nil {
                            var model = MetricData.Results.Series.Points()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.points = tmp
                }
            }
        }
        public var metricName: String?

        public var series: [MetricData.Results.Series]?

        public var unit: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.metricName != nil {
                map["metricName"] = self.metricName!
            }
            if self.series != nil {
                var tmp : [Any] = []
                for k in self.series! {
                    tmp.append(k.toMap())
                }
                map["series"] = tmp
            }
            if self.unit != nil {
                map["unit"] = self.unit!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["metricName"] as? String {
                self.metricName = value
            }
            if let value = dict["series"] as? [Any?] {
                var tmp : [MetricData.Results.Series] = []
                for v in value {
                    if v != nil {
                        var model = MetricData.Results.Series()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.series = tmp
            }
            if let value = dict["unit"] as? String {
                self.unit = value
            }
        }
    }
    public var endTime: String?

    public var groupBy: [String]?

    public var period: Int32?

    public var results: [MetricData.Results]?

    public var startTime: String?

    public var time: String?

    public override init() {
        super.init()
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
            map["endTime"] = self.endTime!
        }
        if self.groupBy != nil {
            map["groupBy"] = self.groupBy!
        }
        if self.period != nil {
            map["period"] = self.period!
        }
        if self.results != nil {
            var tmp : [Any] = []
            for k in self.results! {
                tmp.append(k.toMap())
            }
            map["results"] = tmp
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.time != nil {
            map["time"] = self.time!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["groupBy"] as? [String] {
            self.groupBy = value
        }
        if let value = dict["period"] as? Int32 {
            self.period = value
        }
        if let value = dict["results"] as? [Any?] {
            var tmp : [MetricData.Results] = []
            for v in value {
                if v != nil {
                    var model = MetricData.Results()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.results = tmp
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["time"] as? String {
            self.time = value
        }
    }
}

public class NetworkConfiguration : Tea.TeaModel {
    public var networkMode: String?

    public var securityGroupID: String?

    public var vpcID: String?

    public var vswitchIDs: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.networkMode != nil {
            map["networkMode"] = self.networkMode!
        }
        if self.securityGroupID != nil {
            map["securityGroupID"] = self.securityGroupID!
        }
        if self.vpcID != nil {
            map["vpcID"] = self.vpcID!
        }
        if self.vswitchIDs != nil {
            map["vswitchIDs"] = self.vswitchIDs!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["networkMode"] as? String {
            self.networkMode = value
        }
        if let value = dict["securityGroupID"] as? String {
            self.securityGroupID = value
        }
        if let value = dict["vpcID"] as? String {
            self.vpcID = value
        }
        if let value = dict["vswitchIDs"] as? [String] {
            self.vswitchIDs = value
        }
    }
}

public class OSSVolumeConfig : Tea.TeaModel {
    public var bucketName: String?

    public var bucketPath: String?

    public var endpoint: String?

    public var readOnly: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["bucketName"] = self.bucketName!
        }
        if self.bucketPath != nil {
            map["bucketPath"] = self.bucketPath!
        }
        if self.endpoint != nil {
            map["endpoint"] = self.endpoint!
        }
        if self.readOnly != nil {
            map["readOnly"] = self.readOnly!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["bucketPath"] as? String {
            self.bucketPath = value
        }
        if let value = dict["endpoint"] as? String {
            self.endpoint = value
        }
        if let value = dict["readOnly"] as? Bool {
            self.readOnly = value
        }
    }
}

public class PublicListedSandbox : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
                map["tagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["tagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["tagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var autoPause: Bool?

    public var autoResume: Bool?

    public var cpu: Double?

    public var diskSize: Int32?

    public var endAt: String?

    public var memorySize: Int32?

    public var resourceGroupID: String?

    public var resourceTags: [PublicListedSandbox.ResourceTags]?

    public var sandboxID: String?

    public var startedAt: String?

    public var state: String?

    public var teamID: String?

    public var teamName: String?

    public var templateID: String?

    public var templateName: String?

    public var userID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoPause != nil {
            map["autoPause"] = self.autoPause!
        }
        if self.autoResume != nil {
            map["autoResume"] = self.autoResume!
        }
        if self.cpu != nil {
            map["cpu"] = self.cpu!
        }
        if self.diskSize != nil {
            map["diskSize"] = self.diskSize!
        }
        if self.endAt != nil {
            map["endAt"] = self.endAt!
        }
        if self.memorySize != nil {
            map["memorySize"] = self.memorySize!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.startedAt != nil {
            map["startedAt"] = self.startedAt!
        }
        if self.state != nil {
            map["state"] = self.state!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.templateName != nil {
            map["templateName"] = self.templateName!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["autoPause"] as? Bool {
            self.autoPause = value
        }
        if let value = dict["autoResume"] as? Bool {
            self.autoResume = value
        }
        if let value = dict["cpu"] as? Double {
            self.cpu = value
        }
        if let value = dict["diskSize"] as? Int32 {
            self.diskSize = value
        }
        if let value = dict["endAt"] as? String {
            self.endAt = value
        }
        if let value = dict["memorySize"] as? Int32 {
            self.memorySize = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [PublicListedSandbox.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = PublicListedSandbox.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["startedAt"] as? String {
            self.startedAt = value
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["templateName"] as? String {
            self.templateName = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
    }
}

public class PublicTemplate : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
                map["tagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["tagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["tagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var createdTime: String?

    public var name: String?

    public var resourceGroupID: String?

    public var resourceTags: [PublicTemplate.ResourceTags]?

    public var runtimeConfig: PublicTemplateRuntimeConfig?

    public var status: PublicTemplateStatus?

    public var teamID: String?

    public var teamName: String?

    public var templateID: String?

    public var templateType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.runtimeConfig?.validate()
        try self.status?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdTime != nil {
            map["createdTime"] = self.createdTime!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.runtimeConfig != nil {
            map["runtimeConfig"] = self.runtimeConfig?.toMap()
        }
        if self.status != nil {
            map["status"] = self.status?.toMap()
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.templateType != nil {
            map["templateType"] = self.templateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdTime"] as? String {
            self.createdTime = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [PublicTemplate.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = PublicTemplate.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["runtimeConfig"] as? [String: Any?] {
            var model = PublicTemplateRuntimeConfig()
            model.fromMap(value)
            self.runtimeConfig = model
        }
        if let value = dict["status"] as? [String: Any?] {
            var model = PublicTemplateStatus()
            model.fromMap(value)
            self.status = model
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["templateType"] as? String {
            self.templateType = value
        }
    }
}

public class PublicTemplateCache : Tea.TeaModel {
    public var createdTime: String?

    public var imageDigest: String?

    public var imageSizeMB: Int32?

    public var progress: Int32?

    public var readyTime: String?

    public var status: String?

    public var statusReason: String?

    public var teamID: String?

    public var templateID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdTime != nil {
            map["createdTime"] = self.createdTime!
        }
        if self.imageDigest != nil {
            map["imageDigest"] = self.imageDigest!
        }
        if self.imageSizeMB != nil {
            map["imageSizeMB"] = self.imageSizeMB!
        }
        if self.progress != nil {
            map["progress"] = self.progress!
        }
        if self.readyTime != nil {
            map["readyTime"] = self.readyTime!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.statusReason != nil {
            map["statusReason"] = self.statusReason!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdTime"] as? String {
            self.createdTime = value
        }
        if let value = dict["imageDigest"] as? String {
            self.imageDigest = value
        }
        if let value = dict["imageSizeMB"] as? Int32 {
            self.imageSizeMB = value
        }
        if let value = dict["progress"] as? Int32 {
            self.progress = value
        }
        if let value = dict["readyTime"] as? String {
            self.readyTime = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["statusReason"] as? String {
            self.statusReason = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class PublicTemplateLogConfig : Tea.TeaModel {
    public var logstore: String?

    public var project: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.logstore != nil {
            map["logstore"] = self.logstore!
        }
        if self.project != nil {
            map["project"] = self.project!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["logstore"] as? String {
            self.logstore = value
        }
        if let value = dict["project"] as? String {
            self.project = value
        }
    }
}

public class PublicTemplateRegistryConfig : Tea.TeaModel {
    public var networkConfig: PublicTemplateRegistryNetworkConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.networkConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.networkConfig != nil {
            map["networkConfig"] = self.networkConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["networkConfig"] as? [String: Any?] {
            var model = PublicTemplateRegistryNetworkConfig()
            model.fromMap(value)
            self.networkConfig = model
        }
    }
}

public class PublicTemplateRegistryNetworkConfig : Tea.TeaModel {
    public var securityGroupId: String?

    public var vSwitchId: String?

    public var vpcId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityGroupId != nil {
            map["securityGroupId"] = self.securityGroupId!
        }
        if self.vSwitchId != nil {
            map["vSwitchId"] = self.vSwitchId!
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["securityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["vSwitchId"] as? String {
            self.vSwitchId = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class PublicTemplateRuntimeConfig : Tea.TeaModel {
    public var cpu: Double?

    public var diskSize: Int32?

    public var internetAccess: Bool?

    public var logConfig: PublicTemplateLogConfig?

    public var memorySize: Int32?

    public var sandboxConfig: PublicTemplateSandboxConfig?

    public var vpcBindings: [String]?

    public var vpcConfig: PublicTemplateVPCConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.logConfig?.validate()
        try self.sandboxConfig?.validate()
        try self.vpcConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cpu != nil {
            map["cpu"] = self.cpu!
        }
        if self.diskSize != nil {
            map["diskSize"] = self.diskSize!
        }
        if self.internetAccess != nil {
            map["internetAccess"] = self.internetAccess!
        }
        if self.logConfig != nil {
            map["logConfig"] = self.logConfig?.toMap()
        }
        if self.memorySize != nil {
            map["memorySize"] = self.memorySize!
        }
        if self.sandboxConfig != nil {
            map["sandboxConfig"] = self.sandboxConfig?.toMap()
        }
        if self.vpcBindings != nil {
            map["vpcBindings"] = self.vpcBindings!
        }
        if self.vpcConfig != nil {
            map["vpcConfig"] = self.vpcConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cpu"] as? Double {
            self.cpu = value
        }
        if let value = dict["diskSize"] as? Int32 {
            self.diskSize = value
        }
        if let value = dict["internetAccess"] as? Bool {
            self.internetAccess = value
        }
        if let value = dict["logConfig"] as? [String: Any?] {
            var model = PublicTemplateLogConfig()
            model.fromMap(value)
            self.logConfig = model
        }
        if let value = dict["memorySize"] as? Int32 {
            self.memorySize = value
        }
        if let value = dict["sandboxConfig"] as? [String: Any?] {
            var model = PublicTemplateSandboxConfig()
            model.fromMap(value)
            self.sandboxConfig = model
        }
        if let value = dict["vpcBindings"] as? [String] {
            self.vpcBindings = value
        }
        if let value = dict["vpcConfig"] as? [String: Any?] {
            var model = PublicTemplateVPCConfig()
            model.fromMap(value)
            self.vpcConfig = model
        }
    }
}

public class PublicTemplateSandboxConfig : Tea.TeaModel {
    public var acrInstanceId: String?

    public var generation: Int32?

    public var image: String?

    public var osType: String?

    public var readyCommand: String?

    public var registryConfig: PublicTemplateRegistryConfig?

    public var startCommand: String?

    public var steps: [PublicTemplateStep]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.registryConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acrInstanceId != nil {
            map["acrInstanceId"] = self.acrInstanceId!
        }
        if self.generation != nil {
            map["generation"] = self.generation!
        }
        if self.image != nil {
            map["image"] = self.image!
        }
        if self.osType != nil {
            map["osType"] = self.osType!
        }
        if self.readyCommand != nil {
            map["readyCommand"] = self.readyCommand!
        }
        if self.registryConfig != nil {
            map["registryConfig"] = self.registryConfig?.toMap()
        }
        if self.startCommand != nil {
            map["startCommand"] = self.startCommand!
        }
        if self.steps != nil {
            var tmp : [Any] = []
            for k in self.steps! {
                tmp.append(k.toMap())
            }
            map["steps"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["acrInstanceId"] as? String {
            self.acrInstanceId = value
        }
        if let value = dict["generation"] as? Int32 {
            self.generation = value
        }
        if let value = dict["image"] as? String {
            self.image = value
        }
        if let value = dict["osType"] as? String {
            self.osType = value
        }
        if let value = dict["readyCommand"] as? String {
            self.readyCommand = value
        }
        if let value = dict["registryConfig"] as? [String: Any?] {
            var model = PublicTemplateRegistryConfig()
            model.fromMap(value)
            self.registryConfig = model
        }
        if let value = dict["startCommand"] as? String {
            self.startCommand = value
        }
        if let value = dict["steps"] as? [Any?] {
            var tmp : [PublicTemplateStep] = []
            for v in value {
                if v != nil {
                    var model = PublicTemplateStep()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.steps = tmp
        }
    }
}

public class PublicTemplateStatus : Tea.TeaModel {
    public var finishedAt: String?

    public var reason: PublicTemplateStatusReason?

    public var state: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.reason?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.finishedAt != nil {
            map["finishedAt"] = self.finishedAt!
        }
        if self.reason != nil {
            map["reason"] = self.reason?.toMap()
        }
        if self.state != nil {
            map["state"] = self.state!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["finishedAt"] as? String {
            self.finishedAt = value
        }
        if let value = dict["reason"] as? [String: Any?] {
            var model = PublicTemplateStatusReason()
            model.fromMap(value)
            self.reason = model
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
    }
}

public class PublicTemplateStatusReason : Tea.TeaModel {
    public var message: String?

    public var step: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.step != nil {
            map["step"] = self.step!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["step"] as? String {
            self.step = value
        }
    }
}

public class PublicTemplateStep : Tea.TeaModel {
    public var args: [String]?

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
        if self.args != nil {
            map["args"] = self.args!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["args"] as? [String] {
            self.args = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class PublicTemplateVPCConfig : Tea.TeaModel {
    public var role: String?

    public var securityGroupId: String?

    public var vSwitchIds: [String]?

    public var vpcId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.role != nil {
            map["role"] = self.role!
        }
        if self.securityGroupId != nil {
            map["securityGroupId"] = self.securityGroupId!
        }
        if self.vSwitchIds != nil {
            map["vSwitchIds"] = self.vSwitchIds!
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["role"] as? String {
            self.role = value
        }
        if let value = dict["securityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["vSwitchIds"] as? [String] {
            self.vSwitchIds = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class PublicUpdateTemplateBuildConfig : Tea.TeaModel {
    public var copy: PublicUpdateTemplateCopyAction?

    public var envdInject: PublicUpdateTemplateEnvdInjectAction?

    public var installStorageClients: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.copy?.validate()
        try self.envdInject?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.copy != nil {
            map["copy"] = self.copy?.toMap()
        }
        if self.envdInject != nil {
            map["envdInject"] = self.envdInject?.toMap()
        }
        if self.installStorageClients != nil {
            map["installStorageClients"] = self.installStorageClients!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["copy"] as? [String: Any?] {
            var model = PublicUpdateTemplateCopyAction()
            model.fromMap(value)
            self.copy = model
        }
        if let value = dict["envdInject"] as? [String: Any?] {
            var model = PublicUpdateTemplateEnvdInjectAction()
            model.fromMap(value)
            self.envdInject = model
        }
        if let value = dict["installStorageClients"] as? Bool {
            self.installStorageClients = value
        }
    }
}

public class PublicUpdateTemplateCopyAction : Tea.TeaModel {
    public var acrInstanceId: String?

    public var enabled: Bool?

    public var image: String?

    public var registryConfig: PublicUpdateTemplateRegistryConfig?

    public var registryType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.registryConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acrInstanceId != nil {
            map["acrInstanceId"] = self.acrInstanceId!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.image != nil {
            map["image"] = self.image!
        }
        if self.registryConfig != nil {
            map["registryConfig"] = self.registryConfig?.toMap()
        }
        if self.registryType != nil {
            map["registryType"] = self.registryType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["acrInstanceId"] as? String {
            self.acrInstanceId = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["image"] as? String {
            self.image = value
        }
        if let value = dict["registryConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateRegistryConfig()
            model.fromMap(value)
            self.registryConfig = model
        }
        if let value = dict["registryType"] as? String {
            self.registryType = value
        }
    }
}

public class PublicUpdateTemplateEnvdInjectAction : Tea.TeaModel {
    public var enabled: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
    }
}

public class PublicUpdateTemplateInput : Tea.TeaModel {
    public var buildConfig: PublicUpdateTemplateBuildConfig?

    public var plan: String?

    public var runtimeConfig: PublicUpdateTemplateRuntimeConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.buildConfig?.validate()
        try self.runtimeConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.buildConfig != nil {
            map["buildConfig"] = self.buildConfig?.toMap()
        }
        if self.plan != nil {
            map["plan"] = self.plan!
        }
        if self.runtimeConfig != nil {
            map["runtimeConfig"] = self.runtimeConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["buildConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateBuildConfig()
            model.fromMap(value)
            self.buildConfig = model
        }
        if let value = dict["plan"] as? String {
            self.plan = value
        }
        if let value = dict["runtimeConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateRuntimeConfig()
            model.fromMap(value)
            self.runtimeConfig = model
        }
    }
}

public class PublicUpdateTemplateLogConfig : Tea.TeaModel {
    public var logstore: String?

    public var project: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.logstore != nil {
            map["logstore"] = self.logstore!
        }
        if self.project != nil {
            map["project"] = self.project!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["logstore"] as? String {
            self.logstore = value
        }
        if let value = dict["project"] as? String {
            self.project = value
        }
    }
}

public class PublicUpdateTemplateRegistryAuthConfig : Tea.TeaModel {
    public var password: String?

    public var userName: String?

    public override init() {
        super.init()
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
        if self.userName != nil {
            map["userName"] = self.userName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["password"] as? String {
            self.password = value
        }
        if let value = dict["userName"] as? String {
            self.userName = value
        }
    }
}

public class PublicUpdateTemplateRegistryCertConfig : Tea.TeaModel {
    public var insecure: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.insecure != nil {
            map["insecure"] = self.insecure!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["insecure"] as? Bool {
            self.insecure = value
        }
    }
}

public class PublicUpdateTemplateRegistryConfig : Tea.TeaModel {
    public var authConfig: PublicUpdateTemplateRegistryAuthConfig?

    public var certConfig: PublicUpdateTemplateRegistryCertConfig?

    public var networkConfig: PublicUpdateTemplateRegistryNetworkConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.authConfig?.validate()
        try self.certConfig?.validate()
        try self.networkConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authConfig != nil {
            map["authConfig"] = self.authConfig?.toMap()
        }
        if self.certConfig != nil {
            map["certConfig"] = self.certConfig?.toMap()
        }
        if self.networkConfig != nil {
            map["networkConfig"] = self.networkConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateRegistryAuthConfig()
            model.fromMap(value)
            self.authConfig = model
        }
        if let value = dict["certConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateRegistryCertConfig()
            model.fromMap(value)
            self.certConfig = model
        }
        if let value = dict["networkConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateRegistryNetworkConfig()
            model.fromMap(value)
            self.networkConfig = model
        }
    }
}

public class PublicUpdateTemplateRegistryNetworkConfig : Tea.TeaModel {
    public var securityGroupId: String?

    public var vSwitchId: String?

    public var vpcId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityGroupId != nil {
            map["securityGroupId"] = self.securityGroupId!
        }
        if self.vSwitchId != nil {
            map["vSwitchId"] = self.vSwitchId!
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["securityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["vSwitchId"] as? String {
            self.vSwitchId = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class PublicUpdateTemplateRuntimeConfig : Tea.TeaModel {
    public var cpu: Double?

    public var diskSize: Int32?

    public var internetAccess: Bool?

    public var logConfig: PublicUpdateTemplateLogConfig?

    public var memorySize: Int32?

    public var sandboxConfig: PublicUpdateTemplateSandboxConfig?

    public var vpcBindings: [String]?

    public var vpcConfig: PublicUpdateTemplateVPCConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.logConfig?.validate()
        try self.sandboxConfig?.validate()
        try self.vpcConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cpu != nil {
            map["cpu"] = self.cpu!
        }
        if self.diskSize != nil {
            map["diskSize"] = self.diskSize!
        }
        if self.internetAccess != nil {
            map["internetAccess"] = self.internetAccess!
        }
        if self.logConfig != nil {
            map["logConfig"] = self.logConfig?.toMap()
        }
        if self.memorySize != nil {
            map["memorySize"] = self.memorySize!
        }
        if self.sandboxConfig != nil {
            map["sandboxConfig"] = self.sandboxConfig?.toMap()
        }
        if self.vpcBindings != nil {
            map["vpcBindings"] = self.vpcBindings!
        }
        if self.vpcConfig != nil {
            map["vpcConfig"] = self.vpcConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cpu"] as? Double {
            self.cpu = value
        }
        if let value = dict["diskSize"] as? Int32 {
            self.diskSize = value
        }
        if let value = dict["internetAccess"] as? Bool {
            self.internetAccess = value
        }
        if let value = dict["logConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateLogConfig()
            model.fromMap(value)
            self.logConfig = model
        }
        if let value = dict["memorySize"] as? Int32 {
            self.memorySize = value
        }
        if let value = dict["sandboxConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateSandboxConfig()
            model.fromMap(value)
            self.sandboxConfig = model
        }
        if let value = dict["vpcBindings"] as? [String] {
            self.vpcBindings = value
        }
        if let value = dict["vpcConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateVPCConfig()
            model.fromMap(value)
            self.vpcConfig = model
        }
    }
}

public class PublicUpdateTemplateSandboxConfig : Tea.TeaModel {
    public var acrInstanceId: String?

    public var generation: Int32?

    public var image: String?

    public var osType: String?

    public var readyCommand: String?

    public var registryConfig: PublicUpdateTemplateRegistryConfig?

    public var registryType: String?

    public var startCommand: String?

    public var steps: [PublicUpdateTemplateStep]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.registryConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acrInstanceId != nil {
            map["acrInstanceId"] = self.acrInstanceId!
        }
        if self.generation != nil {
            map["generation"] = self.generation!
        }
        if self.image != nil {
            map["image"] = self.image!
        }
        if self.osType != nil {
            map["osType"] = self.osType!
        }
        if self.readyCommand != nil {
            map["readyCommand"] = self.readyCommand!
        }
        if self.registryConfig != nil {
            map["registryConfig"] = self.registryConfig?.toMap()
        }
        if self.registryType != nil {
            map["registryType"] = self.registryType!
        }
        if self.startCommand != nil {
            map["startCommand"] = self.startCommand!
        }
        if self.steps != nil {
            var tmp : [Any] = []
            for k in self.steps! {
                tmp.append(k.toMap())
            }
            map["steps"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["acrInstanceId"] as? String {
            self.acrInstanceId = value
        }
        if let value = dict["generation"] as? Int32 {
            self.generation = value
        }
        if let value = dict["image"] as? String {
            self.image = value
        }
        if let value = dict["osType"] as? String {
            self.osType = value
        }
        if let value = dict["readyCommand"] as? String {
            self.readyCommand = value
        }
        if let value = dict["registryConfig"] as? [String: Any?] {
            var model = PublicUpdateTemplateRegistryConfig()
            model.fromMap(value)
            self.registryConfig = model
        }
        if let value = dict["registryType"] as? String {
            self.registryType = value
        }
        if let value = dict["startCommand"] as? String {
            self.startCommand = value
        }
        if let value = dict["steps"] as? [Any?] {
            var tmp : [PublicUpdateTemplateStep] = []
            for v in value {
                if v != nil {
                    var model = PublicUpdateTemplateStep()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.steps = tmp
        }
    }
}

public class PublicUpdateTemplateStep : Tea.TeaModel {
    public var args: [String]?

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
        if self.args != nil {
            map["args"] = self.args!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["args"] as? [String] {
            self.args = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class PublicUpdateTemplateVPCConfig : Tea.TeaModel {
    public var role: String?

    public var securityGroupId: String?

    public var vSwitchIds: [String]?

    public var vpcId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.role != nil {
            map["role"] = self.role!
        }
        if self.securityGroupId != nil {
            map["securityGroupId"] = self.securityGroupId!
        }
        if self.vSwitchIds != nil {
            map["vSwitchIds"] = self.vSwitchIds!
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["role"] as? String {
            self.role = value
        }
        if let value = dict["securityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["vSwitchIds"] as? [String] {
            self.vSwitchIds = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class PublicWarmPool : Tea.TeaModel {
    public var capacityObservedTime: String?

    public var capacityPolicy: WarmPoolCapacityPolicy?

    public var currentError: String?

    public var deleting: Bool?

    public var preparing: Int64?

    public var ready: Int64?

    public var releasing: Int64?

    public var sourceUnavailable: Bool?

    public var targetCapacity: Int64?

    public var teamID: String?

    public var templateID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.capacityPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.capacityObservedTime != nil {
            map["capacityObservedTime"] = self.capacityObservedTime!
        }
        if self.capacityPolicy != nil {
            map["capacityPolicy"] = self.capacityPolicy?.toMap()
        }
        if self.currentError != nil {
            map["currentError"] = self.currentError!
        }
        if self.deleting != nil {
            map["deleting"] = self.deleting!
        }
        if self.preparing != nil {
            map["preparing"] = self.preparing!
        }
        if self.ready != nil {
            map["ready"] = self.ready!
        }
        if self.releasing != nil {
            map["releasing"] = self.releasing!
        }
        if self.sourceUnavailable != nil {
            map["sourceUnavailable"] = self.sourceUnavailable!
        }
        if self.targetCapacity != nil {
            map["targetCapacity"] = self.targetCapacity!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["capacityObservedTime"] as? String {
            self.capacityObservedTime = value
        }
        if let value = dict["capacityPolicy"] as? [String: Any?] {
            var model = WarmPoolCapacityPolicy()
            model.fromMap(value)
            self.capacityPolicy = model
        }
        if let value = dict["currentError"] as? String {
            self.currentError = value
        }
        if let value = dict["deleting"] as? Bool {
            self.deleting = value
        }
        if let value = dict["preparing"] as? Int64 {
            self.preparing = value
        }
        if let value = dict["ready"] as? Int64 {
            self.ready = value
        }
        if let value = dict["releasing"] as? Int64 {
            self.releasing = value
        }
        if let value = dict["sourceUnavailable"] as? Bool {
            self.sourceUnavailable = value
        }
        if let value = dict["targetCapacity"] as? Int64 {
            self.targetCapacity = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class PublicWarmPoolConfig : Tea.TeaModel {
    public var capacityPolicy: WarmPoolCapacityPolicy?

    public var deleting: Bool?

    public var teamID: String?

    public var templateID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.capacityPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.capacityPolicy != nil {
            map["capacityPolicy"] = self.capacityPolicy?.toMap()
        }
        if self.deleting != nil {
            map["deleting"] = self.deleting!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["capacityPolicy"] as? [String: Any?] {
            var model = WarmPoolCapacityPolicy()
            model.fromMap(value)
            self.capacityPolicy = model
        }
        if let value = dict["deleting"] as? Bool {
            self.deleting = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class Quota : Tea.TeaModel {
    public var cpuCores: Int32?

    public var createSandboxWithSnapshotConcurrency: Int32?

    public var createSnapshotConcurrency: Int32?

    public var instanceCount: Int32?

    public var memoryGB: Int32?

    public var pauseConcurrency: Int32?

    public var resumeConcurrency: Int32?

    public var scalingCpuCoresPerMinute: Int64?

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
        if self.cpuCores != nil {
            map["cpuCores"] = self.cpuCores!
        }
        if self.createSandboxWithSnapshotConcurrency != nil {
            map["createSandboxWithSnapshotConcurrency"] = self.createSandboxWithSnapshotConcurrency!
        }
        if self.createSnapshotConcurrency != nil {
            map["createSnapshotConcurrency"] = self.createSnapshotConcurrency!
        }
        if self.instanceCount != nil {
            map["instanceCount"] = self.instanceCount!
        }
        if self.memoryGB != nil {
            map["memoryGB"] = self.memoryGB!
        }
        if self.pauseConcurrency != nil {
            map["pauseConcurrency"] = self.pauseConcurrency!
        }
        if self.resumeConcurrency != nil {
            map["resumeConcurrency"] = self.resumeConcurrency!
        }
        if self.scalingCpuCoresPerMinute != nil {
            map["scalingCpuCoresPerMinute"] = self.scalingCpuCoresPerMinute!
        }
        if self.tagValue != nil {
            map["tagValue"] = self.tagValue!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cpuCores"] as? Int32 {
            self.cpuCores = value
        }
        if let value = dict["createSandboxWithSnapshotConcurrency"] as? Int32 {
            self.createSandboxWithSnapshotConcurrency = value
        }
        if let value = dict["createSnapshotConcurrency"] as? Int32 {
            self.createSnapshotConcurrency = value
        }
        if let value = dict["instanceCount"] as? Int32 {
            self.instanceCount = value
        }
        if let value = dict["memoryGB"] as? Int32 {
            self.memoryGB = value
        }
        if let value = dict["pauseConcurrency"] as? Int32 {
            self.pauseConcurrency = value
        }
        if let value = dict["resumeConcurrency"] as? Int32 {
            self.resumeConcurrency = value
        }
        if let value = dict["scalingCpuCoresPerMinute"] as? Int64 {
            self.scalingCpuCoresPerMinute = value
        }
        if let value = dict["tagValue"] as? String {
            self.tagValue = value
        }
    }
}

public class QuotaUsage : Tea.TeaModel {
    public var cpuCores: Double?

    public var createSandboxWithSnapshotConcurrency: Int32?

    public var createSnapshotConcurrency: Int32?

    public var instanceCount: Int64?

    public var memoryGB: Double?

    public var pauseConcurrency: Int32?

    public var resumeConcurrency: Int32?

    public var scalingCpuCoresPerMinute: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cpuCores != nil {
            map["cpuCores"] = self.cpuCores!
        }
        if self.createSandboxWithSnapshotConcurrency != nil {
            map["createSandboxWithSnapshotConcurrency"] = self.createSandboxWithSnapshotConcurrency!
        }
        if self.createSnapshotConcurrency != nil {
            map["createSnapshotConcurrency"] = self.createSnapshotConcurrency!
        }
        if self.instanceCount != nil {
            map["instanceCount"] = self.instanceCount!
        }
        if self.memoryGB != nil {
            map["memoryGB"] = self.memoryGB!
        }
        if self.pauseConcurrency != nil {
            map["pauseConcurrency"] = self.pauseConcurrency!
        }
        if self.resumeConcurrency != nil {
            map["resumeConcurrency"] = self.resumeConcurrency!
        }
        if self.scalingCpuCoresPerMinute != nil {
            map["scalingCpuCoresPerMinute"] = self.scalingCpuCoresPerMinute!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cpuCores"] as? Double {
            self.cpuCores = value
        }
        if let value = dict["createSandboxWithSnapshotConcurrency"] as? Int32 {
            self.createSandboxWithSnapshotConcurrency = value
        }
        if let value = dict["createSnapshotConcurrency"] as? Int32 {
            self.createSnapshotConcurrency = value
        }
        if let value = dict["instanceCount"] as? Int64 {
            self.instanceCount = value
        }
        if let value = dict["memoryGB"] as? Double {
            self.memoryGB = value
        }
        if let value = dict["pauseConcurrency"] as? Int32 {
            self.pauseConcurrency = value
        }
        if let value = dict["resumeConcurrency"] as? Int32 {
            self.resumeConcurrency = value
        }
        if let value = dict["scalingCpuCoresPerMinute"] as? Double {
            self.scalingCpuCoresPerMinute = value
        }
    }
}

public class ResourceUsage : Tea.TeaModel {
    public class Groups : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class Buckets : Tea.TeaModel {
                public var endTime: String?

                public var quantity: Double?

                public var startTime: String?

                public override init() {
                    super.init()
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
                        map["endTime"] = self.endTime!
                    }
                    if self.quantity != nil {
                        map["quantity"] = self.quantity!
                    }
                    if self.startTime != nil {
                        map["startTime"] = self.startTime!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["endTime"] as? String {
                        self.endTime = value
                    }
                    if let value = dict["quantity"] as? Double {
                        self.quantity = value
                    }
                    if let value = dict["startTime"] as? String {
                        self.startTime = value
                    }
                }
            }
            public var buckets: [ResourceUsage.Groups.Items.Buckets]?

            public var total: Double?

            public var unit: String?

            public var usageName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.buckets != nil {
                    var tmp : [Any] = []
                    for k in self.buckets! {
                        tmp.append(k.toMap())
                    }
                    map["buckets"] = tmp
                }
                if self.total != nil {
                    map["total"] = self.total!
                }
                if self.unit != nil {
                    map["unit"] = self.unit!
                }
                if self.usageName != nil {
                    map["usageName"] = self.usageName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["buckets"] as? [Any?] {
                    var tmp : [ResourceUsage.Groups.Items.Buckets] = []
                    for v in value {
                        if v != nil {
                            var model = ResourceUsage.Groups.Items.Buckets()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.buckets = tmp
                }
                if let value = dict["total"] as? Double {
                    self.total = value
                }
                if let value = dict["unit"] as? String {
                    self.unit = value
                }
                if let value = dict["usageName"] as? String {
                    self.usageName = value
                }
            }
        }
        public var dimensions: [String: String]?

        public var items: [ResourceUsage.Groups.Items]?

        public override init() {
            super.init()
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
                map["dimensions"] = self.dimensions!
            }
            if self.items != nil {
                var tmp : [Any] = []
                for k in self.items! {
                    tmp.append(k.toMap())
                }
                map["items"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["dimensions"] as? [String: String] {
                self.dimensions = value
            }
            if let value = dict["items"] as? [Any?] {
                var tmp : [ResourceUsage.Groups.Items] = []
                for v in value {
                    if v != nil {
                        var model = ResourceUsage.Groups.Items()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.items = tmp
            }
        }
    }
    public var endTime: String?

    public var granularity: String?

    public var groupBy: [String]?

    public var groups: [ResourceUsage.Groups]?

    public var startTime: String?

    public override init() {
        super.init()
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
            map["endTime"] = self.endTime!
        }
        if self.granularity != nil {
            map["granularity"] = self.granularity!
        }
        if self.groupBy != nil {
            map["groupBy"] = self.groupBy!
        }
        if self.groups != nil {
            var tmp : [Any] = []
            for k in self.groups! {
                tmp.append(k.toMap())
            }
            map["groups"] = tmp
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["groupBy"] as? [String] {
            self.groupBy = value
        }
        if let value = dict["groups"] as? [Any?] {
            var tmp : [ResourceUsage.Groups] = []
            for v in value {
                if v != nil {
                    var model = ResourceUsage.Groups()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.groups = tmp
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
    }
}

public class SandboxLifecycleEvent : Tea.TeaModel {
    public var action: String?

    public var buildID: String?

    public var description_: String?

    public var eventData: [String: Any]?

    public var eventID: String?

    public var eventType: String?

    public var level: String?

    public var occurredAt: String?

    public var reason: String?

    public var sandboxID: String?

    public var teamID: String?

    public var templateID: String?

    public override init() {
        super.init()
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
        if self.buildID != nil {
            map["buildID"] = self.buildID!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.eventData != nil {
            map["eventData"] = self.eventData!
        }
        if self.eventID != nil {
            map["eventID"] = self.eventID!
        }
        if self.eventType != nil {
            map["eventType"] = self.eventType!
        }
        if self.level != nil {
            map["level"] = self.level!
        }
        if self.occurredAt != nil {
            map["occurredAt"] = self.occurredAt!
        }
        if self.reason != nil {
            map["reason"] = self.reason!
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["buildID"] as? String {
            self.buildID = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["eventData"] as? [String: Any] {
            self.eventData = value
        }
        if let value = dict["eventID"] as? String {
            self.eventID = value
        }
        if let value = dict["eventType"] as? String {
            self.eventType = value
        }
        if let value = dict["level"] as? String {
            self.level = value
        }
        if let value = dict["occurredAt"] as? String {
            self.occurredAt = value
        }
        if let value = dict["reason"] as? String {
            self.reason = value
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class TLSConfig : Tea.TeaModel {
    public var cipherSuites: [String]?

    public var maxVersion: String?

    public var minVersion: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cipherSuites != nil {
            map["cipherSuites"] = self.cipherSuites!
        }
        if self.maxVersion != nil {
            map["maxVersion"] = self.maxVersion!
        }
        if self.minVersion != nil {
            map["minVersion"] = self.minVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cipherSuites"] as? [String] {
            self.cipherSuites = value
        }
        if let value = dict["maxVersion"] as? String {
            self.maxVersion = value
        }
        if let value = dict["minVersion"] as? String {
            self.minVersion = value
        }
    }
}

public class UpdateApiKeyInput : Tea.TeaModel {
    public var apiKeyName: String?

    public var expireTime: String?

    public var ipBlacklist: [IPConfig]?

    public var ipWhitelist: [IPConfig]?

    public var status: String?

    public var vpcBindings: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKeyName != nil {
            map["apiKeyName"] = self.apiKeyName!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.ipBlacklist != nil {
            var tmp : [Any] = []
            for k in self.ipBlacklist! {
                tmp.append(k.toMap())
            }
            map["ipBlacklist"] = tmp
        }
        if self.ipWhitelist != nil {
            var tmp : [Any] = []
            for k in self.ipWhitelist! {
                tmp.append(k.toMap())
            }
            map["ipWhitelist"] = tmp
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.vpcBindings != nil {
            map["vpcBindings"] = self.vpcBindings!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKeyName"] as? String {
            self.apiKeyName = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["ipBlacklist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipBlacklist = tmp
        }
        if let value = dict["ipWhitelist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipWhitelist = tmp
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["vpcBindings"] as? [String] {
            self.vpcBindings = value
        }
    }
}

public class UpdateCustomDomainInput : Tea.TeaModel {
    public var certConfig: CertConfig?

    public var description_: String?

    public var tlsConfig: TLSConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.certConfig?.validate()
        try self.tlsConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.certConfig != nil {
            map["certConfig"] = self.certConfig?.toMap()
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.tlsConfig != nil {
            map["tlsConfig"] = self.tlsConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["certConfig"] as? [String: Any?] {
            var model = CertConfig()
            model.fromMap(value)
            self.certConfig = model
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["tlsConfig"] as? [String: Any?] {
            var model = TLSConfig()
            model.fromMap(value)
            self.tlsConfig = model
        }
    }
}

public class UpdateTeamInput : Tea.TeaModel {
    public var description_: String?

    public var plan: String?

    public var resourceGroupID: String?

    public var teamName: String?

    public override init() {
        super.init()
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
        if self.plan != nil {
            map["plan"] = self.plan!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["plan"] as? String {
            self.plan = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
    }
}

public class UpdateTemplateInput : Tea.TeaModel {
    public var containerConfiguration: ContainerConfiguration?

    public var logConfiguration: LogConfiguration?

    public var networkConfiguration: NetworkConfiguration?

    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.containerConfiguration?.validate()
        try self.logConfiguration?.validate()
        try self.networkConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.containerConfiguration != nil {
            map["containerConfiguration"] = self.containerConfiguration?.toMap()
        }
        if self.logConfiguration != nil {
            map["logConfiguration"] = self.logConfiguration?.toMap()
        }
        if self.networkConfiguration != nil {
            map["networkConfiguration"] = self.networkConfiguration?.toMap()
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["containerConfiguration"] as? [String: Any?] {
            var model = ContainerConfiguration()
            model.fromMap(value)
            self.containerConfiguration = model
        }
        if let value = dict["logConfiguration"] as? [String: Any?] {
            var model = LogConfiguration()
            model.fromMap(value)
            self.logConfiguration = model
        }
        if let value = dict["networkConfiguration"] as? [String: Any?] {
            var model = NetworkConfiguration()
            model.fromMap(value)
            self.networkConfiguration = model
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class UpdateVolumeInput : Tea.TeaModel {
    public class AgenticFSVolumeConfig : Tea.TeaModel {
        public var groupID: Int32?

        public var serverAddr: String?

        public var userID: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.groupID != nil {
                map["groupID"] = self.groupID!
            }
            if self.serverAddr != nil {
                map["serverAddr"] = self.serverAddr!
            }
            if self.userID != nil {
                map["userID"] = self.userID!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["groupID"] as? Int32 {
                self.groupID = value
            }
            if let value = dict["serverAddr"] as? String {
                self.serverAddr = value
            }
            if let value = dict["userID"] as? Int32 {
                self.userID = value
            }
        }
    }
    public class MountConfig : Tea.TeaModel {
        public class VpcConfig : Tea.TeaModel {
            public var securityGroupId: String?

            public var vSwitchIds: [String]?

            public var vpcId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.securityGroupId != nil {
                    map["securityGroupId"] = self.securityGroupId!
                }
                if self.vSwitchIds != nil {
                    map["vSwitchIds"] = self.vSwitchIds!
                }
                if self.vpcId != nil {
                    map["vpcId"] = self.vpcId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["securityGroupId"] as? String {
                    self.securityGroupId = value
                }
                if let value = dict["vSwitchIds"] as? [String] {
                    self.vSwitchIds = value
                }
                if let value = dict["vpcId"] as? String {
                    self.vpcId = value
                }
            }
        }
        public var role: String?

        public var vpcConfig: UpdateVolumeInput.MountConfig.VpcConfig?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.vpcConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.role != nil {
                map["role"] = self.role!
            }
            if self.vpcConfig != nil {
                map["vpcConfig"] = self.vpcConfig?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["role"] as? String {
                self.role = value
            }
            if let value = dict["vpcConfig"] as? [String: Any?] {
                var model = UpdateVolumeInput.MountConfig.VpcConfig()
                model.fromMap(value)
                self.vpcConfig = model
            }
        }
    }
    public var agenticBucketVolumeConfig: AgenticBucketVolumeConfig?

    public var agenticFSVolumeConfig: UpdateVolumeInput.AgenticFSVolumeConfig?

    public var juiceFSVolumeConfig: JuiceFSVolumeConfig?

    public var mountConfig: UpdateVolumeInput.MountConfig?

    public var ossVolumeConfig: OSSVolumeConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.agenticBucketVolumeConfig?.validate()
        try self.agenticFSVolumeConfig?.validate()
        try self.juiceFSVolumeConfig?.validate()
        try self.mountConfig?.validate()
        try self.ossVolumeConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agenticBucketVolumeConfig != nil {
            map["agenticBucketVolumeConfig"] = self.agenticBucketVolumeConfig?.toMap()
        }
        if self.agenticFSVolumeConfig != nil {
            map["agenticFSVolumeConfig"] = self.agenticFSVolumeConfig?.toMap()
        }
        if self.juiceFSVolumeConfig != nil {
            map["juiceFSVolumeConfig"] = self.juiceFSVolumeConfig?.toMap()
        }
        if self.mountConfig != nil {
            map["mountConfig"] = self.mountConfig?.toMap()
        }
        if self.ossVolumeConfig != nil {
            map["ossVolumeConfig"] = self.ossVolumeConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agenticBucketVolumeConfig"] as? [String: Any?] {
            var model = AgenticBucketVolumeConfig()
            model.fromMap(value)
            self.agenticBucketVolumeConfig = model
        }
        if let value = dict["agenticFSVolumeConfig"] as? [String: Any?] {
            var model = UpdateVolumeInput.AgenticFSVolumeConfig()
            model.fromMap(value)
            self.agenticFSVolumeConfig = model
        }
        if let value = dict["juiceFSVolumeConfig"] as? [String: Any?] {
            var model = JuiceFSVolumeConfig()
            model.fromMap(value)
            self.juiceFSVolumeConfig = model
        }
        if let value = dict["mountConfig"] as? [String: Any?] {
            var model = UpdateVolumeInput.MountConfig()
            model.fromMap(value)
            self.mountConfig = model
        }
        if let value = dict["ossVolumeConfig"] as? [String: Any?] {
            var model = OSSVolumeConfig()
            model.fromMap(value)
            self.ossVolumeConfig = model
        }
    }
}

public class UpdateWarmPoolInput : Tea.TeaModel {
    public var capacityPolicy: WarmPoolCapacityPolicyInput?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.capacityPolicy?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.capacityPolicy != nil {
            map["capacityPolicy"] = self.capacityPolicy?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["capacityPolicy"] as? [String: Any?] {
            var model = WarmPoolCapacityPolicyInput()
            model.fromMap(value)
            self.capacityPolicy = model
        }
    }
}

public class VolumeMountConfig : Tea.TeaModel {
    public class VpcConfig : Tea.TeaModel {
        public var securityGroupId: String?

        public var vSwitchIds: [String]?

        public var vpcId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.securityGroupId != nil {
                map["securityGroupId"] = self.securityGroupId!
            }
            if self.vSwitchIds != nil {
                map["vSwitchIds"] = self.vSwitchIds!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["securityGroupId"] as? String {
                self.securityGroupId = value
            }
            if let value = dict["vSwitchIds"] as? [String] {
                self.vSwitchIds = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
        }
    }
    public var role: String?

    public var vpcConfig: VolumeMountConfig.VpcConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.vpcConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.role != nil {
            map["role"] = self.role!
        }
        if self.vpcConfig != nil {
            map["vpcConfig"] = self.vpcConfig?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["role"] as? String {
            self.role = value
        }
        if let value = dict["vpcConfig"] as? [String: Any?] {
            var model = VolumeMountConfig.VpcConfig()
            model.fromMap(value)
            self.vpcConfig = model
        }
    }
}

public class WarmPoolCapacityPolicy : Tea.TeaModel {
    public var minReadySandboxes: Int64?

    public var scheduledPolicies: [WarmPoolScheduledPolicy]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.minReadySandboxes != nil {
            map["minReadySandboxes"] = self.minReadySandboxes!
        }
        if self.scheduledPolicies != nil {
            var tmp : [Any] = []
            for k in self.scheduledPolicies! {
                tmp.append(k.toMap())
            }
            map["scheduledPolicies"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["minReadySandboxes"] as? Int64 {
            self.minReadySandboxes = value
        }
        if let value = dict["scheduledPolicies"] as? [Any?] {
            var tmp : [WarmPoolScheduledPolicy] = []
            for v in value {
                if v != nil {
                    var model = WarmPoolScheduledPolicy()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.scheduledPolicies = tmp
        }
    }
}

public class WarmPoolCapacityPolicyInput : Tea.TeaModel {
    public var minReadySandboxes: Int64?

    public var scheduledPolicies: [WarmPoolScheduledPolicyInput]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.minReadySandboxes != nil {
            map["minReadySandboxes"] = self.minReadySandboxes!
        }
        if self.scheduledPolicies != nil {
            var tmp : [Any] = []
            for k in self.scheduledPolicies! {
                tmp.append(k.toMap())
            }
            map["scheduledPolicies"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["minReadySandboxes"] as? Int64 {
            self.minReadySandboxes = value
        }
        if let value = dict["scheduledPolicies"] as? [Any?] {
            var tmp : [WarmPoolScheduledPolicyInput] = []
            for v in value {
                if v != nil {
                    var model = WarmPoolScheduledPolicyInput()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.scheduledPolicies = tmp
        }
    }
}

public class WarmPoolCurrentError : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public override init() {
        super.init()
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
        if self.message != nil {
            map["message"] = self.message!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
    }
}

public class WarmPoolScheduledPolicy : Tea.TeaModel {
    public var endTime: String?

    public var name: String?

    public var scheduleExpression: String?

    public var startTime: String?

    public var target: Int64?

    public var timeZone: String?

    public override init() {
        super.init()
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
            map["endTime"] = self.endTime!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.scheduleExpression != nil {
            map["scheduleExpression"] = self.scheduleExpression!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.target != nil {
            map["target"] = self.target!
        }
        if self.timeZone != nil {
            map["timeZone"] = self.timeZone!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["scheduleExpression"] as? String {
            self.scheduleExpression = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["target"] as? Int64 {
            self.target = value
        }
        if let value = dict["timeZone"] as? String {
            self.timeZone = value
        }
    }
}

public class WarmPoolScheduledPolicyInput : Tea.TeaModel {
    public var endTime: String?

    public var name: String?

    public var scheduleExpression: String?

    public var startTime: String?

    public var target: Int64?

    public var timeZone: String?

    public override init() {
        super.init()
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
            map["endTime"] = self.endTime!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.scheduleExpression != nil {
            map["scheduleExpression"] = self.scheduleExpression!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.target != nil {
            map["target"] = self.target!
        }
        if self.timeZone != nil {
            map["timeZone"] = self.timeZone!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["scheduleExpression"] as? String {
            self.scheduleExpression = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["target"] as? Int64 {
            self.target = value
        }
        if let value = dict["timeZone"] as? String {
            self.timeZone = value
        }
    }
}

public class CreateApiKeyRequest : Tea.TeaModel {
    public var body: CreateApiKeyInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateApiKeyInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateApiKeyResponseBody : Tea.TeaModel {
    public var apiKey: ApiKey?

    public var code: String?

    public var ipBlacklist: [IPConfig]?

    public var ipWhitelist: [IPConfig]?

    public var message: String?

    public var requestId: String?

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
        if self.ipBlacklist != nil {
            var tmp : [Any] = []
            for k in self.ipBlacklist! {
                tmp.append(k.toMap())
            }
            map["ipBlacklist"] = tmp
        }
        if self.ipWhitelist != nil {
            var tmp : [Any] = []
            for k in self.ipWhitelist! {
                tmp.append(k.toMap())
            }
            map["ipWhitelist"] = tmp
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKey"] as? [String: Any?] {
            var model = ApiKey()
            model.fromMap(value)
            self.apiKey = model
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["ipBlacklist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipBlacklist = tmp
        }
        if let value = dict["ipWhitelist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipWhitelist = tmp
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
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

public class CreateCustomDomainRequest : Tea.TeaModel {
    public var body: CreateCustomDomainInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateCustomDomainInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateCustomDomainResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CustomDomainResp?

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
            var model = CustomDomainResp()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSnapshotRequest : Tea.TeaModel {
    public var body: CreateSnapshotInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSnapshotInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSnapshotResponseBody : Tea.TeaModel {
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

    public var requestId: String?

    public var snapshot: E2BSnapshot?

    public var success: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.snapshot?.validate()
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
        if self.snapshot != nil {
            map["snapshot"] = self.snapshot?.toMap()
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
        if let value = dict["snapshot"] as? [String: Any?] {
            var model = E2BSnapshot()
            model.fromMap(value)
            self.snapshot = model
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateSnapshotResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSnapshotResponseBody?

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
            var model = CreateSnapshotResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTeamRequest : Tea.TeaModel {
    public var body: CreateTeamInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateTeamInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTeamResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var team: E2BTeam?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.team?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.team != nil {
            map["team"] = self.team?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["team"] as? [String: Any?] {
            var model = E2BTeam()
            model.fromMap(value)
            self.team = model
        }
    }
}

public class CreateTeamResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateTeamResponseBody?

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
            var model = CreateTeamResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTemplateRequest : Tea.TeaModel {
    public var body: CreateTemplateInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateTemplateInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTemplateResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var templateID: String?

    public override init() {
        super.init()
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
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class CreateTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateTemplateResponseBody?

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
            var model = CreateTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTemplateCacheRequest : Tea.TeaModel {
    public var body: CreateTemplateCacheInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateTemplateCacheInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTemplateCacheResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var templateCache: PublicTemplateCache?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.templateCache?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.templateCache != nil {
            map["templateCache"] = self.templateCache?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["templateCache"] as? [String: Any?] {
            var model = PublicTemplateCache()
            model.fromMap(value)
            self.templateCache = model
        }
    }
}

public class CreateTemplateCacheResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateTemplateCacheResponseBody?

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
            var model = CreateTemplateCacheResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateVolumeRequest : Tea.TeaModel {
    public var body: CreateVolumeInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateVolumeInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateVolumeResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var volume: E2BVolume?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.volume?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.volume != nil {
            map["volume"] = self.volume?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["volume"] as? [String: Any?] {
            var model = E2BVolume()
            model.fromMap(value)
            self.volume = model
        }
    }
}

public class CreateVolumeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateVolumeResponseBody?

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
            var model = CreateVolumeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateWarmPoolRequest : Tea.TeaModel {
    public var body: CreateWarmPoolInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateWarmPoolInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateWarmPoolResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var warmPool: PublicWarmPoolConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.warmPool?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.warmPool != nil {
            map["warmPool"] = self.warmPool?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["warmPool"] as? [String: Any?] {
            var model = PublicWarmPoolConfig()
            model.fromMap(value)
            self.warmPool = model
        }
    }
}

public class CreateWarmPoolResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateWarmPoolResponseBody?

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
            var model = CreateWarmPoolResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteApiKeyRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteApiKeyResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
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

public class DeleteCustomDomainRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteCustomDomainResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteCustomDomainResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteCustomDomainResponseBody?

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
            var model = DeleteCustomDomainResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteQuotaRequest : Tea.TeaModel {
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
        if self.tagValue != nil {
            map["tagValue"] = self.tagValue!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["tagValue"] as? String {
            self.tagValue = value
        }
    }
}

public class DeleteQuotaResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteQuotaResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteQuotaResponseBody?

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
            var model = DeleteQuotaResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteSnapshotRequest : Tea.TeaModel {
    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class DeleteSnapshotResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteSnapshotResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteSnapshotResponseBody?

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
            var model = DeleteSnapshotResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteTeamRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteTeamResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteTeamResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteTeamResponseBody?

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
            var model = DeleteTeamResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteTemplateRequest : Tea.TeaModel {
    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class DeleteTemplateResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteTemplateResponseBody?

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
            var model = DeleteTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteTemplateCacheRequest : Tea.TeaModel {
    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class DeleteTemplateCacheResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteTemplateCacheResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteTemplateCacheResponseBody?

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
            var model = DeleteTemplateCacheResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteVolumeRequest : Tea.TeaModel {
    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class DeleteVolumeResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteVolumeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteVolumeResponseBody?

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
            var model = DeleteVolumeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteWarmPoolRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteWarmPoolResponse : Tea.TeaModel {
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

public class DescribeApiKeyRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DescribeApiKeyResponseBody : Tea.TeaModel {
    public var apiKey: ApiKey?

    public var code: String?

    public var ipBlacklist: [IPConfig]?

    public var ipWhitelist: [IPConfig]?

    public var message: String?

    public var requestId: String?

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
        if self.ipBlacklist != nil {
            var tmp : [Any] = []
            for k in self.ipBlacklist! {
                tmp.append(k.toMap())
            }
            map["ipBlacklist"] = tmp
        }
        if self.ipWhitelist != nil {
            var tmp : [Any] = []
            for k in self.ipWhitelist! {
                tmp.append(k.toMap())
            }
            map["ipWhitelist"] = tmp
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKey"] as? [String: Any?] {
            var model = ApiKey()
            model.fromMap(value)
            self.apiKey = model
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["ipBlacklist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipBlacklist = tmp
        }
        if let value = dict["ipWhitelist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipWhitelist = tmp
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeApiKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeApiKeyResponseBody?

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
            var model = DescribeApiKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeQuotaRequest : Tea.TeaModel {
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
        if self.tagValue != nil {
            map["tagValue"] = self.tagValue!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["tagValue"] as? String {
            self.tagValue = value
        }
    }
}

public class DescribeQuotaResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var quota: Quota?

    public var requestId: String?

    public var usage: QuotaUsage?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.quota?.validate()
        try self.usage?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.quota != nil {
            map["quota"] = self.quota?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.usage != nil {
            map["usage"] = self.usage?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["quota"] as? [String: Any?] {
            var model = Quota()
            model.fromMap(value)
            self.quota = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["usage"] as? [String: Any?] {
            var model = QuotaUsage()
            model.fromMap(value)
            self.usage = model
        }
    }
}

public class DescribeQuotaResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeQuotaResponseBody?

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
            var model = DescribeQuotaResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeTemplateCacheRequest : Tea.TeaModel {
    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class DescribeTemplateCacheResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var templateCache: PublicTemplateCache?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.templateCache?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.templateCache != nil {
            map["templateCache"] = self.templateCache?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["templateCache"] as? [String: Any?] {
            var model = PublicTemplateCache()
            model.fromMap(value)
            self.templateCache = model
        }
    }
}

public class DescribeTemplateCacheResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeTemplateCacheResponseBody?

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
            var model = DescribeTemplateCacheResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeWarmPoolRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DescribeWarmPoolResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var warmPool: PublicWarmPool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.warmPool?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.warmPool != nil {
            map["warmPool"] = self.warmPool?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["warmPool"] as? [String: Any?] {
            var model = PublicWarmPool()
            model.fromMap(value)
            self.warmPool = model
        }
    }
}

public class DescribeWarmPoolResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeWarmPoolResponseBody?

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
            var model = DescribeWarmPoolResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCustomDomainRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetCustomDomainResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CustomDomainResp?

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
            var model = CustomDomainResp()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetMetricDataRequest : Tea.TeaModel {
    public var endTime: String?

    public var groupBy: [String]?

    public var metricNames: [String]?

    public var period: Int32?

    public var sandboxID: String?

    public var sandboxPlan: String?

    public var startTime: String?

    public var teamID: String?

    public var templateID: String?

    public var time: String?

    public override init() {
        super.init()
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
            map["endTime"] = self.endTime!
        }
        if self.groupBy != nil {
            map["groupBy"] = self.groupBy!
        }
        if self.metricNames != nil {
            map["metricNames"] = self.metricNames!
        }
        if self.period != nil {
            map["period"] = self.period!
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.sandboxPlan != nil {
            map["sandboxPlan"] = self.sandboxPlan!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.time != nil {
            map["time"] = self.time!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["groupBy"] as? [String] {
            self.groupBy = value
        }
        if let value = dict["metricNames"] as? [String] {
            self.metricNames = value
        }
        if let value = dict["period"] as? Int32 {
            self.period = value
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["sandboxPlan"] as? String {
            self.sandboxPlan = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["time"] as? String {
            self.time = value
        }
    }
}

public class GetMetricDataShrinkRequest : Tea.TeaModel {
    public var endTime: String?

    public var groupByShrink: String?

    public var metricNamesShrink: String?

    public var period: Int32?

    public var sandboxID: String?

    public var sandboxPlan: String?

    public var startTime: String?

    public var teamID: String?

    public var templateID: String?

    public var time: String?

    public override init() {
        super.init()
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
            map["endTime"] = self.endTime!
        }
        if self.groupByShrink != nil {
            map["groupBy"] = self.groupByShrink!
        }
        if self.metricNamesShrink != nil {
            map["metricNames"] = self.metricNamesShrink!
        }
        if self.period != nil {
            map["period"] = self.period!
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.sandboxPlan != nil {
            map["sandboxPlan"] = self.sandboxPlan!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.time != nil {
            map["time"] = self.time!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["groupBy"] as? String {
            self.groupByShrink = value
        }
        if let value = dict["metricNames"] as? String {
            self.metricNamesShrink = value
        }
        if let value = dict["period"] as? Int32 {
            self.period = value
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["sandboxPlan"] as? String {
            self.sandboxPlan = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["time"] as? String {
            self.time = value
        }
    }
}

public class GetMetricDataResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var metricData: MetricData?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.metricData?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.metricData != nil {
            map["metricData"] = self.metricData?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["metricData"] as? [String: Any?] {
            var model = MetricData()
            model.fromMap(value)
            self.metricData = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetMetricDataResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetMetricDataResponseBody?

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
            var model = GetMetricDataResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetResourceUsageRequest : Tea.TeaModel {
    public var endTime: String?

    public var granularity: String?

    public var groupBy: [String]?

    public var sandboxPlan: String?

    public var snapshotID: String?

    public var startTime: String?

    public var teamID: String?

    public var templateID: String?

    public var usageNames: [String]?

    public override init() {
        super.init()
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
            map["endTime"] = self.endTime!
        }
        if self.granularity != nil {
            map["granularity"] = self.granularity!
        }
        if self.groupBy != nil {
            map["groupBy"] = self.groupBy!
        }
        if self.sandboxPlan != nil {
            map["sandboxPlan"] = self.sandboxPlan!
        }
        if self.snapshotID != nil {
            map["snapshotID"] = self.snapshotID!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.usageNames != nil {
            map["usageNames"] = self.usageNames!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["groupBy"] as? [String] {
            self.groupBy = value
        }
        if let value = dict["sandboxPlan"] as? String {
            self.sandboxPlan = value
        }
        if let value = dict["snapshotID"] as? String {
            self.snapshotID = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["usageNames"] as? [String] {
            self.usageNames = value
        }
    }
}

public class GetResourceUsageShrinkRequest : Tea.TeaModel {
    public var endTime: String?

    public var granularity: String?

    public var groupByShrink: String?

    public var sandboxPlan: String?

    public var snapshotID: String?

    public var startTime: String?

    public var teamID: String?

    public var templateID: String?

    public var usageNamesShrink: String?

    public override init() {
        super.init()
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
            map["endTime"] = self.endTime!
        }
        if self.granularity != nil {
            map["granularity"] = self.granularity!
        }
        if self.groupByShrink != nil {
            map["groupBy"] = self.groupByShrink!
        }
        if self.sandboxPlan != nil {
            map["sandboxPlan"] = self.sandboxPlan!
        }
        if self.snapshotID != nil {
            map["snapshotID"] = self.snapshotID!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.usageNamesShrink != nil {
            map["usageNames"] = self.usageNamesShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["groupBy"] as? String {
            self.groupByShrink = value
        }
        if let value = dict["sandboxPlan"] as? String {
            self.sandboxPlan = value
        }
        if let value = dict["snapshotID"] as? String {
            self.snapshotID = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["usageNames"] as? String {
            self.usageNamesShrink = value
        }
    }
}

public class GetResourceUsageResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var resourceUsage: ResourceUsage?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resourceUsage?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.resourceUsage != nil {
            map["resourceUsage"] = self.resourceUsage?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["resourceUsage"] as? [String: Any?] {
            var model = ResourceUsage()
            model.fromMap(value)
            self.resourceUsage = model
        }
    }
}

public class GetResourceUsageResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetResourceUsageResponseBody?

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
            var model = GetResourceUsageResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSnapshotRequest : Tea.TeaModel {
    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class GetSnapshotResponseBody : Tea.TeaModel {
    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

    public var requestId: String?

    public var snapshot: E2BSnapshot?

    public var success: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.snapshot?.validate()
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
        if self.snapshot != nil {
            map["snapshot"] = self.snapshot?.toMap()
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
        if let value = dict["snapshot"] as? [String: Any?] {
            var model = E2BSnapshot()
            model.fromMap(value)
            self.snapshot = model
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class GetSnapshotResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSnapshotResponseBody?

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
            var model = GetSnapshotResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTeamRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetTeamResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var team: E2BTeam?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.team?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.team != nil {
            map["team"] = self.team?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["team"] as? [String: Any?] {
            var model = E2BTeam()
            model.fromMap(value)
            self.team = model
        }
    }
}

public class GetTeamResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTeamResponseBody?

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
            var model = GetTeamResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTemplateRequest : Tea.TeaModel {
    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class GetTemplateResponseBody : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
                map["tagKey"] = self.tagKey!
            }
            if self.tagValue != nil {
                map["tagValue"] = self.tagValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["tagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var code: String?

    public var createdTime: String?

    public var message: String?

    public var name: String?

    public var requestId: String?

    public var resourceGroupID: String?

    public var resourceTags: [GetTemplateResponseBody.ResourceTags]?

    public var runtimeConfig: PublicTemplateRuntimeConfig?

    public var status: PublicTemplateStatus?

    public var teamID: String?

    public var teamName: String?

    public var templateID: String?

    public var templateType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.runtimeConfig?.validate()
        try self.status?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.createdTime != nil {
            map["createdTime"] = self.createdTime!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.runtimeConfig != nil {
            map["runtimeConfig"] = self.runtimeConfig?.toMap()
        }
        if self.status != nil {
            map["status"] = self.status?.toMap()
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        if self.templateType != nil {
            map["templateType"] = self.templateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["createdTime"] as? String {
            self.createdTime = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [GetTemplateResponseBody.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = GetTemplateResponseBody.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["runtimeConfig"] as? [String: Any?] {
            var model = PublicTemplateRuntimeConfig()
            model.fromMap(value)
            self.runtimeConfig = model
        }
        if let value = dict["status"] as? [String: Any?] {
            var model = PublicTemplateStatus()
            model.fromMap(value)
            self.status = model
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
        if let value = dict["templateType"] as? String {
            self.templateType = value
        }
    }
}

public class GetTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTemplateResponseBody?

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
            var model = GetTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetVolumeRequest : Tea.TeaModel {
    public var teamID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class GetVolumeResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var volume: E2BVolume?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.volume?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.volume != nil {
            map["volume"] = self.volume?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["volume"] as? [String: Any?] {
            var model = E2BVolume()
            model.fromMap(value)
            self.volume = model
        }
    }
}

public class GetVolumeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetVolumeResponseBody?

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
            var model = GetVolumeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListApiKeysRequest : Tea.TeaModel {
    public var apiKeyName: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var resourceGroupID: String?

    public var status: String?

    public var teamID: String?

    public var userID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiKeyName != nil {
            map["apiKeyName"] = self.apiKeyName!
        }
        if self.pageNumber != nil {
            map["pageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKeyName"] as? String {
            self.apiKeyName = value
        }
        if let value = dict["pageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
    }
}

public class ListApiKeysResponseBody : Tea.TeaModel {
    public var apiKeys: [ApiKey]?

    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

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
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.pageNumber != nil {
            map["pageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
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
        if let value = dict["apiKeys"] as? [Any?] {
            var tmp : [ApiKey] = []
            for v in value {
                if v != nil {
                    var model = ApiKey()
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
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["pageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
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

public class ListCustomDomainsRequest : Tea.TeaModel {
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

public class ListCustomDomainsResponseBody : Tea.TeaModel {
    public var code: String?

    public var customDomains: [CustomDomainResp]?

    public var hasMore: Bool?

    public var maxResults: Int32?

    public var message: String?

    public var nextOffset: Int32?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.customDomains != nil {
            var tmp : [Any] = []
            for k in self.customDomains! {
                tmp.append(k.toMap())
            }
            map["customDomains"] = tmp
        }
        if self.hasMore != nil {
            map["hasMore"] = self.hasMore!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.nextOffset != nil {
            map["nextOffset"] = self.nextOffset!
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
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["customDomains"] as? [Any?] {
            var tmp : [CustomDomainResp] = []
            for v in value {
                if v != nil {
                    var model = CustomDomainResp()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.customDomains = tmp
        }
        if let value = dict["hasMore"] as? Bool {
            self.hasMore = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["nextOffset"] as? Int32 {
            self.nextOffset = value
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

public class ListCustomDomainsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCustomDomainsResponseBody?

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
            var model = ListCustomDomainsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListQuotaRequest : Tea.TeaModel {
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

public class ListQuotaResponseBody : Tea.TeaModel {
    public var code: String?

    public var maxResults: Int32?

    public var message: String?

    public var nextToken: String?

    public var quotas: [Quota]?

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
        if self.code != nil {
            map["code"] = self.code!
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
        if self.quotas != nil {
            var tmp : [Any] = []
            for k in self.quotas! {
                tmp.append(k.toMap())
            }
            map["quotas"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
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
        if let value = dict["quotas"] as? [Any?] {
            var tmp : [Quota] = []
            for v in value {
                if v != nil {
                    var model = Quota()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.quotas = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListQuotaResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListQuotaResponseBody?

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
            var model = ListQuotaResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSnapshotsRequest : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
    public var maxResults: Int32?

    public var name: String?

    public var nextToken: String?

    public var resourceGroupID: String?

    public var resourceTags: [ListSnapshotsRequest.ResourceTags]?

    public var sandboxID: String?

    public var teamID: String?

    public override init() {
        super.init()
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
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [ListSnapshotsRequest.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = ListSnapshotsRequest.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class ListSnapshotsShrinkRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var name: String?

    public var nextToken: String?

    public var resourceGroupID: String?

    public var resourceTagsShrink: String?

    public var sandboxID: String?

    public var teamID: String?

    public override init() {
        super.init()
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
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.resourceTagsShrink != nil {
            map["resourceTags"] = self.resourceTagsShrink!
        }
        if self.sandboxID != nil {
            map["sandboxID"] = self.sandboxID!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["resourceTags"] as? String {
            self.resourceTagsShrink = value
        }
        if let value = dict["sandboxID"] as? String {
            self.sandboxID = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class ListSnapshotsResponseBody : Tea.TeaModel {
    public var code: String?

    public var maxResults: Int32?

    public var message: String?

    public var nextToken: String?

    public var requestId: String?

    public var snapshots: [E2BSnapshot]?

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
        if self.snapshots != nil {
            var tmp : [Any] = []
            for k in self.snapshots! {
                tmp.append(k.toMap())
            }
            map["snapshots"] = tmp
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
        if let value = dict["snapshots"] as? [Any?] {
            var tmp : [E2BSnapshot] = []
            for v in value {
                if v != nil {
                    var model = E2BSnapshot()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.snapshots = tmp
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListSnapshotsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSnapshotsResponseBody?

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
            var model = ListSnapshotsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTeamsRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var plan: String?

    public var resourceGroupID: String?

    public var teamName: String?

    public override init() {
        super.init()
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
        if self.plan != nil {
            map["plan"] = self.plan!
        }
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.teamName != nil {
            map["teamName"] = self.teamName!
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
        if let value = dict["plan"] as? String {
            self.plan = value
        }
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["teamName"] as? String {
            self.teamName = value
        }
    }
}

public class ListTeamsResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var teams: [E2BTeam]?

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
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.pageNumber != nil {
            map["pageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.teams != nil {
            var tmp : [Any] = []
            for k in self.teams! {
                tmp.append(k.toMap())
            }
            map["teams"] = tmp
        }
        if self.total != nil {
            map["total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["pageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["teams"] as? [Any?] {
            var tmp : [E2BTeam] = []
            for v in value {
                if v != nil {
                    var model = E2BTeam()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.teams = tmp
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListTeamsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTeamsResponseBody?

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
            var model = ListTeamsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTemplateCacheRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var status: String?

    public var teamID: String?

    public var templateID: String?

    public override init() {
        super.init()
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
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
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
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class ListTemplateCacheResponseBody : Tea.TeaModel {
    public var code: String?

    public var maxResults: Int32?

    public var message: String?

    public var nextToken: String?

    public var requestId: String?

    public var templateCaches: [PublicTemplateCache]?

    public override init() {
        super.init()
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
        if self.templateCaches != nil {
            var tmp : [Any] = []
            for k in self.templateCaches! {
                tmp.append(k.toMap())
            }
            map["templateCaches"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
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
        if let value = dict["templateCaches"] as? [Any?] {
            var tmp : [PublicTemplateCache] = []
            for v in value {
                if v != nil {
                    var model = PublicTemplateCache()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.templateCaches = tmp
        }
    }
}

public class ListTemplateCacheResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTemplateCacheResponseBody?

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
            var model = ListTemplateCacheResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTemplatesRequest : Tea.TeaModel {
    public class ResourceTags : Tea.TeaModel {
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
    public var maxResults: Int32?

    public var nextToken: String?

    public var resourceTags: [ListTemplatesRequest.ResourceTags]?

    public var teamID: String?

    public override init() {
        super.init()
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
        if self.resourceTags != nil {
            var tmp : [Any] = []
            for k in self.resourceTags! {
                tmp.append(k.toMap())
            }
            map["resourceTags"] = tmp
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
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
        if let value = dict["resourceTags"] as? [Any?] {
            var tmp : [ListTemplatesRequest.ResourceTags] = []
            for v in value {
                if v != nil {
                    var model = ListTemplatesRequest.ResourceTags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resourceTags = tmp
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class ListTemplatesShrinkRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var resourceTagsShrink: String?

    public var teamID: String?

    public override init() {
        super.init()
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
        if self.resourceTagsShrink != nil {
            map["resourceTags"] = self.resourceTagsShrink!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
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
        if let value = dict["resourceTags"] as? String {
            self.resourceTagsShrink = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class ListTemplatesResponseBody : Tea.TeaModel {
    public var code: String?

    public var maxResults: Int32?

    public var message: String?

    public var nextToken: String?

    public var requestId: String?

    public var templates: [PublicTemplate]?

    public override init() {
        super.init()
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
        if self.templates != nil {
            var tmp : [Any] = []
            for k in self.templates! {
                tmp.append(k.toMap())
            }
            map["templates"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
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
        if let value = dict["templates"] as? [Any?] {
            var tmp : [PublicTemplate] = []
            for v in value {
                if v != nil {
                    var model = PublicTemplate()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.templates = tmp
        }
    }
}

public class ListTemplatesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTemplatesResponseBody?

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
            var model = ListTemplatesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListVolumesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var resourceGroupID: String?

    public var status: String?

    public var storageClass: String?

    public var teamID: String?

    public var userID: String?

    public var volumeName: String?

    public override init() {
        super.init()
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
        if self.resourceGroupID != nil {
            map["resourceGroupID"] = self.resourceGroupID!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.storageClass != nil {
            map["storageClass"] = self.storageClass!
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        if self.userID != nil {
            map["userID"] = self.userID!
        }
        if self.volumeName != nil {
            map["volumeName"] = self.volumeName!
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
        if let value = dict["resourceGroupID"] as? String {
            self.resourceGroupID = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["storageClass"] as? String {
            self.storageClass = value
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
        if let value = dict["userID"] as? String {
            self.userID = value
        }
        if let value = dict["volumeName"] as? String {
            self.volumeName = value
        }
    }
}

public class ListVolumesResponseBody : Tea.TeaModel {
    public var code: String?

    public var maxResults: Int32?

    public var message: String?

    public var nextToken: String?

    public var requestId: String?

    public var volumes: [E2BVolume]?

    public override init() {
        super.init()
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
        if self.volumes != nil {
            var tmp : [Any] = []
            for k in self.volumes! {
                tmp.append(k.toMap())
            }
            map["volumes"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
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
        if let value = dict["volumes"] as? [Any?] {
            var tmp : [E2BVolume] = []
            for v in value {
                if v != nil {
                    var model = E2BVolume()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.volumes = tmp
        }
    }
}

public class ListVolumesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListVolumesResponseBody?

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
            var model = ListVolumesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListWarmPoolsRequest : Tea.TeaModel {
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

public class ListWarmPoolsResponseBody : Tea.TeaModel {
    public var code: String?

    public var maxResults: Int32?

    public var message: String?

    public var nextToken: String?

    public var requestId: String?

    public var warmPools: [PublicWarmPoolConfig]?

    public override init() {
        super.init()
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
        if self.warmPools != nil {
            var tmp : [Any] = []
            for k in self.warmPools! {
                tmp.append(k.toMap())
            }
            map["warmPools"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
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
        if let value = dict["warmPools"] as? [Any?] {
            var tmp : [PublicWarmPoolConfig] = []
            for v in value {
                if v != nil {
                    var model = PublicWarmPoolConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.warmPools = tmp
        }
    }
}

public class ListWarmPoolsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListWarmPoolsResponseBody?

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
            var model = ListWarmPoolsResponseBody()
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
    public var apiKey: ApiKey?

    public var code: String?

    public var ipBlacklist: [IPConfig]?

    public var ipWhitelist: [IPConfig]?

    public var message: String?

    public var requestId: String?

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
        if self.ipBlacklist != nil {
            var tmp : [Any] = []
            for k in self.ipBlacklist! {
                tmp.append(k.toMap())
            }
            map["ipBlacklist"] = tmp
        }
        if self.ipWhitelist != nil {
            var tmp : [Any] = []
            for k in self.ipWhitelist! {
                tmp.append(k.toMap())
            }
            map["ipWhitelist"] = tmp
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKey"] as? [String: Any?] {
            var model = ApiKey()
            model.fromMap(value)
            self.apiKey = model
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["ipBlacklist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipBlacklist = tmp
        }
        if let value = dict["ipWhitelist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipWhitelist = tmp
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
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

public class UpdateApiKeyRequest : Tea.TeaModel {
    public var body: UpdateApiKeyInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateApiKeyInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateApiKeyResponseBody : Tea.TeaModel {
    public var apiKey: ApiKey?

    public var code: String?

    public var ipBlacklist: [IPConfig]?

    public var ipWhitelist: [IPConfig]?

    public var message: String?

    public var requestId: String?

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
        if self.ipBlacklist != nil {
            var tmp : [Any] = []
            for k in self.ipBlacklist! {
                tmp.append(k.toMap())
            }
            map["ipBlacklist"] = tmp
        }
        if self.ipWhitelist != nil {
            var tmp : [Any] = []
            for k in self.ipWhitelist! {
                tmp.append(k.toMap())
            }
            map["ipWhitelist"] = tmp
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiKey"] as? [String: Any?] {
            var model = ApiKey()
            model.fromMap(value)
            self.apiKey = model
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["ipBlacklist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipBlacklist = tmp
        }
        if let value = dict["ipWhitelist"] as? [Any?] {
            var tmp : [IPConfig] = []
            for v in value {
                if v != nil {
                    var model = IPConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ipWhitelist = tmp
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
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

public class UpdateCustomDomainRequest : Tea.TeaModel {
    public var body: UpdateCustomDomainInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateCustomDomainInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateCustomDomainResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CustomDomainResp?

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
            var model = CustomDomainResp()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateQuotaRequest : Tea.TeaModel {
    public var body: Quota?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = Quota()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateQuotaResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var quota: Quota?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.quota?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.quota != nil {
            map["quota"] = self.quota?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["quota"] as? [String: Any?] {
            var model = Quota()
            model.fromMap(value)
            self.quota = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateQuotaResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateQuotaResponseBody?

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
            var model = UpdateQuotaResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateTeamRequest : Tea.TeaModel {
    public var body: UpdateTeamInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateTeamInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateTeamResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var team: E2BTeam?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.team?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.team != nil {
            map["team"] = self.team?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["team"] as? [String: Any?] {
            var model = E2BTeam()
            model.fromMap(value)
            self.team = model
        }
    }
}

public class UpdateTeamResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateTeamResponseBody?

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
            var model = UpdateTeamResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateTemplateRequest : Tea.TeaModel {
    public var body: PublicUpdateTemplateInput?

    public var teamID: String?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = PublicUpdateTemplateInput()
            model.fromMap(value)
            self.body = model
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class UpdateTemplateResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var templateID: String?

    public override init() {
        super.init()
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
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.templateID != nil {
            map["templateID"] = self.templateID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["templateID"] as? String {
            self.templateID = value
        }
    }
}

public class UpdateTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateTemplateResponseBody?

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
            var model = UpdateTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateVolumeRequest : Tea.TeaModel {
    public var body: UpdateVolumeInput?

    public var teamID: String?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        if self.teamID != nil {
            map["teamID"] = self.teamID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateVolumeInput()
            model.fromMap(value)
            self.body = model
        }
        if let value = dict["teamID"] as? String {
            self.teamID = value
        }
    }
}

public class UpdateVolumeResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var volume: E2BVolume?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.volume?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.volume != nil {
            map["volume"] = self.volume?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["volume"] as? [String: Any?] {
            var model = E2BVolume()
            model.fromMap(value)
            self.volume = model
        }
    }
}

public class UpdateVolumeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateVolumeResponseBody?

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
            var model = UpdateVolumeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateWarmPoolRequest : Tea.TeaModel {
    public var body: UpdateWarmPoolInput?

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
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateWarmPoolInput()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateWarmPoolResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var warmPool: PublicWarmPoolConfig?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.warmPool?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.warmPool != nil {
            map["warmPool"] = self.warmPool?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["warmPool"] as? [String: Any?] {
            var model = PublicWarmPoolConfig()
            model.fromMap(value)
            self.warmPool = model
        }
    }
}

public class UpdateWarmPoolResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateWarmPoolResponseBody?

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
            var model = UpdateWarmPoolResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
