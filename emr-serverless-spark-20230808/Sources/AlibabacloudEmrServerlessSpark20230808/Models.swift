import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class Artifact : Tea.TeaModel {
    public var bizId: String?

    public var catagoryBizId: String?

    public var creator: Int64?

    public var credential: Credential?

    public var fullPath: [String]?

    public var gmtCreated: String?

    public var gmtModified: String?

    public var location: String?

    public var modifier: Int64?

    public var modifierName: String?

    public var name: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.credential?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["bizId"] = self.bizId!
        }
        if self.catagoryBizId != nil {
            map["catagoryBizId"] = self.catagoryBizId!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.credential != nil {
            map["credential"] = self.credential?.toMap()
        }
        if self.fullPath != nil {
            map["fullPath"] = self.fullPath!
        }
        if self.gmtCreated != nil {
            map["gmtCreated"] = self.gmtCreated!
        }
        if self.gmtModified != nil {
            map["gmtModified"] = self.gmtModified!
        }
        if self.location != nil {
            map["location"] = self.location!
        }
        if self.modifier != nil {
            map["modifier"] = self.modifier!
        }
        if self.modifierName != nil {
            map["modifierName"] = self.modifierName!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bizId"] as? String {
            self.bizId = value
        }
        if let value = dict["catagoryBizId"] as? String {
            self.catagoryBizId = value
        }
        if let value = dict["creator"] as? Int64 {
            self.creator = value
        }
        if let value = dict["credential"] as? [String: Any?] {
            var model = Credential()
            model.fromMap(value)
            self.credential = model
        }
        if let value = dict["fullPath"] as? [String] {
            self.fullPath = value
        }
        if let value = dict["gmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["gmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["location"] as? String {
            self.location = value
        }
        if let value = dict["modifier"] as? Int64 {
            self.modifier = value
        }
        if let value = dict["modifierName"] as? String {
            self.modifierName = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
    }
}

public class BatchEditQueueSpec : Tea.TeaModel {
    public var description_: String?

    public var environments: [String]?

    public var gpuSpec: [String]?

    public var resourceSpec: ResourceSpec?

    public var workspaceQueueName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resourceSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.environments != nil {
            map["environments"] = self.environments!
        }
        if self.gpuSpec != nil {
            map["gpuSpec"] = self.gpuSpec!
        }
        if self.resourceSpec != nil {
            map["resourceSpec"] = self.resourceSpec?.toMap()
        }
        if self.workspaceQueueName != nil {
            map["workspaceQueueName"] = self.workspaceQueueName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["environments"] as? [String] {
            self.environments = value
        }
        if let value = dict["gpuSpec"] as? [String] {
            self.gpuSpec = value
        }
        if let value = dict["resourceSpec"] as? [String: Any?] {
            var model = ResourceSpec()
            model.fromMap(value)
            self.resourceSpec = model
        }
        if let value = dict["workspaceQueueName"] as? String {
            self.workspaceQueueName = value
        }
    }
}

public class BatchEditWorkspaceQueuesBody : Tea.TeaModel {
    public var queues: [BatchEditQueueSpec]?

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
        if self.queues != nil {
            var tmp : [Any] = []
            for k in self.queues! {
                tmp.append(k.toMap())
            }
            map["queues"] = tmp
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["queues"] as? [Any?] {
            var tmp : [BatchEditQueueSpec] = []
            for v in value {
                if v != nil {
                    var model = BatchEditQueueSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.queues = tmp
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class BatchEditWorkspaceQueuesReceipt : Tea.TeaModel {
    public var acceptedQueues: [String]?

    public var skippedQueues: [String]?

    public var workflowInstanceId: Int64?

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
        if self.acceptedQueues != nil {
            map["acceptedQueues"] = self.acceptedQueues!
        }
        if self.skippedQueues != nil {
            map["skippedQueues"] = self.skippedQueues!
        }
        if self.workflowInstanceId != nil {
            map["workflowInstanceId"] = self.workflowInstanceId!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["acceptedQueues"] as? [String] {
            self.acceptedQueues = value
        }
        if let value = dict["skippedQueues"] as? [String] {
            self.skippedQueues = value
        }
        if let value = dict["workflowInstanceId"] as? Int64 {
            self.workflowInstanceId = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CacheCluster : Tea.TeaModel {
    public class Cachesets : Tea.TeaModel {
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
    public class Configurations : Tea.TeaModel {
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
    public class ResourceSpec : Tea.TeaModel {
        public var bandWidth: Int64?

        public var ha: Bool?

        public var storage: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bandWidth != nil {
                map["bandWidth"] = self.bandWidth!
            }
            if self.ha != nil {
                map["ha"] = self.ha!
            }
            if self.storage != nil {
                map["storage"] = self.storage!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bandWidth"] as? Int64 {
                self.bandWidth = value
            }
            if let value = dict["ha"] as? Bool {
                self.ha = value
            }
            if let value = dict["storage"] as? Int64 {
                self.storage = value
            }
        }
    }
    public class Tables : Tea.TeaModel {
        public var catalogId: String?

        public var catalogProvider: String?

        public var database: String?

        public var table: String?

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
            if self.catalogId != nil {
                map["catalogId"] = self.catalogId!
            }
            if self.catalogProvider != nil {
                map["catalogProvider"] = self.catalogProvider!
            }
            if self.database != nil {
                map["database"] = self.database!
            }
            if self.table != nil {
                map["table"] = self.table!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["catalogId"] as? String {
                self.catalogId = value
            }
            if let value = dict["catalogProvider"] as? String {
                self.catalogProvider = value
            }
            if let value = dict["database"] as? String {
                self.database = value
            }
            if let value = dict["table"] as? String {
                self.table = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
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
    public class UsedResourceSpec : Tea.TeaModel {
        public var bandWidth: Int64?

        public var storage: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bandWidth != nil {
                map["bandWidth"] = self.bandWidth!
            }
            if self.storage != nil {
                map["storage"] = self.storage!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bandWidth"] as? Int64 {
                self.bandWidth = value
            }
            if let value = dict["storage"] as? Int64 {
                self.storage = value
            }
        }
    }
    public var bindedWorkspaces: [String]?

    public var cacheClusterId: String?

    public var cacheClusterName: String?

    public var cachesets: [CacheCluster.Cachesets]?

    public var clusterId: String?

    public var configuration: String?

    public var configurations: [CacheCluster.Configurations]?

    public var createTime: String?

    public var creator: String?

    public var extra: String?

    public var gmtCreated: Int64?

    public var gmtModified: Int64?

    public var modifier: String?

    public var name: String?

    public var paymentType: String?

    public var regionId: String?

    public var resourceGroupId: String?

    public var resourceSpec: CacheCluster.ResourceSpec?

    public var state: String?

    public var tables: [CacheCluster.Tables]?

    public var tags: [CacheCluster.Tags]?

    public var usedResourceSpec: CacheCluster.UsedResourceSpec?

    public var version: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resourceSpec?.validate()
        try self.usedResourceSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bindedWorkspaces != nil {
            map["bindedWorkspaces"] = self.bindedWorkspaces!
        }
        if self.cacheClusterId != nil {
            map["cacheClusterId"] = self.cacheClusterId!
        }
        if self.cacheClusterName != nil {
            map["cacheClusterName"] = self.cacheClusterName!
        }
        if self.cachesets != nil {
            var tmp : [Any] = []
            for k in self.cachesets! {
                tmp.append(k.toMap())
            }
            map["cachesets"] = tmp
        }
        if self.clusterId != nil {
            map["clusterId"] = self.clusterId!
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration!
        }
        if self.configurations != nil {
            var tmp : [Any] = []
            for k in self.configurations! {
                tmp.append(k.toMap())
            }
            map["configurations"] = tmp
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.extra != nil {
            map["extra"] = self.extra!
        }
        if self.gmtCreated != nil {
            map["gmtCreated"] = self.gmtCreated!
        }
        if self.gmtModified != nil {
            map["gmtModified"] = self.gmtModified!
        }
        if self.modifier != nil {
            map["modifier"] = self.modifier!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.paymentType != nil {
            map["paymentType"] = self.paymentType!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.resourceSpec != nil {
            map["resourceSpec"] = self.resourceSpec?.toMap()
        }
        if self.state != nil {
            map["state"] = self.state!
        }
        if self.tables != nil {
            var tmp : [Any] = []
            for k in self.tables! {
                tmp.append(k.toMap())
            }
            map["tables"] = tmp
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        if self.usedResourceSpec != nil {
            map["usedResourceSpec"] = self.usedResourceSpec?.toMap()
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bindedWorkspaces"] as? [String] {
            self.bindedWorkspaces = value
        }
        if let value = dict["cacheClusterId"] as? String {
            self.cacheClusterId = value
        }
        if let value = dict["cacheClusterName"] as? String {
            self.cacheClusterName = value
        }
        if let value = dict["cachesets"] as? [Any?] {
            var tmp : [CacheCluster.Cachesets] = []
            for v in value {
                if v != nil {
                    var model = CacheCluster.Cachesets()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.cachesets = tmp
        }
        if let value = dict["clusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["configuration"] as? String {
            self.configuration = value
        }
        if let value = dict["configurations"] as? [Any?] {
            var tmp : [CacheCluster.Configurations] = []
            for v in value {
                if v != nil {
                    var model = CacheCluster.Configurations()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.configurations = tmp
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["creator"] as? String {
            self.creator = value
        }
        if let value = dict["extra"] as? String {
            self.extra = value
        }
        if let value = dict["gmtCreated"] as? Int64 {
            self.gmtCreated = value
        }
        if let value = dict["gmtModified"] as? Int64 {
            self.gmtModified = value
        }
        if let value = dict["modifier"] as? String {
            self.modifier = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["paymentType"] as? String {
            self.paymentType = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["resourceSpec"] as? [String: Any?] {
            var model = CacheCluster.ResourceSpec()
            model.fromMap(value)
            self.resourceSpec = model
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
        if let value = dict["tables"] as? [Any?] {
            var tmp : [CacheCluster.Tables] = []
            for v in value {
                if v != nil {
                    var model = CacheCluster.Tables()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tables = tmp
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [CacheCluster.Tags] = []
            for v in value {
                if v != nil {
                    var model = CacheCluster.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["usedResourceSpec"] as? [String: Any?] {
            var model = CacheCluster.UsedResourceSpec()
            model.fromMap(value)
            self.usedResourceSpec = model
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class Category : Tea.TeaModel {
    public var bizId: String?

    public var creator: Int64?

    public var gmtCreated: String?

    public var gmtModified: String?

    public var modifier: Int64?

    public var name: String?

    public var parentBizId: String?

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
        if self.bizId != nil {
            map["bizId"] = self.bizId!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.gmtCreated != nil {
            map["gmtCreated"] = self.gmtCreated!
        }
        if self.gmtModified != nil {
            map["gmtModified"] = self.gmtModified!
        }
        if self.modifier != nil {
            map["modifier"] = self.modifier!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.parentBizId != nil {
            map["parentBizId"] = self.parentBizId!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bizId"] as? String {
            self.bizId = value
        }
        if let value = dict["creator"] as? Int64 {
            self.creator = value
        }
        if let value = dict["gmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["gmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["modifier"] as? Int64 {
            self.modifier = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["parentBizId"] as? String {
            self.parentBizId = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class Configuration : Tea.TeaModel {
    public var configFileName: String?

    public var configItemKey: String?

    public var configItemValue: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.configFileName != nil {
            map["configFileName"] = self.configFileName!
        }
        if self.configItemKey != nil {
            map["configItemKey"] = self.configItemKey!
        }
        if self.configItemValue != nil {
            map["configItemValue"] = self.configItemValue!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["configFileName"] as? String {
            self.configFileName = value
        }
        if let value = dict["configItemKey"] as? String {
            self.configItemKey = value
        }
        if let value = dict["configItemValue"] as? String {
            self.configItemValue = value
        }
    }
}

public class ConfigurationOverrides : Tea.TeaModel {
    public class Configurations : Tea.TeaModel {
        public var configFileName: String?

        public var configItemKey: String?

        public var configItemValue: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.configFileName != nil {
                map["configFileName"] = self.configFileName!
            }
            if self.configItemKey != nil {
                map["configItemKey"] = self.configItemKey!
            }
            if self.configItemValue != nil {
                map["configItemValue"] = self.configItemValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["configFileName"] as? String {
                self.configFileName = value
            }
            if let value = dict["configItemKey"] as? String {
                self.configItemKey = value
            }
            if let value = dict["configItemValue"] as? String {
                self.configItemValue = value
            }
        }
    }
    public var configurations: [ConfigurationOverrides.Configurations]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.configurations != nil {
            var tmp : [Any] = []
            for k in self.configurations! {
                tmp.append(k.toMap())
            }
            map["configurations"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["configurations"] as? [Any?] {
            var tmp : [ConfigurationOverrides.Configurations] = []
            for v in value {
                if v != nil {
                    var model = ConfigurationOverrides.Configurations()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.configurations = tmp
        }
    }
}

public class Credential : Tea.TeaModel {
    public var accessId: String?

    public var dir: String?

    public var expire: String?

    public var host: String?

    public var policy: String?

    public var securityToken: String?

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
        if self.accessId != nil {
            map["accessId"] = self.accessId!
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
        if self.policy != nil {
            map["policy"] = self.policy!
        }
        if self.securityToken != nil {
            map["securityToken"] = self.securityToken!
        }
        if self.signature != nil {
            map["signature"] = self.signature!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accessId"] as? String {
            self.accessId = value
        }
        if let value = dict["dir"] as? String {
            self.dir = value
        }
        if let value = dict["expire"] as? String {
            self.expire = value
        }
        if let value = dict["host"] as? String {
            self.host = value
        }
        if let value = dict["policy"] as? String {
            self.policy = value
        }
        if let value = dict["securityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["signature"] as? String {
            self.signature = value
        }
    }
}

public class JobDriver : Tea.TeaModel {
    public class SparkSubmit : Tea.TeaModel {
        public var entryPoint: String?

        public var entryPointArguments: [String]?

        public var sparkSubmitParameters: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.entryPoint != nil {
                map["entryPoint"] = self.entryPoint!
            }
            if self.entryPointArguments != nil {
                map["entryPointArguments"] = self.entryPointArguments!
            }
            if self.sparkSubmitParameters != nil {
                map["sparkSubmitParameters"] = self.sparkSubmitParameters!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["entryPoint"] as? String {
                self.entryPoint = value
            }
            if let value = dict["entryPointArguments"] as? [String] {
                self.entryPointArguments = value
            }
            if let value = dict["sparkSubmitParameters"] as? String {
                self.sparkSubmitParameters = value
            }
        }
    }
    public var sparkSubmit: JobDriver.SparkSubmit?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.sparkSubmit?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.sparkSubmit != nil {
            map["sparkSubmit"] = self.sparkSubmit?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["sparkSubmit"] as? [String: Any?] {
            var model = JobDriver.SparkSubmit()
            model.fromMap(value)
            self.sparkSubmit = model
        }
    }
}

public class KerberosConf : Tea.TeaModel {
    public var creator: String?

    public var enabled: Bool?

    public var gmtCreated: String?

    public var gmtModified: String?

    public var kerberosConfId: String?

    public var keytabs: [String]?

    public var krb5Conf: String?

    public var name: String?

    public var networkServiceId: String?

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
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.gmtCreated != nil {
            map["gmtCreated"] = self.gmtCreated!
        }
        if self.gmtModified != nil {
            map["gmtModified"] = self.gmtModified!
        }
        if self.kerberosConfId != nil {
            map["kerberosConfId"] = self.kerberosConfId!
        }
        if self.keytabs != nil {
            map["keytabs"] = self.keytabs!
        }
        if self.krb5Conf != nil {
            map["krb5Conf"] = self.krb5Conf!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.networkServiceId != nil {
            map["networkServiceId"] = self.networkServiceId!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["creator"] as? String {
            self.creator = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["gmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["gmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["kerberosConfId"] as? String {
            self.kerberosConfId = value
        }
        if let value = dict["keytabs"] as? [String] {
            self.keytabs = value
        }
        if let value = dict["krb5Conf"] as? String {
            self.krb5Conf = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["networkServiceId"] as? String {
            self.networkServiceId = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class PrincipalAction : Tea.TeaModel {
    public var actionArn: String?

    public var principalArn: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.actionArn != nil {
            map["actionArn"] = self.actionArn!
        }
        if self.principalArn != nil {
            map["principalArn"] = self.principalArn!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["actionArn"] as? String {
            self.actionArn = value
        }
        if let value = dict["principalArn"] as? String {
            self.principalArn = value
        }
    }
}

public class ReleaseVersionImage : Tea.TeaModel {
    public var cpuArchitecture: String?

    public var imageId: String?

    public var runtimeEngineType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cpuArchitecture != nil {
            map["cpuArchitecture"] = self.cpuArchitecture!
        }
        if self.imageId != nil {
            map["imageId"] = self.imageId!
        }
        if self.runtimeEngineType != nil {
            map["runtimeEngineType"] = self.runtimeEngineType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cpuArchitecture"] as? String {
            self.cpuArchitecture = value
        }
        if let value = dict["imageId"] as? String {
            self.imageId = value
        }
        if let value = dict["runtimeEngineType"] as? String {
            self.runtimeEngineType = value
        }
    }
}

public class ResourceSpec : Tea.TeaModel {
    public var cu: Int32?

    public var gpu: Int32?

    public var gpuMachineNum: Int32?

    public var instanceTypeId: String?

    public var maxCu: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cu != nil {
            map["cu"] = self.cu!
        }
        if self.gpu != nil {
            map["gpu"] = self.gpu!
        }
        if self.gpuMachineNum != nil {
            map["gpuMachineNum"] = self.gpuMachineNum!
        }
        if self.instanceTypeId != nil {
            map["instanceTypeId"] = self.instanceTypeId!
        }
        if self.maxCu != nil {
            map["maxCu"] = self.maxCu!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cu"] as? Int32 {
            self.cu = value
        }
        if let value = dict["gpu"] as? Int32 {
            self.gpu = value
        }
        if let value = dict["gpuMachineNum"] as? Int32 {
            self.gpuMachineNum = value
        }
        if let value = dict["instanceTypeId"] as? String {
            self.instanceTypeId = value
        }
        if let value = dict["maxCu"] as? Int32 {
            self.maxCu = value
        }
    }
}

public class RunLog : Tea.TeaModel {
    public var driverStartup: String?

    public var driverStdError: String?

    public var driverStdOut: String?

    public var driverSyslog: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.driverStartup != nil {
            map["driverStartup"] = self.driverStartup!
        }
        if self.driverStdError != nil {
            map["driverStdError"] = self.driverStdError!
        }
        if self.driverStdOut != nil {
            map["driverStdOut"] = self.driverStdOut!
        }
        if self.driverSyslog != nil {
            map["driverSyslog"] = self.driverSyslog!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["driverStartup"] as? String {
            self.driverStartup = value
        }
        if let value = dict["driverStdError"] as? String {
            self.driverStdError = value
        }
        if let value = dict["driverStdOut"] as? String {
            self.driverStdOut = value
        }
        if let value = dict["driverSyslog"] as? String {
            self.driverSyslog = value
        }
    }
}

public class SparkConf : Tea.TeaModel {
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

public class SqlOutput : Tea.TeaModel {
    public class Rows : Tea.TeaModel {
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
            if self.values != nil {
                map["values"] = self.values!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["values"] as? [String] {
                self.values = value
            }
        }
    }
    public class Schema : Tea.TeaModel {
        public class Fields : Tea.TeaModel {
            public var name: String?

            public var nullable: Bool?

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
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.nullable != nil {
                    map["nullable"] = self.nullable!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["nullable"] as? Bool {
                    self.nullable = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var fields: [SqlOutput.Schema.Fields]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.fields != nil {
                var tmp : [Any] = []
                for k in self.fields! {
                    tmp.append(k.toMap())
                }
                map["fields"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["fields"] as? [Any?] {
                var tmp : [SqlOutput.Schema.Fields] = []
                for v in value {
                    if v != nil {
                        var model = SqlOutput.Schema.Fields()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.fields = tmp
            }
        }
    }
    public var rows: [SqlOutput.Rows]?

    public var schema: SqlOutput.Schema?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.schema?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.rows != nil {
            var tmp : [Any] = []
            for k in self.rows! {
                tmp.append(k.toMap())
            }
            map["rows"] = tmp
        }
        if self.schema != nil {
            map["schema"] = self.schema?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["rows"] as? [Any?] {
            var tmp : [SqlOutput.Rows] = []
            for v in value {
                if v != nil {
                    var model = SqlOutput.Rows()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rows = tmp
        }
        if let value = dict["schema"] as? [String: Any?] {
            var model = SqlOutput.Schema()
            model.fromMap(value)
            self.schema = model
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

public class Task : Tea.TeaModel {
    public class Credential : Tea.TeaModel {
        public var accessId: String?

        public var accessUrl: String?

        public var expire: Int64?

        public var host: String?

        public var path: String?

        public var policy: String?

        public var securityToken: String?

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
            if self.accessId != nil {
                map["accessId"] = self.accessId!
            }
            if self.accessUrl != nil {
                map["accessUrl"] = self.accessUrl!
            }
            if self.expire != nil {
                map["expire"] = self.expire!
            }
            if self.host != nil {
                map["host"] = self.host!
            }
            if self.path != nil {
                map["path"] = self.path!
            }
            if self.policy != nil {
                map["policy"] = self.policy!
            }
            if self.securityToken != nil {
                map["securityToken"] = self.securityToken!
            }
            if self.signature != nil {
                map["signature"] = self.signature!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessId"] as? String {
                self.accessId = value
            }
            if let value = dict["accessUrl"] as? String {
                self.accessUrl = value
            }
            if let value = dict["expire"] as? Int64 {
                self.expire = value
            }
            if let value = dict["host"] as? String {
                self.host = value
            }
            if let value = dict["path"] as? String {
                self.path = value
            }
            if let value = dict["policy"] as? String {
                self.policy = value
            }
            if let value = dict["securityToken"] as? String {
                self.securityToken = value
            }
            if let value = dict["signature"] as? String {
                self.signature = value
            }
        }
    }
    public class RayHeadSpec : Tea.TeaModel {
        public var cpu: String?

        public var enableAutoScaling: Bool?

        public var env: String?

        public var gpuSpec: String?

        public var idleTimeoutSeconds: Int64?

        public var memory: String?

        public var queueName: String?

        public var rayStartParams: String?

        public var rayVersion: String?

        public var replica: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.enableAutoScaling != nil {
                map["enableAutoScaling"] = self.enableAutoScaling!
            }
            if self.env != nil {
                map["env"] = self.env!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.idleTimeoutSeconds != nil {
                map["idleTimeoutSeconds"] = self.idleTimeoutSeconds!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.rayStartParams != nil {
                map["rayStartParams"] = self.rayStartParams!
            }
            if self.rayVersion != nil {
                map["rayVersion"] = self.rayVersion!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["enableAutoScaling"] as? Bool {
                self.enableAutoScaling = value
            }
            if let value = dict["env"] as? String {
                self.env = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["idleTimeoutSeconds"] as? Int64 {
                self.idleTimeoutSeconds = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["rayStartParams"] as? String {
                self.rayStartParams = value
            }
            if let value = dict["rayVersion"] as? String {
                self.rayVersion = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
        }
    }
    public class RayWorkerSpec : Tea.TeaModel {
        public var cpu: String?

        public var env: String?

        public var gpuSpec: String?

        public var groupName: String?

        public var maxReplica: Int32?

        public var memory: String?

        public var minReplica: Int32?

        public var queueName: String?

        public var rayStartParams: String?

        public var rayVersion: String?

        public var replica: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.env != nil {
                map["env"] = self.env!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            if self.maxReplica != nil {
                map["maxReplica"] = self.maxReplica!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.minReplica != nil {
                map["minReplica"] = self.minReplica!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.rayStartParams != nil {
                map["rayStartParams"] = self.rayStartParams!
            }
            if self.rayVersion != nil {
                map["rayVersion"] = self.rayVersion!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["env"] as? String {
                self.env = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
            if let value = dict["maxReplica"] as? Int32 {
                self.maxReplica = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["minReplica"] as? Int32 {
                self.minReplica = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["rayStartParams"] as? String {
                self.rayStartParams = value
            }
            if let value = dict["rayVersion"] as? String {
                self.rayVersion = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
        }
    }
    public var archives: [String]?

    public var artifactUrl: String?

    public var bizId: String?

    public var categoryBizId: String?

    public var content: String?

    public var creator: Int64?

    public var credential: Task.Credential?

    public var defaultCatalogId: String?

    public var defaultDatabase: String?

    public var defaultResourceQueueId: String?

    public var defaultSqlComputeId: String?

    public var deploymentId: String?

    public var environmentId: String?

    public var extraArtifactIds: [String]?

    public var extraSparkSubmitParams: String?

    public var files: [String]?

    public var fusion: Bool?

    public var gmtCreated: String?

    public var gmtModified: String?

    public var hasChanged: Bool?

    public var hasCommited: Bool?

    public var isStreaming: Bool?

    public var jars: [String]?

    public var kernelId: String?

    public var lastRunResourceQueueId: String?

    public var modifier: Int64?

    public var name: String?

    public var params: [String: String]?

    public var pyFiles: [String]?

    public var rayActiveDeadlineSeconds: Int64?

    public var rayBackoffLimit: Int32?

    public var rayEntrypoint: String?

    public var rayEntrypointMemory: String?

    public var rayEntrypointNumCpus: String?

    public var rayEntrypointNumGpus: String?

    public var rayEntrypointResources: String?

    public var rayExtraParam: String?

    public var rayHeadSpec: Task.RayHeadSpec?

    public var rayMetadataJson: String?

    public var rayNetworkServiceName: String?

    public var rayRuntimeEnvJson: String?

    public var rayShutdownAfterJobFinishes: Bool?

    public var raySubmissionMode: String?

    public var rayTtlSecondsAfterFinished: Int64?

    public var rayVersion: String?

    public var rayVolumeIds: [String]?

    public var rayWorkerSpec: [Task.RayWorkerSpec]?

    public var rayWorkingDir: String?

    public var sessionClusterId: String?

    public var sparkArgs: String?

    public var sparkConf: [SparkConf]?

    public var sparkDriverCores: Int32?

    public var sparkDriverMemory: Int64?

    public var sparkEntrypoint: String?

    public var sparkExecutorCores: Int32?

    public var sparkExecutorMemory: Int64?

    public var sparkLogLevel: String?

    public var sparkLogPath: String?

    public var sparkSubmitClause: String?

    public var sparkVersion: String?

    public var tags: [String: String]?

    public var timeout: Int32?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.credential?.validate()
        try self.rayHeadSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.archives != nil {
            map["archives"] = self.archives!
        }
        if self.artifactUrl != nil {
            map["artifactUrl"] = self.artifactUrl!
        }
        if self.bizId != nil {
            map["bizId"] = self.bizId!
        }
        if self.categoryBizId != nil {
            map["categoryBizId"] = self.categoryBizId!
        }
        if self.content != nil {
            map["content"] = self.content!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.credential != nil {
            map["credential"] = self.credential?.toMap()
        }
        if self.defaultCatalogId != nil {
            map["defaultCatalogId"] = self.defaultCatalogId!
        }
        if self.defaultDatabase != nil {
            map["defaultDatabase"] = self.defaultDatabase!
        }
        if self.defaultResourceQueueId != nil {
            map["defaultResourceQueueId"] = self.defaultResourceQueueId!
        }
        if self.defaultSqlComputeId != nil {
            map["defaultSqlComputeId"] = self.defaultSqlComputeId!
        }
        if self.deploymentId != nil {
            map["deploymentId"] = self.deploymentId!
        }
        if self.environmentId != nil {
            map["environmentId"] = self.environmentId!
        }
        if self.extraArtifactIds != nil {
            map["extraArtifactIds"] = self.extraArtifactIds!
        }
        if self.extraSparkSubmitParams != nil {
            map["extraSparkSubmitParams"] = self.extraSparkSubmitParams!
        }
        if self.files != nil {
            map["files"] = self.files!
        }
        if self.fusion != nil {
            map["fusion"] = self.fusion!
        }
        if self.gmtCreated != nil {
            map["gmtCreated"] = self.gmtCreated!
        }
        if self.gmtModified != nil {
            map["gmtModified"] = self.gmtModified!
        }
        if self.hasChanged != nil {
            map["hasChanged"] = self.hasChanged!
        }
        if self.hasCommited != nil {
            map["hasCommited"] = self.hasCommited!
        }
        if self.isStreaming != nil {
            map["isStreaming"] = self.isStreaming!
        }
        if self.jars != nil {
            map["jars"] = self.jars!
        }
        if self.kernelId != nil {
            map["kernelId"] = self.kernelId!
        }
        if self.lastRunResourceQueueId != nil {
            map["lastRunResourceQueueId"] = self.lastRunResourceQueueId!
        }
        if self.modifier != nil {
            map["modifier"] = self.modifier!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.params != nil {
            map["params"] = self.params!
        }
        if self.pyFiles != nil {
            map["pyFiles"] = self.pyFiles!
        }
        if self.rayActiveDeadlineSeconds != nil {
            map["rayActiveDeadlineSeconds"] = self.rayActiveDeadlineSeconds!
        }
        if self.rayBackoffLimit != nil {
            map["rayBackoffLimit"] = self.rayBackoffLimit!
        }
        if self.rayEntrypoint != nil {
            map["rayEntrypoint"] = self.rayEntrypoint!
        }
        if self.rayEntrypointMemory != nil {
            map["rayEntrypointMemory"] = self.rayEntrypointMemory!
        }
        if self.rayEntrypointNumCpus != nil {
            map["rayEntrypointNumCpus"] = self.rayEntrypointNumCpus!
        }
        if self.rayEntrypointNumGpus != nil {
            map["rayEntrypointNumGpus"] = self.rayEntrypointNumGpus!
        }
        if self.rayEntrypointResources != nil {
            map["rayEntrypointResources"] = self.rayEntrypointResources!
        }
        if self.rayExtraParam != nil {
            map["rayExtraParam"] = self.rayExtraParam!
        }
        if self.rayHeadSpec != nil {
            map["rayHeadSpec"] = self.rayHeadSpec?.toMap()
        }
        if self.rayMetadataJson != nil {
            map["rayMetadataJson"] = self.rayMetadataJson!
        }
        if self.rayNetworkServiceName != nil {
            map["rayNetworkServiceName"] = self.rayNetworkServiceName!
        }
        if self.rayRuntimeEnvJson != nil {
            map["rayRuntimeEnvJson"] = self.rayRuntimeEnvJson!
        }
        if self.rayShutdownAfterJobFinishes != nil {
            map["rayShutdownAfterJobFinishes"] = self.rayShutdownAfterJobFinishes!
        }
        if self.raySubmissionMode != nil {
            map["raySubmissionMode"] = self.raySubmissionMode!
        }
        if self.rayTtlSecondsAfterFinished != nil {
            map["rayTtlSecondsAfterFinished"] = self.rayTtlSecondsAfterFinished!
        }
        if self.rayVersion != nil {
            map["rayVersion"] = self.rayVersion!
        }
        if self.rayVolumeIds != nil {
            map["rayVolumeIds"] = self.rayVolumeIds!
        }
        if self.rayWorkerSpec != nil {
            var tmp : [Any] = []
            for k in self.rayWorkerSpec! {
                tmp.append(k.toMap())
            }
            map["rayWorkerSpec"] = tmp
        }
        if self.rayWorkingDir != nil {
            map["rayWorkingDir"] = self.rayWorkingDir!
        }
        if self.sessionClusterId != nil {
            map["sessionClusterId"] = self.sessionClusterId!
        }
        if self.sparkArgs != nil {
            map["sparkArgs"] = self.sparkArgs!
        }
        if self.sparkConf != nil {
            var tmp : [Any] = []
            for k in self.sparkConf! {
                tmp.append(k.toMap())
            }
            map["sparkConf"] = tmp
        }
        if self.sparkDriverCores != nil {
            map["sparkDriverCores"] = self.sparkDriverCores!
        }
        if self.sparkDriverMemory != nil {
            map["sparkDriverMemory"] = self.sparkDriverMemory!
        }
        if self.sparkEntrypoint != nil {
            map["sparkEntrypoint"] = self.sparkEntrypoint!
        }
        if self.sparkExecutorCores != nil {
            map["sparkExecutorCores"] = self.sparkExecutorCores!
        }
        if self.sparkExecutorMemory != nil {
            map["sparkExecutorMemory"] = self.sparkExecutorMemory!
        }
        if self.sparkLogLevel != nil {
            map["sparkLogLevel"] = self.sparkLogLevel!
        }
        if self.sparkLogPath != nil {
            map["sparkLogPath"] = self.sparkLogPath!
        }
        if self.sparkSubmitClause != nil {
            map["sparkSubmitClause"] = self.sparkSubmitClause!
        }
        if self.sparkVersion != nil {
            map["sparkVersion"] = self.sparkVersion!
        }
        if self.tags != nil {
            map["tags"] = self.tags!
        }
        if self.timeout != nil {
            map["timeout"] = self.timeout!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["archives"] as? [String] {
            self.archives = value
        }
        if let value = dict["artifactUrl"] as? String {
            self.artifactUrl = value
        }
        if let value = dict["bizId"] as? String {
            self.bizId = value
        }
        if let value = dict["categoryBizId"] as? String {
            self.categoryBizId = value
        }
        if let value = dict["content"] as? String {
            self.content = value
        }
        if let value = dict["creator"] as? Int64 {
            self.creator = value
        }
        if let value = dict["credential"] as? [String: Any?] {
            var model = Task.Credential()
            model.fromMap(value)
            self.credential = model
        }
        if let value = dict["defaultCatalogId"] as? String {
            self.defaultCatalogId = value
        }
        if let value = dict["defaultDatabase"] as? String {
            self.defaultDatabase = value
        }
        if let value = dict["defaultResourceQueueId"] as? String {
            self.defaultResourceQueueId = value
        }
        if let value = dict["defaultSqlComputeId"] as? String {
            self.defaultSqlComputeId = value
        }
        if let value = dict["deploymentId"] as? String {
            self.deploymentId = value
        }
        if let value = dict["environmentId"] as? String {
            self.environmentId = value
        }
        if let value = dict["extraArtifactIds"] as? [String] {
            self.extraArtifactIds = value
        }
        if let value = dict["extraSparkSubmitParams"] as? String {
            self.extraSparkSubmitParams = value
        }
        if let value = dict["files"] as? [String] {
            self.files = value
        }
        if let value = dict["fusion"] as? Bool {
            self.fusion = value
        }
        if let value = dict["gmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["gmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["hasChanged"] as? Bool {
            self.hasChanged = value
        }
        if let value = dict["hasCommited"] as? Bool {
            self.hasCommited = value
        }
        if let value = dict["isStreaming"] as? Bool {
            self.isStreaming = value
        }
        if let value = dict["jars"] as? [String] {
            self.jars = value
        }
        if let value = dict["kernelId"] as? String {
            self.kernelId = value
        }
        if let value = dict["lastRunResourceQueueId"] as? String {
            self.lastRunResourceQueueId = value
        }
        if let value = dict["modifier"] as? Int64 {
            self.modifier = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["params"] as? [String: String] {
            self.params = value
        }
        if let value = dict["pyFiles"] as? [String] {
            self.pyFiles = value
        }
        if let value = dict["rayActiveDeadlineSeconds"] as? Int64 {
            self.rayActiveDeadlineSeconds = value
        }
        if let value = dict["rayBackoffLimit"] as? Int32 {
            self.rayBackoffLimit = value
        }
        if let value = dict["rayEntrypoint"] as? String {
            self.rayEntrypoint = value
        }
        if let value = dict["rayEntrypointMemory"] as? String {
            self.rayEntrypointMemory = value
        }
        if let value = dict["rayEntrypointNumCpus"] as? String {
            self.rayEntrypointNumCpus = value
        }
        if let value = dict["rayEntrypointNumGpus"] as? String {
            self.rayEntrypointNumGpus = value
        }
        if let value = dict["rayEntrypointResources"] as? String {
            self.rayEntrypointResources = value
        }
        if let value = dict["rayExtraParam"] as? String {
            self.rayExtraParam = value
        }
        if let value = dict["rayHeadSpec"] as? [String: Any?] {
            var model = Task.RayHeadSpec()
            model.fromMap(value)
            self.rayHeadSpec = model
        }
        if let value = dict["rayMetadataJson"] as? String {
            self.rayMetadataJson = value
        }
        if let value = dict["rayNetworkServiceName"] as? String {
            self.rayNetworkServiceName = value
        }
        if let value = dict["rayRuntimeEnvJson"] as? String {
            self.rayRuntimeEnvJson = value
        }
        if let value = dict["rayShutdownAfterJobFinishes"] as? Bool {
            self.rayShutdownAfterJobFinishes = value
        }
        if let value = dict["raySubmissionMode"] as? String {
            self.raySubmissionMode = value
        }
        if let value = dict["rayTtlSecondsAfterFinished"] as? Int64 {
            self.rayTtlSecondsAfterFinished = value
        }
        if let value = dict["rayVersion"] as? String {
            self.rayVersion = value
        }
        if let value = dict["rayVolumeIds"] as? [String] {
            self.rayVolumeIds = value
        }
        if let value = dict["rayWorkerSpec"] as? [Any?] {
            var tmp : [Task.RayWorkerSpec] = []
            for v in value {
                if v != nil {
                    var model = Task.RayWorkerSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rayWorkerSpec = tmp
        }
        if let value = dict["rayWorkingDir"] as? String {
            self.rayWorkingDir = value
        }
        if let value = dict["sessionClusterId"] as? String {
            self.sessionClusterId = value
        }
        if let value = dict["sparkArgs"] as? String {
            self.sparkArgs = value
        }
        if let value = dict["sparkConf"] as? [Any?] {
            var tmp : [SparkConf] = []
            for v in value {
                if v != nil {
                    var model = SparkConf()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.sparkConf = tmp
        }
        if let value = dict["sparkDriverCores"] as? Int32 {
            self.sparkDriverCores = value
        }
        if let value = dict["sparkDriverMemory"] as? Int64 {
            self.sparkDriverMemory = value
        }
        if let value = dict["sparkEntrypoint"] as? String {
            self.sparkEntrypoint = value
        }
        if let value = dict["sparkExecutorCores"] as? Int32 {
            self.sparkExecutorCores = value
        }
        if let value = dict["sparkExecutorMemory"] as? Int64 {
            self.sparkExecutorMemory = value
        }
        if let value = dict["sparkLogLevel"] as? String {
            self.sparkLogLevel = value
        }
        if let value = dict["sparkLogPath"] as? String {
            self.sparkLogPath = value
        }
        if let value = dict["sparkSubmitClause"] as? String {
            self.sparkSubmitClause = value
        }
        if let value = dict["sparkVersion"] as? String {
            self.sparkVersion = value
        }
        if let value = dict["tags"] as? [String: String] {
            self.tags = value
        }
        if let value = dict["timeout"] as? Int32 {
            self.timeout = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class TaskInstance : Tea.TeaModel {
    public var bizId: String?

    public var creator: Int64?

    public var fenixRunId: String?

    public var gmtCreated: String?

    public var taskBizId: String?

    public var taskInfo: Task?

    public var taskStatus: String?

    public var workspaceBizId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.taskInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["bizId"] = self.bizId!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.fenixRunId != nil {
            map["fenixRunId"] = self.fenixRunId!
        }
        if self.gmtCreated != nil {
            map["gmtCreated"] = self.gmtCreated!
        }
        if self.taskBizId != nil {
            map["taskBizId"] = self.taskBizId!
        }
        if self.taskInfo != nil {
            map["taskInfo"] = self.taskInfo?.toMap()
        }
        if self.taskStatus != nil {
            map["taskStatus"] = self.taskStatus!
        }
        if self.workspaceBizId != nil {
            map["workspaceBizId"] = self.workspaceBizId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bizId"] as? String {
            self.bizId = value
        }
        if let value = dict["creator"] as? Int64 {
            self.creator = value
        }
        if let value = dict["fenixRunId"] as? String {
            self.fenixRunId = value
        }
        if let value = dict["gmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["taskBizId"] as? String {
            self.taskBizId = value
        }
        if let value = dict["taskInfo"] as? [String: Any?] {
            var model = Task()
            model.fromMap(value)
            self.taskInfo = model
        }
        if let value = dict["taskStatus"] as? String {
            self.taskStatus = value
        }
        if let value = dict["workspaceBizId"] as? String {
            self.workspaceBizId = value
        }
    }
}

public class TaskSnapshot : Tea.TeaModel {
    public var bizId: String?

    public var commiter: Int64?

    public var gmtCreated: String?

    public var item: Task?

    public var message: String?

    public var taskBizId: String?

    public var version: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.item?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["bizId"] = self.bizId!
        }
        if self.commiter != nil {
            map["commiter"] = self.commiter!
        }
        if self.gmtCreated != nil {
            map["gmtCreated"] = self.gmtCreated!
        }
        if self.item != nil {
            map["item"] = self.item?.toMap()
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.taskBizId != nil {
            map["taskBizId"] = self.taskBizId!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bizId"] as? String {
            self.bizId = value
        }
        if let value = dict["commiter"] as? Int64 {
            self.commiter = value
        }
        if let value = dict["gmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["item"] as? [String: Any?] {
            var model = Task()
            model.fromMap(value)
            self.item = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["taskBizId"] as? String {
            self.taskBizId = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class Template : Tea.TeaModel {
    public var bizId: String?

    public var creator: Int64?

    public var displaySparkVersion: String?

    public var fusion: Bool?

    public var gmtCreated: String?

    public var gmtModified: String?

    public var isDefault: Bool?

    public var modifier: Int64?

    public var name: String?

    public var sparkConf: [SparkConf]?

    public var sparkDriverCores: Int32?

    public var sparkDriverMemory: Int64?

    public var sparkExecutorCores: Int32?

    public var sparkExecutorMemory: Int64?

    public var sparkLogLevel: String?

    public var sparkLogPath: String?

    public var sparkVersion: String?

    public var templateType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["bizId"] = self.bizId!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.displaySparkVersion != nil {
            map["displaySparkVersion"] = self.displaySparkVersion!
        }
        if self.fusion != nil {
            map["fusion"] = self.fusion!
        }
        if self.gmtCreated != nil {
            map["gmtCreated"] = self.gmtCreated!
        }
        if self.gmtModified != nil {
            map["gmtModified"] = self.gmtModified!
        }
        if self.isDefault != nil {
            map["isDefault"] = self.isDefault!
        }
        if self.modifier != nil {
            map["modifier"] = self.modifier!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.sparkConf != nil {
            var tmp : [Any] = []
            for k in self.sparkConf! {
                tmp.append(k.toMap())
            }
            map["sparkConf"] = tmp
        }
        if self.sparkDriverCores != nil {
            map["sparkDriverCores"] = self.sparkDriverCores!
        }
        if self.sparkDriverMemory != nil {
            map["sparkDriverMemory"] = self.sparkDriverMemory!
        }
        if self.sparkExecutorCores != nil {
            map["sparkExecutorCores"] = self.sparkExecutorCores!
        }
        if self.sparkExecutorMemory != nil {
            map["sparkExecutorMemory"] = self.sparkExecutorMemory!
        }
        if self.sparkLogLevel != nil {
            map["sparkLogLevel"] = self.sparkLogLevel!
        }
        if self.sparkLogPath != nil {
            map["sparkLogPath"] = self.sparkLogPath!
        }
        if self.sparkVersion != nil {
            map["sparkVersion"] = self.sparkVersion!
        }
        if self.templateType != nil {
            map["templateType"] = self.templateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bizId"] as? String {
            self.bizId = value
        }
        if let value = dict["creator"] as? Int64 {
            self.creator = value
        }
        if let value = dict["displaySparkVersion"] as? String {
            self.displaySparkVersion = value
        }
        if let value = dict["fusion"] as? Bool {
            self.fusion = value
        }
        if let value = dict["gmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["gmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["isDefault"] as? Bool {
            self.isDefault = value
        }
        if let value = dict["modifier"] as? Int64 {
            self.modifier = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["sparkConf"] as? [Any?] {
            var tmp : [SparkConf] = []
            for v in value {
                if v != nil {
                    var model = SparkConf()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.sparkConf = tmp
        }
        if let value = dict["sparkDriverCores"] as? Int32 {
            self.sparkDriverCores = value
        }
        if let value = dict["sparkDriverMemory"] as? Int64 {
            self.sparkDriverMemory = value
        }
        if let value = dict["sparkExecutorCores"] as? Int32 {
            self.sparkExecutorCores = value
        }
        if let value = dict["sparkExecutorMemory"] as? Int64 {
            self.sparkExecutorMemory = value
        }
        if let value = dict["sparkLogLevel"] as? String {
            self.sparkLogLevel = value
        }
        if let value = dict["sparkLogPath"] as? String {
            self.sparkLogPath = value
        }
        if let value = dict["sparkVersion"] as? String {
            self.sparkVersion = value
        }
        if let value = dict["templateType"] as? String {
            self.templateType = value
        }
    }
}

public class TimeRange : Tea.TeaModel {
    public var endTime: Int64?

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
            map["endTime"] = self.endTime!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
    }
}

public class ActivateAICenterRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ActivateAICenterResponseBody : Tea.TeaModel {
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

public class ActivateAICenterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ActivateAICenterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ActivateAICenterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class AddMembersRequest : Tea.TeaModel {
    public var memberArns: [String]?

    public var workspaceId: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.memberArns != nil {
            map["memberArns"] = self.memberArns!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["memberArns"] as? [String] {
            self.memberArns = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class AddMembersResponseBody : Tea.TeaModel {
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

public class AddMembersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AddMembersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AddMembersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelJobRunRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CancelJobRunResponseBody : Tea.TeaModel {
    public var jobRunId: String?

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
        if self.jobRunId != nil {
            map["jobRunId"] = self.jobRunId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["jobRunId"] as? String {
            self.jobRunId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CancelJobRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelJobRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelJobRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelKyuubiSparkApplicationRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CancelKyuubiSparkApplicationResponseBody : Tea.TeaModel {
    public class Body : Tea.TeaModel {
        public var applicationId: String?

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
            if self.applicationId != nil {
                map["applicationId"] = self.applicationId!
            }
            if self.success != nil {
                map["success"] = self.success!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["applicationId"] as? String {
                self.applicationId = value
            }
            if let value = dict["success"] as? Bool {
                self.success = value
            }
        }
    }
    public var body: CancelKyuubiSparkApplicationResponseBody.Body?

    public var requestId: String?

    public override init() {
        super.init()
    }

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
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelKyuubiSparkApplicationResponseBody.Body()
            model.fromMap(value)
            self.body = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CancelKyuubiSparkApplicationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelKyuubiSparkApplicationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelKyuubiSparkApplicationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelRayJobRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class CancelRayJobResponseBody : Tea.TeaModel {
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
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class CancelRayJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelRayJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelRayJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ChangeResourceGroupRequest : Tea.TeaModel {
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
            map["regionId"] = self.regionId!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.resourceId != nil {
            map["resourceId"] = self.resourceId!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["resourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
    }
}

public class ChangeResourceGroupResponseBody : Tea.TeaModel {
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

public class ChangeResourceGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ChangeResourceGroupResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ChangeResourceGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateKyuubiServiceRequest : Tea.TeaModel {
    public var computeInstance: String?

    public var kyuubiConfigs: String?

    public var kyuubiReleaseVersion: String?

    public var name: String?

    public var publicEndpointEnabled: Bool?

    public var queue: String?

    public var releaseVersion: String?

    public var replica: Int32?

    public var sparkConfigs: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.computeInstance != nil {
            map["computeInstance"] = self.computeInstance!
        }
        if self.kyuubiConfigs != nil {
            map["kyuubiConfigs"] = self.kyuubiConfigs!
        }
        if self.kyuubiReleaseVersion != nil {
            map["kyuubiReleaseVersion"] = self.kyuubiReleaseVersion!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.publicEndpointEnabled != nil {
            map["publicEndpointEnabled"] = self.publicEndpointEnabled!
        }
        if self.queue != nil {
            map["queue"] = self.queue!
        }
        if self.releaseVersion != nil {
            map["releaseVersion"] = self.releaseVersion!
        }
        if self.replica != nil {
            map["replica"] = self.replica!
        }
        if self.sparkConfigs != nil {
            map["sparkConfigs"] = self.sparkConfigs!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["computeInstance"] as? String {
            self.computeInstance = value
        }
        if let value = dict["kyuubiConfigs"] as? String {
            self.kyuubiConfigs = value
        }
        if let value = dict["kyuubiReleaseVersion"] as? String {
            self.kyuubiReleaseVersion = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["publicEndpointEnabled"] as? Bool {
            self.publicEndpointEnabled = value
        }
        if let value = dict["queue"] as? String {
            self.queue = value
        }
        if let value = dict["releaseVersion"] as? String {
            self.releaseVersion = value
        }
        if let value = dict["replica"] as? Int32 {
            self.replica = value
        }
        if let value = dict["sparkConfigs"] as? String {
            self.sparkConfigs = value
        }
    }
}

public class CreateKyuubiServiceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var kyuubiServiceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.kyuubiServiceId != nil {
                map["kyuubiServiceId"] = self.kyuubiServiceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["kyuubiServiceId"] as? String {
                self.kyuubiServiceId = value
            }
        }
    }
    public var data: CreateKyuubiServiceResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateKyuubiServiceResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateKyuubiServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateKyuubiServiceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateKyuubiServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateKyuubiTokenRequest : Tea.TeaModel {
    public class AutoExpireConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public var expireDays: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.expireDays != nil {
                map["expireDays"] = self.expireDays!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["expireDays"] as? Int32 {
                self.expireDays = value
            }
        }
    }
    public var autoExpireConfiguration: CreateKyuubiTokenRequest.AutoExpireConfiguration?

    public var memberArns: [String]?

    public var name: String?

    public var sparkRole: [String]?

    public var token: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.autoExpireConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoExpireConfiguration != nil {
            map["autoExpireConfiguration"] = self.autoExpireConfiguration?.toMap()
        }
        if self.memberArns != nil {
            map["memberArns"] = self.memberArns!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.sparkRole != nil {
            map["sparkRole"] = self.sparkRole!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["autoExpireConfiguration"] as? [String: Any?] {
            var model = CreateKyuubiTokenRequest.AutoExpireConfiguration()
            model.fromMap(value)
            self.autoExpireConfiguration = model
        }
        if let value = dict["memberArns"] as? [String] {
            self.memberArns = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["sparkRole"] as? [String] {
            self.sparkRole = value
        }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateKyuubiTokenResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var tokenId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.tokenId != nil {
                map["tokenId"] = self.tokenId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tokenId"] as? String {
                self.tokenId = value
            }
        }
    }
    public var data: CreateKyuubiTokenResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateKyuubiTokenResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateKyuubiTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateKyuubiTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateKyuubiTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateLivyComputeRequest : Tea.TeaModel {
    public class AutoStartConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
        }
    }
    public class AutoStopConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public var idleTimeoutMinutes: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.idleTimeoutMinutes != nil {
                map["idleTimeoutMinutes"] = self.idleTimeoutMinutes!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["idleTimeoutMinutes"] as? Int64 {
                self.idleTimeoutMinutes = value
            }
        }
    }
    public var authType: String?

    public var autoStartConfiguration: CreateLivyComputeRequest.AutoStartConfiguration?

    public var autoStopConfiguration: CreateLivyComputeRequest.AutoStopConfiguration?

    public var cpuLimit: String?

    public var displayReleaseVersion: String?

    public var enablePublic: Bool?

    public var environmentId: String?

    public var fusion: Bool?

    public var livyReleaseVersion: String?

    public var livyServerConf: String?

    public var livyVersion: String?

    public var memoryLimit: String?

    public var name: String?

    public var networkName: String?

    public var queueName: String?

    public var releaseVersion: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.autoStartConfiguration?.validate()
        try self.autoStopConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authType != nil {
            map["authType"] = self.authType!
        }
        if self.autoStartConfiguration != nil {
            map["autoStartConfiguration"] = self.autoStartConfiguration?.toMap()
        }
        if self.autoStopConfiguration != nil {
            map["autoStopConfiguration"] = self.autoStopConfiguration?.toMap()
        }
        if self.cpuLimit != nil {
            map["cpuLimit"] = self.cpuLimit!
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.enablePublic != nil {
            map["enablePublic"] = self.enablePublic!
        }
        if self.environmentId != nil {
            map["environmentId"] = self.environmentId!
        }
        if self.fusion != nil {
            map["fusion"] = self.fusion!
        }
        if self.livyReleaseVersion != nil {
            map["livyReleaseVersion"] = self.livyReleaseVersion!
        }
        if self.livyServerConf != nil {
            map["livyServerConf"] = self.livyServerConf!
        }
        if self.livyVersion != nil {
            map["livyVersion"] = self.livyVersion!
        }
        if self.memoryLimit != nil {
            map["memoryLimit"] = self.memoryLimit!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.networkName != nil {
            map["networkName"] = self.networkName!
        }
        if self.queueName != nil {
            map["queueName"] = self.queueName!
        }
        if self.releaseVersion != nil {
            map["releaseVersion"] = self.releaseVersion!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authType"] as? String {
            self.authType = value
        }
        if let value = dict["autoStartConfiguration"] as? [String: Any?] {
            var model = CreateLivyComputeRequest.AutoStartConfiguration()
            model.fromMap(value)
            self.autoStartConfiguration = model
        }
        if let value = dict["autoStopConfiguration"] as? [String: Any?] {
            var model = CreateLivyComputeRequest.AutoStopConfiguration()
            model.fromMap(value)
            self.autoStopConfiguration = model
        }
        if let value = dict["cpuLimit"] as? String {
            self.cpuLimit = value
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["enablePublic"] as? Bool {
            self.enablePublic = value
        }
        if let value = dict["environmentId"] as? String {
            self.environmentId = value
        }
        if let value = dict["fusion"] as? Bool {
            self.fusion = value
        }
        if let value = dict["livyReleaseVersion"] as? String {
            self.livyReleaseVersion = value
        }
        if let value = dict["livyServerConf"] as? String {
            self.livyServerConf = value
        }
        if let value = dict["livyVersion"] as? String {
            self.livyVersion = value
        }
        if let value = dict["memoryLimit"] as? String {
            self.memoryLimit = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["networkName"] as? String {
            self.networkName = value
        }
        if let value = dict["queueName"] as? String {
            self.queueName = value
        }
        if let value = dict["releaseVersion"] as? String {
            self.releaseVersion = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateLivyComputeResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var livyComputeId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.livyComputeId != nil {
                map["livyComputeId"] = self.livyComputeId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["livyComputeId"] as? String {
                self.livyComputeId = value
            }
        }
    }
    public var code: String?

    public var data: CreateLivyComputeResponseBody.Data?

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateLivyComputeResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateLivyComputeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateLivyComputeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateLivyComputeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateLivyComputeTokenRequest : Tea.TeaModel {
    public class AutoExpireConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public var expireDays: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.expireDays != nil {
                map["expireDays"] = self.expireDays!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["expireDays"] as? Int32 {
                self.expireDays = value
            }
        }
    }
    public var autoExpireConfiguration: CreateLivyComputeTokenRequest.AutoExpireConfiguration?

    public var name: String?

    public var token: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.autoExpireConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoExpireConfiguration != nil {
            map["autoExpireConfiguration"] = self.autoExpireConfiguration?.toMap()
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["autoExpireConfiguration"] as? [String: Any?] {
            var model = CreateLivyComputeTokenRequest.AutoExpireConfiguration()
            model.fromMap(value)
            self.autoExpireConfiguration = model
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateLivyComputeTokenResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var tokenId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.tokenId != nil {
                map["tokenId"] = self.tokenId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tokenId"] as? String {
                self.tokenId = value
            }
        }
    }
    public var code: String?

    public var data: CreateLivyComputeTokenResponseBody.Data?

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateLivyComputeTokenResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateLivyComputeTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateLivyComputeTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateLivyComputeTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateNetworkServiceRequest : Tea.TeaModel {
    public var clientToken: String?

    public var name: String?

    public var securityGroupId: String?

    public var type: String?

    public var vpcId: String?

    public var vswitchIds: [String]?

    public var regionId: String?

    public override init() {
        super.init()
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
            map["clientToken"] = self.clientToken!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.securityGroupId != nil {
            map["securityGroupId"] = self.securityGroupId!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        if self.vswitchIds != nil {
            map["vswitchIds"] = self.vswitchIds!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["securityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
        if let value = dict["vswitchIds"] as? [String] {
            self.vswitchIds = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateNetworkServiceResponseBody : Tea.TeaModel {
    public var operationId: String?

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
        if self.operationId != nil {
            map["operationId"] = self.operationId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["operationId"] as? String {
            self.operationId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateNetworkServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateNetworkServiceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateNetworkServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateProcessDefinitionWithScheduleRequest : Tea.TeaModel {
    public class GlobalParams : Tea.TeaModel {
        public var direct: String?

        public var prop: String?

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
            if self.direct != nil {
                map["direct"] = self.direct!
            }
            if self.prop != nil {
                map["prop"] = self.prop!
            }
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
            if let value = dict["direct"] as? String {
                self.direct = value
            }
            if let value = dict["prop"] as? String {
                self.prop = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["value"] as? String {
                self.value = value
            }
        }
    }
    public class Schedule : Tea.TeaModel {
        public var crontab: String?

        public var endTime: String?

        public var startTime: String?

        public var timezoneId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.crontab != nil {
                map["crontab"] = self.crontab!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.timezoneId != nil {
                map["timezoneId"] = self.timezoneId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["crontab"] as? String {
                self.crontab = value
            }
            if let value = dict["endTime"] as? String {
                self.endTime = value
            }
            if let value = dict["startTime"] as? String {
                self.startTime = value
            }
            if let value = dict["timezoneId"] as? String {
                self.timezoneId = value
            }
        }
    }
    public class TaskDefinitionJson : Tea.TeaModel {
        public class TaskParams : Tea.TeaModel {
            public class LocalParams : Tea.TeaModel {
                public var direct: String?

                public var prop: String?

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
                    if self.direct != nil {
                        map["direct"] = self.direct!
                    }
                    if self.prop != nil {
                        map["prop"] = self.prop!
                    }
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
                    if let value = dict["direct"] as? String {
                        self.direct = value
                    }
                    if let value = dict["prop"] as? String {
                        self.prop = value
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                    if let value = dict["value"] as? String {
                        self.value = value
                    }
                }
            }
            public class SparkConf : Tea.TeaModel {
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
            public var displaySparkVersion: String?

            public var environmentId: String?

            public var fusion: Bool?

            public var localParams: [CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.LocalParams]?

            public var resourceQueueId: String?

            public var sparkConf: [CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.SparkConf]?

            public var sparkDriverCores: Int32?

            public var sparkDriverMemory: Int64?

            public var sparkExecutorCores: Int32?

            public var sparkExecutorMemory: Int64?

            public var sparkLogLevel: String?

            public var sparkLogPath: String?

            public var sparkVersion: String?

            public var taskBizId: String?

            public var type: String?

            public var workspaceBizId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.displaySparkVersion != nil {
                    map["displaySparkVersion"] = self.displaySparkVersion!
                }
                if self.environmentId != nil {
                    map["environmentId"] = self.environmentId!
                }
                if self.fusion != nil {
                    map["fusion"] = self.fusion!
                }
                if self.localParams != nil {
                    var tmp : [Any] = []
                    for k in self.localParams! {
                        tmp.append(k.toMap())
                    }
                    map["localParams"] = tmp
                }
                if self.resourceQueueId != nil {
                    map["resourceQueueId"] = self.resourceQueueId!
                }
                if self.sparkConf != nil {
                    var tmp : [Any] = []
                    for k in self.sparkConf! {
                        tmp.append(k.toMap())
                    }
                    map["sparkConf"] = tmp
                }
                if self.sparkDriverCores != nil {
                    map["sparkDriverCores"] = self.sparkDriverCores!
                }
                if self.sparkDriverMemory != nil {
                    map["sparkDriverMemory"] = self.sparkDriverMemory!
                }
                if self.sparkExecutorCores != nil {
                    map["sparkExecutorCores"] = self.sparkExecutorCores!
                }
                if self.sparkExecutorMemory != nil {
                    map["sparkExecutorMemory"] = self.sparkExecutorMemory!
                }
                if self.sparkLogLevel != nil {
                    map["sparkLogLevel"] = self.sparkLogLevel!
                }
                if self.sparkLogPath != nil {
                    map["sparkLogPath"] = self.sparkLogPath!
                }
                if self.sparkVersion != nil {
                    map["sparkVersion"] = self.sparkVersion!
                }
                if self.taskBizId != nil {
                    map["taskBizId"] = self.taskBizId!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                if self.workspaceBizId != nil {
                    map["workspaceBizId"] = self.workspaceBizId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["displaySparkVersion"] as? String {
                    self.displaySparkVersion = value
                }
                if let value = dict["environmentId"] as? String {
                    self.environmentId = value
                }
                if let value = dict["fusion"] as? Bool {
                    self.fusion = value
                }
                if let value = dict["localParams"] as? [Any?] {
                    var tmp : [CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.LocalParams] = []
                    for v in value {
                        if v != nil {
                            var model = CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.LocalParams()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.localParams = tmp
                }
                if let value = dict["resourceQueueId"] as? String {
                    self.resourceQueueId = value
                }
                if let value = dict["sparkConf"] as? [Any?] {
                    var tmp : [CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.SparkConf] = []
                    for v in value {
                        if v != nil {
                            var model = CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.SparkConf()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.sparkConf = tmp
                }
                if let value = dict["sparkDriverCores"] as? Int32 {
                    self.sparkDriverCores = value
                }
                if let value = dict["sparkDriverMemory"] as? Int64 {
                    self.sparkDriverMemory = value
                }
                if let value = dict["sparkExecutorCores"] as? Int32 {
                    self.sparkExecutorCores = value
                }
                if let value = dict["sparkExecutorMemory"] as? Int64 {
                    self.sparkExecutorMemory = value
                }
                if let value = dict["sparkLogLevel"] as? String {
                    self.sparkLogLevel = value
                }
                if let value = dict["sparkLogPath"] as? String {
                    self.sparkLogPath = value
                }
                if let value = dict["sparkVersion"] as? String {
                    self.sparkVersion = value
                }
                if let value = dict["taskBizId"] as? String {
                    self.taskBizId = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
                if let value = dict["workspaceBizId"] as? String {
                    self.workspaceBizId = value
                }
            }
        }
        public var alertEmailAddress: String?

        public var code: Int64?

        public var description_: String?

        public var failAlertEnable: Bool?

        public var failRetryTimes: Int32?

        public var name: String?

        public var startAlertEnable: Bool?

        public var tags: [String: String]?

        public var taskParams: CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams?

        public var taskType: String?

        public var timeout: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.taskParams?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.alertEmailAddress != nil {
                map["alertEmailAddress"] = self.alertEmailAddress!
            }
            if self.code != nil {
                map["code"] = self.code!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.failAlertEnable != nil {
                map["failAlertEnable"] = self.failAlertEnable!
            }
            if self.failRetryTimes != nil {
                map["failRetryTimes"] = self.failRetryTimes!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.startAlertEnable != nil {
                map["startAlertEnable"] = self.startAlertEnable!
            }
            if self.tags != nil {
                map["tags"] = self.tags!
            }
            if self.taskParams != nil {
                map["taskParams"] = self.taskParams?.toMap()
            }
            if self.taskType != nil {
                map["taskType"] = self.taskType!
            }
            if self.timeout != nil {
                map["timeout"] = self.timeout!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["alertEmailAddress"] as? String {
                self.alertEmailAddress = value
            }
            if let value = dict["code"] as? Int64 {
                self.code = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["failAlertEnable"] as? Bool {
                self.failAlertEnable = value
            }
            if let value = dict["failRetryTimes"] as? Int32 {
                self.failRetryTimes = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["startAlertEnable"] as? Bool {
                self.startAlertEnable = value
            }
            if let value = dict["tags"] as? [String: String] {
                self.tags = value
            }
            if let value = dict["taskParams"] as? [String: Any?] {
                var model = CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams()
                model.fromMap(value)
                self.taskParams = model
            }
            if let value = dict["taskType"] as? String {
                self.taskType = value
            }
            if let value = dict["timeout"] as? Int32 {
                self.timeout = value
            }
        }
    }
    public class TaskRelationJson : Tea.TeaModel {
        public var name: String?

        public var postTaskCode: Int64?

        public var postTaskVersion: Int32?

        public var preTaskCode: Int64?

        public var preTaskVersion: Int32?

        public override init() {
            super.init()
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
            if self.postTaskCode != nil {
                map["postTaskCode"] = self.postTaskCode!
            }
            if self.postTaskVersion != nil {
                map["postTaskVersion"] = self.postTaskVersion!
            }
            if self.preTaskCode != nil {
                map["preTaskCode"] = self.preTaskCode!
            }
            if self.preTaskVersion != nil {
                map["preTaskVersion"] = self.preTaskVersion!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["postTaskCode"] as? Int64 {
                self.postTaskCode = value
            }
            if let value = dict["postTaskVersion"] as? Int32 {
                self.postTaskVersion = value
            }
            if let value = dict["preTaskCode"] as? Int64 {
                self.preTaskCode = value
            }
            if let value = dict["preTaskVersion"] as? Int32 {
                self.preTaskVersion = value
            }
        }
    }
    public var alertEmailAddress: String?

    public var description_: String?

    public var executionType: String?

    public var globalParams: [CreateProcessDefinitionWithScheduleRequest.GlobalParams]?

    public var name: String?

    public var productNamespace: String?

    public var publish: Bool?

    public var regionId: String?

    public var resourceQueue: String?

    public var retryTimes: Int32?

    public var runAs: String?

    public var schedule: CreateProcessDefinitionWithScheduleRequest.Schedule?

    public var tags: [String: String]?

    public var taskDefinitionJson: [CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson]?

    public var taskParallelism: Int32?

    public var taskRelationJson: [CreateProcessDefinitionWithScheduleRequest.TaskRelationJson]?

    public var timeout: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.schedule?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.alertEmailAddress != nil {
            map["alertEmailAddress"] = self.alertEmailAddress!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.executionType != nil {
            map["executionType"] = self.executionType!
        }
        if self.globalParams != nil {
            var tmp : [Any] = []
            for k in self.globalParams! {
                tmp.append(k.toMap())
            }
            map["globalParams"] = tmp
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.productNamespace != nil {
            map["productNamespace"] = self.productNamespace!
        }
        if self.publish != nil {
            map["publish"] = self.publish!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceQueue != nil {
            map["resourceQueue"] = self.resourceQueue!
        }
        if self.retryTimes != nil {
            map["retryTimes"] = self.retryTimes!
        }
        if self.runAs != nil {
            map["runAs"] = self.runAs!
        }
        if self.schedule != nil {
            map["schedule"] = self.schedule?.toMap()
        }
        if self.tags != nil {
            map["tags"] = self.tags!
        }
        if self.taskDefinitionJson != nil {
            var tmp : [Any] = []
            for k in self.taskDefinitionJson! {
                tmp.append(k.toMap())
            }
            map["taskDefinitionJson"] = tmp
        }
        if self.taskParallelism != nil {
            map["taskParallelism"] = self.taskParallelism!
        }
        if self.taskRelationJson != nil {
            var tmp : [Any] = []
            for k in self.taskRelationJson! {
                tmp.append(k.toMap())
            }
            map["taskRelationJson"] = tmp
        }
        if self.timeout != nil {
            map["timeout"] = self.timeout!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["alertEmailAddress"] as? String {
            self.alertEmailAddress = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["executionType"] as? String {
            self.executionType = value
        }
        if let value = dict["globalParams"] as? [Any?] {
            var tmp : [CreateProcessDefinitionWithScheduleRequest.GlobalParams] = []
            for v in value {
                if v != nil {
                    var model = CreateProcessDefinitionWithScheduleRequest.GlobalParams()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.globalParams = tmp
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["productNamespace"] as? String {
            self.productNamespace = value
        }
        if let value = dict["publish"] as? Bool {
            self.publish = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceQueue"] as? String {
            self.resourceQueue = value
        }
        if let value = dict["retryTimes"] as? Int32 {
            self.retryTimes = value
        }
        if let value = dict["runAs"] as? String {
            self.runAs = value
        }
        if let value = dict["schedule"] as? [String: Any?] {
            var model = CreateProcessDefinitionWithScheduleRequest.Schedule()
            model.fromMap(value)
            self.schedule = model
        }
        if let value = dict["tags"] as? [String: String] {
            self.tags = value
        }
        if let value = dict["taskDefinitionJson"] as? [Any?] {
            var tmp : [CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson] = []
            for v in value {
                if v != nil {
                    var model = CreateProcessDefinitionWithScheduleRequest.TaskDefinitionJson()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.taskDefinitionJson = tmp
        }
        if let value = dict["taskParallelism"] as? Int32 {
            self.taskParallelism = value
        }
        if let value = dict["taskRelationJson"] as? [Any?] {
            var tmp : [CreateProcessDefinitionWithScheduleRequest.TaskRelationJson] = []
            for v in value {
                if v != nil {
                    var model = CreateProcessDefinitionWithScheduleRequest.TaskRelationJson()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.taskRelationJson = tmp
        }
        if let value = dict["timeout"] as? Int32 {
            self.timeout = value
        }
    }
}

public class CreateProcessDefinitionWithScheduleShrinkRequest : Tea.TeaModel {
    public var alertEmailAddress: String?

    public var description_: String?

    public var executionType: String?

    public var globalParamsShrink: String?

    public var name: String?

    public var productNamespace: String?

    public var publish: Bool?

    public var regionId: String?

    public var resourceQueue: String?

    public var retryTimes: Int32?

    public var runAs: String?

    public var scheduleShrink: String?

    public var tagsShrink: String?

    public var taskDefinitionJsonShrink: String?

    public var taskParallelism: Int32?

    public var taskRelationJsonShrink: String?

    public var timeout: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.alertEmailAddress != nil {
            map["alertEmailAddress"] = self.alertEmailAddress!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.executionType != nil {
            map["executionType"] = self.executionType!
        }
        if self.globalParamsShrink != nil {
            map["globalParams"] = self.globalParamsShrink!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.productNamespace != nil {
            map["productNamespace"] = self.productNamespace!
        }
        if self.publish != nil {
            map["publish"] = self.publish!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceQueue != nil {
            map["resourceQueue"] = self.resourceQueue!
        }
        if self.retryTimes != nil {
            map["retryTimes"] = self.retryTimes!
        }
        if self.runAs != nil {
            map["runAs"] = self.runAs!
        }
        if self.scheduleShrink != nil {
            map["schedule"] = self.scheduleShrink!
        }
        if self.tagsShrink != nil {
            map["tags"] = self.tagsShrink!
        }
        if self.taskDefinitionJsonShrink != nil {
            map["taskDefinitionJson"] = self.taskDefinitionJsonShrink!
        }
        if self.taskParallelism != nil {
            map["taskParallelism"] = self.taskParallelism!
        }
        if self.taskRelationJsonShrink != nil {
            map["taskRelationJson"] = self.taskRelationJsonShrink!
        }
        if self.timeout != nil {
            map["timeout"] = self.timeout!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["alertEmailAddress"] as? String {
            self.alertEmailAddress = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["executionType"] as? String {
            self.executionType = value
        }
        if let value = dict["globalParams"] as? String {
            self.globalParamsShrink = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["productNamespace"] as? String {
            self.productNamespace = value
        }
        if let value = dict["publish"] as? Bool {
            self.publish = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceQueue"] as? String {
            self.resourceQueue = value
        }
        if let value = dict["retryTimes"] as? Int32 {
            self.retryTimes = value
        }
        if let value = dict["runAs"] as? String {
            self.runAs = value
        }
        if let value = dict["schedule"] as? String {
            self.scheduleShrink = value
        }
        if let value = dict["tags"] as? String {
            self.tagsShrink = value
        }
        if let value = dict["taskDefinitionJson"] as? String {
            self.taskDefinitionJsonShrink = value
        }
        if let value = dict["taskParallelism"] as? Int32 {
            self.taskParallelism = value
        }
        if let value = dict["taskRelationJson"] as? String {
            self.taskRelationJsonShrink = value
        }
        if let value = dict["timeout"] as? Int32 {
            self.timeout = value
        }
    }
}

public class CreateProcessDefinitionWithScheduleResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var code: Int64?

        public var id: Int32?

        public override init() {
            super.init()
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
            if self.id != nil {
                map["id"] = self.id!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["code"] as? Int64 {
                self.code = value
            }
            if let value = dict["id"] as? Int32 {
                self.id = value
            }
        }
    }
    public var code: Int32?

    public var data: CreateProcessDefinitionWithScheduleResponseBody.Data?

    public var failed: String?

    public var httpStatusCode: Int32?

    public var msg: String?

    public var requestId: String?

    public var success: String?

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
        if self.failed != nil {
            map["failed"] = self.failed!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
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
        if let value = dict["code"] as? Int32 {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateProcessDefinitionWithScheduleResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["failed"] as? String {
            self.failed = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? String {
            self.success = value
        }
    }
}

public class CreateProcessDefinitionWithScheduleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateProcessDefinitionWithScheduleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateProcessDefinitionWithScheduleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateRayClusterRequest : Tea.TeaModel {
    public class HeadSpec : Tea.TeaModel {
        public class GftConfig : Tea.TeaModel {
            public var redisPassword: String?

            public var redisUrl: String?

            public var redisUsername: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.redisPassword != nil {
                    map["redisPassword"] = self.redisPassword!
                }
                if self.redisUrl != nil {
                    map["redisUrl"] = self.redisUrl!
                }
                if self.redisUsername != nil {
                    map["redisUsername"] = self.redisUsername!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["redisPassword"] as? String {
                    self.redisPassword = value
                }
                if let value = dict["redisUrl"] as? String {
                    self.redisUrl = value
                }
                if let value = dict["redisUsername"] as? String {
                    self.redisUsername = value
                }
            }
        }
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var enableAutoScaling: Bool?

        public var env: String?

        public var gftConfig: CreateRayClusterRequest.HeadSpec.GftConfig?

        public var gftEnabled: Bool?

        public var gpuDriverVersion: String?

        public var gpuSpec: String?

        public var idleTimeoutSeconds: Int32?

        public var memory: String?

        public var queueName: String?

        public var rayStartParams: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.gftConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.enableAutoScaling != nil {
                map["enableAutoScaling"] = self.enableAutoScaling!
            }
            if self.env != nil {
                map["env"] = self.env!
            }
            if self.gftConfig != nil {
                map["gftConfig"] = self.gftConfig?.toMap()
            }
            if self.gftEnabled != nil {
                map["gftEnabled"] = self.gftEnabled!
            }
            if self.gpuDriverVersion != nil {
                map["gpuDriverVersion"] = self.gpuDriverVersion!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.idleTimeoutSeconds != nil {
                map["idleTimeoutSeconds"] = self.idleTimeoutSeconds!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.rayStartParams != nil {
                map["rayStartParams"] = self.rayStartParams!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["enableAutoScaling"] as? Bool {
                self.enableAutoScaling = value
            }
            if let value = dict["env"] as? String {
                self.env = value
            }
            if let value = dict["gftConfig"] as? [String: Any?] {
                var model = CreateRayClusterRequest.HeadSpec.GftConfig()
                model.fromMap(value)
                self.gftConfig = model
            }
            if let value = dict["gftEnabled"] as? Bool {
                self.gftEnabled = value
            }
            if let value = dict["gpuDriverVersion"] as? String {
                self.gpuDriverVersion = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["idleTimeoutSeconds"] as? Int32 {
                self.idleTimeoutSeconds = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["rayStartParams"] as? String {
                self.rayStartParams = value
            }
        }
    }
    public class WorkerSpec : Tea.TeaModel {
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var env: String?

        public var gpuDriverVersion: String?

        public var gpuSpec: String?

        public var groupName: String?

        public var maxReplica: Int32?

        public var memory: String?

        public var minReplica: Int32?

        public var queueName: String?

        public var rayStartParams: String?

        public var replica: Int32?

        public var workerType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.env != nil {
                map["env"] = self.env!
            }
            if self.gpuDriverVersion != nil {
                map["gpuDriverVersion"] = self.gpuDriverVersion!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            if self.maxReplica != nil {
                map["maxReplica"] = self.maxReplica!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.minReplica != nil {
                map["minReplica"] = self.minReplica!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.rayStartParams != nil {
                map["rayStartParams"] = self.rayStartParams!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            if self.workerType != nil {
                map["workerType"] = self.workerType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["env"] as? String {
                self.env = value
            }
            if let value = dict["gpuDriverVersion"] as? String {
                self.gpuDriverVersion = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
            if let value = dict["maxReplica"] as? Int32 {
                self.maxReplica = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["minReplica"] as? Int32 {
                self.minReplica = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["rayStartParams"] as? String {
                self.rayStartParams = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
            if let value = dict["workerType"] as? String {
                self.workerType = value
            }
        }
    }
    public var description_: String?

    public var displayReleaseVersion: String?

    public var enableMetricsUpload: Bool?

    public var extraParam: String?

    public var headSpec: CreateRayClusterRequest.HeadSpec?

    public var name: String?

    public var networkServiceName: String?

    public var slsLogStore: String?

    public var slsProject: String?

    public var volumeIds: [String]?

    public var workerSpec: [CreateRayClusterRequest.WorkerSpec]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.headSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.enableMetricsUpload != nil {
            map["enableMetricsUpload"] = self.enableMetricsUpload!
        }
        if self.extraParam != nil {
            map["extraParam"] = self.extraParam!
        }
        if self.headSpec != nil {
            map["headSpec"] = self.headSpec?.toMap()
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.networkServiceName != nil {
            map["networkServiceName"] = self.networkServiceName!
        }
        if self.slsLogStore != nil {
            map["slsLogStore"] = self.slsLogStore!
        }
        if self.slsProject != nil {
            map["slsProject"] = self.slsProject!
        }
        if self.volumeIds != nil {
            map["volumeIds"] = self.volumeIds!
        }
        if self.workerSpec != nil {
            var tmp : [Any] = []
            for k in self.workerSpec! {
                tmp.append(k.toMap())
            }
            map["workerSpec"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["enableMetricsUpload"] as? Bool {
            self.enableMetricsUpload = value
        }
        if let value = dict["extraParam"] as? String {
            self.extraParam = value
        }
        if let value = dict["headSpec"] as? [String: Any?] {
            var model = CreateRayClusterRequest.HeadSpec()
            model.fromMap(value)
            self.headSpec = model
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["networkServiceName"] as? String {
            self.networkServiceName = value
        }
        if let value = dict["slsLogStore"] as? String {
            self.slsLogStore = value
        }
        if let value = dict["slsProject"] as? String {
            self.slsProject = value
        }
        if let value = dict["volumeIds"] as? [String] {
            self.volumeIds = value
        }
        if let value = dict["workerSpec"] as? [Any?] {
            var tmp : [CreateRayClusterRequest.WorkerSpec] = []
            for v in value {
                if v != nil {
                    var model = CreateRayClusterRequest.WorkerSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.workerSpec = tmp
        }
    }
}

public class CreateRayClusterResponseBody : Tea.TeaModel {
    public var clusterId: String?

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
        if self.clusterId != nil {
            map["clusterId"] = self.clusterId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateRayClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateRayClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateRayClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSecretValueRequest : Tea.TeaModel {
    public var comment: String?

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
        if self.comment != nil {
            map["comment"] = self.comment!
        }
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
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["content"] as? String {
            self.content = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
    }
}

public class CreateSecretValueResponseBody : Tea.TeaModel {
    public var requestId: String?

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
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.secretId != nil {
            map["secretId"] = self.secretId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["secretId"] as? String {
            self.secretId = value
        }
    }
}

public class CreateSecretValueResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSecretValueResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSecretValueResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSessionClusterRequest : Tea.TeaModel {
    public class ApplicationConfigs : Tea.TeaModel {
        public var configFileName: String?

        public var configItemKey: String?

        public var configItemValue: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.configFileName != nil {
                map["configFileName"] = self.configFileName!
            }
            if self.configItemKey != nil {
                map["configItemKey"] = self.configItemKey!
            }
            if self.configItemValue != nil {
                map["configItemValue"] = self.configItemValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["configFileName"] as? String {
                self.configFileName = value
            }
            if let value = dict["configItemKey"] as? String {
                self.configItemKey = value
            }
            if let value = dict["configItemValue"] as? String {
                self.configItemValue = value
            }
        }
    }
    public class AutoStartConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
        }
    }
    public class AutoStopConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public var idleTimeoutMinutes: Int?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.idleTimeoutMinutes != nil {
                map["idleTimeoutMinutes"] = self.idleTimeoutMinutes!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["idleTimeoutMinutes"] as? Int {
                self.idleTimeoutMinutes = value
            }
        }
    }
    public var applicationConfigs: [CreateSessionClusterRequest.ApplicationConfigs]?

    public var autoStartConfiguration: CreateSessionClusterRequest.AutoStartConfiguration?

    public var autoStopConfiguration: CreateSessionClusterRequest.AutoStopConfiguration?

    public var clientToken: String?

    public var displayReleaseVersion: String?

    public var envId: String?

    public var fusion: Bool?

    public var kind: String?

    public var name: String?

    public var publicEndpointEnabled: Bool?

    public var queueName: String?

    public var releaseVersion: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.autoStartConfiguration?.validate()
        try self.autoStopConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.applicationConfigs != nil {
            var tmp : [Any] = []
            for k in self.applicationConfigs! {
                tmp.append(k.toMap())
            }
            map["applicationConfigs"] = tmp
        }
        if self.autoStartConfiguration != nil {
            map["autoStartConfiguration"] = self.autoStartConfiguration?.toMap()
        }
        if self.autoStopConfiguration != nil {
            map["autoStopConfiguration"] = self.autoStopConfiguration?.toMap()
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.envId != nil {
            map["envId"] = self.envId!
        }
        if self.fusion != nil {
            map["fusion"] = self.fusion!
        }
        if self.kind != nil {
            map["kind"] = self.kind!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.publicEndpointEnabled != nil {
            map["publicEndpointEnabled"] = self.publicEndpointEnabled!
        }
        if self.queueName != nil {
            map["queueName"] = self.queueName!
        }
        if self.releaseVersion != nil {
            map["releaseVersion"] = self.releaseVersion!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["applicationConfigs"] as? [Any?] {
            var tmp : [CreateSessionClusterRequest.ApplicationConfigs] = []
            for v in value {
                if v != nil {
                    var model = CreateSessionClusterRequest.ApplicationConfigs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.applicationConfigs = tmp
        }
        if let value = dict["autoStartConfiguration"] as? [String: Any?] {
            var model = CreateSessionClusterRequest.AutoStartConfiguration()
            model.fromMap(value)
            self.autoStartConfiguration = model
        }
        if let value = dict["autoStopConfiguration"] as? [String: Any?] {
            var model = CreateSessionClusterRequest.AutoStopConfiguration()
            model.fromMap(value)
            self.autoStopConfiguration = model
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["envId"] as? String {
            self.envId = value
        }
        if let value = dict["fusion"] as? Bool {
            self.fusion = value
        }
        if let value = dict["kind"] as? String {
            self.kind = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["publicEndpointEnabled"] as? Bool {
            self.publicEndpointEnabled = value
        }
        if let value = dict["queueName"] as? String {
            self.queueName = value
        }
        if let value = dict["releaseVersion"] as? String {
            self.releaseVersion = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateSessionClusterResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var sessionClusterId: String?

    public override init() {
        super.init()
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
        if self.sessionClusterId != nil {
            map["sessionClusterId"] = self.sessionClusterId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["sessionClusterId"] as? String {
            self.sessionClusterId = value
        }
    }
}

public class CreateSessionClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSessionClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSessionClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSqlStatementRequest : Tea.TeaModel {
    public var codeContent: String?

    public var defaultCatalog: String?

    public var defaultDatabase: String?

    public var limit: Int32?

    public var sqlComputeId: String?

    public var taskBizId: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.codeContent != nil {
            map["codeContent"] = self.codeContent!
        }
        if self.defaultCatalog != nil {
            map["defaultCatalog"] = self.defaultCatalog!
        }
        if self.defaultDatabase != nil {
            map["defaultDatabase"] = self.defaultDatabase!
        }
        if self.limit != nil {
            map["limit"] = self.limit!
        }
        if self.sqlComputeId != nil {
            map["sqlComputeId"] = self.sqlComputeId!
        }
        if self.taskBizId != nil {
            map["taskBizId"] = self.taskBizId!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["codeContent"] as? String {
            self.codeContent = value
        }
        if let value = dict["defaultCatalog"] as? String {
            self.defaultCatalog = value
        }
        if let value = dict["defaultDatabase"] as? String {
            self.defaultDatabase = value
        }
        if let value = dict["limit"] as? Int32 {
            self.limit = value
        }
        if let value = dict["sqlComputeId"] as? String {
            self.sqlComputeId = value
        }
        if let value = dict["taskBizId"] as? String {
            self.taskBizId = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateSqlStatementResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var statementId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.statementId != nil {
                map["statementId"] = self.statementId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["statementId"] as? String {
                self.statementId = value
            }
        }
    }
    public var data: CreateSqlStatementResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateSqlStatementResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateSqlStatementResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSqlStatementResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSqlStatementResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateWorkspaceRequest : Tea.TeaModel {
    public class ResourceSpec : Tea.TeaModel {
        public var cu: String?

        public var gpu: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cu != nil {
                map["cu"] = self.cu!
            }
            if self.gpu != nil {
                map["gpu"] = self.gpu!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cu"] as? String {
                self.cu = value
            }
            if let value = dict["gpu"] as? Int32 {
                self.gpu = value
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
    public var autoRenew: String?

    public var autoRenewPeriod: String?

    public var autoRenewPeriodUnit: String?

    public var autoStartSessionCluster: Bool?

    public var clientToken: String?

    public var dlfCatalogId: String?

    public var dlfType: String?

    public var duration: String?

    public var gpuSpec: [String]?

    public var ossBucket: String?

    public var paymentDurationUnit: String?

    public var paymentType: String?

    public var promotionOptionNo: String?

    public var ramRoleName: String?

    public var releaseType: String?

    public var resourceGroupId: String?

    public var resourceSpec: CreateWorkspaceRequest.ResourceSpec?

    public var tag: [CreateWorkspaceRequest.Tag]?

    public var workspaceName: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resourceSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoRenew != nil {
            map["autoRenew"] = self.autoRenew!
        }
        if self.autoRenewPeriod != nil {
            map["autoRenewPeriod"] = self.autoRenewPeriod!
        }
        if self.autoRenewPeriodUnit != nil {
            map["autoRenewPeriodUnit"] = self.autoRenewPeriodUnit!
        }
        if self.autoStartSessionCluster != nil {
            map["autoStartSessionCluster"] = self.autoStartSessionCluster!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        if self.dlfCatalogId != nil {
            map["dlfCatalogId"] = self.dlfCatalogId!
        }
        if self.dlfType != nil {
            map["dlfType"] = self.dlfType!
        }
        if self.duration != nil {
            map["duration"] = self.duration!
        }
        if self.gpuSpec != nil {
            map["gpuSpec"] = self.gpuSpec!
        }
        if self.ossBucket != nil {
            map["ossBucket"] = self.ossBucket!
        }
        if self.paymentDurationUnit != nil {
            map["paymentDurationUnit"] = self.paymentDurationUnit!
        }
        if self.paymentType != nil {
            map["paymentType"] = self.paymentType!
        }
        if self.promotionOptionNo != nil {
            map["promotionOptionNo"] = self.promotionOptionNo!
        }
        if self.ramRoleName != nil {
            map["ramRoleName"] = self.ramRoleName!
        }
        if self.releaseType != nil {
            map["releaseType"] = self.releaseType!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.resourceSpec != nil {
            map["resourceSpec"] = self.resourceSpec?.toMap()
        }
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["tag"] = tmp
        }
        if self.workspaceName != nil {
            map["workspaceName"] = self.workspaceName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["autoRenew"] as? String {
            self.autoRenew = value
        }
        if let value = dict["autoRenewPeriod"] as? String {
            self.autoRenewPeriod = value
        }
        if let value = dict["autoRenewPeriodUnit"] as? String {
            self.autoRenewPeriodUnit = value
        }
        if let value = dict["autoStartSessionCluster"] as? Bool {
            self.autoStartSessionCluster = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["dlfCatalogId"] as? String {
            self.dlfCatalogId = value
        }
        if let value = dict["dlfType"] as? String {
            self.dlfType = value
        }
        if let value = dict["duration"] as? String {
            self.duration = value
        }
        if let value = dict["gpuSpec"] as? [String] {
            self.gpuSpec = value
        }
        if let value = dict["ossBucket"] as? String {
            self.ossBucket = value
        }
        if let value = dict["paymentDurationUnit"] as? String {
            self.paymentDurationUnit = value
        }
        if let value = dict["paymentType"] as? String {
            self.paymentType = value
        }
        if let value = dict["promotionOptionNo"] as? String {
            self.promotionOptionNo = value
        }
        if let value = dict["ramRoleName"] as? String {
            self.ramRoleName = value
        }
        if let value = dict["releaseType"] as? String {
            self.releaseType = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["resourceSpec"] as? [String: Any?] {
            var model = CreateWorkspaceRequest.ResourceSpec()
            model.fromMap(value)
            self.resourceSpec = model
        }
        if let value = dict["tag"] as? [Any?] {
            var tmp : [CreateWorkspaceRequest.Tag] = []
            for v in value {
                if v != nil {
                    var model = CreateWorkspaceRequest.Tag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tag = tmp
        }
        if let value = dict["workspaceName"] as? String {
            self.workspaceName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateWorkspaceResponseBody : Tea.TeaModel {
    public var operationId: String?

    public var requestId: String?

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
        if self.operationId != nil {
            map["operationId"] = self.operationId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["operationId"] as? String {
            self.operationId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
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

public class CreateWorkspaceQueueRequest : Tea.TeaModel {
    public class ResourceSpec : Tea.TeaModel {
        public var cu: Int64?

        public var exclusive: Bool?

        public var gpu: Int32?

        public var gpuMachineNum: Int32?

        public var maxCu: Int64?

        public var minCu: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cu != nil {
                map["cu"] = self.cu!
            }
            if self.exclusive != nil {
                map["exclusive"] = self.exclusive!
            }
            if self.gpu != nil {
                map["gpu"] = self.gpu!
            }
            if self.gpuMachineNum != nil {
                map["gpuMachineNum"] = self.gpuMachineNum!
            }
            if self.maxCu != nil {
                map["maxCu"] = self.maxCu!
            }
            if self.minCu != nil {
                map["minCu"] = self.minCu!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cu"] as? Int64 {
                self.cu = value
            }
            if let value = dict["exclusive"] as? Bool {
                self.exclusive = value
            }
            if let value = dict["gpu"] as? Int32 {
                self.gpu = value
            }
            if let value = dict["gpuMachineNum"] as? Int32 {
                self.gpuMachineNum = value
            }
            if let value = dict["maxCu"] as? Int64 {
                self.maxCu = value
            }
            if let value = dict["minCu"] as? Int32 {
                self.minCu = value
            }
        }
    }
    public var description_: String?

    public var gpuSpec: [String]?

    public var instanceId: String?

    public var paymentType: String?

    public var preheat: Bool?

    public var queueCategory: String?

    public var resourceSpec: CreateWorkspaceQueueRequest.ResourceSpec?

    public var workspaceId: String?

    public var workspaceQueueName: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resourceSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.gpuSpec != nil {
            map["gpuSpec"] = self.gpuSpec!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.paymentType != nil {
            map["paymentType"] = self.paymentType!
        }
        if self.preheat != nil {
            map["preheat"] = self.preheat!
        }
        if self.queueCategory != nil {
            map["queueCategory"] = self.queueCategory!
        }
        if self.resourceSpec != nil {
            map["resourceSpec"] = self.resourceSpec?.toMap()
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        if self.workspaceQueueName != nil {
            map["workspaceQueueName"] = self.workspaceQueueName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["gpuSpec"] as? [String] {
            self.gpuSpec = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["paymentType"] as? String {
            self.paymentType = value
        }
        if let value = dict["preheat"] as? Bool {
            self.preheat = value
        }
        if let value = dict["queueCategory"] as? String {
            self.queueCategory = value
        }
        if let value = dict["resourceSpec"] as? [String: Any?] {
            var model = CreateWorkspaceQueueRequest.ResourceSpec()
            model.fromMap(value)
            self.resourceSpec = model
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["workspaceQueueName"] as? String {
            self.workspaceQueueName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateWorkspaceQueueResponseBody : Tea.TeaModel {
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

public class CreateWorkspaceQueueResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateWorkspaceQueueResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateWorkspaceQueueResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteKyuubiServiceResponseBody : Tea.TeaModel {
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
            map["data"] = self.data!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? Any {
            self.data = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteKyuubiServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteKyuubiServiceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteKyuubiServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteKyuubiTokenRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class DeleteKyuubiTokenResponseBody : Tea.TeaModel {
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

public class DeleteKyuubiTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteKyuubiTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteKyuubiTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteLivyComputeRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class DeleteLivyComputeResponseBody : Tea.TeaModel {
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

public class DeleteLivyComputeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteLivyComputeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteLivyComputeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteLivyComputeTokenRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class DeleteLivyComputeTokenResponseBody : Tea.TeaModel {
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

public class DeleteLivyComputeTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteLivyComputeTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteLivyComputeTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteRayClusterResponseBody : Tea.TeaModel {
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

public class DeleteRayClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteRayClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteRayClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteSecretValueRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteSecretValueResponseBody : Tea.TeaModel {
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

public class DeleteSecretValueResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteSecretValueResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteSecretValueResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteWorkspaceRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class DeleteWorkspaceResponseBody : Tea.TeaModel {
    public var operationId: String?

    public var requestId: String?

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
        if self.operationId != nil {
            map["operationId"] = self.operationId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["operationId"] as? String {
            self.operationId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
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

public class DeleteWorkspaceQueueRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class DeleteWorkspaceQueueResponseBody : Tea.TeaModel {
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

public class DeleteWorkspaceQueueResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteWorkspaceQueueResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteWorkspaceQueueResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class EditWorkspaceQueueRequest : Tea.TeaModel {
    public class ResourceSpec : Tea.TeaModel {
        public var cu: Int64?

        public var exclusive: Bool?

        public var gpu: Int32?

        public var gpuMachineNum: Int32?

        public var maxCu: Int64?

        public var minCu: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cu != nil {
                map["cu"] = self.cu!
            }
            if self.exclusive != nil {
                map["exclusive"] = self.exclusive!
            }
            if self.gpu != nil {
                map["gpu"] = self.gpu!
            }
            if self.gpuMachineNum != nil {
                map["gpuMachineNum"] = self.gpuMachineNum!
            }
            if self.maxCu != nil {
                map["maxCu"] = self.maxCu!
            }
            if self.minCu != nil {
                map["minCu"] = self.minCu!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cu"] as? Int64 {
                self.cu = value
            }
            if let value = dict["exclusive"] as? Bool {
                self.exclusive = value
            }
            if let value = dict["gpu"] as? Int32 {
                self.gpu = value
            }
            if let value = dict["gpuMachineNum"] as? Int32 {
                self.gpuMachineNum = value
            }
            if let value = dict["maxCu"] as? Int64 {
                self.maxCu = value
            }
            if let value = dict["minCu"] as? Int32 {
                self.minCu = value
            }
        }
    }
    public var description_: String?

    public var environments: [String]?

    public var gpuSpec: [String]?

    public var instanceId: String?

    public var resourceSpec: EditWorkspaceQueueRequest.ResourceSpec?

    public var workspaceId: String?

    public var workspaceQueueName: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resourceSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.environments != nil {
            map["environments"] = self.environments!
        }
        if self.gpuSpec != nil {
            map["gpuSpec"] = self.gpuSpec!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.resourceSpec != nil {
            map["resourceSpec"] = self.resourceSpec?.toMap()
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        if self.workspaceQueueName != nil {
            map["workspaceQueueName"] = self.workspaceQueueName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["environments"] as? [String] {
            self.environments = value
        }
        if let value = dict["gpuSpec"] as? [String] {
            self.gpuSpec = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["resourceSpec"] as? [String: Any?] {
            var model = EditWorkspaceQueueRequest.ResourceSpec()
            model.fromMap(value)
            self.resourceSpec = model
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["workspaceQueueName"] as? String {
            self.workspaceQueueName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class EditWorkspaceQueueResponseBody : Tea.TeaModel {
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

public class EditWorkspaceQueueResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: EditWorkspaceQueueResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = EditWorkspaceQueueResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GenerateTaskCodesRequest : Tea.TeaModel {
    public var genNum: Int32?

    public var productNamespace: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.genNum != nil {
            map["genNum"] = self.genNum!
        }
        if self.productNamespace != nil {
            map["productNamespace"] = self.productNamespace!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["genNum"] as? Int32 {
            self.genNum = value
        }
        if let value = dict["productNamespace"] as? String {
            self.productNamespace = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GenerateTaskCodesResponseBody : Tea.TeaModel {
    public var code: Int32?

    public var data: [Int64]?

    public var failed: Bool?

    public var httpStatusCode: Int32?

    public var msg: String?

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
            map["data"] = self.data!
        }
        if self.failed != nil {
            map["failed"] = self.failed!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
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
        if let value = dict["code"] as? Int32 {
            self.code = value
        }
        if let value = dict["data"] as? [Int64] {
            self.data = value
        }
        if let value = dict["failed"] as? Bool {
            self.failed = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class GenerateTaskCodesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GenerateTaskCodesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GenerateTaskCodesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAICenterStateRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetAICenterStateResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var state: String?

    public override init() {
        super.init()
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
        if self.state != nil {
            map["state"] = self.state!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
    }
}

public class GetAICenterStateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAICenterStateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAICenterStateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCacheClusterRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetCacheClusterResponseBody : Tea.TeaModel {
    public var cacheClusters: CacheCluster?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.cacheClusters?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cacheClusters != nil {
            map["cacheClusters"] = self.cacheClusters?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cacheClusters"] as? [String: Any?] {
            var model = CacheCluster()
            model.fromMap(value)
            self.cacheClusters = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetCacheClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCacheClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCacheClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCuHoursRequest : Tea.TeaModel {
    public var endTime: String?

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
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
    }
}

public class GetCuHoursResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var cuHours: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cuHours != nil {
                map["cuHours"] = self.cuHours!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cuHours"] as? String {
                self.cuHours = value
            }
        }
    }
    public var data: GetCuHoursResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetCuHoursResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetCuHoursResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCuHoursResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCuHoursResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDoctorApplicationRequest : Tea.TeaModel {
    public var locale: String?

    public var queryTime: String?

    public var regionId: String?

    public override init() {
        super.init()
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
        if self.queryTime != nil {
            map["queryTime"] = self.queryTime!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["locale"] as? String {
            self.locale = value
        }
        if let value = dict["queryTime"] as? String {
            self.queryTime = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetDoctorApplicationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var suggestions: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.suggestions != nil {
                map["suggestions"] = self.suggestions!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["suggestions"] as? [String] {
                self.suggestions = value
            }
        }
    }
    public var data: GetDoctorApplicationResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetDoctorApplicationResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
    }
}

public class GetDoctorApplicationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDoctorApplicationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetDoctorApplicationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetJobRunRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetJobRunResponseBody : Tea.TeaModel {
    public class JobRun : Tea.TeaModel {
        public class ConfigurationOverrides : Tea.TeaModel {
            public var configurations: [Configuration]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.configurations != nil {
                    var tmp : [Any] = []
                    for k in self.configurations! {
                        tmp.append(k.toMap())
                    }
                    map["configurations"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["configurations"] as? [Any?] {
                    var tmp : [Configuration] = []
                    for v in value {
                        if v != nil {
                            var model = Configuration()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.configurations = tmp
                }
            }
        }
        public class StateChangeReason : Tea.TeaModel {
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
        public class TokenDetails : Tea.TeaModel {
            public var enableThinking: String?

            public var inputModality: String?

            public var itemCode: String?

            public var meterKind: String?

            public var modelName: String?

            public var quantity: Int64?

            public var tokenRange: String?

            public var tokenSource: String?

            public var tokenUsed: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enableThinking != nil {
                    map["enableThinking"] = self.enableThinking!
                }
                if self.inputModality != nil {
                    map["inputModality"] = self.inputModality!
                }
                if self.itemCode != nil {
                    map["itemCode"] = self.itemCode!
                }
                if self.meterKind != nil {
                    map["meterKind"] = self.meterKind!
                }
                if self.modelName != nil {
                    map["modelName"] = self.modelName!
                }
                if self.quantity != nil {
                    map["quantity"] = self.quantity!
                }
                if self.tokenRange != nil {
                    map["tokenRange"] = self.tokenRange!
                }
                if self.tokenSource != nil {
                    map["tokenSource"] = self.tokenSource!
                }
                if self.tokenUsed != nil {
                    map["tokenUsed"] = self.tokenUsed!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enableThinking"] as? String {
                    self.enableThinking = value
                }
                if let value = dict["inputModality"] as? String {
                    self.inputModality = value
                }
                if let value = dict["itemCode"] as? String {
                    self.itemCode = value
                }
                if let value = dict["meterKind"] as? String {
                    self.meterKind = value
                }
                if let value = dict["modelName"] as? String {
                    self.modelName = value
                }
                if let value = dict["quantity"] as? Int64 {
                    self.quantity = value
                }
                if let value = dict["tokenRange"] as? String {
                    self.tokenRange = value
                }
                if let value = dict["tokenSource"] as? String {
                    self.tokenSource = value
                }
                if let value = dict["tokenUsed"] as? Int64 {
                    self.tokenUsed = value
                }
            }
        }
        public var codeType: String?

        public var configurationOverrides: GetJobRunResponseBody.JobRun.ConfigurationOverrides?

        public var displayReleaseVersion: String?

        public var endTime: Int64?

        public var environmentId: String?

        public var executionTimeoutSeconds: Int32?

        public var firstReportTime: Int64?

        public var fusion: Bool?

        public var jobDriver: JobDriver?

        public var jobRunId: String?

        public var log: RunLog?

        public var name: String?

        public var notebookAccessUrl: String?

        public var priority: String?

        public var releaseVersion: String?

        public var resourceOwnerId: String?

        public var resourceQueueId: String?

        public var resourceStartupDurationMs: Int64?

        public var runDurationMs: Int64?

        public var state: String?

        public var stateChangeReason: GetJobRunResponseBody.JobRun.StateChangeReason?

        public var submitTime: Int64?

        public var tags: [Tag]?

        public var tokenDetails: [GetJobRunResponseBody.JobRun.TokenDetails]?

        public var totalTokens: Int64?

        public var webUI: String?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.configurationOverrides?.validate()
            try self.jobDriver?.validate()
            try self.log?.validate()
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.codeType != nil {
                map["codeType"] = self.codeType!
            }
            if self.configurationOverrides != nil {
                map["configurationOverrides"] = self.configurationOverrides?.toMap()
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.environmentId != nil {
                map["environmentId"] = self.environmentId!
            }
            if self.executionTimeoutSeconds != nil {
                map["executionTimeoutSeconds"] = self.executionTimeoutSeconds!
            }
            if self.firstReportTime != nil {
                map["firstReportTime"] = self.firstReportTime!
            }
            if self.fusion != nil {
                map["fusion"] = self.fusion!
            }
            if self.jobDriver != nil {
                map["jobDriver"] = self.jobDriver?.toMap()
            }
            if self.jobRunId != nil {
                map["jobRunId"] = self.jobRunId!
            }
            if self.log != nil {
                map["log"] = self.log?.toMap()
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.notebookAccessUrl != nil {
                map["notebookAccessUrl"] = self.notebookAccessUrl!
            }
            if self.priority != nil {
                map["priority"] = self.priority!
            }
            if self.releaseVersion != nil {
                map["releaseVersion"] = self.releaseVersion!
            }
            if self.resourceOwnerId != nil {
                map["resourceOwnerId"] = self.resourceOwnerId!
            }
            if self.resourceQueueId != nil {
                map["resourceQueueId"] = self.resourceQueueId!
            }
            if self.resourceStartupDurationMs != nil {
                map["resourceStartupDurationMs"] = self.resourceStartupDurationMs!
            }
            if self.runDurationMs != nil {
                map["runDurationMs"] = self.runDurationMs!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.submitTime != nil {
                map["submitTime"] = self.submitTime!
            }
            if self.tags != nil {
                var tmp : [Any] = []
                for k in self.tags! {
                    tmp.append(k.toMap())
                }
                map["tags"] = tmp
            }
            if self.tokenDetails != nil {
                var tmp : [Any] = []
                for k in self.tokenDetails! {
                    tmp.append(k.toMap())
                }
                map["tokenDetails"] = tmp
            }
            if self.totalTokens != nil {
                map["totalTokens"] = self.totalTokens!
            }
            if self.webUI != nil {
                map["webUI"] = self.webUI!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["codeType"] as? String {
                self.codeType = value
            }
            if let value = dict["configurationOverrides"] as? [String: Any?] {
                var model = GetJobRunResponseBody.JobRun.ConfigurationOverrides()
                model.fromMap(value)
                self.configurationOverrides = model
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["environmentId"] as? String {
                self.environmentId = value
            }
            if let value = dict["executionTimeoutSeconds"] as? Int32 {
                self.executionTimeoutSeconds = value
            }
            if let value = dict["firstReportTime"] as? Int64 {
                self.firstReportTime = value
            }
            if let value = dict["fusion"] as? Bool {
                self.fusion = value
            }
            if let value = dict["jobDriver"] as? [String: Any?] {
                var model = JobDriver()
                model.fromMap(value)
                self.jobDriver = model
            }
            if let value = dict["jobRunId"] as? String {
                self.jobRunId = value
            }
            if let value = dict["log"] as? [String: Any?] {
                var model = RunLog()
                model.fromMap(value)
                self.log = model
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["notebookAccessUrl"] as? String {
                self.notebookAccessUrl = value
            }
            if let value = dict["priority"] as? String {
                self.priority = value
            }
            if let value = dict["releaseVersion"] as? String {
                self.releaseVersion = value
            }
            if let value = dict["resourceOwnerId"] as? String {
                self.resourceOwnerId = value
            }
            if let value = dict["resourceQueueId"] as? String {
                self.resourceQueueId = value
            }
            if let value = dict["resourceStartupDurationMs"] as? Int64 {
                self.resourceStartupDurationMs = value
            }
            if let value = dict["runDurationMs"] as? Int64 {
                self.runDurationMs = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = GetJobRunResponseBody.JobRun.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["submitTime"] as? Int64 {
                self.submitTime = value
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
            if let value = dict["tokenDetails"] as? [Any?] {
                var tmp : [GetJobRunResponseBody.JobRun.TokenDetails] = []
                for v in value {
                    if v != nil {
                        var model = GetJobRunResponseBody.JobRun.TokenDetails()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tokenDetails = tmp
            }
            if let value = dict["totalTokens"] as? Int64 {
                self.totalTokens = value
            }
            if let value = dict["webUI"] as? String {
                self.webUI = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var jobRun: GetJobRunResponseBody.JobRun?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.jobRun?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.jobRun != nil {
            map["jobRun"] = self.jobRun?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["jobRun"] as? [String: Any?] {
            var model = GetJobRunResponseBody.JobRun()
            model.fromMap(value)
            self.jobRun = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetJobRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetJobRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetJobRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetKyuubiServiceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var computeInstance: String?

        public var configRefreshRequired: Bool?

        public var createTime: String?

        public var creator: String?

        public var innerEndpoint: String?

        public var kyuubiConfigs: String?

        public var kyuubiReleaseVersion: String?

        public var kyuubiServiceId: String?

        public var name: String?

        public var publicEndpoint: String?

        public var publicEndpointEnabled: Bool?

        public var queue: String?

        public var readyReplicas: Int32?

        public var releaseVersion: String?

        public var replica: Int32?

        public var sparkConfigs: String?

        public var startTime: String?

        public var state: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.computeInstance != nil {
                map["computeInstance"] = self.computeInstance!
            }
            if self.configRefreshRequired != nil {
                map["configRefreshRequired"] = self.configRefreshRequired!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.creator != nil {
                map["creator"] = self.creator!
            }
            if self.innerEndpoint != nil {
                map["innerEndpoint"] = self.innerEndpoint!
            }
            if self.kyuubiConfigs != nil {
                map["kyuubiConfigs"] = self.kyuubiConfigs!
            }
            if self.kyuubiReleaseVersion != nil {
                map["kyuubiReleaseVersion"] = self.kyuubiReleaseVersion!
            }
            if self.kyuubiServiceId != nil {
                map["kyuubiServiceId"] = self.kyuubiServiceId!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.publicEndpoint != nil {
                map["publicEndpoint"] = self.publicEndpoint!
            }
            if self.publicEndpointEnabled != nil {
                map["publicEndpointEnabled"] = self.publicEndpointEnabled!
            }
            if self.queue != nil {
                map["queue"] = self.queue!
            }
            if self.readyReplicas != nil {
                map["readyReplicas"] = self.readyReplicas!
            }
            if self.releaseVersion != nil {
                map["releaseVersion"] = self.releaseVersion!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            if self.sparkConfigs != nil {
                map["sparkConfigs"] = self.sparkConfigs!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["computeInstance"] as? String {
                self.computeInstance = value
            }
            if let value = dict["configRefreshRequired"] as? Bool {
                self.configRefreshRequired = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["creator"] as? String {
                self.creator = value
            }
            if let value = dict["innerEndpoint"] as? String {
                self.innerEndpoint = value
            }
            if let value = dict["kyuubiConfigs"] as? String {
                self.kyuubiConfigs = value
            }
            if let value = dict["kyuubiReleaseVersion"] as? String {
                self.kyuubiReleaseVersion = value
            }
            if let value = dict["kyuubiServiceId"] as? String {
                self.kyuubiServiceId = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["publicEndpoint"] as? String {
                self.publicEndpoint = value
            }
            if let value = dict["publicEndpointEnabled"] as? Bool {
                self.publicEndpointEnabled = value
            }
            if let value = dict["queue"] as? String {
                self.queue = value
            }
            if let value = dict["readyReplicas"] as? Int32 {
                self.readyReplicas = value
            }
            if let value = dict["releaseVersion"] as? String {
                self.releaseVersion = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
            if let value = dict["sparkConfigs"] as? String {
                self.sparkConfigs = value
            }
            if let value = dict["startTime"] as? String {
                self.startTime = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
        }
    }
    public var data: GetKyuubiServiceResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetKyuubiServiceResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetKyuubiServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetKyuubiServiceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetKyuubiServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetKyuubiTokenRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetKyuubiTokenResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class AutoExpireConfiguration : Tea.TeaModel {
            public var enable: Bool?

            public var expireDays: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.expireDays != nil {
                    map["expireDays"] = self.expireDays!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["expireDays"] as? Int32 {
                    self.expireDays = value
                }
            }
        }
        public var autoExpireConfiguration: GetKyuubiTokenResponseBody.Data.AutoExpireConfiguration?

        public var createTime: Int64?

        public var createdBy: String?

        public var expireTime: Int64?

        public var lastUsedTime: Int64?

        public var memberArns: [String]?

        public var name: String?

        public var sparkRole: [String]?

        public var token: String?

        public var tokenId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.autoExpireConfiguration?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.autoExpireConfiguration != nil {
                map["autoExpireConfiguration"] = self.autoExpireConfiguration?.toMap()
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.createdBy != nil {
                map["createdBy"] = self.createdBy!
            }
            if self.expireTime != nil {
                map["expireTime"] = self.expireTime!
            }
            if self.lastUsedTime != nil {
                map["lastUsedTime"] = self.lastUsedTime!
            }
            if self.memberArns != nil {
                map["memberArns"] = self.memberArns!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.sparkRole != nil {
                map["sparkRole"] = self.sparkRole!
            }
            if self.token != nil {
                map["token"] = self.token!
            }
            if self.tokenId != nil {
                map["tokenId"] = self.tokenId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["autoExpireConfiguration"] as? [String: Any?] {
                var model = GetKyuubiTokenResponseBody.Data.AutoExpireConfiguration()
                model.fromMap(value)
                self.autoExpireConfiguration = model
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["createdBy"] as? String {
                self.createdBy = value
            }
            if let value = dict["expireTime"] as? Int64 {
                self.expireTime = value
            }
            if let value = dict["lastUsedTime"] as? Int64 {
                self.lastUsedTime = value
            }
            if let value = dict["memberArns"] as? [String] {
                self.memberArns = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["sparkRole"] as? [String] {
                self.sparkRole = value
            }
            if let value = dict["token"] as? String {
                self.token = value
            }
            if let value = dict["tokenId"] as? String {
                self.tokenId = value
            }
        }
    }
    public var data: GetKyuubiTokenResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetKyuubiTokenResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetKyuubiTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetKyuubiTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetKyuubiTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetLivyComputeRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetLivyComputeResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class AutoStopConfiguration : Tea.TeaModel {
            public var enable: Bool?

            public var idleTimeoutMinutes: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.idleTimeoutMinutes != nil {
                    map["idleTimeoutMinutes"] = self.idleTimeoutMinutes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["idleTimeoutMinutes"] as? Int64 {
                    self.idleTimeoutMinutes = value
                }
            }
        }
        public var authType: String?

        public var autoStopConfiguration: GetLivyComputeResponseBody.Data.AutoStopConfiguration?

        public var computeId: String?

        public var cpuLimit: String?

        public var createdBy: String?

        public var displayReleaseVersion: String?

        public var enablePublic: Bool?

        public var endpoint: String?

        public var endpointInner: String?

        public var environmentId: String?

        public var fusion: Bool?

        public var gmtCreate: Int64?

        public var livyReleaseVersion: String?

        public var livyServerConf: String?

        public var livyVersion: String?

        public var memoryLimit: String?

        public var meta: String?

        public var name: String?

        public var networkName: String?

        public var queueName: String?

        public var ramUserId: String?

        public var releaseVersion: String?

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
            try self.autoStopConfiguration?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.authType != nil {
                map["authType"] = self.authType!
            }
            if self.autoStopConfiguration != nil {
                map["autoStopConfiguration"] = self.autoStopConfiguration?.toMap()
            }
            if self.computeId != nil {
                map["computeId"] = self.computeId!
            }
            if self.cpuLimit != nil {
                map["cpuLimit"] = self.cpuLimit!
            }
            if self.createdBy != nil {
                map["createdBy"] = self.createdBy!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.enablePublic != nil {
                map["enablePublic"] = self.enablePublic!
            }
            if self.endpoint != nil {
                map["endpoint"] = self.endpoint!
            }
            if self.endpointInner != nil {
                map["endpointInner"] = self.endpointInner!
            }
            if self.environmentId != nil {
                map["environmentId"] = self.environmentId!
            }
            if self.fusion != nil {
                map["fusion"] = self.fusion!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.livyReleaseVersion != nil {
                map["livyReleaseVersion"] = self.livyReleaseVersion!
            }
            if self.livyServerConf != nil {
                map["livyServerConf"] = self.livyServerConf!
            }
            if self.livyVersion != nil {
                map["livyVersion"] = self.livyVersion!
            }
            if self.memoryLimit != nil {
                map["memoryLimit"] = self.memoryLimit!
            }
            if self.meta != nil {
                map["meta"] = self.meta!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.networkName != nil {
                map["networkName"] = self.networkName!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.ramUserId != nil {
                map["ramUserId"] = self.ramUserId!
            }
            if self.releaseVersion != nil {
                map["releaseVersion"] = self.releaseVersion!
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
            if let value = dict["authType"] as? String {
                self.authType = value
            }
            if let value = dict["autoStopConfiguration"] as? [String: Any?] {
                var model = GetLivyComputeResponseBody.Data.AutoStopConfiguration()
                model.fromMap(value)
                self.autoStopConfiguration = model
            }
            if let value = dict["computeId"] as? String {
                self.computeId = value
            }
            if let value = dict["cpuLimit"] as? String {
                self.cpuLimit = value
            }
            if let value = dict["createdBy"] as? String {
                self.createdBy = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["enablePublic"] as? Bool {
                self.enablePublic = value
            }
            if let value = dict["endpoint"] as? String {
                self.endpoint = value
            }
            if let value = dict["endpointInner"] as? String {
                self.endpointInner = value
            }
            if let value = dict["environmentId"] as? String {
                self.environmentId = value
            }
            if let value = dict["fusion"] as? Bool {
                self.fusion = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["livyReleaseVersion"] as? String {
                self.livyReleaseVersion = value
            }
            if let value = dict["livyServerConf"] as? String {
                self.livyServerConf = value
            }
            if let value = dict["livyVersion"] as? String {
                self.livyVersion = value
            }
            if let value = dict["memoryLimit"] as? String {
                self.memoryLimit = value
            }
            if let value = dict["meta"] as? String {
                self.meta = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["networkName"] as? String {
                self.networkName = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["ramUserId"] as? String {
                self.ramUserId = value
            }
            if let value = dict["releaseVersion"] as? String {
                self.releaseVersion = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
        }
    }
    public var code: String?

    public var data: GetLivyComputeResponseBody.Data?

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetLivyComputeResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetLivyComputeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetLivyComputeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetLivyComputeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetLivyComputeTokenRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetLivyComputeTokenResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class AutoExpireConfiguration : Tea.TeaModel {
            public var enable: Bool?

            public var expireDays: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.expireDays != nil {
                    map["expireDays"] = self.expireDays!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["expireDays"] as? Int32 {
                    self.expireDays = value
                }
            }
        }
        public var autoExpireConfiguration: GetLivyComputeTokenResponseBody.Data.AutoExpireConfiguration?

        public var createTime: Int64?

        public var createdBy: String?

        public var expireTime: Int64?

        public var lastUsedTime: Int64?

        public var name: String?

        public var token: String?

        public var tokenId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.autoExpireConfiguration?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.autoExpireConfiguration != nil {
                map["autoExpireConfiguration"] = self.autoExpireConfiguration?.toMap()
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.createdBy != nil {
                map["createdBy"] = self.createdBy!
            }
            if self.expireTime != nil {
                map["expireTime"] = self.expireTime!
            }
            if self.lastUsedTime != nil {
                map["lastUsedTime"] = self.lastUsedTime!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.token != nil {
                map["token"] = self.token!
            }
            if self.tokenId != nil {
                map["tokenId"] = self.tokenId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["autoExpireConfiguration"] as? [String: Any?] {
                var model = GetLivyComputeTokenResponseBody.Data.AutoExpireConfiguration()
                model.fromMap(value)
                self.autoExpireConfiguration = model
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["createdBy"] as? String {
                self.createdBy = value
            }
            if let value = dict["expireTime"] as? Int64 {
                self.expireTime = value
            }
            if let value = dict["lastUsedTime"] as? Int64 {
                self.lastUsedTime = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["token"] as? String {
                self.token = value
            }
            if let value = dict["tokenId"] as? String {
                self.tokenId = value
            }
        }
    }
    public var code: String?

    public var data: GetLivyComputeTokenResponseBody.Data?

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetLivyComputeTokenResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetLivyComputeTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetLivyComputeTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetLivyComputeTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRayClusterResponseBody : Tea.TeaModel {
    public class HeadSpec : Tea.TeaModel {
        public class GftConfig : Tea.TeaModel {
            public var redisPassword: String?

            public var redisUrl: String?

            public var redisUsername: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.redisPassword != nil {
                    map["redisPassword"] = self.redisPassword!
                }
                if self.redisUrl != nil {
                    map["redisUrl"] = self.redisUrl!
                }
                if self.redisUsername != nil {
                    map["redisUsername"] = self.redisUsername!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["redisPassword"] as? String {
                    self.redisPassword = value
                }
                if let value = dict["redisUrl"] as? String {
                    self.redisUrl = value
                }
                if let value = dict["redisUsername"] as? String {
                    self.redisUsername = value
                }
            }
        }
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var enableAutoScaling: Bool?

        public var env: String?

        public var gftConfig: GetRayClusterResponseBody.HeadSpec.GftConfig?

        public var gftEnabled: Bool?

        public var gpuDriverVersion: String?

        public var gpuSpec: String?

        public var idleTimeoutSeconds: Int32?

        public var memory: String?

        public var queueName: String?

        public var rayStartParams: String?

        public var replica: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.gftConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.enableAutoScaling != nil {
                map["enableAutoScaling"] = self.enableAutoScaling!
            }
            if self.env != nil {
                map["env"] = self.env!
            }
            if self.gftConfig != nil {
                map["gftConfig"] = self.gftConfig?.toMap()
            }
            if self.gftEnabled != nil {
                map["gftEnabled"] = self.gftEnabled!
            }
            if self.gpuDriverVersion != nil {
                map["gpuDriverVersion"] = self.gpuDriverVersion!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.idleTimeoutSeconds != nil {
                map["idleTimeoutSeconds"] = self.idleTimeoutSeconds!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.rayStartParams != nil {
                map["rayStartParams"] = self.rayStartParams!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["enableAutoScaling"] as? Bool {
                self.enableAutoScaling = value
            }
            if let value = dict["env"] as? String {
                self.env = value
            }
            if let value = dict["gftConfig"] as? [String: Any?] {
                var model = GetRayClusterResponseBody.HeadSpec.GftConfig()
                model.fromMap(value)
                self.gftConfig = model
            }
            if let value = dict["gftEnabled"] as? Bool {
                self.gftEnabled = value
            }
            if let value = dict["gpuDriverVersion"] as? String {
                self.gpuDriverVersion = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["idleTimeoutSeconds"] as? Int32 {
                self.idleTimeoutSeconds = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["rayStartParams"] as? String {
                self.rayStartParams = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
        }
    }
    public class Instances : Tea.TeaModel {
        public var containerExitCode: Int32?

        public var containerState: String?

        public var containerStateMessage: String?

        public var containerStateReason: String?

        public var createTime: Int64?

        public var instanceId: String?

        public var message: String?

        public var phase: String?

        public var reason: String?

        public var startTime: Int64?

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
            if self.containerExitCode != nil {
                map["containerExitCode"] = self.containerExitCode!
            }
            if self.containerState != nil {
                map["containerState"] = self.containerState!
            }
            if self.containerStateMessage != nil {
                map["containerStateMessage"] = self.containerStateMessage!
            }
            if self.containerStateReason != nil {
                map["containerStateReason"] = self.containerStateReason!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.message != nil {
                map["message"] = self.message!
            }
            if self.phase != nil {
                map["phase"] = self.phase!
            }
            if self.reason != nil {
                map["reason"] = self.reason!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["containerExitCode"] as? Int32 {
                self.containerExitCode = value
            }
            if let value = dict["containerState"] as? String {
                self.containerState = value
            }
            if let value = dict["containerStateMessage"] as? String {
                self.containerStateMessage = value
            }
            if let value = dict["containerStateReason"] as? String {
                self.containerStateReason = value
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["message"] as? String {
                self.message = value
            }
            if let value = dict["phase"] as? String {
                self.phase = value
            }
            if let value = dict["reason"] as? String {
                self.reason = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public class WorkerSpec : Tea.TeaModel {
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var env: String?

        public var gpuDriverVersion: String?

        public var gpuSpec: String?

        public var groupName: String?

        public var kubernetesGroupName: String?

        public var maxReplica: Int32?

        public var memory: String?

        public var minReplica: Int32?

        public var queueName: String?

        public var rayStartParams: String?

        public var replica: Int32?

        public var workerType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.env != nil {
                map["env"] = self.env!
            }
            if self.gpuDriverVersion != nil {
                map["gpuDriverVersion"] = self.gpuDriverVersion!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            if self.kubernetesGroupName != nil {
                map["kubernetesGroupName"] = self.kubernetesGroupName!
            }
            if self.maxReplica != nil {
                map["maxReplica"] = self.maxReplica!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.minReplica != nil {
                map["minReplica"] = self.minReplica!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.rayStartParams != nil {
                map["rayStartParams"] = self.rayStartParams!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            if self.workerType != nil {
                map["workerType"] = self.workerType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["env"] as? String {
                self.env = value
            }
            if let value = dict["gpuDriverVersion"] as? String {
                self.gpuDriverVersion = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
            if let value = dict["kubernetesGroupName"] as? String {
                self.kubernetesGroupName = value
            }
            if let value = dict["maxReplica"] as? Int32 {
                self.maxReplica = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["minReplica"] as? Int32 {
                self.minReplica = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["rayStartParams"] as? String {
                self.rayStartParams = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
            if let value = dict["workerType"] as? String {
                self.workerType = value
            }
        }
    }
    public var clusterId: String?

    public var createTime: Int64?

    public var creator: String?

    public var creatorName: String?

    public var dashboardUrl: String?

    public var description_: String?

    public var displayReleaseVersion: String?

    public var enableMetricsUpload: Bool?

    public var extraParam: String?

    public var grpcEndpoint: String?

    public var headSpec: GetRayClusterResponseBody.HeadSpec?

    public var instanceId: String?

    public var instances: [GetRayClusterResponseBody.Instances]?

    public var jobUrl: String?

    public var jobUrlInner: String?

    public var message: String?

    public var modified: Bool?

    public var modifiedTime: Int64?

    public var modifier: String?

    public var modifierName: String?

    public var name: String?

    public var networkServiceName: String?

    public var requestId: String?

    public var slsLogStore: String?

    public var slsProject: String?

    public var startTime: Int64?

    public var state: String?

    public var submitToken: String?

    public var userId: String?

    public var volumeIds: [String]?

    public var workerSpec: [GetRayClusterResponseBody.WorkerSpec]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.headSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clusterId != nil {
            map["clusterId"] = self.clusterId!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.creatorName != nil {
            map["creatorName"] = self.creatorName!
        }
        if self.dashboardUrl != nil {
            map["dashboardUrl"] = self.dashboardUrl!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.enableMetricsUpload != nil {
            map["enableMetricsUpload"] = self.enableMetricsUpload!
        }
        if self.extraParam != nil {
            map["extraParam"] = self.extraParam!
        }
        if self.grpcEndpoint != nil {
            map["grpcEndpoint"] = self.grpcEndpoint!
        }
        if self.headSpec != nil {
            map["headSpec"] = self.headSpec?.toMap()
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.instances != nil {
            var tmp : [Any] = []
            for k in self.instances! {
                tmp.append(k.toMap())
            }
            map["instances"] = tmp
        }
        if self.jobUrl != nil {
            map["jobUrl"] = self.jobUrl!
        }
        if self.jobUrlInner != nil {
            map["jobUrlInner"] = self.jobUrlInner!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.modified != nil {
            map["modified"] = self.modified!
        }
        if self.modifiedTime != nil {
            map["modifiedTime"] = self.modifiedTime!
        }
        if self.modifier != nil {
            map["modifier"] = self.modifier!
        }
        if self.modifierName != nil {
            map["modifierName"] = self.modifierName!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.networkServiceName != nil {
            map["networkServiceName"] = self.networkServiceName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.slsLogStore != nil {
            map["slsLogStore"] = self.slsLogStore!
        }
        if self.slsProject != nil {
            map["slsProject"] = self.slsProject!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.state != nil {
            map["state"] = self.state!
        }
        if self.submitToken != nil {
            map["submitToken"] = self.submitToken!
        }
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        if self.volumeIds != nil {
            map["volumeIds"] = self.volumeIds!
        }
        if self.workerSpec != nil {
            var tmp : [Any] = []
            for k in self.workerSpec! {
                tmp.append(k.toMap())
            }
            map["workerSpec"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["createTime"] as? Int64 {
            self.createTime = value
        }
        if let value = dict["creator"] as? String {
            self.creator = value
        }
        if let value = dict["creatorName"] as? String {
            self.creatorName = value
        }
        if let value = dict["dashboardUrl"] as? String {
            self.dashboardUrl = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["enableMetricsUpload"] as? Bool {
            self.enableMetricsUpload = value
        }
        if let value = dict["extraParam"] as? String {
            self.extraParam = value
        }
        if let value = dict["grpcEndpoint"] as? String {
            self.grpcEndpoint = value
        }
        if let value = dict["headSpec"] as? [String: Any?] {
            var model = GetRayClusterResponseBody.HeadSpec()
            model.fromMap(value)
            self.headSpec = model
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["instances"] as? [Any?] {
            var tmp : [GetRayClusterResponseBody.Instances] = []
            for v in value {
                if v != nil {
                    var model = GetRayClusterResponseBody.Instances()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.instances = tmp
        }
        if let value = dict["jobUrl"] as? String {
            self.jobUrl = value
        }
        if let value = dict["jobUrlInner"] as? String {
            self.jobUrlInner = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["modified"] as? Bool {
            self.modified = value
        }
        if let value = dict["modifiedTime"] as? Int64 {
            self.modifiedTime = value
        }
        if let value = dict["modifier"] as? String {
            self.modifier = value
        }
        if let value = dict["modifierName"] as? String {
            self.modifierName = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["networkServiceName"] as? String {
            self.networkServiceName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["slsLogStore"] as? String {
            self.slsLogStore = value
        }
        if let value = dict["slsProject"] as? String {
            self.slsProject = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
        if let value = dict["submitToken"] as? String {
            self.submitToken = value
        }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
        if let value = dict["volumeIds"] as? [String] {
            self.volumeIds = value
        }
        if let value = dict["workerSpec"] as? [Any?] {
            var tmp : [GetRayClusterResponseBody.WorkerSpec] = []
            for v in value {
                if v != nil {
                    var model = GetRayClusterResponseBody.WorkerSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.workerSpec = tmp
        }
    }
}

public class GetRayClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRayClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRayClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRayJobRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetRayJobResponseBody : Tea.TeaModel {
    public class GuHours : Tea.TeaModel {
        public var gpuHours: Double?

        public var gpuSpec: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.gpuHours != nil {
                map["gpuHours"] = self.gpuHours!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["gpuHours"] as? Double {
                self.gpuHours = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
        }
    }
    public class HeadSpec : Tea.TeaModel {
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var enableAutoScaling: Bool?

        public var gpuSpec: String?

        public var idleTimeoutSeconds: Int32?

        public var memory: String?

        public var queueName: String?

        public var replica: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.enableAutoScaling != nil {
                map["enableAutoScaling"] = self.enableAutoScaling!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.idleTimeoutSeconds != nil {
                map["idleTimeoutSeconds"] = self.idleTimeoutSeconds!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["enableAutoScaling"] as? Bool {
                self.enableAutoScaling = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["idleTimeoutSeconds"] as? Int32 {
                self.idleTimeoutSeconds = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
        }
    }
    public class WorkerSpecs : Tea.TeaModel {
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var gpuSpec: String?

        public var groupName: String?

        public var maxReplica: Int32?

        public var memory: String?

        public var minReplica: Int32?

        public var queueName: String?

        public var replica: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            if self.maxReplica != nil {
                map["maxReplica"] = self.maxReplica!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.minReplica != nil {
                map["minReplica"] = self.minReplica!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
            if let value = dict["maxReplica"] as? Int32 {
                self.maxReplica = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["minReplica"] as? Int32 {
                self.minReplica = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
        }
    }
    public var activeDeadlineSeconds: Int32?

    public var backoffLimit: Int32?

    public var clusterState: String?

    public var creatorName: String?

    public var cuHours: Double?

    public var dashboardUrl: String?

    public var dashboardUrlExtra: [String]?

    public var displayReleaseVersion: String?

    public var duration: Int64?

    public var endTime: Int64?

    public var entrypoint: String?

    public var entrypointMemory: String?

    public var entrypointNumCpus: String?

    public var entrypointNumGpus: String?

    public var entrypointResources: String?

    public var extraParam: String?

    public var guHours: GetRayJobResponseBody.GuHours?

    public var headSpec: GetRayJobResponseBody.HeadSpec?

    public var logBucketName: String?

    public var logPath: String?

    public var message: String?

    public var metadataJson: String?

    public var name: String?

    public var networkServiceName: String?

    public var requestId: String?

    public var runtimeEnvJson: String?

    public var shutdownAfterJobFinishes: Bool?

    public var startTime: Int64?

    public var status: String?

    public var submissionId: String?

    public var submissionMode: String?

    public var submitTime: Int64?

    public var tags: [Tag]?

    public var taskBizId: String?

    public var ttlSecondsAfterFinished: Int32?

    public var volumeIds: [String]?

    public var workerSpecs: [GetRayJobResponseBody.WorkerSpecs]?

    public var workingDir: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.guHours?.validate()
        try self.headSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.activeDeadlineSeconds != nil {
            map["activeDeadlineSeconds"] = self.activeDeadlineSeconds!
        }
        if self.backoffLimit != nil {
            map["backoffLimit"] = self.backoffLimit!
        }
        if self.clusterState != nil {
            map["clusterState"] = self.clusterState!
        }
        if self.creatorName != nil {
            map["creatorName"] = self.creatorName!
        }
        if self.cuHours != nil {
            map["cuHours"] = self.cuHours!
        }
        if self.dashboardUrl != nil {
            map["dashboardUrl"] = self.dashboardUrl!
        }
        if self.dashboardUrlExtra != nil {
            map["dashboardUrlExtra"] = self.dashboardUrlExtra!
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.duration != nil {
            map["duration"] = self.duration!
        }
        if self.endTime != nil {
            map["endTime"] = self.endTime!
        }
        if self.entrypoint != nil {
            map["entrypoint"] = self.entrypoint!
        }
        if self.entrypointMemory != nil {
            map["entrypointMemory"] = self.entrypointMemory!
        }
        if self.entrypointNumCpus != nil {
            map["entrypointNumCpus"] = self.entrypointNumCpus!
        }
        if self.entrypointNumGpus != nil {
            map["entrypointNumGpus"] = self.entrypointNumGpus!
        }
        if self.entrypointResources != nil {
            map["entrypointResources"] = self.entrypointResources!
        }
        if self.extraParam != nil {
            map["extraParam"] = self.extraParam!
        }
        if self.guHours != nil {
            map["guHours"] = self.guHours?.toMap()
        }
        if self.headSpec != nil {
            map["headSpec"] = self.headSpec?.toMap()
        }
        if self.logBucketName != nil {
            map["logBucketName"] = self.logBucketName!
        }
        if self.logPath != nil {
            map["logPath"] = self.logPath!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.metadataJson != nil {
            map["metadataJson"] = self.metadataJson!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.networkServiceName != nil {
            map["networkServiceName"] = self.networkServiceName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.runtimeEnvJson != nil {
            map["runtimeEnvJson"] = self.runtimeEnvJson!
        }
        if self.shutdownAfterJobFinishes != nil {
            map["shutdownAfterJobFinishes"] = self.shutdownAfterJobFinishes!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.submissionId != nil {
            map["submissionId"] = self.submissionId!
        }
        if self.submissionMode != nil {
            map["submissionMode"] = self.submissionMode!
        }
        if self.submitTime != nil {
            map["submitTime"] = self.submitTime!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        if self.taskBizId != nil {
            map["taskBizId"] = self.taskBizId!
        }
        if self.ttlSecondsAfterFinished != nil {
            map["ttlSecondsAfterFinished"] = self.ttlSecondsAfterFinished!
        }
        if self.volumeIds != nil {
            map["volumeIds"] = self.volumeIds!
        }
        if self.workerSpecs != nil {
            var tmp : [Any] = []
            for k in self.workerSpecs! {
                tmp.append(k.toMap())
            }
            map["workerSpecs"] = tmp
        }
        if self.workingDir != nil {
            map["workingDir"] = self.workingDir!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["activeDeadlineSeconds"] as? Int32 {
            self.activeDeadlineSeconds = value
        }
        if let value = dict["backoffLimit"] as? Int32 {
            self.backoffLimit = value
        }
        if let value = dict["clusterState"] as? String {
            self.clusterState = value
        }
        if let value = dict["creatorName"] as? String {
            self.creatorName = value
        }
        if let value = dict["cuHours"] as? Double {
            self.cuHours = value
        }
        if let value = dict["dashboardUrl"] as? String {
            self.dashboardUrl = value
        }
        if let value = dict["dashboardUrlExtra"] as? [String] {
            self.dashboardUrlExtra = value
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["duration"] as? Int64 {
            self.duration = value
        }
        if let value = dict["endTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["entrypoint"] as? String {
            self.entrypoint = value
        }
        if let value = dict["entrypointMemory"] as? String {
            self.entrypointMemory = value
        }
        if let value = dict["entrypointNumCpus"] as? String {
            self.entrypointNumCpus = value
        }
        if let value = dict["entrypointNumGpus"] as? String {
            self.entrypointNumGpus = value
        }
        if let value = dict["entrypointResources"] as? String {
            self.entrypointResources = value
        }
        if let value = dict["extraParam"] as? String {
            self.extraParam = value
        }
        if let value = dict["guHours"] as? [String: Any?] {
            var model = GetRayJobResponseBody.GuHours()
            model.fromMap(value)
            self.guHours = model
        }
        if let value = dict["headSpec"] as? [String: Any?] {
            var model = GetRayJobResponseBody.HeadSpec()
            model.fromMap(value)
            self.headSpec = model
        }
        if let value = dict["logBucketName"] as? String {
            self.logBucketName = value
        }
        if let value = dict["logPath"] as? String {
            self.logPath = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["metadataJson"] as? String {
            self.metadataJson = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["networkServiceName"] as? String {
            self.networkServiceName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["runtimeEnvJson"] as? String {
            self.runtimeEnvJson = value
        }
        if let value = dict["shutdownAfterJobFinishes"] as? Bool {
            self.shutdownAfterJobFinishes = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["submissionId"] as? String {
            self.submissionId = value
        }
        if let value = dict["submissionMode"] as? String {
            self.submissionMode = value
        }
        if let value = dict["submitTime"] as? Int64 {
            self.submitTime = value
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
        if let value = dict["taskBizId"] as? String {
            self.taskBizId = value
        }
        if let value = dict["ttlSecondsAfterFinished"] as? Int32 {
            self.ttlSecondsAfterFinished = value
        }
        if let value = dict["volumeIds"] as? [String] {
            self.volumeIds = value
        }
        if let value = dict["workerSpecs"] as? [Any?] {
            var tmp : [GetRayJobResponseBody.WorkerSpecs] = []
            for v in value {
                if v != nil {
                    var model = GetRayJobResponseBody.WorkerSpecs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.workerSpecs = tmp
        }
        if let value = dict["workingDir"] as? String {
            self.workingDir = value
        }
    }
}

public class GetRayJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRayJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRayJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRayLogRequest : Tea.TeaModel {
    public var bucketName: String?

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
        if self.bucketName != nil {
            map["bucketName"] = self.bucketName!
        }
        if self.path != nil {
            map["path"] = self.path!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["path"] as? String {
            self.path = value
        }
    }
}

public class GetRayLogResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var accessUrl: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessUrl != nil {
                map["accessUrl"] = self.accessUrl!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["accessUrl"] as? String {
                self.accessUrl = value
            }
        }
    }
    public var code: String?

    public var data: GetRayLogResponseBody.Data?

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetRayLogResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetRayLogResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRayLogResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRayLogResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRunConfigurationRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetRunConfigurationResponseBody : Tea.TeaModel {
    public class RunConfiguration : Tea.TeaModel {
        public class ApplicationConfigs : Tea.TeaModel {
            public var configFileName: String?

            public var configItemKey: String?

            public var configItemValue: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.configFileName != nil {
                    map["configFileName"] = self.configFileName!
                }
                if self.configItemKey != nil {
                    map["configItemKey"] = self.configItemKey!
                }
                if self.configItemValue != nil {
                    map["configItemValue"] = self.configItemValue!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["configFileName"] as? String {
                    self.configFileName = value
                }
                if let value = dict["configItemKey"] as? String {
                    self.configItemKey = value
                }
                if let value = dict["configItemValue"] as? String {
                    self.configItemValue = value
                }
            }
        }
        public class LogConfig : Tea.TeaModel {
            public var logLevel: String?

            public var logPath: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.logLevel != nil {
                    map["LogLevel"] = self.logLevel!
                }
                if self.logPath != nil {
                    map["LogPath"] = self.logPath!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["LogLevel"] as? String {
                    self.logLevel = value
                }
                if let value = dict["LogPath"] as? String {
                    self.logPath = value
                }
            }
        }
        public var applicationConfigs: [GetRunConfigurationResponseBody.RunConfiguration.ApplicationConfigs]?

        public var logConfig: GetRunConfigurationResponseBody.RunConfiguration.LogConfig?

        public var runtimeConfigs: [Tag]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.logConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.applicationConfigs != nil {
                var tmp : [Any] = []
                for k in self.applicationConfigs! {
                    tmp.append(k.toMap())
                }
                map["applicationConfigs"] = tmp
            }
            if self.logConfig != nil {
                map["logConfig"] = self.logConfig?.toMap()
            }
            if self.runtimeConfigs != nil {
                var tmp : [Any] = []
                for k in self.runtimeConfigs! {
                    tmp.append(k.toMap())
                }
                map["runtimeConfigs"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["applicationConfigs"] as? [Any?] {
                var tmp : [GetRunConfigurationResponseBody.RunConfiguration.ApplicationConfigs] = []
                for v in value {
                    if v != nil {
                        var model = GetRunConfigurationResponseBody.RunConfiguration.ApplicationConfigs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.applicationConfigs = tmp
            }
            if let value = dict["logConfig"] as? [String: Any?] {
                var model = GetRunConfigurationResponseBody.RunConfiguration.LogConfig()
                model.fromMap(value)
                self.logConfig = model
            }
            if let value = dict["runtimeConfigs"] as? [Any?] {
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
                self.runtimeConfigs = tmp
            }
        }
    }
    public var requestId: String?

    public var runConfiguration: GetRunConfigurationResponseBody.RunConfiguration?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.runConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.runConfiguration != nil {
            map["runConfiguration"] = self.runConfiguration?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["runConfiguration"] as? [String: Any?] {
            var model = GetRunConfigurationResponseBody.RunConfiguration()
            model.fromMap(value)
            self.runConfiguration = model
        }
    }
}

public class GetRunConfigurationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRunConfigurationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRunConfigurationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSessionClusterRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetSessionClusterResponseBody : Tea.TeaModel {
    public class SessionCluster : Tea.TeaModel {
        public class ApplicationConfigs : Tea.TeaModel {
            public var configFileName: String?

            public var configItemKey: String?

            public var configItemValue: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.configFileName != nil {
                    map["configFileName"] = self.configFileName!
                }
                if self.configItemKey != nil {
                    map["configItemKey"] = self.configItemKey!
                }
                if self.configItemValue != nil {
                    map["configItemValue"] = self.configItemValue!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["configFileName"] as? String {
                    self.configFileName = value
                }
                if let value = dict["configItemKey"] as? String {
                    self.configItemKey = value
                }
                if let value = dict["configItemValue"] as? String {
                    self.configItemValue = value
                }
            }
        }
        public class AutoStartConfiguration : Tea.TeaModel {
            public var enable: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
            }
        }
        public class AutoStopConfiguration : Tea.TeaModel {
            public var enable: Bool?

            public var idleTimeoutMinutes: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.idleTimeoutMinutes != nil {
                    map["idleTimeoutMinutes"] = self.idleTimeoutMinutes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["idleTimeoutMinutes"] as? Int32 {
                    self.idleTimeoutMinutes = value
                }
            }
        }
        public class StateChangeReason : Tea.TeaModel {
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
        public var applicationConfigs: [GetSessionClusterResponseBody.SessionCluster.ApplicationConfigs]?

        public var autoStartConfiguration: GetSessionClusterResponseBody.SessionCluster.AutoStartConfiguration?

        public var autoStopConfiguration: GetSessionClusterResponseBody.SessionCluster.AutoStopConfiguration?

        public var connectionToken: String?

        public var displayReleaseVersion: String?

        public var domain: String?

        public var domainInner: String?

        public var draftId: String?

        public var envId: String?

        public var extra: String?

        public var fusion: Bool?

        public var gmtCreate: Int64?

        public var kind: String?

        public var name: String?

        public var publicEndpointEnabled: Bool?

        public var queueName: String?

        public var releaseVersion: String?

        public var sessionClusterId: String?

        public var startTime: Int64?

        public var state: String?

        public var stateChangeReason: GetSessionClusterResponseBody.SessionCluster.StateChangeReason?

        public var userId: String?

        public var userName: String?

        public var webUI: String?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.autoStartConfiguration?.validate()
            try self.autoStopConfiguration?.validate()
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.applicationConfigs != nil {
                var tmp : [Any] = []
                for k in self.applicationConfigs! {
                    tmp.append(k.toMap())
                }
                map["applicationConfigs"] = tmp
            }
            if self.autoStartConfiguration != nil {
                map["autoStartConfiguration"] = self.autoStartConfiguration?.toMap()
            }
            if self.autoStopConfiguration != nil {
                map["autoStopConfiguration"] = self.autoStopConfiguration?.toMap()
            }
            if self.connectionToken != nil {
                map["connectionToken"] = self.connectionToken!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.domain != nil {
                map["domain"] = self.domain!
            }
            if self.domainInner != nil {
                map["domainInner"] = self.domainInner!
            }
            if self.draftId != nil {
                map["draftId"] = self.draftId!
            }
            if self.envId != nil {
                map["envId"] = self.envId!
            }
            if self.extra != nil {
                map["extra"] = self.extra!
            }
            if self.fusion != nil {
                map["fusion"] = self.fusion!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.kind != nil {
                map["kind"] = self.kind!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.publicEndpointEnabled != nil {
                map["publicEndpointEnabled"] = self.publicEndpointEnabled!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.releaseVersion != nil {
                map["releaseVersion"] = self.releaseVersion!
            }
            if self.sessionClusterId != nil {
                map["sessionClusterId"] = self.sessionClusterId!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.userId != nil {
                map["userId"] = self.userId!
            }
            if self.userName != nil {
                map["userName"] = self.userName!
            }
            if self.webUI != nil {
                map["webUI"] = self.webUI!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["applicationConfigs"] as? [Any?] {
                var tmp : [GetSessionClusterResponseBody.SessionCluster.ApplicationConfigs] = []
                for v in value {
                    if v != nil {
                        var model = GetSessionClusterResponseBody.SessionCluster.ApplicationConfigs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.applicationConfigs = tmp
            }
            if let value = dict["autoStartConfiguration"] as? [String: Any?] {
                var model = GetSessionClusterResponseBody.SessionCluster.AutoStartConfiguration()
                model.fromMap(value)
                self.autoStartConfiguration = model
            }
            if let value = dict["autoStopConfiguration"] as? [String: Any?] {
                var model = GetSessionClusterResponseBody.SessionCluster.AutoStopConfiguration()
                model.fromMap(value)
                self.autoStopConfiguration = model
            }
            if let value = dict["connectionToken"] as? String {
                self.connectionToken = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["domain"] as? String {
                self.domain = value
            }
            if let value = dict["domainInner"] as? String {
                self.domainInner = value
            }
            if let value = dict["draftId"] as? String {
                self.draftId = value
            }
            if let value = dict["envId"] as? String {
                self.envId = value
            }
            if let value = dict["extra"] as? String {
                self.extra = value
            }
            if let value = dict["fusion"] as? Bool {
                self.fusion = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["kind"] as? String {
                self.kind = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["publicEndpointEnabled"] as? Bool {
                self.publicEndpointEnabled = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["releaseVersion"] as? String {
                self.releaseVersion = value
            }
            if let value = dict["sessionClusterId"] as? String {
                self.sessionClusterId = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = GetSessionClusterResponseBody.SessionCluster.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["userId"] as? String {
                self.userId = value
            }
            if let value = dict["userName"] as? String {
                self.userName = value
            }
            if let value = dict["webUI"] as? String {
                self.webUI = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var requestId: String?

    public var sessionCluster: GetSessionClusterResponseBody.SessionCluster?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.sessionCluster?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.sessionCluster != nil {
            map["sessionCluster"] = self.sessionCluster?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["sessionCluster"] as? [String: Any?] {
            var model = GetSessionClusterResponseBody.SessionCluster()
            model.fromMap(value)
            self.sessionCluster = model
        }
    }
}

public class GetSessionClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSessionClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetSessionClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSqlStatementRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetSqlStatementResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class SqlOutputs : Tea.TeaModel {
            public var rows: String?

            public var rowsFilePath: String?

            public var schema: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.rows != nil {
                    map["rows"] = self.rows!
                }
                if self.rowsFilePath != nil {
                    map["rowsFilePath"] = self.rowsFilePath!
                }
                if self.schema != nil {
                    map["schema"] = self.schema!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["rows"] as? String {
                    self.rows = value
                }
                if let value = dict["rowsFilePath"] as? String {
                    self.rowsFilePath = value
                }
                if let value = dict["schema"] as? String {
                    self.schema = value
                }
            }
        }
        public var executionTime: [Int64]?

        public var sqlErrorCode: String?

        public var sqlErrorMessage: String?

        public var sqlOutputs: [GetSqlStatementResponseBody.Data.SqlOutputs]?

        public var state: String?

        public var statementId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.executionTime != nil {
                map["executionTime"] = self.executionTime!
            }
            if self.sqlErrorCode != nil {
                map["sqlErrorCode"] = self.sqlErrorCode!
            }
            if self.sqlErrorMessage != nil {
                map["sqlErrorMessage"] = self.sqlErrorMessage!
            }
            if self.sqlOutputs != nil {
                var tmp : [Any] = []
                for k in self.sqlOutputs! {
                    tmp.append(k.toMap())
                }
                map["sqlOutputs"] = tmp
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.statementId != nil {
                map["statementId"] = self.statementId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["executionTime"] as? [Int64] {
                self.executionTime = value
            }
            if let value = dict["sqlErrorCode"] as? String {
                self.sqlErrorCode = value
            }
            if let value = dict["sqlErrorMessage"] as? String {
                self.sqlErrorMessage = value
            }
            if let value = dict["sqlOutputs"] as? [Any?] {
                var tmp : [GetSqlStatementResponseBody.Data.SqlOutputs] = []
                for v in value {
                    if v != nil {
                        var model = GetSqlStatementResponseBody.Data.SqlOutputs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.sqlOutputs = tmp
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["statementId"] as? String {
                self.statementId = value
            }
        }
    }
    public var data: GetSqlStatementResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = GetSqlStatementResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetSqlStatementResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSqlStatementResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetSqlStatementResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTemplateRequest : Tea.TeaModel {
    public var regionId: String?

    public var templateBizId: String?

    public var templateType: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        if self.templateBizId != nil {
            map["templateBizId"] = self.templateBizId!
        }
        if self.templateType != nil {
            map["templateType"] = self.templateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["templateBizId"] as? String {
            self.templateBizId = value
        }
        if let value = dict["templateType"] as? String {
            self.templateType = value
        }
    }
}

public class GetTemplateResponseBody : Tea.TeaModel {
    public var data: Template?

    public var errorCode: String?

    public var errorMessage: String?

    public var httpStatusCode: String?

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
        if self.data != nil {
            map["data"] = self.data?.toMap()
        }
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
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
        if let value = dict["data"] as? [String: Any?] {
            var model = Template()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["httpStatusCode"] as? String {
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

public class GetWorkspaceRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetWorkspaceResponseBody : Tea.TeaModel {
    public class Workspace : Tea.TeaModel {
        public class Features : Tea.TeaModel {
            public var fineGrainedAuthz: Bool?

            public var systemComponentMetering: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fineGrainedAuthz != nil {
                    map["fineGrainedAuthz"] = self.fineGrainedAuthz!
                }
                if self.systemComponentMetering != nil {
                    map["systemComponentMetering"] = self.systemComponentMetering!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["fineGrainedAuthz"] as? Bool {
                    self.fineGrainedAuthz = value
                }
                if let value = dict["systemComponentMetering"] as? Bool {
                    self.systemComponentMetering = value
                }
            }
        }
        public class PrePaidQuota : Tea.TeaModel {
            public var allocatedResource: String?

            public var autoRenewal: Bool?

            public var createTime: Int64?

            public var expireTime: Int64?

            public var instanceId: String?

            public var maxResource: String?

            public var orderId: String?

            public var paymentStatus: String?

            public var usedResource: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allocatedResource != nil {
                    map["allocatedResource"] = self.allocatedResource!
                }
                if self.autoRenewal != nil {
                    map["autoRenewal"] = self.autoRenewal!
                }
                if self.createTime != nil {
                    map["createTime"] = self.createTime!
                }
                if self.expireTime != nil {
                    map["expireTime"] = self.expireTime!
                }
                if self.instanceId != nil {
                    map["instanceId"] = self.instanceId!
                }
                if self.maxResource != nil {
                    map["maxResource"] = self.maxResource!
                }
                if self.orderId != nil {
                    map["orderId"] = self.orderId!
                }
                if self.paymentStatus != nil {
                    map["paymentStatus"] = self.paymentStatus!
                }
                if self.usedResource != nil {
                    map["usedResource"] = self.usedResource!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["allocatedResource"] as? String {
                    self.allocatedResource = value
                }
                if let value = dict["autoRenewal"] as? Bool {
                    self.autoRenewal = value
                }
                if let value = dict["createTime"] as? Int64 {
                    self.createTime = value
                }
                if let value = dict["expireTime"] as? Int64 {
                    self.expireTime = value
                }
                if let value = dict["instanceId"] as? String {
                    self.instanceId = value
                }
                if let value = dict["maxResource"] as? String {
                    self.maxResource = value
                }
                if let value = dict["orderId"] as? String {
                    self.orderId = value
                }
                if let value = dict["paymentStatus"] as? String {
                    self.paymentStatus = value
                }
                if let value = dict["usedResource"] as? String {
                    self.usedResource = value
                }
            }
        }
        public class PrePaidQuotaGpu : Tea.TeaModel {
            public var autoRenewal: Bool?

            public var cpuCoreCount: String?

            public var createTime: Int64?

            public var expireTime: Int64?

            public var gpuAmount: Int32?

            public var gpuMachineNum: Int32?

            public var gpuMemorySize: Int64?

            public var gpuNum: Int32?

            public var gpuSpec: String?

            public var instanceId: String?

            public var instanceTypeFamily: String?

            public var instanceTypeId: String?

            public var memorySize: String?

            public var orderId: String?

            public var paymentStatus: String?

            public override init() {
                super.init()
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
                    map["autoRenewal"] = self.autoRenewal!
                }
                if self.cpuCoreCount != nil {
                    map["cpuCoreCount"] = self.cpuCoreCount!
                }
                if self.createTime != nil {
                    map["createTime"] = self.createTime!
                }
                if self.expireTime != nil {
                    map["expireTime"] = self.expireTime!
                }
                if self.gpuAmount != nil {
                    map["gpuAmount"] = self.gpuAmount!
                }
                if self.gpuMachineNum != nil {
                    map["gpuMachineNum"] = self.gpuMachineNum!
                }
                if self.gpuMemorySize != nil {
                    map["gpuMemorySize"] = self.gpuMemorySize!
                }
                if self.gpuNum != nil {
                    map["gpuNum"] = self.gpuNum!
                }
                if self.gpuSpec != nil {
                    map["gpuSpec"] = self.gpuSpec!
                }
                if self.instanceId != nil {
                    map["instanceId"] = self.instanceId!
                }
                if self.instanceTypeFamily != nil {
                    map["instanceTypeFamily"] = self.instanceTypeFamily!
                }
                if self.instanceTypeId != nil {
                    map["instanceTypeId"] = self.instanceTypeId!
                }
                if self.memorySize != nil {
                    map["memorySize"] = self.memorySize!
                }
                if self.orderId != nil {
                    map["orderId"] = self.orderId!
                }
                if self.paymentStatus != nil {
                    map["paymentStatus"] = self.paymentStatus!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["autoRenewal"] as? Bool {
                    self.autoRenewal = value
                }
                if let value = dict["cpuCoreCount"] as? String {
                    self.cpuCoreCount = value
                }
                if let value = dict["createTime"] as? Int64 {
                    self.createTime = value
                }
                if let value = dict["expireTime"] as? Int64 {
                    self.expireTime = value
                }
                if let value = dict["gpuAmount"] as? Int32 {
                    self.gpuAmount = value
                }
                if let value = dict["gpuMachineNum"] as? Int32 {
                    self.gpuMachineNum = value
                }
                if let value = dict["gpuMemorySize"] as? Int64 {
                    self.gpuMemorySize = value
                }
                if let value = dict["gpuNum"] as? Int32 {
                    self.gpuNum = value
                }
                if let value = dict["gpuSpec"] as? String {
                    self.gpuSpec = value
                }
                if let value = dict["instanceId"] as? String {
                    self.instanceId = value
                }
                if let value = dict["instanceTypeFamily"] as? String {
                    self.instanceTypeFamily = value
                }
                if let value = dict["instanceTypeId"] as? String {
                    self.instanceTypeId = value
                }
                if let value = dict["memorySize"] as? String {
                    self.memorySize = value
                }
                if let value = dict["orderId"] as? String {
                    self.orderId = value
                }
                if let value = dict["paymentStatus"] as? String {
                    self.paymentStatus = value
                }
            }
        }
        public class StateChangeReason : Tea.TeaModel {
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
        public var autoRenew: Bool?

        public var autoRenewPeriod: Int32?

        public var autoRenewPeriodUnit: String?

        public var createTime: Int64?

        public var dlfCatalogId: String?

        public var dlfType: String?

        public var duration: Int32?

        public var endTime: Int64?

        public var failReason: String?

        public var features: GetWorkspaceResponseBody.Workspace.Features?

        public var gpuSpec: [String]?

        public var ipWhiteList: [String]?

        public var paymentDurationUnit: String?

        public var paymentStatus: String?

        public var paymentType: String?

        public var prePaidQuota: GetWorkspaceResponseBody.Workspace.PrePaidQuota?

        public var prePaidQuotaGpu: [GetWorkspaceResponseBody.Workspace.PrePaidQuotaGpu]?

        public var ramRoleName: String?

        public var regionId: String?

        public var releaseType: String?

        public var resourceGroupId: String?

        public var resourceOwnerId: String?

        public var resourceSpec: String?

        public var stateChangeReason: GetWorkspaceResponseBody.Workspace.StateChangeReason?

        public var storage: String?

        public var tags: [GetWorkspaceResponseBody.Workspace.Tags]?

        public var workspaceId: String?

        public var workspaceName: String?

        public var workspaceStatus: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.features?.validate()
            try self.prePaidQuota?.validate()
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.autoRenew != nil {
                map["autoRenew"] = self.autoRenew!
            }
            if self.autoRenewPeriod != nil {
                map["autoRenewPeriod"] = self.autoRenewPeriod!
            }
            if self.autoRenewPeriodUnit != nil {
                map["autoRenewPeriodUnit"] = self.autoRenewPeriodUnit!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.dlfCatalogId != nil {
                map["dlfCatalogId"] = self.dlfCatalogId!
            }
            if self.dlfType != nil {
                map["dlfType"] = self.dlfType!
            }
            if self.duration != nil {
                map["duration"] = self.duration!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.failReason != nil {
                map["failReason"] = self.failReason!
            }
            if self.features != nil {
                map["features"] = self.features?.toMap()
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.ipWhiteList != nil {
                map["ipWhiteList"] = self.ipWhiteList!
            }
            if self.paymentDurationUnit != nil {
                map["paymentDurationUnit"] = self.paymentDurationUnit!
            }
            if self.paymentStatus != nil {
                map["paymentStatus"] = self.paymentStatus!
            }
            if self.paymentType != nil {
                map["paymentType"] = self.paymentType!
            }
            if self.prePaidQuota != nil {
                map["prePaidQuota"] = self.prePaidQuota?.toMap()
            }
            if self.prePaidQuotaGpu != nil {
                var tmp : [Any] = []
                for k in self.prePaidQuotaGpu! {
                    tmp.append(k.toMap())
                }
                map["prePaidQuotaGpu"] = tmp
            }
            if self.ramRoleName != nil {
                map["ramRoleName"] = self.ramRoleName!
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.releaseType != nil {
                map["releaseType"] = self.releaseType!
            }
            if self.resourceGroupId != nil {
                map["resourceGroupId"] = self.resourceGroupId!
            }
            if self.resourceOwnerId != nil {
                map["resourceOwnerId"] = self.resourceOwnerId!
            }
            if self.resourceSpec != nil {
                map["resourceSpec"] = self.resourceSpec!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.storage != nil {
                map["storage"] = self.storage!
            }
            if self.tags != nil {
                var tmp : [Any] = []
                for k in self.tags! {
                    tmp.append(k.toMap())
                }
                map["tags"] = tmp
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            if self.workspaceName != nil {
                map["workspaceName"] = self.workspaceName!
            }
            if self.workspaceStatus != nil {
                map["workspaceStatus"] = self.workspaceStatus!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["autoRenew"] as? Bool {
                self.autoRenew = value
            }
            if let value = dict["autoRenewPeriod"] as? Int32 {
                self.autoRenewPeriod = value
            }
            if let value = dict["autoRenewPeriodUnit"] as? String {
                self.autoRenewPeriodUnit = value
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["dlfCatalogId"] as? String {
                self.dlfCatalogId = value
            }
            if let value = dict["dlfType"] as? String {
                self.dlfType = value
            }
            if let value = dict["duration"] as? Int32 {
                self.duration = value
            }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["failReason"] as? String {
                self.failReason = value
            }
            if let value = dict["features"] as? [String: Any?] {
                var model = GetWorkspaceResponseBody.Workspace.Features()
                model.fromMap(value)
                self.features = model
            }
            if let value = dict["gpuSpec"] as? [String] {
                self.gpuSpec = value
            }
            if let value = dict["ipWhiteList"] as? [String] {
                self.ipWhiteList = value
            }
            if let value = dict["paymentDurationUnit"] as? String {
                self.paymentDurationUnit = value
            }
            if let value = dict["paymentStatus"] as? String {
                self.paymentStatus = value
            }
            if let value = dict["paymentType"] as? String {
                self.paymentType = value
            }
            if let value = dict["prePaidQuota"] as? [String: Any?] {
                var model = GetWorkspaceResponseBody.Workspace.PrePaidQuota()
                model.fromMap(value)
                self.prePaidQuota = model
            }
            if let value = dict["prePaidQuotaGpu"] as? [Any?] {
                var tmp : [GetWorkspaceResponseBody.Workspace.PrePaidQuotaGpu] = []
                for v in value {
                    if v != nil {
                        var model = GetWorkspaceResponseBody.Workspace.PrePaidQuotaGpu()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.prePaidQuotaGpu = tmp
            }
            if let value = dict["ramRoleName"] as? String {
                self.ramRoleName = value
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["releaseType"] as? String {
                self.releaseType = value
            }
            if let value = dict["resourceGroupId"] as? String {
                self.resourceGroupId = value
            }
            if let value = dict["resourceOwnerId"] as? String {
                self.resourceOwnerId = value
            }
            if let value = dict["resourceSpec"] as? String {
                self.resourceSpec = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = GetWorkspaceResponseBody.Workspace.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["storage"] as? String {
                self.storage = value
            }
            if let value = dict["tags"] as? [Any?] {
                var tmp : [GetWorkspaceResponseBody.Workspace.Tags] = []
                for v in value {
                    if v != nil {
                        var model = GetWorkspaceResponseBody.Workspace.Tags()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tags = tmp
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
            if let value = dict["workspaceName"] as? String {
                self.workspaceName = value
            }
            if let value = dict["workspaceStatus"] as? String {
                self.workspaceStatus = value
            }
        }
    }
    public var requestId: String?

    public var workspace: GetWorkspaceResponseBody.Workspace?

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
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.workspace != nil {
            map["workspace"] = self.workspace?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["workspace"] as? [String: Any?] {
            var model = GetWorkspaceResponseBody.Workspace()
            model.fromMap(value)
            self.workspace = model
        }
    }
}

public class GetWorkspaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetWorkspaceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetWorkspaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetWorkspaceOperationRequest : Tea.TeaModel {
    public var operationId: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.operationId != nil {
            map["operationId"] = self.operationId!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["operationId"] as? String {
            self.operationId = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GetWorkspaceOperationResponseBody : Tea.TeaModel {
    public class Operation : Tea.TeaModel {
        public class StateChangeReason : Tea.TeaModel {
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
        public var description_: String?

        public var endTime: Int64?

        public var failReason: String?

        public var operationData: String?

        public var operationId: String?

        public var operationType: String?

        public var resourceType: String?

        public var startTime: Int64?

        public var stateChangeReason: GetWorkspaceOperationResponseBody.Operation.StateChangeReason?

        public var status: String?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.failReason != nil {
                map["failReason"] = self.failReason!
            }
            if self.operationData != nil {
                map["operationData"] = self.operationData!
            }
            if self.operationId != nil {
                map["operationId"] = self.operationId!
            }
            if self.operationType != nil {
                map["operationType"] = self.operationType!
            }
            if self.resourceType != nil {
                map["resourceType"] = self.resourceType!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["failReason"] as? String {
                self.failReason = value
            }
            if let value = dict["operationData"] as? String {
                self.operationData = value
            }
            if let value = dict["operationId"] as? String {
                self.operationId = value
            }
            if let value = dict["operationType"] as? String {
                self.operationType = value
            }
            if let value = dict["resourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = GetWorkspaceOperationResponseBody.Operation.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var operation: GetWorkspaceOperationResponseBody.Operation?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.operation?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.operation != nil {
            map["operation"] = self.operation?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["operation"] as? [String: Any?] {
            var model = GetWorkspaceOperationResponseBody.Operation()
            model.fromMap(value)
            self.operation = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetWorkspaceOperationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetWorkspaceOperationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetWorkspaceOperationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GrantRoleToUsersRequest : Tea.TeaModel {
    public var roleArn: String?

    public var userArns: [String]?

    public var regionId: String?

    public override init() {
        super.init()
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
        if self.userArns != nil {
            map["userArns"] = self.userArns!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["roleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["userArns"] as? [String] {
            self.userArns = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class GrantRoleToUsersResponseBody : Tea.TeaModel {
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

public class GrantRoleToUsersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GrantRoleToUsersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GrantRoleToUsersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCatalogsRequest : Tea.TeaModel {
    public var environment: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.environment != nil {
            map["environment"] = self.environment!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["environment"] as? String {
            self.environment = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListCatalogsResponseBody : Tea.TeaModel {
    public class Catalogs : Tea.TeaModel {
        public var alias: String?

        public var catalogId: String?

        public var catalogProvider: String?

        public var catalogType: String?

        public var environments: [String]?

        public var extras: [String: String]?

        public var gmtCreate: Int64?

        public var gmtModified: Int64?

        public var resourceOwnerId: String?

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
            if self.alias != nil {
                map["alias"] = self.alias!
            }
            if self.catalogId != nil {
                map["catalogId"] = self.catalogId!
            }
            if self.catalogProvider != nil {
                map["catalogProvider"] = self.catalogProvider!
            }
            if self.catalogType != nil {
                map["catalogType"] = self.catalogType!
            }
            if self.environments != nil {
                map["environments"] = self.environments!
            }
            if self.extras != nil {
                map["extras"] = self.extras!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["gmtModified"] = self.gmtModified!
            }
            if self.resourceOwnerId != nil {
                map["resourceOwnerId"] = self.resourceOwnerId!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["alias"] as? String {
                self.alias = value
            }
            if let value = dict["catalogId"] as? String {
                self.catalogId = value
            }
            if let value = dict["catalogProvider"] as? String {
                self.catalogProvider = value
            }
            if let value = dict["catalogType"] as? String {
                self.catalogType = value
            }
            if let value = dict["environments"] as? [String] {
                self.environments = value
            }
            if let value = dict["extras"] as? [String: String] {
                self.extras = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["gmtModified"] as? Int64 {
                self.gmtModified = value
            }
            if let value = dict["resourceOwnerId"] as? String {
                self.resourceOwnerId = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var catalogs: [ListCatalogsResponseBody.Catalogs]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.catalogs != nil {
            var tmp : [Any] = []
            for k in self.catalogs! {
                tmp.append(k.toMap())
            }
            map["catalogs"] = tmp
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
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogs"] as? [Any?] {
            var tmp : [ListCatalogsResponseBody.Catalogs] = []
            for v in value {
                if v != nil {
                    var model = ListCatalogsResponseBody.Catalogs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.catalogs = tmp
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
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListCatalogsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCatalogsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListCatalogsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListExecutorLogsRequest : Tea.TeaModel {
    public var logType: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.logType != nil {
            map["logType"] = self.logType!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["logType"] as? String {
            self.logType = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListExecutorLogsResponseBody : Tea.TeaModel {
    public class Logs : Tea.TeaModel {
        public var fileName: String?

        public var fileSize: Int64?

        public var logName: String?

        public var logType: String?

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
            if self.fileName != nil {
                map["fileName"] = self.fileName!
            }
            if self.fileSize != nil {
                map["fileSize"] = self.fileSize!
            }
            if self.logName != nil {
                map["logName"] = self.logName!
            }
            if self.logType != nil {
                map["logType"] = self.logType!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["fileName"] as? String {
                self.fileName = value
            }
            if let value = dict["fileSize"] as? Int64 {
                self.fileSize = value
            }
            if let value = dict["logName"] as? String {
                self.logName = value
            }
            if let value = dict["logType"] as? String {
                self.logType = value
            }
            if let value = dict["updateTime"] as? Int64 {
                self.updateTime = value
            }
        }
    }
    public var logs: [ListExecutorLogsResponseBody.Logs]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.logs != nil {
            var tmp : [Any] = []
            for k in self.logs! {
                tmp.append(k.toMap())
            }
            map["logs"] = tmp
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
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["logs"] as? [Any?] {
            var tmp : [ListExecutorLogsResponseBody.Logs] = []
            for v in value {
                if v != nil {
                    var model = ListExecutorLogsResponseBody.Logs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.logs = tmp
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
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListExecutorLogsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListExecutorLogsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListExecutorLogsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListJobExecutorsRequest : Tea.TeaModel {
    public var executorType: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var regionId: String?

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
        if self.executorType != nil {
            map["executorType"] = self.executorType!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["executorType"] as? String {
            self.executorType = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class ListJobExecutorsResponseBody : Tea.TeaModel {
    public class Exexutors : Tea.TeaModel {
        public var activeTasks: Int64?

        public var addTime: Int64?

        public var completedTasks: Int64?

        public var diskUsed: Int64?

        public var executorId: String?

        public var executorType: String?

        public var failedTasks: Int64?

        public var hostPort: String?

        public var jobRunId: String?

        public var maxMemory: Int64?

        public var memoryUsed: Int64?

        public var rddBlocks: Int64?

        public var status: String?

        public var totalCores: Int64?

        public var totalDuration: Int64?

        public var totalGCTime: Int64?

        public var totalInputBytes: Int64?

        public var totalShuffleRead: Int64?

        public var totalShuffleWrite: Int64?

        public var totalTasks: Int64?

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
            if self.activeTasks != nil {
                map["activeTasks"] = self.activeTasks!
            }
            if self.addTime != nil {
                map["addTime"] = self.addTime!
            }
            if self.completedTasks != nil {
                map["completedTasks"] = self.completedTasks!
            }
            if self.diskUsed != nil {
                map["diskUsed"] = self.diskUsed!
            }
            if self.executorId != nil {
                map["executorId"] = self.executorId!
            }
            if self.executorType != nil {
                map["executorType"] = self.executorType!
            }
            if self.failedTasks != nil {
                map["failedTasks"] = self.failedTasks!
            }
            if self.hostPort != nil {
                map["hostPort"] = self.hostPort!
            }
            if self.jobRunId != nil {
                map["jobRunId"] = self.jobRunId!
            }
            if self.maxMemory != nil {
                map["maxMemory"] = self.maxMemory!
            }
            if self.memoryUsed != nil {
                map["memoryUsed"] = self.memoryUsed!
            }
            if self.rddBlocks != nil {
                map["rddBlocks"] = self.rddBlocks!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.totalCores != nil {
                map["totalCores"] = self.totalCores!
            }
            if self.totalDuration != nil {
                map["totalDuration"] = self.totalDuration!
            }
            if self.totalGCTime != nil {
                map["totalGCTime"] = self.totalGCTime!
            }
            if self.totalInputBytes != nil {
                map["totalInputBytes"] = self.totalInputBytes!
            }
            if self.totalShuffleRead != nil {
                map["totalShuffleRead"] = self.totalShuffleRead!
            }
            if self.totalShuffleWrite != nil {
                map["totalShuffleWrite"] = self.totalShuffleWrite!
            }
            if self.totalTasks != nil {
                map["totalTasks"] = self.totalTasks!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["activeTasks"] as? Int64 {
                self.activeTasks = value
            }
            if let value = dict["addTime"] as? Int64 {
                self.addTime = value
            }
            if let value = dict["completedTasks"] as? Int64 {
                self.completedTasks = value
            }
            if let value = dict["diskUsed"] as? Int64 {
                self.diskUsed = value
            }
            if let value = dict["executorId"] as? String {
                self.executorId = value
            }
            if let value = dict["executorType"] as? String {
                self.executorType = value
            }
            if let value = dict["failedTasks"] as? Int64 {
                self.failedTasks = value
            }
            if let value = dict["hostPort"] as? String {
                self.hostPort = value
            }
            if let value = dict["jobRunId"] as? String {
                self.jobRunId = value
            }
            if let value = dict["maxMemory"] as? Int64 {
                self.maxMemory = value
            }
            if let value = dict["memoryUsed"] as? Int64 {
                self.memoryUsed = value
            }
            if let value = dict["rddBlocks"] as? Int64 {
                self.rddBlocks = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["totalCores"] as? Int64 {
                self.totalCores = value
            }
            if let value = dict["totalDuration"] as? Int64 {
                self.totalDuration = value
            }
            if let value = dict["totalGCTime"] as? Int64 {
                self.totalGCTime = value
            }
            if let value = dict["totalInputBytes"] as? Int64 {
                self.totalInputBytes = value
            }
            if let value = dict["totalShuffleRead"] as? Int64 {
                self.totalShuffleRead = value
            }
            if let value = dict["totalShuffleWrite"] as? Int64 {
                self.totalShuffleWrite = value
            }
            if let value = dict["totalTasks"] as? Int64 {
                self.totalTasks = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var exexutors: [ListJobExecutorsResponseBody.Exexutors]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.exexutors != nil {
            var tmp : [Any] = []
            for k in self.exexutors! {
                tmp.append(k.toMap())
            }
            map["exexutors"] = tmp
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
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["exexutors"] as? [Any?] {
            var tmp : [ListJobExecutorsResponseBody.Exexutors] = []
            for v in value {
                if v != nil {
                    var model = ListJobExecutorsResponseBody.Exexutors()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.exexutors = tmp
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
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListJobExecutorsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListJobExecutorsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListJobExecutorsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListJobRunsRequest : Tea.TeaModel {
    public class EndTime : Tea.TeaModel {
        public var endTime: Int64?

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
                map["endTime"] = self.endTime!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
        }
    }
    public class StartTime : Tea.TeaModel {
        public var endTime: Int64?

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
                map["endTime"] = self.endTime!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
        }
    }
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
    public var applicationConfigs: String?

    public var creator: String?

    public var endTime: ListJobRunsRequest.EndTime?

    public var groupByState: Bool?

    public var isWorkflow: String?

    public var jobRunDeploymentId: String?

    public var jobRunId: String?

    public var maxResults: Int32?

    public var minDuration: Int64?

    public var name: String?

    public var nextToken: String?

    public var regionId: String?

    public var resourceQueueId: String?

    public var runtimeConfigs: String?

    public var startTime: ListJobRunsRequest.StartTime?

    public var states: [String]?

    public var tags: [ListJobRunsRequest.Tags]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.endTime?.validate()
        try self.startTime?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.applicationConfigs != nil {
            map["applicationConfigs"] = self.applicationConfigs!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.endTime != nil {
            map["endTime"] = self.endTime?.toMap()
        }
        if self.groupByState != nil {
            map["groupByState"] = self.groupByState!
        }
        if self.isWorkflow != nil {
            map["isWorkflow"] = self.isWorkflow!
        }
        if self.jobRunDeploymentId != nil {
            map["jobRunDeploymentId"] = self.jobRunDeploymentId!
        }
        if self.jobRunId != nil {
            map["jobRunId"] = self.jobRunId!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.minDuration != nil {
            map["minDuration"] = self.minDuration!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceQueueId != nil {
            map["resourceQueueId"] = self.resourceQueueId!
        }
        if self.runtimeConfigs != nil {
            map["runtimeConfigs"] = self.runtimeConfigs!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime?.toMap()
        }
        if self.states != nil {
            map["states"] = self.states!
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
        if let value = dict["applicationConfigs"] as? String {
            self.applicationConfigs = value
        }
        if let value = dict["creator"] as? String {
            self.creator = value
        }
        if let value = dict["endTime"] as? [String: Any?] {
            var model = ListJobRunsRequest.EndTime()
            model.fromMap(value)
            self.endTime = model
        }
        if let value = dict["groupByState"] as? Bool {
            self.groupByState = value
        }
        if let value = dict["isWorkflow"] as? String {
            self.isWorkflow = value
        }
        if let value = dict["jobRunDeploymentId"] as? String {
            self.jobRunDeploymentId = value
        }
        if let value = dict["jobRunId"] as? String {
            self.jobRunId = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["minDuration"] as? Int64 {
            self.minDuration = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceQueueId"] as? String {
            self.resourceQueueId = value
        }
        if let value = dict["runtimeConfigs"] as? String {
            self.runtimeConfigs = value
        }
        if let value = dict["startTime"] as? [String: Any?] {
            var model = ListJobRunsRequest.StartTime()
            model.fromMap(value)
            self.startTime = model
        }
        if let value = dict["states"] as? [String] {
            self.states = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [ListJobRunsRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = ListJobRunsRequest.Tags()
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

public class ListJobRunsShrinkRequest : Tea.TeaModel {
    public var applicationConfigs: String?

    public var creator: String?

    public var endTimeShrink: String?

    public var groupByState: Bool?

    public var isWorkflow: String?

    public var jobRunDeploymentId: String?

    public var jobRunId: String?

    public var maxResults: Int32?

    public var minDuration: Int64?

    public var name: String?

    public var nextToken: String?

    public var regionId: String?

    public var resourceQueueId: String?

    public var runtimeConfigs: String?

    public var startTimeShrink: String?

    public var statesShrink: String?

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
        if self.applicationConfigs != nil {
            map["applicationConfigs"] = self.applicationConfigs!
        }
        if self.creator != nil {
            map["creator"] = self.creator!
        }
        if self.endTimeShrink != nil {
            map["endTime"] = self.endTimeShrink!
        }
        if self.groupByState != nil {
            map["groupByState"] = self.groupByState!
        }
        if self.isWorkflow != nil {
            map["isWorkflow"] = self.isWorkflow!
        }
        if self.jobRunDeploymentId != nil {
            map["jobRunDeploymentId"] = self.jobRunDeploymentId!
        }
        if self.jobRunId != nil {
            map["jobRunId"] = self.jobRunId!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.minDuration != nil {
            map["minDuration"] = self.minDuration!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceQueueId != nil {
            map["resourceQueueId"] = self.resourceQueueId!
        }
        if self.runtimeConfigs != nil {
            map["runtimeConfigs"] = self.runtimeConfigs!
        }
        if self.startTimeShrink != nil {
            map["startTime"] = self.startTimeShrink!
        }
        if self.statesShrink != nil {
            map["states"] = self.statesShrink!
        }
        if self.tagsShrink != nil {
            map["tags"] = self.tagsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["applicationConfigs"] as? String {
            self.applicationConfigs = value
        }
        if let value = dict["creator"] as? String {
            self.creator = value
        }
        if let value = dict["endTime"] as? String {
            self.endTimeShrink = value
        }
        if let value = dict["groupByState"] as? Bool {
            self.groupByState = value
        }
        if let value = dict["isWorkflow"] as? String {
            self.isWorkflow = value
        }
        if let value = dict["jobRunDeploymentId"] as? String {
            self.jobRunDeploymentId = value
        }
        if let value = dict["jobRunId"] as? String {
            self.jobRunId = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["minDuration"] as? Int64 {
            self.minDuration = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceQueueId"] as? String {
            self.resourceQueueId = value
        }
        if let value = dict["runtimeConfigs"] as? String {
            self.runtimeConfigs = value
        }
        if let value = dict["startTime"] as? String {
            self.startTimeShrink = value
        }
        if let value = dict["states"] as? String {
            self.statesShrink = value
        }
        if let value = dict["tags"] as? String {
            self.tagsShrink = value
        }
    }
}

public class ListJobRunsResponseBody : Tea.TeaModel {
    public class JobRuns : Tea.TeaModel {
        public class ConfigurationOverrides : Tea.TeaModel {
            public var configurations: [Configuration]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.configurations != nil {
                    var tmp : [Any] = []
                    for k in self.configurations! {
                        tmp.append(k.toMap())
                    }
                    map["configurations"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["configurations"] as? [Any?] {
                    var tmp : [Configuration] = []
                    for v in value {
                        if v != nil {
                            var model = Configuration()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.configurations = tmp
                }
            }
        }
        public class StateChangeReason : Tea.TeaModel {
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
        public var codeType: String?

        public var configurationOverrides: ListJobRunsResponseBody.JobRuns.ConfigurationOverrides?

        public var creator: String?

        public var cuHours: Double?

        public var displayReleaseVersion: String?

        public var endTime: Int64?

        public var executionTimeoutSeconds: Int32?

        public var firstReportTime: Int64?

        public var fusion: Bool?

        public var jobDriver: JobDriver?

        public var jobRunId: String?

        public var log: RunLog?

        public var mbSeconds: Int64?

        public var name: String?

        public var priority: String?

        public var releaseVersion: String?

        public var resourceQueueId: String?

        public var resourceStartupDurationMs: Int64?

        public var runDurationMs: Int64?

        public var state: String?

        public var stateChangeReason: ListJobRunsResponseBody.JobRuns.StateChangeReason?

        public var submitTime: Int64?

        public var tags: [Tag]?

        public var vcoreSeconds: Int64?

        public var webUI: String?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.configurationOverrides?.validate()
            try self.jobDriver?.validate()
            try self.log?.validate()
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.codeType != nil {
                map["codeType"] = self.codeType!
            }
            if self.configurationOverrides != nil {
                map["configurationOverrides"] = self.configurationOverrides?.toMap()
            }
            if self.creator != nil {
                map["creator"] = self.creator!
            }
            if self.cuHours != nil {
                map["cuHours"] = self.cuHours!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.executionTimeoutSeconds != nil {
                map["executionTimeoutSeconds"] = self.executionTimeoutSeconds!
            }
            if self.firstReportTime != nil {
                map["firstReportTime"] = self.firstReportTime!
            }
            if self.fusion != nil {
                map["fusion"] = self.fusion!
            }
            if self.jobDriver != nil {
                map["jobDriver"] = self.jobDriver?.toMap()
            }
            if self.jobRunId != nil {
                map["jobRunId"] = self.jobRunId!
            }
            if self.log != nil {
                map["log"] = self.log?.toMap()
            }
            if self.mbSeconds != nil {
                map["mbSeconds"] = self.mbSeconds!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.priority != nil {
                map["priority"] = self.priority!
            }
            if self.releaseVersion != nil {
                map["releaseVersion"] = self.releaseVersion!
            }
            if self.resourceQueueId != nil {
                map["resourceQueueId"] = self.resourceQueueId!
            }
            if self.resourceStartupDurationMs != nil {
                map["resourceStartupDurationMs"] = self.resourceStartupDurationMs!
            }
            if self.runDurationMs != nil {
                map["runDurationMs"] = self.runDurationMs!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.submitTime != nil {
                map["submitTime"] = self.submitTime!
            }
            if self.tags != nil {
                var tmp : [Any] = []
                for k in self.tags! {
                    tmp.append(k.toMap())
                }
                map["tags"] = tmp
            }
            if self.vcoreSeconds != nil {
                map["vcoreSeconds"] = self.vcoreSeconds!
            }
            if self.webUI != nil {
                map["webUI"] = self.webUI!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["codeType"] as? String {
                self.codeType = value
            }
            if let value = dict["configurationOverrides"] as? [String: Any?] {
                var model = ListJobRunsResponseBody.JobRuns.ConfigurationOverrides()
                model.fromMap(value)
                self.configurationOverrides = model
            }
            if let value = dict["creator"] as? String {
                self.creator = value
            }
            if let value = dict["cuHours"] as? Double {
                self.cuHours = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["executionTimeoutSeconds"] as? Int32 {
                self.executionTimeoutSeconds = value
            }
            if let value = dict["firstReportTime"] as? Int64 {
                self.firstReportTime = value
            }
            if let value = dict["fusion"] as? Bool {
                self.fusion = value
            }
            if let value = dict["jobDriver"] as? [String: Any?] {
                var model = JobDriver()
                model.fromMap(value)
                self.jobDriver = model
            }
            if let value = dict["jobRunId"] as? String {
                self.jobRunId = value
            }
            if let value = dict["log"] as? [String: Any?] {
                var model = RunLog()
                model.fromMap(value)
                self.log = model
            }
            if let value = dict["mbSeconds"] as? Int64 {
                self.mbSeconds = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["priority"] as? String {
                self.priority = value
            }
            if let value = dict["releaseVersion"] as? String {
                self.releaseVersion = value
            }
            if let value = dict["resourceQueueId"] as? String {
                self.resourceQueueId = value
            }
            if let value = dict["resourceStartupDurationMs"] as? Int64 {
                self.resourceStartupDurationMs = value
            }
            if let value = dict["runDurationMs"] as? Int64 {
                self.runDurationMs = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = ListJobRunsResponseBody.JobRuns.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["submitTime"] as? Int64 {
                self.submitTime = value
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
            if let value = dict["vcoreSeconds"] as? Int64 {
                self.vcoreSeconds = value
            }
            if let value = dict["webUI"] as? String {
                self.webUI = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var aggregations: [String: String]?

    public var jobRuns: [ListJobRunsResponseBody.JobRuns]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.aggregations != nil {
            map["aggregations"] = self.aggregations!
        }
        if self.jobRuns != nil {
            var tmp : [Any] = []
            for k in self.jobRuns! {
                tmp.append(k.toMap())
            }
            map["jobRuns"] = tmp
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
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["aggregations"] as? [String: String] {
            self.aggregations = value
        }
        if let value = dict["jobRuns"] as? [Any?] {
            var tmp : [ListJobRunsResponseBody.JobRuns] = []
            for v in value {
                if v != nil {
                    var model = ListJobRunsResponseBody.JobRuns()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobRuns = tmp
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
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListJobRunsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListJobRunsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListJobRunsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListKyuubiServicesRequest : Tea.TeaModel {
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
            map["token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["token"] as? String {
            self.token = value
        }
    }
}

public class ListKyuubiServicesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class KyuubiServices : Tea.TeaModel {
            public var computeInstance: String?

            public var configRefreshRequired: Bool?

            public var createTime: String?

            public var creator: String?

            public var innerEndpoint: String?

            public var kyuubiConfigs: String?

            public var kyuubiReleaseVersion: String?

            public var kyuubiServiceId: String?

            public var name: String?

            public var publicEndpoint: String?

            public var queue: String?

            public var releaseVersion: String?

            public var replica: Int32?

            public var sparkConfigs: String?

            public var startTime: String?

            public var state: String?

            public var webUi: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.computeInstance != nil {
                    map["computeInstance"] = self.computeInstance!
                }
                if self.configRefreshRequired != nil {
                    map["configRefreshRequired"] = self.configRefreshRequired!
                }
                if self.createTime != nil {
                    map["createTime"] = self.createTime!
                }
                if self.creator != nil {
                    map["creator"] = self.creator!
                }
                if self.innerEndpoint != nil {
                    map["innerEndpoint"] = self.innerEndpoint!
                }
                if self.kyuubiConfigs != nil {
                    map["kyuubiConfigs"] = self.kyuubiConfigs!
                }
                if self.kyuubiReleaseVersion != nil {
                    map["kyuubiReleaseVersion"] = self.kyuubiReleaseVersion!
                }
                if self.kyuubiServiceId != nil {
                    map["kyuubiServiceId"] = self.kyuubiServiceId!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.publicEndpoint != nil {
                    map["publicEndpoint"] = self.publicEndpoint!
                }
                if self.queue != nil {
                    map["queue"] = self.queue!
                }
                if self.releaseVersion != nil {
                    map["releaseVersion"] = self.releaseVersion!
                }
                if self.replica != nil {
                    map["replica"] = self.replica!
                }
                if self.sparkConfigs != nil {
                    map["sparkConfigs"] = self.sparkConfigs!
                }
                if self.startTime != nil {
                    map["startTime"] = self.startTime!
                }
                if self.state != nil {
                    map["state"] = self.state!
                }
                if self.webUi != nil {
                    map["webUi"] = self.webUi!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["computeInstance"] as? String {
                    self.computeInstance = value
                }
                if let value = dict["configRefreshRequired"] as? Bool {
                    self.configRefreshRequired = value
                }
                if let value = dict["createTime"] as? String {
                    self.createTime = value
                }
                if let value = dict["creator"] as? String {
                    self.creator = value
                }
                if let value = dict["innerEndpoint"] as? String {
                    self.innerEndpoint = value
                }
                if let value = dict["kyuubiConfigs"] as? String {
                    self.kyuubiConfigs = value
                }
                if let value = dict["kyuubiReleaseVersion"] as? String {
                    self.kyuubiReleaseVersion = value
                }
                if let value = dict["kyuubiServiceId"] as? String {
                    self.kyuubiServiceId = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["publicEndpoint"] as? String {
                    self.publicEndpoint = value
                }
                if let value = dict["queue"] as? String {
                    self.queue = value
                }
                if let value = dict["releaseVersion"] as? String {
                    self.releaseVersion = value
                }
                if let value = dict["replica"] as? Int32 {
                    self.replica = value
                }
                if let value = dict["sparkConfigs"] as? String {
                    self.sparkConfigs = value
                }
                if let value = dict["startTime"] as? String {
                    self.startTime = value
                }
                if let value = dict["state"] as? String {
                    self.state = value
                }
                if let value = dict["webUi"] as? String {
                    self.webUi = value
                }
            }
        }
        public var kyuubiServices: [ListKyuubiServicesResponseBody.Data.KyuubiServices]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.kyuubiServices != nil {
                var tmp : [Any] = []
                for k in self.kyuubiServices! {
                    tmp.append(k.toMap())
                }
                map["kyuubiServices"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["kyuubiServices"] as? [Any?] {
                var tmp : [ListKyuubiServicesResponseBody.Data.KyuubiServices] = []
                for v in value {
                    if v != nil {
                        var model = ListKyuubiServicesResponseBody.Data.KyuubiServices()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.kyuubiServices = tmp
            }
        }
    }
    public var data: ListKyuubiServicesResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = ListKyuubiServicesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListKyuubiServicesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListKyuubiServicesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListKyuubiServicesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListKyuubiSparkApplicationsRequest : Tea.TeaModel {
    public class EndTime : Tea.TeaModel {
        public var endTime: Int64?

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
                map["endTime"] = self.endTime!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
        }
    }
    public class StartTime : Tea.TeaModel {
        public var endTime: Int64?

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
                map["endTime"] = self.endTime!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
        }
    }
    public var applicationId: String?

    public var applicationName: String?

    public var endTime: ListKyuubiSparkApplicationsRequest.EndTime?

    public var latestSqlStatementStatuses: String?

    public var maxResults: Int32?

    public var minDuration: Int64?

    public var nextToken: String?

    public var orderBy: [String]?

    public var resourceQueueId: String?

    public var sort: String?

    public var startTime: ListKyuubiSparkApplicationsRequest.StartTime?

    public var states: String?

    public var userName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.endTime?.validate()
        try self.startTime?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.applicationId != nil {
            map["applicationId"] = self.applicationId!
        }
        if self.applicationName != nil {
            map["applicationName"] = self.applicationName!
        }
        if self.endTime != nil {
            map["endTime"] = self.endTime?.toMap()
        }
        if self.latestSqlStatementStatuses != nil {
            map["latestSqlStatementStatuses"] = self.latestSqlStatementStatuses!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.minDuration != nil {
            map["minDuration"] = self.minDuration!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.orderBy != nil {
            map["orderBy"] = self.orderBy!
        }
        if self.resourceQueueId != nil {
            map["resourceQueueId"] = self.resourceQueueId!
        }
        if self.sort != nil {
            map["sort"] = self.sort!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime?.toMap()
        }
        if self.states != nil {
            map["states"] = self.states!
        }
        if self.userName != nil {
            map["userName"] = self.userName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["applicationId"] as? String {
            self.applicationId = value
        }
        if let value = dict["applicationName"] as? String {
            self.applicationName = value
        }
        if let value = dict["endTime"] as? [String: Any?] {
            var model = ListKyuubiSparkApplicationsRequest.EndTime()
            model.fromMap(value)
            self.endTime = model
        }
        if let value = dict["latestSqlStatementStatuses"] as? String {
            self.latestSqlStatementStatuses = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["minDuration"] as? Int64 {
            self.minDuration = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["orderBy"] as? [String] {
            self.orderBy = value
        }
        if let value = dict["resourceQueueId"] as? String {
            self.resourceQueueId = value
        }
        if let value = dict["sort"] as? String {
            self.sort = value
        }
        if let value = dict["startTime"] as? [String: Any?] {
            var model = ListKyuubiSparkApplicationsRequest.StartTime()
            model.fromMap(value)
            self.startTime = model
        }
        if let value = dict["states"] as? String {
            self.states = value
        }
        if let value = dict["userName"] as? String {
            self.userName = value
        }
    }
}

public class ListKyuubiSparkApplicationsShrinkRequest : Tea.TeaModel {
    public var applicationId: String?

    public var applicationName: String?

    public var endTimeShrink: String?

    public var latestSqlStatementStatuses: String?

    public var maxResults: Int32?

    public var minDuration: Int64?

    public var nextToken: String?

    public var orderByShrink: String?

    public var resourceQueueId: String?

    public var sort: String?

    public var startTimeShrink: String?

    public var states: String?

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
        if self.applicationId != nil {
            map["applicationId"] = self.applicationId!
        }
        if self.applicationName != nil {
            map["applicationName"] = self.applicationName!
        }
        if self.endTimeShrink != nil {
            map["endTime"] = self.endTimeShrink!
        }
        if self.latestSqlStatementStatuses != nil {
            map["latestSqlStatementStatuses"] = self.latestSqlStatementStatuses!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.minDuration != nil {
            map["minDuration"] = self.minDuration!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.orderByShrink != nil {
            map["orderBy"] = self.orderByShrink!
        }
        if self.resourceQueueId != nil {
            map["resourceQueueId"] = self.resourceQueueId!
        }
        if self.sort != nil {
            map["sort"] = self.sort!
        }
        if self.startTimeShrink != nil {
            map["startTime"] = self.startTimeShrink!
        }
        if self.states != nil {
            map["states"] = self.states!
        }
        if self.userName != nil {
            map["userName"] = self.userName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["applicationId"] as? String {
            self.applicationId = value
        }
        if let value = dict["applicationName"] as? String {
            self.applicationName = value
        }
        if let value = dict["endTime"] as? String {
            self.endTimeShrink = value
        }
        if let value = dict["latestSqlStatementStatuses"] as? String {
            self.latestSqlStatementStatuses = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["minDuration"] as? Int64 {
            self.minDuration = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["orderBy"] as? String {
            self.orderByShrink = value
        }
        if let value = dict["resourceQueueId"] as? String {
            self.resourceQueueId = value
        }
        if let value = dict["sort"] as? String {
            self.sort = value
        }
        if let value = dict["startTime"] as? String {
            self.startTimeShrink = value
        }
        if let value = dict["states"] as? String {
            self.states = value
        }
        if let value = dict["userName"] as? String {
            self.userName = value
        }
    }
}

public class ListKyuubiSparkApplicationsResponseBody : Tea.TeaModel {
    public class Applications : Tea.TeaModel {
        public var applicationId: String?

        public var applicationName: String?

        public var cuHours: Double?

        public var endTime: String?

        public var exitReason: String?

        public var kyuubiServiceId: String?

        public var latestSqlStatementStatus: String?

        public var mbSeconds: Int64?

        public var priority: String?

        public var resourceQueueId: String?

        public var runLog: RunLog?

        public var startTime: String?

        public var state: String?

        public var tags: [Tag]?

        public var userName: String?

        public var vcoreSeconds: Int64?

        public var webUI: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.runLog?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.applicationId != nil {
                map["applicationId"] = self.applicationId!
            }
            if self.applicationName != nil {
                map["applicationName"] = self.applicationName!
            }
            if self.cuHours != nil {
                map["cuHours"] = self.cuHours!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.exitReason != nil {
                map["exitReason"] = self.exitReason!
            }
            if self.kyuubiServiceId != nil {
                map["kyuubiServiceId"] = self.kyuubiServiceId!
            }
            if self.latestSqlStatementStatus != nil {
                map["latestSqlStatementStatus"] = self.latestSqlStatementStatus!
            }
            if self.mbSeconds != nil {
                map["mbSeconds"] = self.mbSeconds!
            }
            if self.priority != nil {
                map["priority"] = self.priority!
            }
            if self.resourceQueueId != nil {
                map["resourceQueueId"] = self.resourceQueueId!
            }
            if self.runLog != nil {
                map["runLog"] = self.runLog?.toMap()
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.tags != nil {
                var tmp : [Any] = []
                for k in self.tags! {
                    tmp.append(k.toMap())
                }
                map["tags"] = tmp
            }
            if self.userName != nil {
                map["userName"] = self.userName!
            }
            if self.vcoreSeconds != nil {
                map["vcoreSeconds"] = self.vcoreSeconds!
            }
            if self.webUI != nil {
                map["webUI"] = self.webUI!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["applicationId"] as? String {
                self.applicationId = value
            }
            if let value = dict["applicationName"] as? String {
                self.applicationName = value
            }
            if let value = dict["cuHours"] as? Double {
                self.cuHours = value
            }
            if let value = dict["endTime"] as? String {
                self.endTime = value
            }
            if let value = dict["exitReason"] as? String {
                self.exitReason = value
            }
            if let value = dict["kyuubiServiceId"] as? String {
                self.kyuubiServiceId = value
            }
            if let value = dict["latestSqlStatementStatus"] as? String {
                self.latestSqlStatementStatus = value
            }
            if let value = dict["mbSeconds"] as? Int64 {
                self.mbSeconds = value
            }
            if let value = dict["priority"] as? String {
                self.priority = value
            }
            if let value = dict["resourceQueueId"] as? String {
                self.resourceQueueId = value
            }
            if let value = dict["runLog"] as? [String: Any?] {
                var model = RunLog()
                model.fromMap(value)
                self.runLog = model
            }
            if let value = dict["startTime"] as? String {
                self.startTime = value
            }
            if let value = dict["state"] as? String {
                self.state = value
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
            if let value = dict["userName"] as? String {
                self.userName = value
            }
            if let value = dict["vcoreSeconds"] as? Int64 {
                self.vcoreSeconds = value
            }
            if let value = dict["webUI"] as? String {
                self.webUI = value
            }
        }
    }
    public var applications: [ListKyuubiSparkApplicationsResponseBody.Applications]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.applications != nil {
            var tmp : [Any] = []
            for k in self.applications! {
                tmp.append(k.toMap())
            }
            map["applications"] = tmp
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
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["applications"] as? [Any?] {
            var tmp : [ListKyuubiSparkApplicationsResponseBody.Applications] = []
            for v in value {
                if v != nil {
                    var model = ListKyuubiSparkApplicationsResponseBody.Applications()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.applications = tmp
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
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListKyuubiSparkApplicationsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListKyuubiSparkApplicationsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListKyuubiSparkApplicationsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListKyuubiTokenRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListKyuubiTokenResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Tokens : Tea.TeaModel {
            public var accountNames: [String]?

            public var createTime: Int64?

            public var createdBy: String?

            public var expireTime: Int64?

            public var lastUsedTime: Int64?

            public var memberArns: [String]?

            public var name: String?

            public var sparkRole: [String]?

            public var token: String?

            public var tokenId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accountNames != nil {
                    map["accountNames"] = self.accountNames!
                }
                if self.createTime != nil {
                    map["createTime"] = self.createTime!
                }
                if self.createdBy != nil {
                    map["createdBy"] = self.createdBy!
                }
                if self.expireTime != nil {
                    map["expireTime"] = self.expireTime!
                }
                if self.lastUsedTime != nil {
                    map["lastUsedTime"] = self.lastUsedTime!
                }
                if self.memberArns != nil {
                    map["memberArns"] = self.memberArns!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.sparkRole != nil {
                    map["sparkRole"] = self.sparkRole!
                }
                if self.token != nil {
                    map["token"] = self.token!
                }
                if self.tokenId != nil {
                    map["tokenId"] = self.tokenId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["accountNames"] as? [String] {
                    self.accountNames = value
                }
                if let value = dict["createTime"] as? Int64 {
                    self.createTime = value
                }
                if let value = dict["createdBy"] as? String {
                    self.createdBy = value
                }
                if let value = dict["expireTime"] as? Int64 {
                    self.expireTime = value
                }
                if let value = dict["lastUsedTime"] as? Int64 {
                    self.lastUsedTime = value
                }
                if let value = dict["memberArns"] as? [String] {
                    self.memberArns = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["sparkRole"] as? [String] {
                    self.sparkRole = value
                }
                if let value = dict["token"] as? String {
                    self.token = value
                }
                if let value = dict["tokenId"] as? String {
                    self.tokenId = value
                }
            }
        }
        public var tokens: [ListKyuubiTokenResponseBody.Data.Tokens]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.tokens != nil {
                var tmp : [Any] = []
                for k in self.tokens! {
                    tmp.append(k.toMap())
                }
                map["tokens"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tokens"] as? [Any?] {
                var tmp : [ListKyuubiTokenResponseBody.Data.Tokens] = []
                for v in value {
                    if v != nil {
                        var model = ListKyuubiTokenResponseBody.Data.Tokens()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tokens = tmp
            }
        }
    }
    public var data: ListKyuubiTokenResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = ListKyuubiTokenResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListKyuubiTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListKyuubiTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListKyuubiTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListLivyComputeRequest : Tea.TeaModel {
    public var environmentId: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.environmentId != nil {
            map["environmentId"] = self.environmentId!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["environmentId"] as? String {
            self.environmentId = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListLivyComputeResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class LivyComputes : Tea.TeaModel {
            public var computeId: String?

            public var createdBy: String?

            public var endpoint: String?

            public var endpointInner: String?

            public var gmtCreate: Int64?

            public var name: String?

            public var queueName: String?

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
                if self.computeId != nil {
                    map["computeId"] = self.computeId!
                }
                if self.createdBy != nil {
                    map["createdBy"] = self.createdBy!
                }
                if self.endpoint != nil {
                    map["endpoint"] = self.endpoint!
                }
                if self.endpointInner != nil {
                    map["endpointInner"] = self.endpointInner!
                }
                if self.gmtCreate != nil {
                    map["gmtCreate"] = self.gmtCreate!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.queueName != nil {
                    map["queueName"] = self.queueName!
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
                if let value = dict["computeId"] as? String {
                    self.computeId = value
                }
                if let value = dict["createdBy"] as? String {
                    self.createdBy = value
                }
                if let value = dict["endpoint"] as? String {
                    self.endpoint = value
                }
                if let value = dict["endpointInner"] as? String {
                    self.endpointInner = value
                }
                if let value = dict["gmtCreate"] as? Int64 {
                    self.gmtCreate = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["queueName"] as? String {
                    self.queueName = value
                }
                if let value = dict["startTime"] as? Int64 {
                    self.startTime = value
                }
                if let value = dict["status"] as? String {
                    self.status = value
                }
            }
        }
        public var livyComputes: [ListLivyComputeResponseBody.Data.LivyComputes]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.livyComputes != nil {
                var tmp : [Any] = []
                for k in self.livyComputes! {
                    tmp.append(k.toMap())
                }
                map["livyComputes"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["livyComputes"] as? [Any?] {
                var tmp : [ListLivyComputeResponseBody.Data.LivyComputes] = []
                for v in value {
                    if v != nil {
                        var model = ListLivyComputeResponseBody.Data.LivyComputes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.livyComputes = tmp
            }
        }
    }
    public var code: String?

    public var data: ListLivyComputeResponseBody.Data?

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = ListLivyComputeResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListLivyComputeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListLivyComputeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListLivyComputeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListLivyComputeSessionsRequest : Tea.TeaModel {
    public var pageNum: Int32?

    public var pageSize: Int32?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.pageNum != nil {
            map["pageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["pageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListLivyComputeSessionsResponseBody : Tea.TeaModel {
    public class Sessions : Tea.TeaModel {
        public var computeId: String?

        public var createTime: Int64?

        public var cuHours: Double?

        public var endTime: Int64?

        public var info: String?

        public var mbSeconds: Int64?

        public var name: String?

        public var queue: String?

        public var sessionId: String?

        public var sparkConf: String?

        public var state: String?

        public var vcoreSeconds: Int64?

        public var webUI: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.computeId != nil {
                map["computeId"] = self.computeId!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.cuHours != nil {
                map["cuHours"] = self.cuHours!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.info != nil {
                map["info"] = self.info!
            }
            if self.mbSeconds != nil {
                map["mbSeconds"] = self.mbSeconds!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.queue != nil {
                map["queue"] = self.queue!
            }
            if self.sessionId != nil {
                map["sessionId"] = self.sessionId!
            }
            if self.sparkConf != nil {
                map["sparkConf"] = self.sparkConf!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.vcoreSeconds != nil {
                map["vcoreSeconds"] = self.vcoreSeconds!
            }
            if self.webUI != nil {
                map["webUI"] = self.webUI!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["computeId"] as? String {
                self.computeId = value
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["cuHours"] as? Double {
                self.cuHours = value
            }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["info"] as? String {
                self.info = value
            }
            if let value = dict["mbSeconds"] as? Int64 {
                self.mbSeconds = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["queue"] as? String {
                self.queue = value
            }
            if let value = dict["sessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["sparkConf"] as? String {
                self.sparkConf = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["vcoreSeconds"] as? Int64 {
                self.vcoreSeconds = value
            }
            if let value = dict["webUI"] as? String {
                self.webUI = value
            }
        }
    }
    public var requestId: String?

    public var sessions: [ListLivyComputeSessionsResponseBody.Sessions]?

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
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.sessions != nil {
            var tmp : [Any] = []
            for k in self.sessions! {
                tmp.append(k.toMap())
            }
            map["sessions"] = tmp
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["sessions"] as? [Any?] {
            var tmp : [ListLivyComputeSessionsResponseBody.Sessions] = []
            for v in value {
                if v != nil {
                    var model = ListLivyComputeSessionsResponseBody.Sessions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.sessions = tmp
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListLivyComputeSessionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListLivyComputeSessionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListLivyComputeSessionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListLivyComputeTokenRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListLivyComputeTokenResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Tokens : Tea.TeaModel {
            public var createTime: Int64?

            public var createdby: String?

            public var expireTime: Int64?

            public var lastUsedTime: Int64?

            public var name: String?

            public var token: String?

            public var tokenId: String?

            public override init() {
                super.init()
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
                if self.createdby != nil {
                    map["createdby"] = self.createdby!
                }
                if self.expireTime != nil {
                    map["expireTime"] = self.expireTime!
                }
                if self.lastUsedTime != nil {
                    map["lastUsedTime"] = self.lastUsedTime!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.token != nil {
                    map["token"] = self.token!
                }
                if self.tokenId != nil {
                    map["tokenId"] = self.tokenId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["createTime"] as? Int64 {
                    self.createTime = value
                }
                if let value = dict["createdby"] as? String {
                    self.createdby = value
                }
                if let value = dict["expireTime"] as? Int64 {
                    self.expireTime = value
                }
                if let value = dict["lastUsedTime"] as? Int64 {
                    self.lastUsedTime = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["token"] as? String {
                    self.token = value
                }
                if let value = dict["tokenId"] as? String {
                    self.tokenId = value
                }
            }
        }
        public var tokens: [ListLivyComputeTokenResponseBody.Data.Tokens]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.tokens != nil {
                var tmp : [Any] = []
                for k in self.tokens! {
                    tmp.append(k.toMap())
                }
                map["tokens"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["tokens"] as? [Any?] {
                var tmp : [ListLivyComputeTokenResponseBody.Data.Tokens] = []
                for v in value {
                    if v != nil {
                        var model = ListLivyComputeTokenResponseBody.Data.Tokens()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tokens = tmp
            }
        }
    }
    public var code: String?

    public var data: ListLivyComputeTokenResponseBody.Data?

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = ListLivyComputeTokenResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListLivyComputeTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListLivyComputeTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListLivyComputeTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListLogContentsRequest : Tea.TeaModel {
    public var fileName: String?

    public var length: Int32?

    public var offset: Int32?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.fileName != nil {
            map["fileName"] = self.fileName!
        }
        if self.length != nil {
            map["length"] = self.length!
        }
        if self.offset != nil {
            map["offset"] = self.offset!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["fileName"] as? String {
            self.fileName = value
        }
        if let value = dict["length"] as? Int32 {
            self.length = value
        }
        if let value = dict["offset"] as? Int32 {
            self.offset = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListLogContentsResponseBody : Tea.TeaModel {
    public class ListLogContent : Tea.TeaModel {
        public class Contents : Tea.TeaModel {
            public var lineContent: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.lineContent != nil {
                    map["LineContent"] = self.lineContent!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["LineContent"] as? String {
                    self.lineContent = value
                }
            }
        }
        public var contents: [ListLogContentsResponseBody.ListLogContent.Contents]?

        public var totalLength: Int64?

        public override init() {
            super.init()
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
            if self.totalLength != nil {
                map["totalLength"] = self.totalLength!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["contents"] as? [Any?] {
                var tmp : [ListLogContentsResponseBody.ListLogContent.Contents] = []
                for v in value {
                    if v != nil {
                        var model = ListLogContentsResponseBody.ListLogContent.Contents()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.contents = tmp
            }
            if let value = dict["totalLength"] as? Int64 {
                self.totalLength = value
            }
        }
    }
    public var listLogContent: ListLogContentsResponseBody.ListLogContent?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.listLogContent?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.listLogContent != nil {
            map["listLogContent"] = self.listLogContent?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["listLogContent"] as? [String: Any?] {
            var model = ListLogContentsResponseBody.ListLogContent()
            model.fromMap(value)
            self.listLogContent = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListLogContentsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListLogContentsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListLogContentsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListMembersRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var regionId: String?

    public override init() {
        super.init()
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
        if self.regionId != nil {
            map["regionId"] = self.regionId!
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
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListMembersResponseBody : Tea.TeaModel {
    public class Members : Tea.TeaModel {
        public class Actions : Tea.TeaModel {
            public var actionArn: String?

            public var actionName: String?

            public var dependencies: [String]?

            public var description_: String?

            public var displayName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.actionArn != nil {
                    map["actionArn"] = self.actionArn!
                }
                if self.actionName != nil {
                    map["actionName"] = self.actionName!
                }
                if self.dependencies != nil {
                    map["dependencies"] = self.dependencies!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["actionArn"] as? String {
                    self.actionArn = value
                }
                if let value = dict["actionName"] as? String {
                    self.actionName = value
                }
                if let value = dict["dependencies"] as? [String] {
                    self.dependencies = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
            }
        }
        public class Roles : Tea.TeaModel {
            public class Actions : Tea.TeaModel {
                public var actionArn: String?

                public var actionName: String?

                public var dependencies: [String]?

                public var description_: String?

                public var displayName: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.actionArn != nil {
                        map["actionArn"] = self.actionArn!
                    }
                    if self.actionName != nil {
                        map["actionName"] = self.actionName!
                    }
                    if self.dependencies != nil {
                        map["dependencies"] = self.dependencies!
                    }
                    if self.description_ != nil {
                        map["description"] = self.description_!
                    }
                    if self.displayName != nil {
                        map["displayName"] = self.displayName!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["actionArn"] as? String {
                        self.actionArn = value
                    }
                    if let value = dict["actionName"] as? String {
                        self.actionName = value
                    }
                    if let value = dict["dependencies"] as? [String] {
                        self.dependencies = value
                    }
                    if let value = dict["description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["displayName"] as? String {
                        self.displayName = value
                    }
                }
            }
            public var actions: [ListMembersResponseBody.Members.Roles.Actions]?

            public var createTime: Int64?

            public var description_: String?

            public var roleArn: String?

            public var roleName: String?

            public override init() {
                super.init()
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
                    var tmp : [Any] = []
                    for k in self.actions! {
                        tmp.append(k.toMap())
                    }
                    map["actions"] = tmp
                }
                if self.createTime != nil {
                    map["createTime"] = self.createTime!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.roleArn != nil {
                    map["roleArn"] = self.roleArn!
                }
                if self.roleName != nil {
                    map["roleName"] = self.roleName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["actions"] as? [Any?] {
                    var tmp : [ListMembersResponseBody.Members.Roles.Actions] = []
                    for v in value {
                        if v != nil {
                            var model = ListMembersResponseBody.Members.Roles.Actions()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.actions = tmp
                }
                if let value = dict["createTime"] as? Int64 {
                    self.createTime = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["roleArn"] as? String {
                    self.roleArn = value
                }
                if let value = dict["roleName"] as? String {
                    self.roleName = value
                }
            }
        }
        public var actions: [ListMembersResponseBody.Members.Actions]?

        public var createTime: String?

        public var displayName: String?

        public var memberArn: String?

        public var roles: [ListMembersResponseBody.Members.Roles]?

        public var userName: String?

        public var userType: String?

        public var visible: Bool?

        public override init() {
            super.init()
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
                var tmp : [Any] = []
                for k in self.actions! {
                    tmp.append(k.toMap())
                }
                map["actions"] = tmp
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.memberArn != nil {
                map["memberArn"] = self.memberArn!
            }
            if self.roles != nil {
                var tmp : [Any] = []
                for k in self.roles! {
                    tmp.append(k.toMap())
                }
                map["roles"] = tmp
            }
            if self.userName != nil {
                map["userName"] = self.userName!
            }
            if self.userType != nil {
                map["userType"] = self.userType!
            }
            if self.visible != nil {
                map["visible"] = self.visible!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["actions"] as? [Any?] {
                var tmp : [ListMembersResponseBody.Members.Actions] = []
                for v in value {
                    if v != nil {
                        var model = ListMembersResponseBody.Members.Actions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.actions = tmp
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["memberArn"] as? String {
                self.memberArn = value
            }
            if let value = dict["roles"] as? [Any?] {
                var tmp : [ListMembersResponseBody.Members.Roles] = []
                for v in value {
                    if v != nil {
                        var model = ListMembersResponseBody.Members.Roles()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.roles = tmp
            }
            if let value = dict["userName"] as? String {
                self.userName = value
            }
            if let value = dict["userType"] as? String {
                self.userType = value
            }
            if let value = dict["visible"] as? Bool {
                self.visible = value
            }
        }
    }
    public var maxResults: Int32?

    public var members: [ListMembersResponseBody.Members]?

    public var nextToken: String?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.members != nil {
            var tmp : [Any] = []
            for k in self.members! {
                tmp.append(k.toMap())
            }
            map["members"] = tmp
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["members"] as? [Any?] {
            var tmp : [ListMembersResponseBody.Members] = []
            for v in value {
                if v != nil {
                    var model = ListMembersResponseBody.Members()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.members = tmp
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListMembersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListMembersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListMembersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListNetworkServicesRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListNetworkServicesResponseBody : Tea.TeaModel {
    public class NetworkServices : Tea.TeaModel {
        public class StateChangeReason : Tea.TeaModel {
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
        public var name: String?

        public var networkServiceId: String?

        public var state: String?

        public var stateChangeReason: ListNetworkServicesResponseBody.NetworkServices.StateChangeReason?

        public var type: String?

        public var vpcId: String?

        public var vswitchIds: [String]?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.networkServiceId != nil {
                map["networkServiceId"] = self.networkServiceId!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            if self.vswitchIds != nil {
                map["vswitchIds"] = self.vswitchIds!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["networkServiceId"] as? String {
                self.networkServiceId = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = ListNetworkServicesResponseBody.NetworkServices.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
            if let value = dict["vswitchIds"] as? [String] {
                self.vswitchIds = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public class Queues : Tea.TeaModel {
        public class StateChangeReason : Tea.TeaModel {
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
        public var name: String?

        public var networkServiceId: String?

        public var state: String?

        public var stateChangeReason: ListNetworkServicesResponseBody.Queues.StateChangeReason?

        public var type: String?

        public var vpcId: String?

        public var vswitchIds: [String]?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.networkServiceId != nil {
                map["networkServiceId"] = self.networkServiceId!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            if self.vswitchIds != nil {
                map["vswitchIds"] = self.vswitchIds!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["networkServiceId"] as? String {
                self.networkServiceId = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = ListNetworkServicesResponseBody.Queues.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
            if let value = dict["vswitchIds"] as? [String] {
                self.vswitchIds = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var maxResults: Int32?

    public var networkServices: [ListNetworkServicesResponseBody.NetworkServices]?

    public var nextToken: String?

    public var queues: [ListNetworkServicesResponseBody.Queues]?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.networkServices != nil {
            var tmp : [Any] = []
            for k in self.networkServices! {
                tmp.append(k.toMap())
            }
            map["networkServices"] = tmp
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.queues != nil {
            var tmp : [Any] = []
            for k in self.queues! {
                tmp.append(k.toMap())
            }
            map["queues"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["networkServices"] as? [Any?] {
            var tmp : [ListNetworkServicesResponseBody.NetworkServices] = []
            for v in value {
                if v != nil {
                    var model = ListNetworkServicesResponseBody.NetworkServices()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.networkServices = tmp
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["queues"] as? [Any?] {
            var tmp : [ListNetworkServicesResponseBody.Queues] = []
            for v in value {
                if v != nil {
                    var model = ListNetworkServicesResponseBody.Queues()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.queues = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListNetworkServicesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListNetworkServicesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListNetworkServicesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListQueueTopJobsRequest : Tea.TeaModel {
    public var regionId: String?

    public var topN: Int32?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        if self.topN != nil {
            map["topN"] = self.topN!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["topN"] as? Int32 {
            self.topN = value
        }
    }
}

public class ListQueueTopJobsResponseBody : Tea.TeaModel {
    public class QueueTopJobs : Tea.TeaModel {
        public class Jobs : Tea.TeaModel {
            public var cpuCores: String?

            public var cu: String?

            public var jobId: String?

            public var jobType: String?

            public var memoryGiB: String?

            public override init() {
                super.init()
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
                if self.cu != nil {
                    map["cu"] = self.cu!
                }
                if self.jobId != nil {
                    map["jobId"] = self.jobId!
                }
                if self.jobType != nil {
                    map["jobType"] = self.jobType!
                }
                if self.memoryGiB != nil {
                    map["memoryGiB"] = self.memoryGiB!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["cpuCores"] as? String {
                    self.cpuCores = value
                }
                if let value = dict["cu"] as? String {
                    self.cu = value
                }
                if let value = dict["jobId"] as? String {
                    self.jobId = value
                }
                if let value = dict["jobType"] as? String {
                    self.jobType = value
                }
                if let value = dict["memoryGiB"] as? String {
                    self.memoryGiB = value
                }
            }
        }
        public var jobs: [ListQueueTopJobsResponseBody.QueueTopJobs.Jobs]?

        public var maxResults: String?

        public var queueName: String?

        public var totalCu: String?

        public var totalJobCount: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.jobs != nil {
                var tmp : [Any] = []
                for k in self.jobs! {
                    tmp.append(k.toMap())
                }
                map["jobs"] = tmp
            }
            if self.maxResults != nil {
                map["maxResults"] = self.maxResults!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.totalCu != nil {
                map["totalCu"] = self.totalCu!
            }
            if self.totalJobCount != nil {
                map["totalJobCount"] = self.totalJobCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["jobs"] as? [Any?] {
                var tmp : [ListQueueTopJobsResponseBody.QueueTopJobs.Jobs] = []
                for v in value {
                    if v != nil {
                        var model = ListQueueTopJobsResponseBody.QueueTopJobs.Jobs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.jobs = tmp
            }
            if let value = dict["maxResults"] as? String {
                self.maxResults = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["totalCu"] as? String {
                self.totalCu = value
            }
            if let value = dict["totalJobCount"] as? Int32 {
                self.totalJobCount = value
            }
        }
    }
    public var queueTopJobs: ListQueueTopJobsResponseBody.QueueTopJobs?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.queueTopJobs?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.queueTopJobs != nil {
            map["queueTopJobs"] = self.queueTopJobs?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["queueTopJobs"] as? [String: Any?] {
            var model = ListQueueTopJobsResponseBody.QueueTopJobs()
            model.fromMap(value)
            self.queueTopJobs = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListQueueTopJobsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListQueueTopJobsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListQueueTopJobsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRayClusterRequest : Tea.TeaModel {
    public var pageNum: Int32?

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
        if self.pageNum != nil {
            map["pageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["pageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class ListRayClusterResponseBody : Tea.TeaModel {
    public class RayClusters : Tea.TeaModel {
        public class HeadSpec : Tea.TeaModel {
            public var cpu: String?

            public var enableAutoScaling: Bool?

            public var gpuSpec: String?

            public var idleTimeoutSeconds: Int32?

            public var memory: String?

            public var queueName: String?

            public var replica: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.cpu != nil {
                    map["cpu"] = self.cpu!
                }
                if self.enableAutoScaling != nil {
                    map["enableAutoScaling"] = self.enableAutoScaling!
                }
                if self.gpuSpec != nil {
                    map["gpuSpec"] = self.gpuSpec!
                }
                if self.idleTimeoutSeconds != nil {
                    map["idleTimeoutSeconds"] = self.idleTimeoutSeconds!
                }
                if self.memory != nil {
                    map["memory"] = self.memory!
                }
                if self.queueName != nil {
                    map["queueName"] = self.queueName!
                }
                if self.replica != nil {
                    map["replica"] = self.replica!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["cpu"] as? String {
                    self.cpu = value
                }
                if let value = dict["enableAutoScaling"] as? Bool {
                    self.enableAutoScaling = value
                }
                if let value = dict["gpuSpec"] as? String {
                    self.gpuSpec = value
                }
                if let value = dict["idleTimeoutSeconds"] as? Int32 {
                    self.idleTimeoutSeconds = value
                }
                if let value = dict["memory"] as? String {
                    self.memory = value
                }
                if let value = dict["queueName"] as? String {
                    self.queueName = value
                }
                if let value = dict["replica"] as? Int32 {
                    self.replica = value
                }
            }
        }
        public class WorkerSpec : Tea.TeaModel {
            public var cpu: String?

            public var gpuSpec: String?

            public var groupName: String?

            public var maxReplica: Int32?

            public var memory: String?

            public var minReplica: Int32?

            public var queueName: String?

            public var replica: Int32?

            public var workerType: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.cpu != nil {
                    map["cpu"] = self.cpu!
                }
                if self.gpuSpec != nil {
                    map["gpuSpec"] = self.gpuSpec!
                }
                if self.groupName != nil {
                    map["groupName"] = self.groupName!
                }
                if self.maxReplica != nil {
                    map["maxReplica"] = self.maxReplica!
                }
                if self.memory != nil {
                    map["memory"] = self.memory!
                }
                if self.minReplica != nil {
                    map["minReplica"] = self.minReplica!
                }
                if self.queueName != nil {
                    map["queueName"] = self.queueName!
                }
                if self.replica != nil {
                    map["replica"] = self.replica!
                }
                if self.workerType != nil {
                    map["workerType"] = self.workerType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["cpu"] as? String {
                    self.cpu = value
                }
                if let value = dict["gpuSpec"] as? String {
                    self.gpuSpec = value
                }
                if let value = dict["groupName"] as? String {
                    self.groupName = value
                }
                if let value = dict["maxReplica"] as? Int32 {
                    self.maxReplica = value
                }
                if let value = dict["memory"] as? String {
                    self.memory = value
                }
                if let value = dict["minReplica"] as? Int32 {
                    self.minReplica = value
                }
                if let value = dict["queueName"] as? String {
                    self.queueName = value
                }
                if let value = dict["replica"] as? Int32 {
                    self.replica = value
                }
                if let value = dict["workerType"] as? String {
                    self.workerType = value
                }
            }
        }
        public var clusterId: String?

        public var createTime: Int64?

        public var creator: String?

        public var creatorName: String?

        public var dashboardUrl: String?

        public var description_: String?

        public var displayReleaseVersion: String?

        public var grpcEndpoint: String?

        public var headSpec: ListRayClusterResponseBody.RayClusters.HeadSpec?

        public var instanceId: String?

        public var message: String?

        public var modified: Bool?

        public var modifiedTime: Int64?

        public var modifier: String?

        public var modifierName: String?

        public var name: String?

        public var networkServiceName: String?

        public var startTime: Int64?

        public var state: String?

        public var userId: String?

        public var workerSpec: [ListRayClusterResponseBody.RayClusters.WorkerSpec]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.headSpec?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.clusterId != nil {
                map["clusterId"] = self.clusterId!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.creator != nil {
                map["creator"] = self.creator!
            }
            if self.creatorName != nil {
                map["creatorName"] = self.creatorName!
            }
            if self.dashboardUrl != nil {
                map["dashboardUrl"] = self.dashboardUrl!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.grpcEndpoint != nil {
                map["grpcEndpoint"] = self.grpcEndpoint!
            }
            if self.headSpec != nil {
                map["headSpec"] = self.headSpec?.toMap()
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.message != nil {
                map["message"] = self.message!
            }
            if self.modified != nil {
                map["modified"] = self.modified!
            }
            if self.modifiedTime != nil {
                map["modifiedTime"] = self.modifiedTime!
            }
            if self.modifier != nil {
                map["modifier"] = self.modifier!
            }
            if self.modifierName != nil {
                map["modifierName"] = self.modifierName!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.networkServiceName != nil {
                map["networkServiceName"] = self.networkServiceName!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.userId != nil {
                map["userId"] = self.userId!
            }
            if self.workerSpec != nil {
                var tmp : [Any] = []
                for k in self.workerSpec! {
                    tmp.append(k.toMap())
                }
                map["workerSpec"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["clusterId"] as? String {
                self.clusterId = value
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["creator"] as? String {
                self.creator = value
            }
            if let value = dict["creatorName"] as? String {
                self.creatorName = value
            }
            if let value = dict["dashboardUrl"] as? String {
                self.dashboardUrl = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["grpcEndpoint"] as? String {
                self.grpcEndpoint = value
            }
            if let value = dict["headSpec"] as? [String: Any?] {
                var model = ListRayClusterResponseBody.RayClusters.HeadSpec()
                model.fromMap(value)
                self.headSpec = model
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["message"] as? String {
                self.message = value
            }
            if let value = dict["modified"] as? Bool {
                self.modified = value
            }
            if let value = dict["modifiedTime"] as? Int64 {
                self.modifiedTime = value
            }
            if let value = dict["modifier"] as? String {
                self.modifier = value
            }
            if let value = dict["modifierName"] as? String {
                self.modifierName = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["networkServiceName"] as? String {
                self.networkServiceName = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["userId"] as? String {
                self.userId = value
            }
            if let value = dict["workerSpec"] as? [Any?] {
                var tmp : [ListRayClusterResponseBody.RayClusters.WorkerSpec] = []
                for v in value {
                    if v != nil {
                        var model = ListRayClusterResponseBody.RayClusters.WorkerSpec()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.workerSpec = tmp
            }
        }
    }
    public var rayClusters: [ListRayClusterResponseBody.RayClusters]?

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
        if self.rayClusters != nil {
            var tmp : [Any] = []
            for k in self.rayClusters! {
                tmp.append(k.toMap())
            }
            map["rayClusters"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["rayClusters"] as? [Any?] {
            var tmp : [ListRayClusterResponseBody.RayClusters] = []
            for v in value {
                if v != nil {
                    var model = ListRayClusterResponseBody.RayClusters()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rayClusters = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListRayClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRayClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRayClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRayJobRequest : Tea.TeaModel {
    public class SubmitTime : Tea.TeaModel {
        public var endTime: Int64?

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
                map["endTime"] = self.endTime!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
        }
    }
    public var name: String?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var submissionId: String?

    public var submitTime: ListRayJobRequest.SubmitTime?

    public var taskBizId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.submitTime?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.pageNum != nil {
            map["pageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.submissionId != nil {
            map["submissionId"] = self.submissionId!
        }
        if self.submitTime != nil {
            map["submitTime"] = self.submitTime?.toMap()
        }
        if self.taskBizId != nil {
            map["taskBizId"] = self.taskBizId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["pageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["submissionId"] as? String {
            self.submissionId = value
        }
        if let value = dict["submitTime"] as? [String: Any?] {
            var model = ListRayJobRequest.SubmitTime()
            model.fromMap(value)
            self.submitTime = model
        }
        if let value = dict["taskBizId"] as? String {
            self.taskBizId = value
        }
    }
}

public class ListRayJobShrinkRequest : Tea.TeaModel {
    public var name: String?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var submissionId: String?

    public var submitTimeShrink: String?

    public var taskBizId: String?

    public override init() {
        super.init()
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
        if self.pageNum != nil {
            map["pageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.submissionId != nil {
            map["submissionId"] = self.submissionId!
        }
        if self.submitTimeShrink != nil {
            map["submitTime"] = self.submitTimeShrink!
        }
        if self.taskBizId != nil {
            map["taskBizId"] = self.taskBizId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["pageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["submissionId"] as? String {
            self.submissionId = value
        }
        if let value = dict["submitTime"] as? String {
            self.submitTimeShrink = value
        }
        if let value = dict["taskBizId"] as? String {
            self.taskBizId = value
        }
    }
}

public class ListRayJobResponseBody : Tea.TeaModel {
    public class RayJobs : Tea.TeaModel {
        public var clusterState: String?

        public var creatorName: String?

        public var cuHours: Double?

        public var dashboardUrl: String?

        public var duration: Int64?

        public var endTime: Int64?

        public var name: String?

        public var resourceQueue: String?

        public var startTime: Int64?

        public var status: String?

        public var submissionId: String?

        public var submitTime: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.clusterState != nil {
                map["clusterState"] = self.clusterState!
            }
            if self.creatorName != nil {
                map["creatorName"] = self.creatorName!
            }
            if self.cuHours != nil {
                map["cuHours"] = self.cuHours!
            }
            if self.dashboardUrl != nil {
                map["dashboardUrl"] = self.dashboardUrl!
            }
            if self.duration != nil {
                map["duration"] = self.duration!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.resourceQueue != nil {
                map["resourceQueue"] = self.resourceQueue!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.submissionId != nil {
                map["submissionId"] = self.submissionId!
            }
            if self.submitTime != nil {
                map["submitTime"] = self.submitTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["clusterState"] as? String {
                self.clusterState = value
            }
            if let value = dict["creatorName"] as? String {
                self.creatorName = value
            }
            if let value = dict["cuHours"] as? Double {
                self.cuHours = value
            }
            if let value = dict["dashboardUrl"] as? String {
                self.dashboardUrl = value
            }
            if let value = dict["duration"] as? Int64 {
                self.duration = value
            }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["resourceQueue"] as? String {
                self.resourceQueue = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["submissionId"] as? String {
                self.submissionId = value
            }
            if let value = dict["submitTime"] as? Int64 {
                self.submitTime = value
            }
        }
    }
    public var rayJobs: [ListRayJobResponseBody.RayJobs]?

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
        if self.rayJobs != nil {
            var tmp : [Any] = []
            for k in self.rayJobs! {
                tmp.append(k.toMap())
            }
            map["rayJobs"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["rayJobs"] as? [Any?] {
            var tmp : [ListRayJobResponseBody.RayJobs] = []
            for v in value {
                if v != nil {
                    var model = ListRayJobResponseBody.RayJobs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rayJobs = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListRayJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRayJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRayJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRayLogsRequest : Tea.TeaModel {
    public var bucketName: String?

    public var delimiter: String?

    public var marker: String?

    public var maxKeys: Int64?

    public var prefix_: String?

    public override init() {
        super.init()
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
        if self.delimiter != nil {
            map["delimiter"] = self.delimiter!
        }
        if self.marker != nil {
            map["marker"] = self.marker!
        }
        if self.maxKeys != nil {
            map["maxKeys"] = self.maxKeys!
        }
        if self.prefix_ != nil {
            map["prefix"] = self.prefix_!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["delimiter"] as? String {
            self.delimiter = value
        }
        if let value = dict["marker"] as? String {
            self.marker = value
        }
        if let value = dict["maxKeys"] as? Int64 {
            self.maxKeys = value
        }
        if let value = dict["prefix"] as? String {
            self.prefix_ = value
        }
    }
}

public class ListRayLogsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ObjectList : Tea.TeaModel {
            public var isDir: Bool?

            public var name: String?

            public var path: String?

            public var size: Int64?

            public var timeModified: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.isDir != nil {
                    map["isDir"] = self.isDir!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.path != nil {
                    map["path"] = self.path!
                }
                if self.size != nil {
                    map["size"] = self.size!
                }
                if self.timeModified != nil {
                    map["timeModified"] = self.timeModified!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["isDir"] as? Bool {
                    self.isDir = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["path"] as? String {
                    self.path = value
                }
                if let value = dict["size"] as? Int64 {
                    self.size = value
                }
                if let value = dict["timeModified"] as? Int64 {
                    self.timeModified = value
                }
            }
        }
        public var bucketName: String?

        public var delimiter: String?

        public var isTruncated: Bool?

        public var marker: String?

        public var maxKeys: Int64?

        public var nextMarker: String?

        public var objectList: [ListRayLogsResponseBody.Data.ObjectList]?

        public var prefix_: String?

        public override init() {
            super.init()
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
            if self.delimiter != nil {
                map["delimiter"] = self.delimiter!
            }
            if self.isTruncated != nil {
                map["isTruncated"] = self.isTruncated!
            }
            if self.marker != nil {
                map["marker"] = self.marker!
            }
            if self.maxKeys != nil {
                map["maxKeys"] = self.maxKeys!
            }
            if self.nextMarker != nil {
                map["nextMarker"] = self.nextMarker!
            }
            if self.objectList != nil {
                var tmp : [Any] = []
                for k in self.objectList! {
                    tmp.append(k.toMap())
                }
                map["objectList"] = tmp
            }
            if self.prefix_ != nil {
                map["prefix"] = self.prefix_!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bucketName"] as? String {
                self.bucketName = value
            }
            if let value = dict["delimiter"] as? String {
                self.delimiter = value
            }
            if let value = dict["isTruncated"] as? Bool {
                self.isTruncated = value
            }
            if let value = dict["marker"] as? String {
                self.marker = value
            }
            if let value = dict["maxKeys"] as? Int64 {
                self.maxKeys = value
            }
            if let value = dict["nextMarker"] as? String {
                self.nextMarker = value
            }
            if let value = dict["objectList"] as? [Any?] {
                var tmp : [ListRayLogsResponseBody.Data.ObjectList] = []
                for v in value {
                    if v != nil {
                        var model = ListRayLogsResponseBody.Data.ObjectList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.objectList = tmp
            }
            if let value = dict["prefix"] as? String {
                self.prefix_ = value
            }
        }
    }
    public var code: String?

    public var data: ListRayLogsResponseBody.Data?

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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = ListRayLogsResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListRayLogsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRayLogsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRayLogsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRegionsRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListRegionsResponseBody : Tea.TeaModel {
    public class Regions : Tea.TeaModel {
        public var enName: String?

        public var localName: String?

        public var regionId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enName != nil {
                map["enName"] = self.enName!
            }
            if self.localName != nil {
                map["localName"] = self.localName!
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enName"] as? String {
                self.enName = value
            }
            if let value = dict["localName"] as? String {
                self.localName = value
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var regions: [ListRegionsResponseBody.Regions]?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.regions != nil {
            var tmp : [Any] = []
            for k in self.regions! {
                tmp.append(k.toMap())
            }
            map["regions"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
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
        if let value = dict["regions"] as? [Any?] {
            var tmp : [ListRegionsResponseBody.Regions] = []
            for v in value {
                if v != nil {
                    var model = ListRegionsResponseBody.Regions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.regions = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListRegionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRegionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRegionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListReleaseVersionsRequest : Tea.TeaModel {
    public var regionId: String?

    public var releaseType: String?

    public var releaseVersion: String?

    public var releaseVersionStatus: String?

    public var serviceFilter: String?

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
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.releaseType != nil {
            map["releaseType"] = self.releaseType!
        }
        if self.releaseVersion != nil {
            map["releaseVersion"] = self.releaseVersion!
        }
        if self.releaseVersionStatus != nil {
            map["releaseVersionStatus"] = self.releaseVersionStatus!
        }
        if self.serviceFilter != nil {
            map["serviceFilter"] = self.serviceFilter!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["releaseType"] as? String {
            self.releaseType = value
        }
        if let value = dict["releaseVersion"] as? String {
            self.releaseVersion = value
        }
        if let value = dict["releaseVersionStatus"] as? String {
            self.releaseVersionStatus = value
        }
        if let value = dict["serviceFilter"] as? String {
            self.serviceFilter = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListReleaseVersionsResponseBody : Tea.TeaModel {
    public class ReleaseVersions : Tea.TeaModel {
        public var communityVersion: String?

        public var cpuArchitectures: [String]?

        public var displayReleaseVersion: String?

        public var flameGraphEnabled: Bool?

        public var fusion: Bool?

        public var gmtCreate: Int64?

        public var iaasType: String?

        public var isCustom: Bool?

        public var releaseVersion: String?

        public var scalaVersion: String?

        public var state: String?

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
            if self.communityVersion != nil {
                map["communityVersion"] = self.communityVersion!
            }
            if self.cpuArchitectures != nil {
                map["cpuArchitectures"] = self.cpuArchitectures!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.flameGraphEnabled != nil {
                map["flameGraphEnabled"] = self.flameGraphEnabled!
            }
            if self.fusion != nil {
                map["fusion"] = self.fusion!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.iaasType != nil {
                map["iaasType"] = self.iaasType!
            }
            if self.isCustom != nil {
                map["isCustom"] = self.isCustom!
            }
            if self.releaseVersion != nil {
                map["releaseVersion"] = self.releaseVersion!
            }
            if self.scalaVersion != nil {
                map["scalaVersion"] = self.scalaVersion!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["communityVersion"] as? String {
                self.communityVersion = value
            }
            if let value = dict["cpuArchitectures"] as? [String] {
                self.cpuArchitectures = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["flameGraphEnabled"] as? Bool {
                self.flameGraphEnabled = value
            }
            if let value = dict["fusion"] as? Bool {
                self.fusion = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["iaasType"] as? String {
                self.iaasType = value
            }
            if let value = dict["isCustom"] as? Bool {
                self.isCustom = value
            }
            if let value = dict["releaseVersion"] as? String {
                self.releaseVersion = value
            }
            if let value = dict["scalaVersion"] as? String {
                self.scalaVersion = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var releaseVersions: [ListReleaseVersionsResponseBody.ReleaseVersions]?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.releaseVersions != nil {
            var tmp : [Any] = []
            for k in self.releaseVersions! {
                tmp.append(k.toMap())
            }
            map["releaseVersions"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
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
        if let value = dict["releaseVersions"] as? [Any?] {
            var tmp : [ListReleaseVersionsResponseBody.ReleaseVersions] = []
            for v in value {
                if v != nil {
                    var model = ListReleaseVersionsResponseBody.ReleaseVersions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.releaseVersions = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListReleaseVersionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListReleaseVersionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListReleaseVersionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSecretValueRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ListSecretValueResponseBody : Tea.TeaModel {
    public class Secrets : Tea.TeaModel {
        public var comment: String?

        public var content: String?

        public var createTime: Int64?

        public var creator: String?

        public var creatorName: String?

        public var name: String?

        public var secretId: String?

        public var secretType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.comment != nil {
                map["comment"] = self.comment!
            }
            if self.content != nil {
                map["content"] = self.content!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.creator != nil {
                map["creator"] = self.creator!
            }
            if self.creatorName != nil {
                map["creatorName"] = self.creatorName!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.secretId != nil {
                map["secretId"] = self.secretId!
            }
            if self.secretType != nil {
                map["secretType"] = self.secretType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["comment"] as? String {
                self.comment = value
            }
            if let value = dict["content"] as? String {
                self.content = value
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["creator"] as? String {
                self.creator = value
            }
            if let value = dict["creatorName"] as? String {
                self.creatorName = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["secretId"] as? String {
                self.secretId = value
            }
            if let value = dict["secretType"] as? String {
                self.secretType = value
            }
        }
    }
    public var requestId: String?

    public var secrets: [ListSecretValueResponseBody.Secrets]?

    public override init() {
        super.init()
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
        if self.secrets != nil {
            var tmp : [Any] = []
            for k in self.secrets! {
                tmp.append(k.toMap())
            }
            map["secrets"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["secrets"] as? [Any?] {
            var tmp : [ListSecretValueResponseBody.Secrets] = []
            for v in value {
                if v != nil {
                    var model = ListSecretValueResponseBody.Secrets()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.secrets = tmp
        }
    }
}

public class ListSecretValueResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSecretValueResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListSecretValueResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSessionClustersRequest : Tea.TeaModel {
    public var kind: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var queueName: String?

    public var regionId: String?

    public var sessionClusterId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.kind != nil {
            map["kind"] = self.kind!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.queueName != nil {
            map["queueName"] = self.queueName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.sessionClusterId != nil {
            map["sessionClusterId"] = self.sessionClusterId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["kind"] as? String {
            self.kind = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["queueName"] as? String {
            self.queueName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["sessionClusterId"] as? String {
            self.sessionClusterId = value
        }
    }
}

public class ListSessionClustersResponseBody : Tea.TeaModel {
    public class SessionClusters : Tea.TeaModel {
        public class ApplicationConfigs : Tea.TeaModel {
            public var configFileName: String?

            public var configItemKey: String?

            public var configItemValue: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.configFileName != nil {
                    map["configFileName"] = self.configFileName!
                }
                if self.configItemKey != nil {
                    map["configItemKey"] = self.configItemKey!
                }
                if self.configItemValue != nil {
                    map["configItemValue"] = self.configItemValue!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["configFileName"] as? String {
                    self.configFileName = value
                }
                if let value = dict["configItemKey"] as? String {
                    self.configItemKey = value
                }
                if let value = dict["configItemValue"] as? String {
                    self.configItemValue = value
                }
            }
        }
        public class AutoStartConfiguration : Tea.TeaModel {
            public var enable: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
            }
        }
        public class AutoStopConfiguration : Tea.TeaModel {
            public var enable: Bool?

            public var idleTimeoutMinutes: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enable != nil {
                    map["enable"] = self.enable!
                }
                if self.idleTimeoutMinutes != nil {
                    map["idleTimeoutMinutes"] = self.idleTimeoutMinutes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enable"] as? Bool {
                    self.enable = value
                }
                if let value = dict["idleTimeoutMinutes"] as? Int32 {
                    self.idleTimeoutMinutes = value
                }
            }
        }
        public class StateChangeReason : Tea.TeaModel {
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
        public var applicationConfigs: [ListSessionClustersResponseBody.SessionClusters.ApplicationConfigs]?

        public var autoStartConfiguration: ListSessionClustersResponseBody.SessionClusters.AutoStartConfiguration?

        public var autoStopConfiguration: ListSessionClustersResponseBody.SessionClusters.AutoStopConfiguration?

        public var connectionToken: String?

        public var displayReleaseVersion: String?

        public var domain: String?

        public var domainInner: String?

        public var draftId: String?

        public var extra: String?

        public var fusion: Bool?

        public var gmtCreate: Int64?

        public var kind: String?

        public var name: String?

        public var publicEndpointEnabled: Bool?

        public var queueName: String?

        public var releaseVersion: String?

        public var sessionClusterId: String?

        public var startTime: Int64?

        public var state: String?

        public var stateChangeReason: ListSessionClustersResponseBody.SessionClusters.StateChangeReason?

        public var userId: String?

        public var userName: String?

        public var webUI: String?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.autoStartConfiguration?.validate()
            try self.autoStopConfiguration?.validate()
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.applicationConfigs != nil {
                var tmp : [Any] = []
                for k in self.applicationConfigs! {
                    tmp.append(k.toMap())
                }
                map["applicationConfigs"] = tmp
            }
            if self.autoStartConfiguration != nil {
                map["autoStartConfiguration"] = self.autoStartConfiguration?.toMap()
            }
            if self.autoStopConfiguration != nil {
                map["autoStopConfiguration"] = self.autoStopConfiguration?.toMap()
            }
            if self.connectionToken != nil {
                map["connectionToken"] = self.connectionToken!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.domain != nil {
                map["domain"] = self.domain!
            }
            if self.domainInner != nil {
                map["domainInner"] = self.domainInner!
            }
            if self.draftId != nil {
                map["draftId"] = self.draftId!
            }
            if self.extra != nil {
                map["extra"] = self.extra!
            }
            if self.fusion != nil {
                map["fusion"] = self.fusion!
            }
            if self.gmtCreate != nil {
                map["gmtCreate"] = self.gmtCreate!
            }
            if self.kind != nil {
                map["kind"] = self.kind!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.publicEndpointEnabled != nil {
                map["publicEndpointEnabled"] = self.publicEndpointEnabled!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.releaseVersion != nil {
                map["releaseVersion"] = self.releaseVersion!
            }
            if self.sessionClusterId != nil {
                map["sessionClusterId"] = self.sessionClusterId!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.state != nil {
                map["state"] = self.state!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.userId != nil {
                map["userId"] = self.userId!
            }
            if self.userName != nil {
                map["userName"] = self.userName!
            }
            if self.webUI != nil {
                map["webUI"] = self.webUI!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["applicationConfigs"] as? [Any?] {
                var tmp : [ListSessionClustersResponseBody.SessionClusters.ApplicationConfigs] = []
                for v in value {
                    if v != nil {
                        var model = ListSessionClustersResponseBody.SessionClusters.ApplicationConfigs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.applicationConfigs = tmp
            }
            if let value = dict["autoStartConfiguration"] as? [String: Any?] {
                var model = ListSessionClustersResponseBody.SessionClusters.AutoStartConfiguration()
                model.fromMap(value)
                self.autoStartConfiguration = model
            }
            if let value = dict["autoStopConfiguration"] as? [String: Any?] {
                var model = ListSessionClustersResponseBody.SessionClusters.AutoStopConfiguration()
                model.fromMap(value)
                self.autoStopConfiguration = model
            }
            if let value = dict["connectionToken"] as? String {
                self.connectionToken = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["domain"] as? String {
                self.domain = value
            }
            if let value = dict["domainInner"] as? String {
                self.domainInner = value
            }
            if let value = dict["draftId"] as? String {
                self.draftId = value
            }
            if let value = dict["extra"] as? String {
                self.extra = value
            }
            if let value = dict["fusion"] as? Bool {
                self.fusion = value
            }
            if let value = dict["gmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["kind"] as? String {
                self.kind = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["publicEndpointEnabled"] as? Bool {
                self.publicEndpointEnabled = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["releaseVersion"] as? String {
                self.releaseVersion = value
            }
            if let value = dict["sessionClusterId"] as? String {
                self.sessionClusterId = value
            }
            if let value = dict["startTime"] as? Int64 {
                self.startTime = value
            }
            if let value = dict["state"] as? String {
                self.state = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = ListSessionClustersResponseBody.SessionClusters.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["userId"] as? String {
                self.userId = value
            }
            if let value = dict["userName"] as? String {
                self.userName = value
            }
            if let value = dict["webUI"] as? String {
                self.webUI = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var sessionClusters: [ListSessionClustersResponseBody.SessionClusters]?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.sessionClusters != nil {
            var tmp : [Any] = []
            for k in self.sessionClusters! {
                tmp.append(k.toMap())
            }
            map["sessionClusters"] = tmp
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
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
        if let value = dict["sessionClusters"] as? [Any?] {
            var tmp : [ListSessionClustersResponseBody.SessionClusters] = []
            for v in value {
                if v != nil {
                    var model = ListSessionClustersResponseBody.SessionClusters()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.sessionClusters = tmp
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListSessionClustersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSessionClustersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListSessionClustersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSqlStatementContentsRequest : Tea.TeaModel {
    public var fileName: String?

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
        if self.fileName != nil {
            map["fileName"] = self.fileName!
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
        if let value = dict["fileName"] as? String {
            self.fileName = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListSqlStatementContentsResponseBody : Tea.TeaModel {
    public class SqlStatementContents : Tea.TeaModel {
        public var contents: String?

        public var maxResults: Int32?

        public var nextToken: String?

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
            if self.contents != nil {
                map["contents"] = self.contents!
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
            if let value = dict["contents"] as? String {
                self.contents = value
            }
            if let value = dict["maxResults"] as? Int32 {
                self.maxResults = value
            }
            if let value = dict["nextToken"] as? String {
                self.nextToken = value
            }
            if let value = dict["totalCount"] as? Int32 {
                self.totalCount = value
            }
        }
    }
    public var requestId: String?

    public var sqlStatementContents: ListSqlStatementContentsResponseBody.SqlStatementContents?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.sqlStatementContents?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.sqlStatementContents != nil {
            map["sqlStatementContents"] = self.sqlStatementContents?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["sqlStatementContents"] as? [String: Any?] {
            var model = ListSqlStatementContentsResponseBody.SqlStatementContents()
            model.fromMap(value)
            self.sqlStatementContents = model
        }
    }
}

public class ListSqlStatementContentsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSqlStatementContentsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListSqlStatementContentsResponseBody()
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
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceId != nil {
            map["resourceId"] = self.resourceId!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["tag"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["tag"] as? [Any?] {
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

public class ListTagResourcesShrinkRequest : Tea.TeaModel {
    public var nextToken: String?

    public var regionId: String?

    public var resourceIdShrink: String?

    public var resourceType: String?

    public var tagShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceIdShrink != nil {
            map["resourceId"] = self.resourceIdShrink!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.tagShrink != nil {
            map["tag"] = self.tagShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceId"] as? String {
            self.resourceIdShrink = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["tag"] as? String {
            self.tagShrink = value
        }
    }
}

public class ListTagResourcesResponseBody : Tea.TeaModel {
    public class TagResources : Tea.TeaModel {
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
                map["resourceId"] = self.resourceId!
            }
            if self.resourceType != nil {
                map["resourceType"] = self.resourceType!
            }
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
            if let value = dict["resourceId"] as? String {
                self.resourceId = value
            }
            if let value = dict["resourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["tagKey"] as? String {
                self.tagKey = value
            }
            if let value = dict["tagValue"] as? String {
                self.tagValue = value
            }
        }
    }
    public var nextToken: String?

    public var requestId: String?

    public var tagResources: [ListTagResourcesResponseBody.TagResources]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.tagResources != nil {
            var tmp : [Any] = []
            for k in self.tagResources! {
                tmp.append(k.toMap())
            }
            map["tagResources"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["tagResources"] as? [Any?] {
            var tmp : [ListTagResourcesResponseBody.TagResources] = []
            for v in value {
                if v != nil {
                    var model = ListTagResourcesResponseBody.TagResources()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tagResources = tmp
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

public class ListTemplateRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListTemplateResponseBody : Tea.TeaModel {
    public var data: [Template]?

    public var errorCode: String?

    public var errorMessage: String?

    public var httpStatusCode: String?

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
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["data"] = tmp
        }
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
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
        if let value = dict["data"] as? [Any?] {
            var tmp : [Template] = []
            for v in value {
                if v != nil {
                    var model = Template()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["httpStatusCode"] as? String {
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

public class ListTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTemplateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListWorkspaceQueuesRequest : Tea.TeaModel {
    public var environment: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.environment != nil {
            map["environment"] = self.environment!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["environment"] as? String {
            self.environment = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListWorkspaceQueuesResponseBody : Tea.TeaModel {
    public class Queues : Tea.TeaModel {
        public class AllowActions : Tea.TeaModel {
            public var actionArn: String?

            public var actionName: String?

            public var dependencies: [String]?

            public var description_: String?

            public var displayName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.actionArn != nil {
                    map["actionArn"] = self.actionArn!
                }
                if self.actionName != nil {
                    map["actionName"] = self.actionName!
                }
                if self.dependencies != nil {
                    map["dependencies"] = self.dependencies!
                }
                if self.description_ != nil {
                    map["description"] = self.description_!
                }
                if self.displayName != nil {
                    map["displayName"] = self.displayName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["actionArn"] as? String {
                    self.actionArn = value
                }
                if let value = dict["actionName"] as? String {
                    self.actionName = value
                }
                if let value = dict["dependencies"] as? [String] {
                    self.dependencies = value
                }
                if let value = dict["description"] as? String {
                    self.description_ = value
                }
                if let value = dict["displayName"] as? String {
                    self.displayName = value
                }
            }
        }
        public var allowActions: [ListWorkspaceQueuesResponseBody.Queues.AllowActions]?

        public var createTime: Int64?

        public var creator: String?

        public var description_: String?

        public var environments: [String]?

        public var exclusive: Bool?

        public var gpuMachineNum: Int32?

        public var gpuSpec: [String]?

        public var instanceId: String?

        public var maxResource: String?

        public var minResource: String?

        public var paymentType: String?

        public var preheat: Bool?

        public var properties: String?

        public var queueCategory: String?

        public var queueName: String?

        public var queueScope: String?

        public var queueStatus: String?

        public var queueType: String?

        public var regionId: String?

        public var usedResource: String?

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
            if self.allowActions != nil {
                var tmp : [Any] = []
                for k in self.allowActions! {
                    tmp.append(k.toMap())
                }
                map["allowActions"] = tmp
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.creator != nil {
                map["creator"] = self.creator!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.environments != nil {
                map["environments"] = self.environments!
            }
            if self.exclusive != nil {
                map["exclusive"] = self.exclusive!
            }
            if self.gpuMachineNum != nil {
                map["gpuMachineNum"] = self.gpuMachineNum!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.maxResource != nil {
                map["maxResource"] = self.maxResource!
            }
            if self.minResource != nil {
                map["minResource"] = self.minResource!
            }
            if self.paymentType != nil {
                map["paymentType"] = self.paymentType!
            }
            if self.preheat != nil {
                map["preheat"] = self.preheat!
            }
            if self.properties != nil {
                map["properties"] = self.properties!
            }
            if self.queueCategory != nil {
                map["queueCategory"] = self.queueCategory!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.queueScope != nil {
                map["queueScope"] = self.queueScope!
            }
            if self.queueStatus != nil {
                map["queueStatus"] = self.queueStatus!
            }
            if self.queueType != nil {
                map["queueType"] = self.queueType!
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.usedResource != nil {
                map["usedResource"] = self.usedResource!
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["allowActions"] as? [Any?] {
                var tmp : [ListWorkspaceQueuesResponseBody.Queues.AllowActions] = []
                for v in value {
                    if v != nil {
                        var model = ListWorkspaceQueuesResponseBody.Queues.AllowActions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.allowActions = tmp
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["creator"] as? String {
                self.creator = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["environments"] as? [String] {
                self.environments = value
            }
            if let value = dict["exclusive"] as? Bool {
                self.exclusive = value
            }
            if let value = dict["gpuMachineNum"] as? Int32 {
                self.gpuMachineNum = value
            }
            if let value = dict["gpuSpec"] as? [String] {
                self.gpuSpec = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["maxResource"] as? String {
                self.maxResource = value
            }
            if let value = dict["minResource"] as? String {
                self.minResource = value
            }
            if let value = dict["paymentType"] as? String {
                self.paymentType = value
            }
            if let value = dict["preheat"] as? Bool {
                self.preheat = value
            }
            if let value = dict["properties"] as? String {
                self.properties = value
            }
            if let value = dict["queueCategory"] as? String {
                self.queueCategory = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["queueScope"] as? String {
                self.queueScope = value
            }
            if let value = dict["queueStatus"] as? String {
                self.queueStatus = value
            }
            if let value = dict["queueType"] as? String {
                self.queueType = value
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["usedResource"] as? String {
                self.usedResource = value
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var queues: [ListWorkspaceQueuesResponseBody.Queues]?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.queues != nil {
            var tmp : [Any] = []
            for k in self.queues! {
                tmp.append(k.toMap())
            }
            map["queues"] = tmp
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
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
        if let value = dict["queues"] as? [Any?] {
            var tmp : [ListWorkspaceQueuesResponseBody.Queues] = []
            for v in value {
                if v != nil {
                    var model = ListWorkspaceQueuesResponseBody.Queues()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.queues = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListWorkspaceQueuesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListWorkspaceQueuesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListWorkspaceQueuesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListWorkspacesRequest : Tea.TeaModel {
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
    public var maxResults: Int32?

    public var name: String?

    public var nextToken: String?

    public var regionId: String?

    public var resourceGroupId: String?

    public var state: String?

    public var tag: [ListWorkspacesRequest.Tag]?

    public override init() {
        super.init()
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
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.state != nil {
            map["state"] = self.state!
        }
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["tag"] = tmp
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
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
        if let value = dict["tag"] as? [Any?] {
            var tmp : [ListWorkspacesRequest.Tag] = []
            for v in value {
                if v != nil {
                    var model = ListWorkspacesRequest.Tag()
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

public class ListWorkspacesShrinkRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var name: String?

    public var nextToken: String?

    public var regionId: String?

    public var resourceGroupId: String?

    public var state: String?

    public var tagShrink: String?

    public override init() {
        super.init()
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
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.state != nil {
            map["state"] = self.state!
        }
        if self.tagShrink != nil {
            map["tag"] = self.tagShrink!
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
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["state"] as? String {
            self.state = value
        }
        if let value = dict["tag"] as? String {
            self.tagShrink = value
        }
    }
}

public class ListWorkspacesResponseBody : Tea.TeaModel {
    public class Workspaces : Tea.TeaModel {
        public class Features : Tea.TeaModel {
            public var fineGrainedAuthz: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fineGrainedAuthz != nil {
                    map["fineGrainedAuthz"] = self.fineGrainedAuthz!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["fineGrainedAuthz"] as? Bool {
                    self.fineGrainedAuthz = value
                }
            }
        }
        public class PrePaidQuota : Tea.TeaModel {
            public var allocatedResource: String?

            public var autoRenewal: Bool?

            public var createTime: Int64?

            public var expireTime: Int64?

            public var instanceId: String?

            public var maxResource: String?

            public var orderId: String?

            public var paymentStatus: String?

            public var usedResource: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allocatedResource != nil {
                    map["allocatedResource"] = self.allocatedResource!
                }
                if self.autoRenewal != nil {
                    map["autoRenewal"] = self.autoRenewal!
                }
                if self.createTime != nil {
                    map["createTime"] = self.createTime!
                }
                if self.expireTime != nil {
                    map["expireTime"] = self.expireTime!
                }
                if self.instanceId != nil {
                    map["instanceId"] = self.instanceId!
                }
                if self.maxResource != nil {
                    map["maxResource"] = self.maxResource!
                }
                if self.orderId != nil {
                    map["orderId"] = self.orderId!
                }
                if self.paymentStatus != nil {
                    map["paymentStatus"] = self.paymentStatus!
                }
                if self.usedResource != nil {
                    map["usedResource"] = self.usedResource!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["allocatedResource"] as? String {
                    self.allocatedResource = value
                }
                if let value = dict["autoRenewal"] as? Bool {
                    self.autoRenewal = value
                }
                if let value = dict["createTime"] as? Int64 {
                    self.createTime = value
                }
                if let value = dict["expireTime"] as? Int64 {
                    self.expireTime = value
                }
                if let value = dict["instanceId"] as? String {
                    self.instanceId = value
                }
                if let value = dict["maxResource"] as? String {
                    self.maxResource = value
                }
                if let value = dict["orderId"] as? String {
                    self.orderId = value
                }
                if let value = dict["paymentStatus"] as? String {
                    self.paymentStatus = value
                }
                if let value = dict["usedResource"] as? String {
                    self.usedResource = value
                }
            }
        }
        public class PrePaidQuotaGpu : Tea.TeaModel {
            public var autoRenewal: Bool?

            public var cpuCoreCount: String?

            public var createTime: Int64?

            public var expireTime: Int64?

            public var gpuAmount: Int32?

            public var gpuMachineNum: Int32?

            public var gpuMemorySize: Int64?

            public var gpuNum: Int32?

            public var gpuSpec: String?

            public var instanceId: String?

            public var instanceTypeFamily: String?

            public var instanceTypeId: String?

            public var memorySize: String?

            public var orderId: String?

            public var paymentStatus: String?

            public override init() {
                super.init()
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
                    map["autoRenewal"] = self.autoRenewal!
                }
                if self.cpuCoreCount != nil {
                    map["cpuCoreCount"] = self.cpuCoreCount!
                }
                if self.createTime != nil {
                    map["createTime"] = self.createTime!
                }
                if self.expireTime != nil {
                    map["expireTime"] = self.expireTime!
                }
                if self.gpuAmount != nil {
                    map["gpuAmount"] = self.gpuAmount!
                }
                if self.gpuMachineNum != nil {
                    map["gpuMachineNum"] = self.gpuMachineNum!
                }
                if self.gpuMemorySize != nil {
                    map["gpuMemorySize"] = self.gpuMemorySize!
                }
                if self.gpuNum != nil {
                    map["gpuNum"] = self.gpuNum!
                }
                if self.gpuSpec != nil {
                    map["gpuSpec"] = self.gpuSpec!
                }
                if self.instanceId != nil {
                    map["instanceId"] = self.instanceId!
                }
                if self.instanceTypeFamily != nil {
                    map["instanceTypeFamily"] = self.instanceTypeFamily!
                }
                if self.instanceTypeId != nil {
                    map["instanceTypeId"] = self.instanceTypeId!
                }
                if self.memorySize != nil {
                    map["memorySize"] = self.memorySize!
                }
                if self.orderId != nil {
                    map["orderId"] = self.orderId!
                }
                if self.paymentStatus != nil {
                    map["paymentStatus"] = self.paymentStatus!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["autoRenewal"] as? Bool {
                    self.autoRenewal = value
                }
                if let value = dict["cpuCoreCount"] as? String {
                    self.cpuCoreCount = value
                }
                if let value = dict["createTime"] as? Int64 {
                    self.createTime = value
                }
                if let value = dict["expireTime"] as? Int64 {
                    self.expireTime = value
                }
                if let value = dict["gpuAmount"] as? Int32 {
                    self.gpuAmount = value
                }
                if let value = dict["gpuMachineNum"] as? Int32 {
                    self.gpuMachineNum = value
                }
                if let value = dict["gpuMemorySize"] as? Int64 {
                    self.gpuMemorySize = value
                }
                if let value = dict["gpuNum"] as? Int32 {
                    self.gpuNum = value
                }
                if let value = dict["gpuSpec"] as? String {
                    self.gpuSpec = value
                }
                if let value = dict["instanceId"] as? String {
                    self.instanceId = value
                }
                if let value = dict["instanceTypeFamily"] as? String {
                    self.instanceTypeFamily = value
                }
                if let value = dict["instanceTypeId"] as? String {
                    self.instanceTypeId = value
                }
                if let value = dict["memorySize"] as? String {
                    self.memorySize = value
                }
                if let value = dict["orderId"] as? String {
                    self.orderId = value
                }
                if let value = dict["paymentStatus"] as? String {
                    self.paymentStatus = value
                }
            }
        }
        public class StateChangeReason : Tea.TeaModel {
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
        public var autoRenew: Bool?

        public var autoRenewPeriod: Int32?

        public var autoRenewPeriodUnit: String?

        public var createTime: Int64?

        public var dlfCatalogId: String?

        public var dlfType: String?

        public var duration: Int32?

        public var endTime: Int64?

        public var failReason: String?

        public var features: ListWorkspacesResponseBody.Workspaces.Features?

        public var gpuSpec: [String]?

        public var ipWhiteList: [String]?

        public var paymentDurationUnit: String?

        public var paymentStatus: String?

        public var paymentType: String?

        public var prePaidQuota: ListWorkspacesResponseBody.Workspaces.PrePaidQuota?

        public var prePaidQuotaGpu: [ListWorkspacesResponseBody.Workspaces.PrePaidQuotaGpu]?

        public var regionId: String?

        public var releaseType: String?

        public var resourceGroupId: String?

        public var resourceSpec: String?

        public var stateChangeReason: ListWorkspacesResponseBody.Workspaces.StateChangeReason?

        public var storage: String?

        public var tags: [ListWorkspacesResponseBody.Workspaces.Tags]?

        public var workspaceId: String?

        public var workspaceName: String?

        public var workspaceStatus: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.features?.validate()
            try self.prePaidQuota?.validate()
            try self.stateChangeReason?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.autoRenew != nil {
                map["autoRenew"] = self.autoRenew!
            }
            if self.autoRenewPeriod != nil {
                map["autoRenewPeriod"] = self.autoRenewPeriod!
            }
            if self.autoRenewPeriodUnit != nil {
                map["autoRenewPeriodUnit"] = self.autoRenewPeriodUnit!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.dlfCatalogId != nil {
                map["dlfCatalogId"] = self.dlfCatalogId!
            }
            if self.dlfType != nil {
                map["dlfType"] = self.dlfType!
            }
            if self.duration != nil {
                map["duration"] = self.duration!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.failReason != nil {
                map["failReason"] = self.failReason!
            }
            if self.features != nil {
                map["features"] = self.features?.toMap()
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.ipWhiteList != nil {
                map["ipWhiteList"] = self.ipWhiteList!
            }
            if self.paymentDurationUnit != nil {
                map["paymentDurationUnit"] = self.paymentDurationUnit!
            }
            if self.paymentStatus != nil {
                map["paymentStatus"] = self.paymentStatus!
            }
            if self.paymentType != nil {
                map["paymentType"] = self.paymentType!
            }
            if self.prePaidQuota != nil {
                map["prePaidQuota"] = self.prePaidQuota?.toMap()
            }
            if self.prePaidQuotaGpu != nil {
                var tmp : [Any] = []
                for k in self.prePaidQuotaGpu! {
                    tmp.append(k.toMap())
                }
                map["prePaidQuotaGpu"] = tmp
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.releaseType != nil {
                map["releaseType"] = self.releaseType!
            }
            if self.resourceGroupId != nil {
                map["resourceGroupId"] = self.resourceGroupId!
            }
            if self.resourceSpec != nil {
                map["resourceSpec"] = self.resourceSpec!
            }
            if self.stateChangeReason != nil {
                map["stateChangeReason"] = self.stateChangeReason?.toMap()
            }
            if self.storage != nil {
                map["storage"] = self.storage!
            }
            if self.tags != nil {
                var tmp : [Any] = []
                for k in self.tags! {
                    tmp.append(k.toMap())
                }
                map["tags"] = tmp
            }
            if self.workspaceId != nil {
                map["workspaceId"] = self.workspaceId!
            }
            if self.workspaceName != nil {
                map["workspaceName"] = self.workspaceName!
            }
            if self.workspaceStatus != nil {
                map["workspaceStatus"] = self.workspaceStatus!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["autoRenew"] as? Bool {
                self.autoRenew = value
            }
            if let value = dict["autoRenewPeriod"] as? Int32 {
                self.autoRenewPeriod = value
            }
            if let value = dict["autoRenewPeriodUnit"] as? String {
                self.autoRenewPeriodUnit = value
            }
            if let value = dict["createTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["dlfCatalogId"] as? String {
                self.dlfCatalogId = value
            }
            if let value = dict["dlfType"] as? String {
                self.dlfType = value
            }
            if let value = dict["duration"] as? Int32 {
                self.duration = value
            }
            if let value = dict["endTime"] as? Int64 {
                self.endTime = value
            }
            if let value = dict["failReason"] as? String {
                self.failReason = value
            }
            if let value = dict["features"] as? [String: Any?] {
                var model = ListWorkspacesResponseBody.Workspaces.Features()
                model.fromMap(value)
                self.features = model
            }
            if let value = dict["gpuSpec"] as? [String] {
                self.gpuSpec = value
            }
            if let value = dict["ipWhiteList"] as? [String] {
                self.ipWhiteList = value
            }
            if let value = dict["paymentDurationUnit"] as? String {
                self.paymentDurationUnit = value
            }
            if let value = dict["paymentStatus"] as? String {
                self.paymentStatus = value
            }
            if let value = dict["paymentType"] as? String {
                self.paymentType = value
            }
            if let value = dict["prePaidQuota"] as? [String: Any?] {
                var model = ListWorkspacesResponseBody.Workspaces.PrePaidQuota()
                model.fromMap(value)
                self.prePaidQuota = model
            }
            if let value = dict["prePaidQuotaGpu"] as? [Any?] {
                var tmp : [ListWorkspacesResponseBody.Workspaces.PrePaidQuotaGpu] = []
                for v in value {
                    if v != nil {
                        var model = ListWorkspacesResponseBody.Workspaces.PrePaidQuotaGpu()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.prePaidQuotaGpu = tmp
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["releaseType"] as? String {
                self.releaseType = value
            }
            if let value = dict["resourceGroupId"] as? String {
                self.resourceGroupId = value
            }
            if let value = dict["resourceSpec"] as? String {
                self.resourceSpec = value
            }
            if let value = dict["stateChangeReason"] as? [String: Any?] {
                var model = ListWorkspacesResponseBody.Workspaces.StateChangeReason()
                model.fromMap(value)
                self.stateChangeReason = model
            }
            if let value = dict["storage"] as? String {
                self.storage = value
            }
            if let value = dict["tags"] as? [Any?] {
                var tmp : [ListWorkspacesResponseBody.Workspaces.Tags] = []
                for v in value {
                    if v != nil {
                        var model = ListWorkspacesResponseBody.Workspaces.Tags()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tags = tmp
            }
            if let value = dict["workspaceId"] as? String {
                self.workspaceId = value
            }
            if let value = dict["workspaceName"] as? String {
                self.workspaceName = value
            }
            if let value = dict["workspaceStatus"] as? String {
                self.workspaceStatus = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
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
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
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

public class QueryApmGrafanaDataRequest : Tea.TeaModel {
    public class QueryParams : Tea.TeaModel {
        public var panelId: Int64?

        public var refId: String?

        public var variableName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.panelId != nil {
                map["panelId"] = self.panelId!
            }
            if self.refId != nil {
                map["refId"] = self.refId!
            }
            if self.variableName != nil {
                map["variableName"] = self.variableName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["panelId"] as? Int64 {
                self.panelId = value
            }
            if let value = dict["refId"] as? String {
                self.refId = value
            }
            if let value = dict["variableName"] as? String {
                self.variableName = value
            }
        }
    }
    public var componentName: String?

    public var dashboardId: String?

    public var end: String?

    public var provider: String?

    public var query: String?

    public var queryParams: QueryApmGrafanaDataRequest.QueryParams?

    public var queryUrl: String?

    public var regionId: String?

    public var start: String?

    public var step: String?

    public var time: String?

    public var variables: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.queryParams?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.componentName != nil {
            map["componentName"] = self.componentName!
        }
        if self.dashboardId != nil {
            map["dashboardId"] = self.dashboardId!
        }
        if self.end != nil {
            map["end"] = self.end!
        }
        if self.provider != nil {
            map["provider"] = self.provider!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        if self.queryParams != nil {
            map["queryParams"] = self.queryParams?.toMap()
        }
        if self.queryUrl != nil {
            map["queryUrl"] = self.queryUrl!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.start != nil {
            map["start"] = self.start!
        }
        if self.step != nil {
            map["step"] = self.step!
        }
        if self.time != nil {
            map["time"] = self.time!
        }
        if self.variables != nil {
            map["variables"] = self.variables!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["componentName"] as? String {
            self.componentName = value
        }
        if let value = dict["dashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["end"] as? String {
            self.end = value
        }
        if let value = dict["provider"] as? String {
            self.provider = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
        if let value = dict["queryParams"] as? [String: Any?] {
            var model = QueryApmGrafanaDataRequest.QueryParams()
            model.fromMap(value)
            self.queryParams = model
        }
        if let value = dict["queryUrl"] as? String {
            self.queryUrl = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["start"] as? String {
            self.start = value
        }
        if let value = dict["step"] as? String {
            self.step = value
        }
        if let value = dict["time"] as? String {
            self.time = value
        }
        if let value = dict["variables"] as? String {
            self.variables = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class QueryApmGrafanaDataShrinkRequest : Tea.TeaModel {
    public var componentName: String?

    public var dashboardId: String?

    public var end: String?

    public var provider: String?

    public var query: String?

    public var queryParamsShrink: String?

    public var queryUrl: String?

    public var regionId: String?

    public var start: String?

    public var step: String?

    public var time: String?

    public var variables: String?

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
        if self.componentName != nil {
            map["componentName"] = self.componentName!
        }
        if self.dashboardId != nil {
            map["dashboardId"] = self.dashboardId!
        }
        if self.end != nil {
            map["end"] = self.end!
        }
        if self.provider != nil {
            map["provider"] = self.provider!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        if self.queryParamsShrink != nil {
            map["queryParams"] = self.queryParamsShrink!
        }
        if self.queryUrl != nil {
            map["queryUrl"] = self.queryUrl!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.start != nil {
            map["start"] = self.start!
        }
        if self.step != nil {
            map["step"] = self.step!
        }
        if self.time != nil {
            map["time"] = self.time!
        }
        if self.variables != nil {
            map["variables"] = self.variables!
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["componentName"] as? String {
            self.componentName = value
        }
        if let value = dict["dashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["end"] as? String {
            self.end = value
        }
        if let value = dict["provider"] as? String {
            self.provider = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
        if let value = dict["queryParams"] as? String {
            self.queryParamsShrink = value
        }
        if let value = dict["queryUrl"] as? String {
            self.queryUrl = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["start"] as? String {
            self.start = value
        }
        if let value = dict["step"] as? String {
            self.step = value
        }
        if let value = dict["time"] as? String {
            self.time = value
        }
        if let value = dict["variables"] as? String {
            self.variables = value
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class QueryApmGrafanaDataResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var data: String?

        public override init() {
            super.init()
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
                map["data"] = self.data!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["data"] as? String {
                self.data = value
            }
        }
    }
    public var data: QueryApmGrafanaDataResponseBody.Data?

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
            map["data"] = self.data?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = QueryApmGrafanaDataResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
    }
}

public class QueryApmGrafanaDataResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryApmGrafanaDataResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QueryApmGrafanaDataResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RefreshLivyComputeTokenRequest : Tea.TeaModel {
    public class AutoExpireConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public var expireDays: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.expireDays != nil {
                map["expireDays"] = self.expireDays!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["expireDays"] as? Int32 {
                self.expireDays = value
            }
        }
    }
    public var autoExpireConfiguration: RefreshLivyComputeTokenRequest.AutoExpireConfiguration?

    public var name: String?

    public var token: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.autoExpireConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoExpireConfiguration != nil {
            map["autoExpireConfiguration"] = self.autoExpireConfiguration?.toMap()
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["autoExpireConfiguration"] as? [String: Any?] {
            var model = RefreshLivyComputeTokenRequest.AutoExpireConfiguration()
            model.fromMap(value)
            self.autoExpireConfiguration = model
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class RefreshLivyComputeTokenResponseBody : Tea.TeaModel {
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

public class RefreshLivyComputeTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RefreshLivyComputeTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RefreshLivyComputeTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RemoveMemberRequest : Tea.TeaModel {
    public var memberArn: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.memberArn != nil {
            map["memberArn"] = self.memberArn!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["memberArn"] as? String {
            self.memberArn = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class RemoveMemberResponseBody : Tea.TeaModel {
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

public class RemoveMemberResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RemoveMemberResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RemoveMemberResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RevokeRoleFromUsersRequest : Tea.TeaModel {
    public var roleArn: String?

    public var userArns: [String]?

    public var regionId: String?

    public override init() {
        super.init()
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
        if self.userArns != nil {
            map["userArns"] = self.userArns!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["roleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["userArns"] as? [String] {
            self.userArns = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class RevokeRoleFromUsersResponseBody : Tea.TeaModel {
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

public class RevokeRoleFromUsersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RevokeRoleFromUsersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RevokeRoleFromUsersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartCacheClusterRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class StartCacheClusterResponseBody : Tea.TeaModel {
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

public class StartCacheClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartCacheClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartCacheClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartJobRunRequest : Tea.TeaModel {
    public class ConfigurationOverrides : Tea.TeaModel {
        public class Configurations : Tea.TeaModel {
            public var configFileName: String?

            public var configItemKey: String?

            public var configItemValue: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.configFileName != nil {
                    map["configFileName"] = self.configFileName!
                }
                if self.configItemKey != nil {
                    map["configItemKey"] = self.configItemKey!
                }
                if self.configItemValue != nil {
                    map["configItemValue"] = self.configItemValue!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["configFileName"] as? String {
                    self.configFileName = value
                }
                if let value = dict["configItemKey"] as? String {
                    self.configItemKey = value
                }
                if let value = dict["configItemValue"] as? String {
                    self.configItemValue = value
                }
            }
        }
        public var configurations: [StartJobRunRequest.ConfigurationOverrides.Configurations]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.configurations != nil {
                var tmp : [Any] = []
                for k in self.configurations! {
                    tmp.append(k.toMap())
                }
                map["configurations"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["configurations"] as? [Any?] {
                var tmp : [StartJobRunRequest.ConfigurationOverrides.Configurations] = []
                for v in value {
                    if v != nil {
                        var model = StartJobRunRequest.ConfigurationOverrides.Configurations()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.configurations = tmp
            }
        }
    }
    public var clientToken: String?

    public var codeType: String?

    public var configurationOverrides: StartJobRunRequest.ConfigurationOverrides?

    public var displayReleaseVersion: String?

    public var executionTimeoutSeconds: Int32?

    public var fusion: Bool?

    public var jobDriver: JobDriver?

    public var jobId: String?

    public var name: String?

    public var releaseVersion: String?

    public var resourceQueueId: String?

    public var tags: [Tag]?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.configurationOverrides?.validate()
        try self.jobDriver?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        if self.codeType != nil {
            map["codeType"] = self.codeType!
        }
        if self.configurationOverrides != nil {
            map["configurationOverrides"] = self.configurationOverrides?.toMap()
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.executionTimeoutSeconds != nil {
            map["executionTimeoutSeconds"] = self.executionTimeoutSeconds!
        }
        if self.fusion != nil {
            map["fusion"] = self.fusion!
        }
        if self.jobDriver != nil {
            map["jobDriver"] = self.jobDriver?.toMap()
        }
        if self.jobId != nil {
            map["jobId"] = self.jobId!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.releaseVersion != nil {
            map["releaseVersion"] = self.releaseVersion!
        }
        if self.resourceQueueId != nil {
            map["resourceQueueId"] = self.resourceQueueId!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["codeType"] as? String {
            self.codeType = value
        }
        if let value = dict["configurationOverrides"] as? [String: Any?] {
            var model = StartJobRunRequest.ConfigurationOverrides()
            model.fromMap(value)
            self.configurationOverrides = model
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["executionTimeoutSeconds"] as? Int32 {
            self.executionTimeoutSeconds = value
        }
        if let value = dict["fusion"] as? Bool {
            self.fusion = value
        }
        if let value = dict["jobDriver"] as? [String: Any?] {
            var model = JobDriver()
            model.fromMap(value)
            self.jobDriver = model
        }
        if let value = dict["jobId"] as? String {
            self.jobId = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["releaseVersion"] as? String {
            self.releaseVersion = value
        }
        if let value = dict["resourceQueueId"] as? String {
            self.resourceQueueId = value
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
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class StartJobRunResponseBody : Tea.TeaModel {
    public var jobRunId: String?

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
        if self.jobRunId != nil {
            map["jobRunId"] = self.jobRunId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["jobRunId"] as? String {
            self.jobRunId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class StartJobRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartJobRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartJobRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartKyuubiServiceResponseBody : Tea.TeaModel {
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
            map["data"] = self.data!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? Any {
            self.data = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class StartKyuubiServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartKyuubiServiceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartKyuubiServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartLivyComputeRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class StartLivyComputeResponseBody : Tea.TeaModel {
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

public class StartLivyComputeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartLivyComputeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartLivyComputeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartProcessInstanceRequest : Tea.TeaModel {
    public var action: String?

    public var comments: String?

    public var email: String?

    public var expectedParallelismNumber: Int32?

    public var interval: String?

    public var isProd: Bool?

    public var processDefinitionCode: Int64?

    public var productNamespace: String?

    public var regionId: String?

    public var runMode: String?

    public var runtimeQueue: String?

    public var versionHashCode: String?

    public var versionNumber: Int32?

    public override init() {
        super.init()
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
        if self.comments != nil {
            map["comments"] = self.comments!
        }
        if self.email != nil {
            map["email"] = self.email!
        }
        if self.expectedParallelismNumber != nil {
            map["expectedParallelismNumber"] = self.expectedParallelismNumber!
        }
        if self.interval != nil {
            map["interval"] = self.interval!
        }
        if self.isProd != nil {
            map["isProd"] = self.isProd!
        }
        if self.processDefinitionCode != nil {
            map["processDefinitionCode"] = self.processDefinitionCode!
        }
        if self.productNamespace != nil {
            map["productNamespace"] = self.productNamespace!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.runMode != nil {
            map["runMode"] = self.runMode!
        }
        if self.runtimeQueue != nil {
            map["runtimeQueue"] = self.runtimeQueue!
        }
        if self.versionHashCode != nil {
            map["versionHashCode"] = self.versionHashCode!
        }
        if self.versionNumber != nil {
            map["versionNumber"] = self.versionNumber!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["comments"] as? String {
            self.comments = value
        }
        if let value = dict["email"] as? String {
            self.email = value
        }
        if let value = dict["expectedParallelismNumber"] as? Int32 {
            self.expectedParallelismNumber = value
        }
        if let value = dict["interval"] as? String {
            self.interval = value
        }
        if let value = dict["isProd"] as? Bool {
            self.isProd = value
        }
        if let value = dict["processDefinitionCode"] as? Int64 {
            self.processDefinitionCode = value
        }
        if let value = dict["productNamespace"] as? String {
            self.productNamespace = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["runMode"] as? String {
            self.runMode = value
        }
        if let value = dict["runtimeQueue"] as? String {
            self.runtimeQueue = value
        }
        if let value = dict["versionHashCode"] as? String {
            self.versionHashCode = value
        }
        if let value = dict["versionNumber"] as? Int32 {
            self.versionNumber = value
        }
    }
}

public class StartProcessInstanceResponseBody : Tea.TeaModel {
    public var code: Int32?

    public var data: Any?

    public var failed: Bool?

    public var httpStatusCode: Int32?

    public var msg: String?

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
            map["data"] = self.data!
        }
        if self.failed != nil {
            map["failed"] = self.failed!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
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
        if let value = dict["code"] as? Int32 {
            self.code = value
        }
        if let value = dict["data"] as? Any {
            self.data = value
        }
        if let value = dict["failed"] as? Bool {
            self.failed = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class StartProcessInstanceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartProcessInstanceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartProcessInstanceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartRayClusterRequest : Tea.TeaModel {
    public var clientToken: String?

    public override init() {
        super.init()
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
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class StartRayClusterResponseBody : Tea.TeaModel {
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

public class StartRayClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartRayClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartRayClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartSessionClusterRequest : Tea.TeaModel {
    public var queueName: String?

    public var sessionClusterId: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.queueName != nil {
            map["queueName"] = self.queueName!
        }
        if self.sessionClusterId != nil {
            map["sessionClusterId"] = self.sessionClusterId!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["queueName"] as? String {
            self.queueName = value
        }
        if let value = dict["sessionClusterId"] as? String {
            self.sessionClusterId = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class StartSessionClusterResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var sessionClusterId: String?

    public override init() {
        super.init()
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
        if self.sessionClusterId != nil {
            map["sessionClusterId"] = self.sessionClusterId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["sessionClusterId"] as? String {
            self.sessionClusterId = value
        }
    }
}

public class StartSessionClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartSessionClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartSessionClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StopCacheClusterRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class StopCacheClusterResponseBody : Tea.TeaModel {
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

public class StopCacheClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StopCacheClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StopCacheClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StopKyuubiServiceResponseBody : Tea.TeaModel {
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
            map["data"] = self.data!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? Any {
            self.data = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class StopKyuubiServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StopKyuubiServiceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StopKyuubiServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StopLivyComputeRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class StopLivyComputeResponseBody : Tea.TeaModel {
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

public class StopLivyComputeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StopLivyComputeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StopLivyComputeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StopRayClusterRequest : Tea.TeaModel {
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

public class StopRayClusterResponseBody : Tea.TeaModel {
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

public class StopRayClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StopRayClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StopRayClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StopSessionClusterRequest : Tea.TeaModel {
    public var queueName: String?

    public var sessionClusterId: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.queueName != nil {
            map["queueName"] = self.queueName!
        }
        if self.sessionClusterId != nil {
            map["sessionClusterId"] = self.sessionClusterId!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["queueName"] as? String {
            self.queueName = value
        }
        if let value = dict["sessionClusterId"] as? String {
            self.sessionClusterId = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class StopSessionClusterResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var sessionClusterId: String?

    public override init() {
        super.init()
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
        if self.sessionClusterId != nil {
            map["sessionClusterId"] = self.sessionClusterId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["sessionClusterId"] as? String {
            self.sessionClusterId = value
        }
    }
}

public class StopSessionClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StopSessionClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StopSessionClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SubmitRayJobRequest : Tea.TeaModel {
    public class HeadSpec : Tea.TeaModel {
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var enableAutoScaling: Bool?

        public var gpuSpec: String?

        public var idleTimeoutSeconds: Int32?

        public var memory: String?

        public var queueName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.enableAutoScaling != nil {
                map["enableAutoScaling"] = self.enableAutoScaling!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.idleTimeoutSeconds != nil {
                map["idleTimeoutSeconds"] = self.idleTimeoutSeconds!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["enableAutoScaling"] as? Bool {
                self.enableAutoScaling = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["idleTimeoutSeconds"] as? Int32 {
                self.idleTimeoutSeconds = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
        }
    }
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
    public class WorkerSpec : Tea.TeaModel {
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var gpuSpec: String?

        public var groupName: String?

        public var maxReplica: Int32?

        public var memory: String?

        public var minReplica: Int32?

        public var queueName: String?

        public var replica: Int32?

        public var workerType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            if self.maxReplica != nil {
                map["maxReplica"] = self.maxReplica!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.minReplica != nil {
                map["minReplica"] = self.minReplica!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            if self.workerType != nil {
                map["workerType"] = self.workerType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
            if let value = dict["maxReplica"] as? Int32 {
                self.maxReplica = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["minReplica"] as? Int32 {
                self.minReplica = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
            if let value = dict["workerType"] as? String {
                self.workerType = value
            }
        }
    }
    public var activeDeadlineSeconds: Int32?

    public var clusterId: String?

    public var displayReleaseVersion: String?

    public var entrypoint: String?

    public var entrypointMemory: String?

    public var entrypointNumCpus: String?

    public var entrypointNumGpus: String?

    public var entrypointResources: String?

    public var extraParam: String?

    public var headSpec: SubmitRayJobRequest.HeadSpec?

    public var metadataJson: String?

    public var name: String?

    public var networkServiceName: String?

    public var runtimeEnvJson: String?

    public var shutdownAfterJobFinishes: Bool?

    public var submissionMode: String?

    public var tags: [SubmitRayJobRequest.Tags]?

    public var ttlSecondsAfterFinished: Int32?

    public var volumeIds: [String]?

    public var workerSpec: [SubmitRayJobRequest.WorkerSpec]?

    public var workingDir: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.headSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.activeDeadlineSeconds != nil {
            map["activeDeadlineSeconds"] = self.activeDeadlineSeconds!
        }
        if self.clusterId != nil {
            map["clusterId"] = self.clusterId!
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.entrypoint != nil {
            map["entrypoint"] = self.entrypoint!
        }
        if self.entrypointMemory != nil {
            map["entrypointMemory"] = self.entrypointMemory!
        }
        if self.entrypointNumCpus != nil {
            map["entrypointNumCpus"] = self.entrypointNumCpus!
        }
        if self.entrypointNumGpus != nil {
            map["entrypointNumGpus"] = self.entrypointNumGpus!
        }
        if self.entrypointResources != nil {
            map["entrypointResources"] = self.entrypointResources!
        }
        if self.extraParam != nil {
            map["extraParam"] = self.extraParam!
        }
        if self.headSpec != nil {
            map["headSpec"] = self.headSpec?.toMap()
        }
        if self.metadataJson != nil {
            map["metadataJson"] = self.metadataJson!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.networkServiceName != nil {
            map["networkServiceName"] = self.networkServiceName!
        }
        if self.runtimeEnvJson != nil {
            map["runtimeEnvJson"] = self.runtimeEnvJson!
        }
        if self.shutdownAfterJobFinishes != nil {
            map["shutdownAfterJobFinishes"] = self.shutdownAfterJobFinishes!
        }
        if self.submissionMode != nil {
            map["submissionMode"] = self.submissionMode!
        }
        if self.tags != nil {
            var tmp : [Any] = []
            for k in self.tags! {
                tmp.append(k.toMap())
            }
            map["tags"] = tmp
        }
        if self.ttlSecondsAfterFinished != nil {
            map["ttlSecondsAfterFinished"] = self.ttlSecondsAfterFinished!
        }
        if self.volumeIds != nil {
            map["volumeIds"] = self.volumeIds!
        }
        if self.workerSpec != nil {
            var tmp : [Any] = []
            for k in self.workerSpec! {
                tmp.append(k.toMap())
            }
            map["workerSpec"] = tmp
        }
        if self.workingDir != nil {
            map["workingDir"] = self.workingDir!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["activeDeadlineSeconds"] as? Int32 {
            self.activeDeadlineSeconds = value
        }
        if let value = dict["clusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["entrypoint"] as? String {
            self.entrypoint = value
        }
        if let value = dict["entrypointMemory"] as? String {
            self.entrypointMemory = value
        }
        if let value = dict["entrypointNumCpus"] as? String {
            self.entrypointNumCpus = value
        }
        if let value = dict["entrypointNumGpus"] as? String {
            self.entrypointNumGpus = value
        }
        if let value = dict["entrypointResources"] as? String {
            self.entrypointResources = value
        }
        if let value = dict["extraParam"] as? String {
            self.extraParam = value
        }
        if let value = dict["headSpec"] as? [String: Any?] {
            var model = SubmitRayJobRequest.HeadSpec()
            model.fromMap(value)
            self.headSpec = model
        }
        if let value = dict["metadataJson"] as? String {
            self.metadataJson = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["networkServiceName"] as? String {
            self.networkServiceName = value
        }
        if let value = dict["runtimeEnvJson"] as? String {
            self.runtimeEnvJson = value
        }
        if let value = dict["shutdownAfterJobFinishes"] as? Bool {
            self.shutdownAfterJobFinishes = value
        }
        if let value = dict["submissionMode"] as? String {
            self.submissionMode = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [SubmitRayJobRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = SubmitRayJobRequest.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["ttlSecondsAfterFinished"] as? Int32 {
            self.ttlSecondsAfterFinished = value
        }
        if let value = dict["volumeIds"] as? [String] {
            self.volumeIds = value
        }
        if let value = dict["workerSpec"] as? [Any?] {
            var tmp : [SubmitRayJobRequest.WorkerSpec] = []
            for v in value {
                if v != nil {
                    var model = SubmitRayJobRequest.WorkerSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.workerSpec = tmp
        }
        if let value = dict["workingDir"] as? String {
            self.workingDir = value
        }
    }
}

public class SubmitRayJobResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var submissionId: String?

    public override init() {
        super.init()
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
        if self.submissionId != nil {
            map["submissionId"] = self.submissionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["submissionId"] as? String {
            self.submissionId = value
        }
    }
}

public class SubmitRayJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SubmitRayJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SubmitRayJobResponseBody()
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
            map["regionId"] = self.regionId!
        }
        if self.resourceId != nil {
            map["resourceId"] = self.resourceId!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["tag"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["tag"] as? [Any?] {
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
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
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

public class TerminateSqlStatementRequest : Tea.TeaModel {
    public var regionId: String?

    public override init() {
        super.init()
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
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class TerminateSqlStatementResponseBody : Tea.TeaModel {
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

public class TerminateSqlStatementResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TerminateSqlStatementResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TerminateSqlStatementResponseBody()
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
            map["all"] = self.all!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceId != nil {
            map["resourceId"] = self.resourceId!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.tagKey != nil {
            map["tagKey"] = self.tagKey!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["all"] as? Bool {
            self.all = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["tagKey"] as? [String] {
            self.tagKey = value
        }
    }
}

public class UntagResourcesShrinkRequest : Tea.TeaModel {
    public var all: Bool?

    public var regionId: String?

    public var resourceIdShrink: String?

    public var resourceType: String?

    public var tagKeyShrink: String?

    public override init() {
        super.init()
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
            map["all"] = self.all!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resourceIdShrink != nil {
            map["resourceId"] = self.resourceIdShrink!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.tagKeyShrink != nil {
            map["tagKey"] = self.tagKeyShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["all"] as? Bool {
            self.all = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resourceId"] as? String {
            self.resourceIdShrink = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["tagKey"] as? String {
            self.tagKeyShrink = value
        }
    }
}

public class UntagResourcesResponseBody : Tea.TeaModel {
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
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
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

public class UpdateKyuubiServiceRequest : Tea.TeaModel {
    public var computeInstance: String?

    public var expectedReplica: Int32?

    public var kyuubiConfigs: String?

    public var kyuubiReleaseVersion: String?

    public var name: String?

    public var publicEndpointEnabled: Bool?

    public var queue: String?

    public var refresh: Bool?

    public var releaseVersion: String?

    public var replica: Int32?

    public var restart: Bool?

    public var scale: Bool?

    public var sparkConfigs: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.computeInstance != nil {
            map["computeInstance"] = self.computeInstance!
        }
        if self.expectedReplica != nil {
            map["expectedReplica"] = self.expectedReplica!
        }
        if self.kyuubiConfigs != nil {
            map["kyuubiConfigs"] = self.kyuubiConfigs!
        }
        if self.kyuubiReleaseVersion != nil {
            map["kyuubiReleaseVersion"] = self.kyuubiReleaseVersion!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.publicEndpointEnabled != nil {
            map["publicEndpointEnabled"] = self.publicEndpointEnabled!
        }
        if self.queue != nil {
            map["queue"] = self.queue!
        }
        if self.refresh != nil {
            map["refresh"] = self.refresh!
        }
        if self.releaseVersion != nil {
            map["releaseVersion"] = self.releaseVersion!
        }
        if self.replica != nil {
            map["replica"] = self.replica!
        }
        if self.restart != nil {
            map["restart"] = self.restart!
        }
        if self.scale != nil {
            map["scale"] = self.scale!
        }
        if self.sparkConfigs != nil {
            map["sparkConfigs"] = self.sparkConfigs!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["computeInstance"] as? String {
            self.computeInstance = value
        }
        if let value = dict["expectedReplica"] as? Int32 {
            self.expectedReplica = value
        }
        if let value = dict["kyuubiConfigs"] as? String {
            self.kyuubiConfigs = value
        }
        if let value = dict["kyuubiReleaseVersion"] as? String {
            self.kyuubiReleaseVersion = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["publicEndpointEnabled"] as? Bool {
            self.publicEndpointEnabled = value
        }
        if let value = dict["queue"] as? String {
            self.queue = value
        }
        if let value = dict["refresh"] as? Bool {
            self.refresh = value
        }
        if let value = dict["releaseVersion"] as? String {
            self.releaseVersion = value
        }
        if let value = dict["replica"] as? Int32 {
            self.replica = value
        }
        if let value = dict["restart"] as? Bool {
            self.restart = value
        }
        if let value = dict["scale"] as? Bool {
            self.scale = value
        }
        if let value = dict["sparkConfigs"] as? String {
            self.sparkConfigs = value
        }
    }
}

public class UpdateKyuubiServiceResponseBody : Tea.TeaModel {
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
            map["data"] = self.data!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? Any {
            self.data = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateKyuubiServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateKyuubiServiceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateKyuubiServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateKyuubiTokenRequest : Tea.TeaModel {
    public class AutoExpireConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public var expireDays: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.expireDays != nil {
                map["expireDays"] = self.expireDays!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["expireDays"] as? Int32 {
                self.expireDays = value
            }
        }
    }
    public var autoExpireConfiguration: UpdateKyuubiTokenRequest.AutoExpireConfiguration?

    public var memberArns: [String]?

    public var name: String?

    public var sparkRole: [String]?

    public var token: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.autoExpireConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoExpireConfiguration != nil {
            map["autoExpireConfiguration"] = self.autoExpireConfiguration?.toMap()
        }
        if self.memberArns != nil {
            map["memberArns"] = self.memberArns!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.sparkRole != nil {
            map["sparkRole"] = self.sparkRole!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["autoExpireConfiguration"] as? [String: Any?] {
            var model = UpdateKyuubiTokenRequest.AutoExpireConfiguration()
            model.fromMap(value)
            self.autoExpireConfiguration = model
        }
        if let value = dict["memberArns"] as? [String] {
            self.memberArns = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["sparkRole"] as? [String] {
            self.sparkRole = value
        }
        if let value = dict["token"] as? String {
            self.token = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class UpdateKyuubiTokenResponseBody : Tea.TeaModel {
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

public class UpdateKyuubiTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateKyuubiTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateKyuubiTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateLivyComputeRequest : Tea.TeaModel {
    public class AutoStartConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
        }
    }
    public class AutoStopConfiguration : Tea.TeaModel {
        public var enable: Bool?

        public var idleTimeoutMinutes: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.idleTimeoutMinutes != nil {
                map["idleTimeoutMinutes"] = self.idleTimeoutMinutes!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["idleTimeoutMinutes"] as? Int64 {
                self.idleTimeoutMinutes = value
            }
        }
    }
    public var authType: String?

    public var autoStartConfiguration: UpdateLivyComputeRequest.AutoStartConfiguration?

    public var autoStopConfiguration: UpdateLivyComputeRequest.AutoStopConfiguration?

    public var cpuLimit: String?

    public var displayReleaseVersion: String?

    public var enablePublic: Bool?

    public var environmentId: String?

    public var fusion: Bool?

    public var livyReleaseVersion: String?

    public var livyServerConf: String?

    public var livyVersion: String?

    public var memoryLimit: String?

    public var name: String?

    public var networkName: String?

    public var queueName: String?

    public var releaseVersion: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.autoStartConfiguration?.validate()
        try self.autoStopConfiguration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authType != nil {
            map["authType"] = self.authType!
        }
        if self.autoStartConfiguration != nil {
            map["autoStartConfiguration"] = self.autoStartConfiguration?.toMap()
        }
        if self.autoStopConfiguration != nil {
            map["autoStopConfiguration"] = self.autoStopConfiguration?.toMap()
        }
        if self.cpuLimit != nil {
            map["cpuLimit"] = self.cpuLimit!
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.enablePublic != nil {
            map["enablePublic"] = self.enablePublic!
        }
        if self.environmentId != nil {
            map["environmentId"] = self.environmentId!
        }
        if self.fusion != nil {
            map["fusion"] = self.fusion!
        }
        if self.livyReleaseVersion != nil {
            map["livyReleaseVersion"] = self.livyReleaseVersion!
        }
        if self.livyServerConf != nil {
            map["livyServerConf"] = self.livyServerConf!
        }
        if self.livyVersion != nil {
            map["livyVersion"] = self.livyVersion!
        }
        if self.memoryLimit != nil {
            map["memoryLimit"] = self.memoryLimit!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.networkName != nil {
            map["networkName"] = self.networkName!
        }
        if self.queueName != nil {
            map["queueName"] = self.queueName!
        }
        if self.releaseVersion != nil {
            map["releaseVersion"] = self.releaseVersion!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authType"] as? String {
            self.authType = value
        }
        if let value = dict["autoStartConfiguration"] as? [String: Any?] {
            var model = UpdateLivyComputeRequest.AutoStartConfiguration()
            model.fromMap(value)
            self.autoStartConfiguration = model
        }
        if let value = dict["autoStopConfiguration"] as? [String: Any?] {
            var model = UpdateLivyComputeRequest.AutoStopConfiguration()
            model.fromMap(value)
            self.autoStopConfiguration = model
        }
        if let value = dict["cpuLimit"] as? String {
            self.cpuLimit = value
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["enablePublic"] as? Bool {
            self.enablePublic = value
        }
        if let value = dict["environmentId"] as? String {
            self.environmentId = value
        }
        if let value = dict["fusion"] as? Bool {
            self.fusion = value
        }
        if let value = dict["livyReleaseVersion"] as? String {
            self.livyReleaseVersion = value
        }
        if let value = dict["livyServerConf"] as? String {
            self.livyServerConf = value
        }
        if let value = dict["livyVersion"] as? String {
            self.livyVersion = value
        }
        if let value = dict["memoryLimit"] as? String {
            self.memoryLimit = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["networkName"] as? String {
            self.networkName = value
        }
        if let value = dict["queueName"] as? String {
            self.queueName = value
        }
        if let value = dict["releaseVersion"] as? String {
            self.releaseVersion = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class UpdateLivyComputeResponseBody : Tea.TeaModel {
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

public class UpdateLivyComputeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateLivyComputeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateLivyComputeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateProcessDefinitionWithScheduleRequest : Tea.TeaModel {
    public class GlobalParams : Tea.TeaModel {
        public var direct: String?

        public var prop: String?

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
            if self.direct != nil {
                map["direct"] = self.direct!
            }
            if self.prop != nil {
                map["prop"] = self.prop!
            }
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
            if let value = dict["direct"] as? String {
                self.direct = value
            }
            if let value = dict["prop"] as? String {
                self.prop = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["value"] as? String {
                self.value = value
            }
        }
    }
    public class Schedule : Tea.TeaModel {
        public var crontab: String?

        public var endTime: String?

        public var startTime: String?

        public var timezoneId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.crontab != nil {
                map["crontab"] = self.crontab!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.timezoneId != nil {
                map["timezoneId"] = self.timezoneId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["crontab"] as? String {
                self.crontab = value
            }
            if let value = dict["endTime"] as? String {
                self.endTime = value
            }
            if let value = dict["startTime"] as? String {
                self.startTime = value
            }
            if let value = dict["timezoneId"] as? String {
                self.timezoneId = value
            }
        }
    }
    public class TaskDefinitionJson : Tea.TeaModel {
        public class TaskParams : Tea.TeaModel {
            public class LocalParams : Tea.TeaModel {
                public var direct: String?

                public var prop: String?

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
                    if self.direct != nil {
                        map["direct"] = self.direct!
                    }
                    if self.prop != nil {
                        map["prop"] = self.prop!
                    }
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
                    if let value = dict["direct"] as? String {
                        self.direct = value
                    }
                    if let value = dict["prop"] as? String {
                        self.prop = value
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                    if let value = dict["value"] as? String {
                        self.value = value
                    }
                }
            }
            public class SparkConf : Tea.TeaModel {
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
            public var displaySparkVersion: String?

            public var environmentId: String?

            public var fusion: Bool?

            public var localParams: [UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.LocalParams]?

            public var resourceQueueId: String?

            public var sparkConf: [UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.SparkConf]?

            public var sparkDriverCores: Int32?

            public var sparkDriverMemory: Int64?

            public var sparkExecutorCores: Int32?

            public var sparkExecutorMemory: Int64?

            public var sparkLogLevel: String?

            public var sparkLogPath: String?

            public var sparkVersion: String?

            public var taskBizId: String?

            public var type: String?

            public var workspaceBizId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.displaySparkVersion != nil {
                    map["displaySparkVersion"] = self.displaySparkVersion!
                }
                if self.environmentId != nil {
                    map["environmentId"] = self.environmentId!
                }
                if self.fusion != nil {
                    map["fusion"] = self.fusion!
                }
                if self.localParams != nil {
                    var tmp : [Any] = []
                    for k in self.localParams! {
                        tmp.append(k.toMap())
                    }
                    map["localParams"] = tmp
                }
                if self.resourceQueueId != nil {
                    map["resourceQueueId"] = self.resourceQueueId!
                }
                if self.sparkConf != nil {
                    var tmp : [Any] = []
                    for k in self.sparkConf! {
                        tmp.append(k.toMap())
                    }
                    map["sparkConf"] = tmp
                }
                if self.sparkDriverCores != nil {
                    map["sparkDriverCores"] = self.sparkDriverCores!
                }
                if self.sparkDriverMemory != nil {
                    map["sparkDriverMemory"] = self.sparkDriverMemory!
                }
                if self.sparkExecutorCores != nil {
                    map["sparkExecutorCores"] = self.sparkExecutorCores!
                }
                if self.sparkExecutorMemory != nil {
                    map["sparkExecutorMemory"] = self.sparkExecutorMemory!
                }
                if self.sparkLogLevel != nil {
                    map["sparkLogLevel"] = self.sparkLogLevel!
                }
                if self.sparkLogPath != nil {
                    map["sparkLogPath"] = self.sparkLogPath!
                }
                if self.sparkVersion != nil {
                    map["sparkVersion"] = self.sparkVersion!
                }
                if self.taskBizId != nil {
                    map["taskBizId"] = self.taskBizId!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                if self.workspaceBizId != nil {
                    map["workspaceBizId"] = self.workspaceBizId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["displaySparkVersion"] as? String {
                    self.displaySparkVersion = value
                }
                if let value = dict["environmentId"] as? String {
                    self.environmentId = value
                }
                if let value = dict["fusion"] as? Bool {
                    self.fusion = value
                }
                if let value = dict["localParams"] as? [Any?] {
                    var tmp : [UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.LocalParams] = []
                    for v in value {
                        if v != nil {
                            var model = UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.LocalParams()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.localParams = tmp
                }
                if let value = dict["resourceQueueId"] as? String {
                    self.resourceQueueId = value
                }
                if let value = dict["sparkConf"] as? [Any?] {
                    var tmp : [UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.SparkConf] = []
                    for v in value {
                        if v != nil {
                            var model = UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams.SparkConf()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.sparkConf = tmp
                }
                if let value = dict["sparkDriverCores"] as? Int32 {
                    self.sparkDriverCores = value
                }
                if let value = dict["sparkDriverMemory"] as? Int64 {
                    self.sparkDriverMemory = value
                }
                if let value = dict["sparkExecutorCores"] as? Int32 {
                    self.sparkExecutorCores = value
                }
                if let value = dict["sparkExecutorMemory"] as? Int64 {
                    self.sparkExecutorMemory = value
                }
                if let value = dict["sparkLogLevel"] as? String {
                    self.sparkLogLevel = value
                }
                if let value = dict["sparkLogPath"] as? String {
                    self.sparkLogPath = value
                }
                if let value = dict["sparkVersion"] as? String {
                    self.sparkVersion = value
                }
                if let value = dict["taskBizId"] as? String {
                    self.taskBizId = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
                if let value = dict["workspaceBizId"] as? String {
                    self.workspaceBizId = value
                }
            }
        }
        public var alertEmailAddress: String?

        public var code: Int64?

        public var description_: String?

        public var failAlertEnable: Bool?

        public var failRetryTimes: Int32?

        public var name: String?

        public var startAlertEnable: Bool?

        public var tags: [String: String]?

        public var taskParams: UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams?

        public var taskType: String?

        public var timeout: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.taskParams?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.alertEmailAddress != nil {
                map["alertEmailAddress"] = self.alertEmailAddress!
            }
            if self.code != nil {
                map["code"] = self.code!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.failAlertEnable != nil {
                map["failAlertEnable"] = self.failAlertEnable!
            }
            if self.failRetryTimes != nil {
                map["failRetryTimes"] = self.failRetryTimes!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.startAlertEnable != nil {
                map["startAlertEnable"] = self.startAlertEnable!
            }
            if self.tags != nil {
                map["tags"] = self.tags!
            }
            if self.taskParams != nil {
                map["taskParams"] = self.taskParams?.toMap()
            }
            if self.taskType != nil {
                map["taskType"] = self.taskType!
            }
            if self.timeout != nil {
                map["timeout"] = self.timeout!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["alertEmailAddress"] as? String {
                self.alertEmailAddress = value
            }
            if let value = dict["code"] as? Int64 {
                self.code = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["failAlertEnable"] as? Bool {
                self.failAlertEnable = value
            }
            if let value = dict["failRetryTimes"] as? Int32 {
                self.failRetryTimes = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["startAlertEnable"] as? Bool {
                self.startAlertEnable = value
            }
            if let value = dict["tags"] as? [String: String] {
                self.tags = value
            }
            if let value = dict["taskParams"] as? [String: Any?] {
                var model = UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson.TaskParams()
                model.fromMap(value)
                self.taskParams = model
            }
            if let value = dict["taskType"] as? String {
                self.taskType = value
            }
            if let value = dict["timeout"] as? Int32 {
                self.timeout = value
            }
        }
    }
    public class TaskRelationJson : Tea.TeaModel {
        public var name: String?

        public var postTaskCode: Int64?

        public var postTaskVersion: Int32?

        public var preTaskCode: Int64?

        public var preTaskVersion: Int32?

        public override init() {
            super.init()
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
            if self.postTaskCode != nil {
                map["postTaskCode"] = self.postTaskCode!
            }
            if self.postTaskVersion != nil {
                map["postTaskVersion"] = self.postTaskVersion!
            }
            if self.preTaskCode != nil {
                map["preTaskCode"] = self.preTaskCode!
            }
            if self.preTaskVersion != nil {
                map["preTaskVersion"] = self.preTaskVersion!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["postTaskCode"] as? Int64 {
                self.postTaskCode = value
            }
            if let value = dict["postTaskVersion"] as? Int32 {
                self.postTaskVersion = value
            }
            if let value = dict["preTaskCode"] as? Int64 {
                self.preTaskCode = value
            }
            if let value = dict["preTaskVersion"] as? Int32 {
                self.preTaskVersion = value
            }
        }
    }
    public var alertEmailAddress: String?

    public var description_: String?

    public var executionType: String?

    public var globalParams: [UpdateProcessDefinitionWithScheduleRequest.GlobalParams]?

    public var name: String?

    public var productNamespace: String?

    public var publish: Bool?

    public var regionId: String?

    public var releaseState: String?

    public var resourceQueue: String?

    public var retryTimes: Int32?

    public var runAs: String?

    public var schedule: UpdateProcessDefinitionWithScheduleRequest.Schedule?

    public var tags: [String: String]?

    public var taskDefinitionJson: [UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson]?

    public var taskParallelism: Int32?

    public var taskRelationJson: [UpdateProcessDefinitionWithScheduleRequest.TaskRelationJson]?

    public var timeout: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.schedule?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.alertEmailAddress != nil {
            map["alertEmailAddress"] = self.alertEmailAddress!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.executionType != nil {
            map["executionType"] = self.executionType!
        }
        if self.globalParams != nil {
            var tmp : [Any] = []
            for k in self.globalParams! {
                tmp.append(k.toMap())
            }
            map["globalParams"] = tmp
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.productNamespace != nil {
            map["productNamespace"] = self.productNamespace!
        }
        if self.publish != nil {
            map["publish"] = self.publish!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.releaseState != nil {
            map["releaseState"] = self.releaseState!
        }
        if self.resourceQueue != nil {
            map["resourceQueue"] = self.resourceQueue!
        }
        if self.retryTimes != nil {
            map["retryTimes"] = self.retryTimes!
        }
        if self.runAs != nil {
            map["runAs"] = self.runAs!
        }
        if self.schedule != nil {
            map["schedule"] = self.schedule?.toMap()
        }
        if self.tags != nil {
            map["tags"] = self.tags!
        }
        if self.taskDefinitionJson != nil {
            var tmp : [Any] = []
            for k in self.taskDefinitionJson! {
                tmp.append(k.toMap())
            }
            map["taskDefinitionJson"] = tmp
        }
        if self.taskParallelism != nil {
            map["taskParallelism"] = self.taskParallelism!
        }
        if self.taskRelationJson != nil {
            var tmp : [Any] = []
            for k in self.taskRelationJson! {
                tmp.append(k.toMap())
            }
            map["taskRelationJson"] = tmp
        }
        if self.timeout != nil {
            map["timeout"] = self.timeout!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["alertEmailAddress"] as? String {
            self.alertEmailAddress = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["executionType"] as? String {
            self.executionType = value
        }
        if let value = dict["globalParams"] as? [Any?] {
            var tmp : [UpdateProcessDefinitionWithScheduleRequest.GlobalParams] = []
            for v in value {
                if v != nil {
                    var model = UpdateProcessDefinitionWithScheduleRequest.GlobalParams()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.globalParams = tmp
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["productNamespace"] as? String {
            self.productNamespace = value
        }
        if let value = dict["publish"] as? Bool {
            self.publish = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["releaseState"] as? String {
            self.releaseState = value
        }
        if let value = dict["resourceQueue"] as? String {
            self.resourceQueue = value
        }
        if let value = dict["retryTimes"] as? Int32 {
            self.retryTimes = value
        }
        if let value = dict["runAs"] as? String {
            self.runAs = value
        }
        if let value = dict["schedule"] as? [String: Any?] {
            var model = UpdateProcessDefinitionWithScheduleRequest.Schedule()
            model.fromMap(value)
            self.schedule = model
        }
        if let value = dict["tags"] as? [String: String] {
            self.tags = value
        }
        if let value = dict["taskDefinitionJson"] as? [Any?] {
            var tmp : [UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson] = []
            for v in value {
                if v != nil {
                    var model = UpdateProcessDefinitionWithScheduleRequest.TaskDefinitionJson()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.taskDefinitionJson = tmp
        }
        if let value = dict["taskParallelism"] as? Int32 {
            self.taskParallelism = value
        }
        if let value = dict["taskRelationJson"] as? [Any?] {
            var tmp : [UpdateProcessDefinitionWithScheduleRequest.TaskRelationJson] = []
            for v in value {
                if v != nil {
                    var model = UpdateProcessDefinitionWithScheduleRequest.TaskRelationJson()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.taskRelationJson = tmp
        }
        if let value = dict["timeout"] as? Int32 {
            self.timeout = value
        }
    }
}

public class UpdateProcessDefinitionWithScheduleShrinkRequest : Tea.TeaModel {
    public var alertEmailAddress: String?

    public var description_: String?

    public var executionType: String?

    public var globalParamsShrink: String?

    public var name: String?

    public var productNamespace: String?

    public var publish: Bool?

    public var regionId: String?

    public var releaseState: String?

    public var resourceQueue: String?

    public var retryTimes: Int32?

    public var runAs: String?

    public var scheduleShrink: String?

    public var tagsShrink: String?

    public var taskDefinitionJsonShrink: String?

    public var taskParallelism: Int32?

    public var taskRelationJsonShrink: String?

    public var timeout: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.alertEmailAddress != nil {
            map["alertEmailAddress"] = self.alertEmailAddress!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.executionType != nil {
            map["executionType"] = self.executionType!
        }
        if self.globalParamsShrink != nil {
            map["globalParams"] = self.globalParamsShrink!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.productNamespace != nil {
            map["productNamespace"] = self.productNamespace!
        }
        if self.publish != nil {
            map["publish"] = self.publish!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.releaseState != nil {
            map["releaseState"] = self.releaseState!
        }
        if self.resourceQueue != nil {
            map["resourceQueue"] = self.resourceQueue!
        }
        if self.retryTimes != nil {
            map["retryTimes"] = self.retryTimes!
        }
        if self.runAs != nil {
            map["runAs"] = self.runAs!
        }
        if self.scheduleShrink != nil {
            map["schedule"] = self.scheduleShrink!
        }
        if self.tagsShrink != nil {
            map["tags"] = self.tagsShrink!
        }
        if self.taskDefinitionJsonShrink != nil {
            map["taskDefinitionJson"] = self.taskDefinitionJsonShrink!
        }
        if self.taskParallelism != nil {
            map["taskParallelism"] = self.taskParallelism!
        }
        if self.taskRelationJsonShrink != nil {
            map["taskRelationJson"] = self.taskRelationJsonShrink!
        }
        if self.timeout != nil {
            map["timeout"] = self.timeout!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["alertEmailAddress"] as? String {
            self.alertEmailAddress = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["executionType"] as? String {
            self.executionType = value
        }
        if let value = dict["globalParams"] as? String {
            self.globalParamsShrink = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["productNamespace"] as? String {
            self.productNamespace = value
        }
        if let value = dict["publish"] as? Bool {
            self.publish = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["releaseState"] as? String {
            self.releaseState = value
        }
        if let value = dict["resourceQueue"] as? String {
            self.resourceQueue = value
        }
        if let value = dict["retryTimes"] as? Int32 {
            self.retryTimes = value
        }
        if let value = dict["runAs"] as? String {
            self.runAs = value
        }
        if let value = dict["schedule"] as? String {
            self.scheduleShrink = value
        }
        if let value = dict["tags"] as? String {
            self.tagsShrink = value
        }
        if let value = dict["taskDefinitionJson"] as? String {
            self.taskDefinitionJsonShrink = value
        }
        if let value = dict["taskParallelism"] as? Int32 {
            self.taskParallelism = value
        }
        if let value = dict["taskRelationJson"] as? String {
            self.taskRelationJsonShrink = value
        }
        if let value = dict["timeout"] as? Int32 {
            self.timeout = value
        }
    }
}

public class UpdateProcessDefinitionWithScheduleResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var alertEmailAddress: String?

        public var bizId: String?

        public var code: String?

        public var createTime: String?

        public var crontab: String?

        public var description_: String?

        public var endTime: String?

        public var executionType: String?

        public var id: String?

        public var name: String?

        public var projectName: String?

        public var releaseState: String?

        public var startTime: String?

        public var timezoneId: String?

        public var updateTime: String?

        public var userId: String?

        public var userName: String?

        public var version: Int32?

        public var versionHashCode: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.alertEmailAddress != nil {
                map["alertEmailAddress"] = self.alertEmailAddress!
            }
            if self.bizId != nil {
                map["bizId"] = self.bizId!
            }
            if self.code != nil {
                map["code"] = self.code!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.crontab != nil {
                map["crontab"] = self.crontab!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.executionType != nil {
                map["executionType"] = self.executionType!
            }
            if self.id != nil {
                map["id"] = self.id!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.projectName != nil {
                map["projectName"] = self.projectName!
            }
            if self.releaseState != nil {
                map["releaseState"] = self.releaseState!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.timezoneId != nil {
                map["timezoneId"] = self.timezoneId!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            if self.userId != nil {
                map["userId"] = self.userId!
            }
            if self.userName != nil {
                map["userName"] = self.userName!
            }
            if self.version != nil {
                map["version"] = self.version!
            }
            if self.versionHashCode != nil {
                map["versionHashCode"] = self.versionHashCode!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["alertEmailAddress"] as? String {
                self.alertEmailAddress = value
            }
            if let value = dict["bizId"] as? String {
                self.bizId = value
            }
            if let value = dict["code"] as? String {
                self.code = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["crontab"] as? String {
                self.crontab = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["endTime"] as? String {
                self.endTime = value
            }
            if let value = dict["executionType"] as? String {
                self.executionType = value
            }
            if let value = dict["id"] as? String {
                self.id = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["projectName"] as? String {
                self.projectName = value
            }
            if let value = dict["releaseState"] as? String {
                self.releaseState = value
            }
            if let value = dict["startTime"] as? String {
                self.startTime = value
            }
            if let value = dict["timezoneId"] as? String {
                self.timezoneId = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
            if let value = dict["userId"] as? String {
                self.userId = value
            }
            if let value = dict["userName"] as? String {
                self.userName = value
            }
            if let value = dict["version"] as? Int32 {
                self.version = value
            }
            if let value = dict["versionHashCode"] as? String {
                self.versionHashCode = value
            }
        }
    }
    public var code: Int32?

    public var data: UpdateProcessDefinitionWithScheduleResponseBody.Data?

    public var failed: String?

    public var httpStatusCode: Int32?

    public var msg: String?

    public var requestId: String?

    public var success: String?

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
        if self.failed != nil {
            map["failed"] = self.failed!
        }
        if self.httpStatusCode != nil {
            map["httpStatusCode"] = self.httpStatusCode!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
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
        if let value = dict["code"] as? Int32 {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = UpdateProcessDefinitionWithScheduleResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["failed"] as? String {
            self.failed = value
        }
        if let value = dict["httpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["success"] as? String {
            self.success = value
        }
    }
}

public class UpdateProcessDefinitionWithScheduleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateProcessDefinitionWithScheduleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateProcessDefinitionWithScheduleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateRayClusterRequest : Tea.TeaModel {
    public class HeadSpec : Tea.TeaModel {
        public class GftConfig : Tea.TeaModel {
            public var redisPassword: String?

            public var redisUrl: String?

            public var redisUsername: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.redisPassword != nil {
                    map["redisPassword"] = self.redisPassword!
                }
                if self.redisUrl != nil {
                    map["redisUrl"] = self.redisUrl!
                }
                if self.redisUsername != nil {
                    map["redisUsername"] = self.redisUsername!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["redisPassword"] as? String {
                    self.redisPassword = value
                }
                if let value = dict["redisUrl"] as? String {
                    self.redisUrl = value
                }
                if let value = dict["redisUsername"] as? String {
                    self.redisUsername = value
                }
            }
        }
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var enableAutoScaling: Bool?

        public var env: String?

        public var gftConfig: UpdateRayClusterRequest.HeadSpec.GftConfig?

        public var gftEnabled: Bool?

        public var gpuDriverVersion: String?

        public var gpuSpec: String?

        public var idleTimeoutSeconds: Int32?

        public var memory: String?

        public var queueName: String?

        public var rayStartParams: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.gftConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.enableAutoScaling != nil {
                map["enableAutoScaling"] = self.enableAutoScaling!
            }
            if self.env != nil {
                map["env"] = self.env!
            }
            if self.gftConfig != nil {
                map["gftConfig"] = self.gftConfig?.toMap()
            }
            if self.gftEnabled != nil {
                map["gftEnabled"] = self.gftEnabled!
            }
            if self.gpuDriverVersion != nil {
                map["gpuDriverVersion"] = self.gpuDriverVersion!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.idleTimeoutSeconds != nil {
                map["idleTimeoutSeconds"] = self.idleTimeoutSeconds!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.rayStartParams != nil {
                map["rayStartParams"] = self.rayStartParams!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["enableAutoScaling"] as? Bool {
                self.enableAutoScaling = value
            }
            if let value = dict["env"] as? String {
                self.env = value
            }
            if let value = dict["gftConfig"] as? [String: Any?] {
                var model = UpdateRayClusterRequest.HeadSpec.GftConfig()
                model.fromMap(value)
                self.gftConfig = model
            }
            if let value = dict["gftEnabled"] as? Bool {
                self.gftEnabled = value
            }
            if let value = dict["gpuDriverVersion"] as? String {
                self.gpuDriverVersion = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["idleTimeoutSeconds"] as? Int32 {
                self.idleTimeoutSeconds = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["rayStartParams"] as? String {
                self.rayStartParams = value
            }
        }
    }
    public class WorkerSpec : Tea.TeaModel {
        public var cpu: String?

        public var displayReleaseVersion: String?

        public var env: String?

        public var gpuDriverVersion: String?

        public var gpuSpec: String?

        public var groupName: String?

        public var maxReplica: Int32?

        public var memory: String?

        public var minReplica: Int32?

        public var queueName: String?

        public var rayStartParams: String?

        public var replica: Int32?

        public var workerType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpu != nil {
                map["cpu"] = self.cpu!
            }
            if self.displayReleaseVersion != nil {
                map["displayReleaseVersion"] = self.displayReleaseVersion!
            }
            if self.env != nil {
                map["env"] = self.env!
            }
            if self.gpuDriverVersion != nil {
                map["gpuDriverVersion"] = self.gpuDriverVersion!
            }
            if self.gpuSpec != nil {
                map["gpuSpec"] = self.gpuSpec!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            if self.maxReplica != nil {
                map["maxReplica"] = self.maxReplica!
            }
            if self.memory != nil {
                map["memory"] = self.memory!
            }
            if self.minReplica != nil {
                map["minReplica"] = self.minReplica!
            }
            if self.queueName != nil {
                map["queueName"] = self.queueName!
            }
            if self.rayStartParams != nil {
                map["rayStartParams"] = self.rayStartParams!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            if self.workerType != nil {
                map["workerType"] = self.workerType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cpu"] as? String {
                self.cpu = value
            }
            if let value = dict["displayReleaseVersion"] as? String {
                self.displayReleaseVersion = value
            }
            if let value = dict["env"] as? String {
                self.env = value
            }
            if let value = dict["gpuDriverVersion"] as? String {
                self.gpuDriverVersion = value
            }
            if let value = dict["gpuSpec"] as? String {
                self.gpuSpec = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
            if let value = dict["maxReplica"] as? Int32 {
                self.maxReplica = value
            }
            if let value = dict["memory"] as? String {
                self.memory = value
            }
            if let value = dict["minReplica"] as? Int32 {
                self.minReplica = value
            }
            if let value = dict["queueName"] as? String {
                self.queueName = value
            }
            if let value = dict["rayStartParams"] as? String {
                self.rayStartParams = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
            if let value = dict["workerType"] as? String {
                self.workerType = value
            }
        }
    }
    public var description_: String?

    public var displayReleaseVersion: String?

    public var enableMetricsUpload: Bool?

    public var extraParam: String?

    public var headSpec: UpdateRayClusterRequest.HeadSpec?

    public var name: String?

    public var networkServiceName: String?

    public var slsLogStore: String?

    public var slsProject: String?

    public var volumeIds: [String]?

    public var workerSpec: [UpdateRayClusterRequest.WorkerSpec]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.headSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayReleaseVersion != nil {
            map["displayReleaseVersion"] = self.displayReleaseVersion!
        }
        if self.enableMetricsUpload != nil {
            map["enableMetricsUpload"] = self.enableMetricsUpload!
        }
        if self.extraParam != nil {
            map["extraParam"] = self.extraParam!
        }
        if self.headSpec != nil {
            map["headSpec"] = self.headSpec?.toMap()
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.networkServiceName != nil {
            map["networkServiceName"] = self.networkServiceName!
        }
        if self.slsLogStore != nil {
            map["slsLogStore"] = self.slsLogStore!
        }
        if self.slsProject != nil {
            map["slsProject"] = self.slsProject!
        }
        if self.volumeIds != nil {
            map["volumeIds"] = self.volumeIds!
        }
        if self.workerSpec != nil {
            var tmp : [Any] = []
            for k in self.workerSpec! {
                tmp.append(k.toMap())
            }
            map["workerSpec"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayReleaseVersion"] as? String {
            self.displayReleaseVersion = value
        }
        if let value = dict["enableMetricsUpload"] as? Bool {
            self.enableMetricsUpload = value
        }
        if let value = dict["extraParam"] as? String {
            self.extraParam = value
        }
        if let value = dict["headSpec"] as? [String: Any?] {
            var model = UpdateRayClusterRequest.HeadSpec()
            model.fromMap(value)
            self.headSpec = model
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["networkServiceName"] as? String {
            self.networkServiceName = value
        }
        if let value = dict["slsLogStore"] as? String {
            self.slsLogStore = value
        }
        if let value = dict["slsProject"] as? String {
            self.slsProject = value
        }
        if let value = dict["volumeIds"] as? [String] {
            self.volumeIds = value
        }
        if let value = dict["workerSpec"] as? [Any?] {
            var tmp : [UpdateRayClusterRequest.WorkerSpec] = []
            for v in value {
                if v != nil {
                    var model = UpdateRayClusterRequest.WorkerSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.workerSpec = tmp
        }
    }
}

public class UpdateRayClusterResponseBody : Tea.TeaModel {
    public var clusterId: String?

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
        if self.clusterId != nil {
            map["clusterId"] = self.clusterId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateRayClusterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateRayClusterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateRayClusterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateWorkspaceRequest : Tea.TeaModel {
    public class GpuSubscription : Tea.TeaModel {
        public var autoRenew: Bool?

        public var duration: Int32?

        public var gpuMachineNum: Int32?

        public var instanceId: String?

        public var instanceTypeId: String?

        public var operation: String?

        public var paymentDurationUnit: String?

        public var promotionOptionNo: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.autoRenew != nil {
                map["autoRenew"] = self.autoRenew!
            }
            if self.duration != nil {
                map["duration"] = self.duration!
            }
            if self.gpuMachineNum != nil {
                map["gpuMachineNum"] = self.gpuMachineNum!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.instanceTypeId != nil {
                map["instanceTypeId"] = self.instanceTypeId!
            }
            if self.operation != nil {
                map["operation"] = self.operation!
            }
            if self.paymentDurationUnit != nil {
                map["paymentDurationUnit"] = self.paymentDurationUnit!
            }
            if self.promotionOptionNo != nil {
                map["promotionOptionNo"] = self.promotionOptionNo!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["autoRenew"] as? Bool {
                self.autoRenew = value
            }
            if let value = dict["duration"] as? Int32 {
                self.duration = value
            }
            if let value = dict["gpuMachineNum"] as? Int32 {
                self.gpuMachineNum = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["instanceTypeId"] as? String {
                self.instanceTypeId = value
            }
            if let value = dict["operation"] as? String {
                self.operation = value
            }
            if let value = dict["paymentDurationUnit"] as? String {
                self.paymentDurationUnit = value
            }
            if let value = dict["promotionOptionNo"] as? String {
                self.promotionOptionNo = value
            }
        }
    }
    public class Subscription : Tea.TeaModel {
        public var autoRenew: String?

        public var autoRenewPeriod: String?

        public var autoRenewPeriodUnit: String?

        public var clientToken: String?

        public var duration: String?

        public var paymentDurationUnit: String?

        public var promotionOptionNo: String?

        public var queue: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.autoRenew != nil {
                map["autoRenew"] = self.autoRenew!
            }
            if self.autoRenewPeriod != nil {
                map["autoRenewPeriod"] = self.autoRenewPeriod!
            }
            if self.autoRenewPeriodUnit != nil {
                map["autoRenewPeriodUnit"] = self.autoRenewPeriodUnit!
            }
            if self.clientToken != nil {
                map["clientToken"] = self.clientToken!
            }
            if self.duration != nil {
                map["duration"] = self.duration!
            }
            if self.paymentDurationUnit != nil {
                map["paymentDurationUnit"] = self.paymentDurationUnit!
            }
            if self.promotionOptionNo != nil {
                map["promotionOptionNo"] = self.promotionOptionNo!
            }
            if self.queue != nil {
                map["queue"] = self.queue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["autoRenew"] as? String {
                self.autoRenew = value
            }
            if let value = dict["autoRenewPeriod"] as? String {
                self.autoRenewPeriod = value
            }
            if let value = dict["autoRenewPeriodUnit"] as? String {
                self.autoRenewPeriodUnit = value
            }
            if let value = dict["clientToken"] as? String {
                self.clientToken = value
            }
            if let value = dict["duration"] as? String {
                self.duration = value
            }
            if let value = dict["paymentDurationUnit"] as? String {
                self.paymentDurationUnit = value
            }
            if let value = dict["promotionOptionNo"] as? String {
                self.promotionOptionNo = value
            }
            if let value = dict["queue"] as? [String] {
                self.queue = value
            }
        }
    }
    public var cu: Int32?

    public var gpu: Int32?

    public var gpuSpec: [String]?

    public var gpuSubscription: UpdateWorkspaceRequest.GpuSubscription?

    public var ipWhiteList: [String]?

    public var resourceGroupId: String?

    public var subscription: UpdateWorkspaceRequest.Subscription?

    public var workspaceId: String?

    public var workspaceName: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.gpuSubscription?.validate()
        try self.subscription?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cu != nil {
            map["cu"] = self.cu!
        }
        if self.gpu != nil {
            map["gpu"] = self.gpu!
        }
        if self.gpuSpec != nil {
            map["gpuSpec"] = self.gpuSpec!
        }
        if self.gpuSubscription != nil {
            map["gpuSubscription"] = self.gpuSubscription?.toMap()
        }
        if self.ipWhiteList != nil {
            map["ipWhiteList"] = self.ipWhiteList!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.subscription != nil {
            map["subscription"] = self.subscription?.toMap()
        }
        if self.workspaceId != nil {
            map["workspaceId"] = self.workspaceId!
        }
        if self.workspaceName != nil {
            map["workspaceName"] = self.workspaceName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cu"] as? Int32 {
            self.cu = value
        }
        if let value = dict["gpu"] as? Int32 {
            self.gpu = value
        }
        if let value = dict["gpuSpec"] as? [String] {
            self.gpuSpec = value
        }
        if let value = dict["gpuSubscription"] as? [String: Any?] {
            var model = UpdateWorkspaceRequest.GpuSubscription()
            model.fromMap(value)
            self.gpuSubscription = model
        }
        if let value = dict["ipWhiteList"] as? [String] {
            self.ipWhiteList = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["subscription"] as? [String: Any?] {
            var model = UpdateWorkspaceRequest.Subscription()
            model.fromMap(value)
            self.subscription = model
        }
        if let value = dict["workspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["workspaceName"] as? String {
            self.workspaceName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class UpdateWorkspaceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var orderId: String?

        public override init() {
            super.init()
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
                map["orderId"] = self.orderId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["orderId"] as? String {
                self.orderId = value
            }
        }
    }
    public var data: UpdateWorkspaceResponseBody.Data?

    public var orderId: String?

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
            map["data"] = self.data?.toMap()
        }
        if self.orderId != nil {
            map["orderId"] = self.orderId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [String: Any?] {
            var model = UpdateWorkspaceResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["orderId"] as? String {
            self.orderId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateWorkspaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateWorkspaceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateWorkspaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
