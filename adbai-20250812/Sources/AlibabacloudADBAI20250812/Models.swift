import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class CreateAgentPlatformRequest : Tea.TeaModel {
    public class AiPlatformConfig : Tea.TeaModel {
        public var serveApiKey: String?

        public var serveEmbeddingEndpoint: String?

        public var serveEmbeddingModelName: String?

        public var serveEndpoint: String?

        public var serveModelName: String?

        public var specName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.serveApiKey != nil {
                map["ServeApiKey"] = self.serveApiKey!
            }
            if self.serveEmbeddingEndpoint != nil {
                map["ServeEmbeddingEndpoint"] = self.serveEmbeddingEndpoint!
            }
            if self.serveEmbeddingModelName != nil {
                map["ServeEmbeddingModelName"] = self.serveEmbeddingModelName!
            }
            if self.serveEndpoint != nil {
                map["ServeEndpoint"] = self.serveEndpoint!
            }
            if self.serveModelName != nil {
                map["ServeModelName"] = self.serveModelName!
            }
            if self.specName != nil {
                map["SpecName"] = self.specName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ServeApiKey"] as? String {
                self.serveApiKey = value
            }
            if let value = dict["ServeEmbeddingEndpoint"] as? String {
                self.serveEmbeddingEndpoint = value
            }
            if let value = dict["ServeEmbeddingModelName"] as? String {
                self.serveEmbeddingModelName = value
            }
            if let value = dict["ServeEndpoint"] as? String {
                self.serveEndpoint = value
            }
            if let value = dict["ServeModelName"] as? String {
                self.serveModelName = value
            }
            if let value = dict["SpecName"] as? String {
                self.specName = value
            }
        }
    }
    public var aiPlatformConfig: CreateAgentPlatformRequest.AiPlatformConfig?

    public var DBClusterId: String?

    public var name: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.aiPlatformConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aiPlatformConfig != nil {
            map["AiPlatformConfig"] = self.aiPlatformConfig?.toMap()
        }
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AiPlatformConfig"] as? [String: Any?] {
            var model = CreateAgentPlatformRequest.AiPlatformConfig()
            model.fromMap(value)
            self.aiPlatformConfig = model
        }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateAgentPlatformShrinkRequest : Tea.TeaModel {
    public var aiPlatformConfigShrink: String?

    public var DBClusterId: String?

    public var name: String?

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
        if self.aiPlatformConfigShrink != nil {
            map["AiPlatformConfig"] = self.aiPlatformConfigShrink!
        }
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AiPlatformConfig"] as? String {
            self.aiPlatformConfigShrink = value
        }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateAgentPlatformResponseBody : Tea.TeaModel {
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

public class CreateAgentPlatformResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateAgentPlatformResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateAgentPlatformResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateEmbodiedAIPlatformRequest : Tea.TeaModel {
    public class RayConfig : Tea.TeaModel {
        public class WorkerGroups : Tea.TeaModel {
            public var allocateUnit: String?

            public var groupName: String?

            public var maxWorkerQuantity: Int32?

            public var minWorkerQuantity: Int32?

            public var workerDiskCapacity: String?

            public var workerSpecName: String?

            public var workerSpecType: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allocateUnit != nil {
                    map["AllocateUnit"] = self.allocateUnit!
                }
                if self.groupName != nil {
                    map["GroupName"] = self.groupName!
                }
                if self.maxWorkerQuantity != nil {
                    map["MaxWorkerQuantity"] = self.maxWorkerQuantity!
                }
                if self.minWorkerQuantity != nil {
                    map["MinWorkerQuantity"] = self.minWorkerQuantity!
                }
                if self.workerDiskCapacity != nil {
                    map["WorkerDiskCapacity"] = self.workerDiskCapacity!
                }
                if self.workerSpecName != nil {
                    map["WorkerSpecName"] = self.workerSpecName!
                }
                if self.workerSpecType != nil {
                    map["WorkerSpecType"] = self.workerSpecType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllocateUnit"] as? String {
                    self.allocateUnit = value
                }
                if let value = dict["GroupName"] as? String {
                    self.groupName = value
                }
                if let value = dict["MaxWorkerQuantity"] as? Int32 {
                    self.maxWorkerQuantity = value
                }
                if let value = dict["MinWorkerQuantity"] as? Int32 {
                    self.minWorkerQuantity = value
                }
                if let value = dict["WorkerDiskCapacity"] as? String {
                    self.workerDiskCapacity = value
                }
                if let value = dict["WorkerSpecName"] as? String {
                    self.workerSpecName = value
                }
                if let value = dict["WorkerSpecType"] as? String {
                    self.workerSpecType = value
                }
            }
        }
        public var category: String?

        public var headSpec: String?

        public var workerGroups: [CreateEmbodiedAIPlatformRequest.RayConfig.WorkerGroups]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.category != nil {
                map["Category"] = self.category!
            }
            if self.headSpec != nil {
                map["HeadSpec"] = self.headSpec!
            }
            if self.workerGroups != nil {
                var tmp : [Any] = []
                for k in self.workerGroups! {
                    tmp.append(k.toMap())
                }
                map["WorkerGroups"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Category"] as? String {
                self.category = value
            }
            if let value = dict["HeadSpec"] as? String {
                self.headSpec = value
            }
            if let value = dict["WorkerGroups"] as? [Any?] {
                var tmp : [CreateEmbodiedAIPlatformRequest.RayConfig.WorkerGroups] = []
                for v in value {
                    if v != nil {
                        var model = CreateEmbodiedAIPlatformRequest.RayConfig.WorkerGroups()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.workerGroups = tmp
            }
        }
    }
    public class RayTrainConfig : Tea.TeaModel {
        public class GpuSpecs : Tea.TeaModel {
            public var allocateUnit: String?

            public var count: Int64?

            public var specName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allocateUnit != nil {
                    map["AllocateUnit"] = self.allocateUnit!
                }
                if self.count != nil {
                    map["Count"] = self.count!
                }
                if self.specName != nil {
                    map["SpecName"] = self.specName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllocateUnit"] as? String {
                    self.allocateUnit = value
                }
                if let value = dict["Count"] as? Int64 {
                    self.count = value
                }
                if let value = dict["SpecName"] as? String {
                    self.specName = value
                }
            }
        }
        public class TerminalConfig : Tea.TeaModel {
            public class AcrConfig : Tea.TeaModel {
                public var instanceId: String?

                public var namespaces: [String]?

                public var registry: String?

                public override init() {
                    super.init()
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
                    if self.namespaces != nil {
                        map["Namespaces"] = self.namespaces!
                    }
                    if self.registry != nil {
                        map["Registry"] = self.registry!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["InstanceId"] as? String {
                        self.instanceId = value
                    }
                    if let value = dict["Namespaces"] as? [String] {
                        self.namespaces = value
                    }
                    if let value = dict["Registry"] as? String {
                        self.registry = value
                    }
                }
            }
            public var acrConfig: CreateEmbodiedAIPlatformRequest.RayTrainConfig.TerminalConfig.AcrConfig?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.acrConfig?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.acrConfig != nil {
                    map["AcrConfig"] = self.acrConfig?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AcrConfig"] as? [String: Any?] {
                    var model = CreateEmbodiedAIPlatformRequest.RayTrainConfig.TerminalConfig.AcrConfig()
                    model.fromMap(value)
                    self.acrConfig = model
                }
            }
        }
        public var cpuAcu: Int64?

        public var gpuSpecs: [CreateEmbodiedAIPlatformRequest.RayTrainConfig.GpuSpecs]?

        public var terminalConfig: CreateEmbodiedAIPlatformRequest.RayTrainConfig.TerminalConfig?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.terminalConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpuAcu != nil {
                map["CpuAcu"] = self.cpuAcu!
            }
            if self.gpuSpecs != nil {
                var tmp : [Any] = []
                for k in self.gpuSpecs! {
                    tmp.append(k.toMap())
                }
                map["GpuSpecs"] = tmp
            }
            if self.terminalConfig != nil {
                map["TerminalConfig"] = self.terminalConfig?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CpuAcu"] as? Int64 {
                self.cpuAcu = value
            }
            if let value = dict["GpuSpecs"] as? [Any?] {
                var tmp : [CreateEmbodiedAIPlatformRequest.RayTrainConfig.GpuSpecs] = []
                for v in value {
                    if v != nil {
                        var model = CreateEmbodiedAIPlatformRequest.RayTrainConfig.GpuSpecs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.gpuSpecs = tmp
            }
            if let value = dict["TerminalConfig"] as? [String: Any?] {
                var model = CreateEmbodiedAIPlatformRequest.RayTrainConfig.TerminalConfig()
                model.fromMap(value)
                self.terminalConfig = model
            }
        }
    }
    public var DBClusterId: String?

    public var deviceCount: Int32?

    public var enableLakeCache: Bool?

    public var lakeCacheCapacityTB: Int64?

    public var platformName: String?

    public var rayConfig: CreateEmbodiedAIPlatformRequest.RayConfig?

    public var rayTrainConfig: CreateEmbodiedAIPlatformRequest.RayTrainConfig?

    public var regionId: String?

    public var webserverSpecName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.rayConfig?.validate()
        try self.rayTrainConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.deviceCount != nil {
            map["DeviceCount"] = self.deviceCount!
        }
        if self.enableLakeCache != nil {
            map["EnableLakeCache"] = self.enableLakeCache!
        }
        if self.lakeCacheCapacityTB != nil {
            map["LakeCacheCapacityTB"] = self.lakeCacheCapacityTB!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.rayConfig != nil {
            map["RayConfig"] = self.rayConfig?.toMap()
        }
        if self.rayTrainConfig != nil {
            map["RayTrainConfig"] = self.rayTrainConfig?.toMap()
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.webserverSpecName != nil {
            map["WebserverSpecName"] = self.webserverSpecName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["DeviceCount"] as? Int32 {
            self.deviceCount = value
        }
        if let value = dict["EnableLakeCache"] as? Bool {
            self.enableLakeCache = value
        }
        if let value = dict["LakeCacheCapacityTB"] as? Int64 {
            self.lakeCacheCapacityTB = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RayConfig"] as? [String: Any?] {
            var model = CreateEmbodiedAIPlatformRequest.RayConfig()
            model.fromMap(value)
            self.rayConfig = model
        }
        if let value = dict["RayTrainConfig"] as? [String: Any?] {
            var model = CreateEmbodiedAIPlatformRequest.RayTrainConfig()
            model.fromMap(value)
            self.rayTrainConfig = model
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["WebserverSpecName"] as? String {
            self.webserverSpecName = value
        }
    }
}

public class CreateEmbodiedAIPlatformShrinkRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var deviceCount: Int32?

    public var enableLakeCache: Bool?

    public var lakeCacheCapacityTB: Int64?

    public var platformName: String?

    public var rayConfigShrink: String?

    public var rayTrainConfigShrink: String?

    public var regionId: String?

    public var webserverSpecName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.deviceCount != nil {
            map["DeviceCount"] = self.deviceCount!
        }
        if self.enableLakeCache != nil {
            map["EnableLakeCache"] = self.enableLakeCache!
        }
        if self.lakeCacheCapacityTB != nil {
            map["LakeCacheCapacityTB"] = self.lakeCacheCapacityTB!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.rayConfigShrink != nil {
            map["RayConfig"] = self.rayConfigShrink!
        }
        if self.rayTrainConfigShrink != nil {
            map["RayTrainConfig"] = self.rayTrainConfigShrink!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.webserverSpecName != nil {
            map["WebserverSpecName"] = self.webserverSpecName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["DeviceCount"] as? Int32 {
            self.deviceCount = value
        }
        if let value = dict["EnableLakeCache"] as? Bool {
            self.enableLakeCache = value
        }
        if let value = dict["LakeCacheCapacityTB"] as? Int64 {
            self.lakeCacheCapacityTB = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RayConfig"] as? String {
            self.rayConfigShrink = value
        }
        if let value = dict["RayTrainConfig"] as? String {
            self.rayTrainConfigShrink = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["WebserverSpecName"] as? String {
            self.webserverSpecName = value
        }
    }
}

public class CreateEmbodiedAIPlatformResponseBody : Tea.TeaModel {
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

public class CreateEmbodiedAIPlatformResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateEmbodiedAIPlatformResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateEmbodiedAIPlatformResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateMultiModelKnowledgeBaseRequest : Tea.TeaModel {
    public var adbInstanceName: String?

    public var DBClusterId: String?

    public var dbClusterAcu: Int32?

    public var description_: String?

    public var lakeStorageBucketName: String?

    public var regionId: String?

    public var resourceAcuMax: Int32?

    public var resourceAcuMin: Int32?

    public var vSwitchId: String?

    public var vpcId: String?

    public var zoneId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.adbInstanceName != nil {
            map["AdbInstanceName"] = self.adbInstanceName!
        }
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.dbClusterAcu != nil {
            map["DbClusterAcu"] = self.dbClusterAcu!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.lakeStorageBucketName != nil {
            map["LakeStorageBucketName"] = self.lakeStorageBucketName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.resourceAcuMax != nil {
            map["ResourceAcuMax"] = self.resourceAcuMax!
        }
        if self.resourceAcuMin != nil {
            map["ResourceAcuMin"] = self.resourceAcuMin!
        }
        if self.vSwitchId != nil {
            map["VSwitchId"] = self.vSwitchId!
        }
        if self.vpcId != nil {
            map["VpcId"] = self.vpcId!
        }
        if self.zoneId != nil {
            map["ZoneId"] = self.zoneId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AdbInstanceName"] as? String {
            self.adbInstanceName = value
        }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["DbClusterAcu"] as? Int32 {
            self.dbClusterAcu = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["LakeStorageBucketName"] as? String {
            self.lakeStorageBucketName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceAcuMax"] as? Int32 {
            self.resourceAcuMax = value
        }
        if let value = dict["ResourceAcuMin"] as? Int32 {
            self.resourceAcuMin = value
        }
        if let value = dict["VSwitchId"] as? String {
            self.vSwitchId = value
        }
        if let value = dict["VpcId"] as? String {
            self.vpcId = value
        }
        if let value = dict["ZoneId"] as? String {
            self.zoneId = value
        }
    }
}

public class CreateMultiModelKnowledgeBaseResponseBody : Tea.TeaModel {
    public var dbClusterId: String?

    public var mmkbName: String?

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
        if self.dbClusterId != nil {
            map["DbClusterId"] = self.dbClusterId!
        }
        if self.mmkbName != nil {
            map["MmkbName"] = self.mmkbName!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DbClusterId"] as? String {
            self.dbClusterId = value
        }
        if let value = dict["MmkbName"] as? String {
            self.mmkbName = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateMultiModelKnowledgeBaseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateMultiModelKnowledgeBaseResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateMultiModelKnowledgeBaseResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteAgentPlatformRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var name: String?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class DeleteAgentPlatformResponseBody : Tea.TeaModel {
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

public class DeleteAgentPlatformResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteAgentPlatformResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteAgentPlatformResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteEmbodiedAIPlatformRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var platformName: String?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class DeleteEmbodiedAIPlatformResponseBody : Tea.TeaModel {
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

public class DeleteEmbodiedAIPlatformResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteEmbodiedAIPlatformResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteEmbodiedAIPlatformResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteMultiModalKnowledgeBaseRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var mmkbName: String?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.mmkbName != nil {
            map["MmkbName"] = self.mmkbName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["MmkbName"] as? String {
            self.mmkbName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class DeleteMultiModalKnowledgeBaseResponseBody : Tea.TeaModel {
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

public class DeleteMultiModalKnowledgeBaseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteMultiModalKnowledgeBaseResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteMultiModalKnowledgeBaseResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeChatMessageRequest : Tea.TeaModel {
    public var query: String?

    public var regionId: String?

    public var sessionId: String?

    public var skill: String?

    public var timezone: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.query != nil {
            map["Query"] = self.query!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.skill != nil {
            map["Skill"] = self.skill!
        }
        if self.timezone != nil {
            map["Timezone"] = self.timezone!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Query"] as? String {
            self.query = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["Skill"] as? String {
            self.skill = value
        }
        if let value = dict["Timezone"] as? String {
            self.timezone = value
        }
    }
}

public class DescribeChatMessageResponseBody : Tea.TeaModel {
    public class Content : Tea.TeaModel {
        public class Data : Tea.TeaModel {
            public var callId: String?

            public var name: String?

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
                if self.callId != nil {
                    map["CallId"] = self.callId!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.output != nil {
                    map["Output"] = self.output!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CallId"] as? String {
                    self.callId = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Output"] as? String {
                    self.output = value
                }
            }
        }
        public var data: DescribeChatMessageResponseBody.Content.Data?

        public var delta: Bool?

        public var error: String?

        public var index: Int64?

        public var msgId: String?

        public var object: String?

        public var sequenceNumber: Int64?

        public var status: String?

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
            try self.data?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.data != nil {
                map["Data"] = self.data?.toMap()
            }
            if self.delta != nil {
                map["Delta"] = self.delta!
            }
            if self.error != nil {
                map["Error"] = self.error!
            }
            if self.index != nil {
                map["Index"] = self.index!
            }
            if self.msgId != nil {
                map["MsgId"] = self.msgId!
            }
            if self.object != nil {
                map["Object"] = self.object!
            }
            if self.sequenceNumber != nil {
                map["SequenceNumber"] = self.sequenceNumber!
            }
            if self.status != nil {
                map["Status"] = self.status!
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
            if let value = dict["Data"] as? [String: Any?] {
                var model = DescribeChatMessageResponseBody.Content.Data()
                model.fromMap(value)
                self.data = model
            }
            if let value = dict["Delta"] as? Bool {
                self.delta = value
            }
            if let value = dict["Error"] as? String {
                self.error = value
            }
            if let value = dict["Index"] as? Int64 {
                self.index = value
            }
            if let value = dict["MsgId"] as? String {
                self.msgId = value
            }
            if let value = dict["Object"] as? String {
                self.object = value
            }
            if let value = dict["SequenceNumber"] as? Int64 {
                self.sequenceNumber = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Text"] as? String {
                self.text = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public class Data : Tea.TeaModel {
        public var arguments: String?

        public var callId: String?

        public var name: String?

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
            if self.arguments != nil {
                map["Arguments"] = self.arguments!
            }
            if self.callId != nil {
                map["CallId"] = self.callId!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.output != nil {
                map["Output"] = self.output!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Arguments"] as? String {
                self.arguments = value
            }
            if let value = dict["CallId"] as? String {
                self.callId = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Output"] as? String {
                self.output = value
            }
        }
    }
    public var code: String?

    public var completedAt: String?

    public var content: [DescribeChatMessageResponseBody.Content]?

    public var createdAt: String?

    public var data: DescribeChatMessageResponseBody.Data?

    public var delta: Bool?

    public var error: String?

    public var id: String?

    public var index: Int64?

    public var message: String?

    public var msgId: String?

    public var object: String?

    public var output: String?

    public var requestId: String?

    public var role: String?

    public var sequenceNumber: Int64?

    public var sessionId: String?

    public var status: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.completedAt != nil {
            map["CompletedAt"] = self.completedAt!
        }
        if self.content != nil {
            var tmp : [Any] = []
            for k in self.content! {
                tmp.append(k.toMap())
            }
            map["Content"] = tmp
        }
        if self.createdAt != nil {
            map["CreatedAt"] = self.createdAt!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.delta != nil {
            map["Delta"] = self.delta!
        }
        if self.error != nil {
            map["Error"] = self.error!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.index != nil {
            map["Index"] = self.index!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msgId != nil {
            map["MsgId"] = self.msgId!
        }
        if self.object != nil {
            map["Object"] = self.object!
        }
        if self.output != nil {
            map["Output"] = self.output!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.role != nil {
            map["Role"] = self.role!
        }
        if self.sequenceNumber != nil {
            map["SequenceNumber"] = self.sequenceNumber!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.status != nil {
            map["Status"] = self.status!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["CompletedAt"] as? String {
            self.completedAt = value
        }
        if let value = dict["Content"] as? [Any?] {
            var tmp : [DescribeChatMessageResponseBody.Content] = []
            for v in value {
                if v != nil {
                    var model = DescribeChatMessageResponseBody.Content()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.content = tmp
        }
        if let value = dict["CreatedAt"] as? String {
            self.createdAt = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = DescribeChatMessageResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["Delta"] as? Bool {
            self.delta = value
        }
        if let value = dict["Error"] as? String {
            self.error = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Index"] as? Int64 {
            self.index = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["MsgId"] as? String {
            self.msgId = value
        }
        if let value = dict["Object"] as? String {
            self.object = value
        }
        if let value = dict["Output"] as? String {
            self.output = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Role"] as? String {
            self.role = value
        }
        if let value = dict["SequenceNumber"] as? Int64 {
            self.sequenceNumber = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Text"] as? String {
            self.text = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class DescribeChatMessageResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeChatMessageResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeChatMessageResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeEapDeviceResourceAllocationRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var deviceCount: Int32?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.deviceCount != nil {
            map["DeviceCount"] = self.deviceCount!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["DeviceCount"] as? Int32 {
            self.deviceCount = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class DescribeEapDeviceResourceAllocationResponseBody : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public var deviceCount: Int32?

        public var headAcu: Double?

        public var headCpu: Int32?

        public var headSpecName: String?

        public var totalAcu: Double?

        public var totalDeployedCpu: Int32?

        public var totalTargetCpu: Int32?

        public var webserverAcu: Double?

        public var webserverCpu: Int32?

        public var webserverSpecName: String?

        public var workerAcu: Double?

        public var workerCount: Int32?

        public var workerCpu: Int32?

        public var workerSpecName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.deviceCount != nil {
                map["DeviceCount"] = self.deviceCount!
            }
            if self.headAcu != nil {
                map["HeadAcu"] = self.headAcu!
            }
            if self.headCpu != nil {
                map["HeadCpu"] = self.headCpu!
            }
            if self.headSpecName != nil {
                map["HeadSpecName"] = self.headSpecName!
            }
            if self.totalAcu != nil {
                map["TotalAcu"] = self.totalAcu!
            }
            if self.totalDeployedCpu != nil {
                map["TotalDeployedCpu"] = self.totalDeployedCpu!
            }
            if self.totalTargetCpu != nil {
                map["TotalTargetCpu"] = self.totalTargetCpu!
            }
            if self.webserverAcu != nil {
                map["WebserverAcu"] = self.webserverAcu!
            }
            if self.webserverCpu != nil {
                map["WebserverCpu"] = self.webserverCpu!
            }
            if self.webserverSpecName != nil {
                map["WebserverSpecName"] = self.webserverSpecName!
            }
            if self.workerAcu != nil {
                map["WorkerAcu"] = self.workerAcu!
            }
            if self.workerCount != nil {
                map["WorkerCount"] = self.workerCount!
            }
            if self.workerCpu != nil {
                map["WorkerCpu"] = self.workerCpu!
            }
            if self.workerSpecName != nil {
                map["WorkerSpecName"] = self.workerSpecName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DeviceCount"] as? Int32 {
                self.deviceCount = value
            }
            if let value = dict["HeadAcu"] as? Double {
                self.headAcu = value
            }
            if let value = dict["HeadCpu"] as? Int32 {
                self.headCpu = value
            }
            if let value = dict["HeadSpecName"] as? String {
                self.headSpecName = value
            }
            if let value = dict["TotalAcu"] as? Double {
                self.totalAcu = value
            }
            if let value = dict["TotalDeployedCpu"] as? Int32 {
                self.totalDeployedCpu = value
            }
            if let value = dict["TotalTargetCpu"] as? Int32 {
                self.totalTargetCpu = value
            }
            if let value = dict["WebserverAcu"] as? Double {
                self.webserverAcu = value
            }
            if let value = dict["WebserverCpu"] as? Int32 {
                self.webserverCpu = value
            }
            if let value = dict["WebserverSpecName"] as? String {
                self.webserverSpecName = value
            }
            if let value = dict["WorkerAcu"] as? Double {
                self.workerAcu = value
            }
            if let value = dict["WorkerCount"] as? Int32 {
                self.workerCount = value
            }
            if let value = dict["WorkerCpu"] as? Int32 {
                self.workerCpu = value
            }
            if let value = dict["WorkerSpecName"] as? String {
                self.workerSpecName = value
            }
        }
    }
    public var items: [DescribeEapDeviceResourceAllocationResponseBody.Items]?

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
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Items"] as? [Any?] {
            var tmp : [DescribeEapDeviceResourceAllocationResponseBody.Items] = []
            for v in value {
                if v != nil {
                    var model = DescribeEapDeviceResourceAllocationResponseBody.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeEapDeviceResourceAllocationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeEapDeviceResourceAllocationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeEapDeviceResourceAllocationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeEmbodiedAIPlatformsRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var endTime: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var platformName: String?

    public var regionId: String?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.state != nil {
            map["State"] = self.state!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["State"] as? String {
            self.state = value
        }
    }
}

public class DescribeEmbodiedAIPlatformsResponseBody : Tea.TeaModel {
    public class Platforms : Tea.TeaModel {
        public class EapConfig : Tea.TeaModel {
            public var webserverAddress: String?

            public var webserverSpecName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.webserverAddress != nil {
                    map["WebserverAddress"] = self.webserverAddress!
                }
                if self.webserverSpecName != nil {
                    map["WebserverSpecName"] = self.webserverSpecName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["WebserverAddress"] as? String {
                    self.webserverAddress = value
                }
                if let value = dict["WebserverSpecName"] as? String {
                    self.webserverSpecName = value
                }
            }
        }
        public class RayConfig : Tea.TeaModel {
            public class WorkerGroups : Tea.TeaModel {
                public var allocateUnit: String?

                public var groupName: String?

                public var maxWorkerQuantity: Int32?

                public var minWorkerQuantity: Int32?

                public var workerDiskCapacity: String?

                public var workerSpecName: String?

                public var workerSpecType: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.allocateUnit != nil {
                        map["AllocateUnit"] = self.allocateUnit!
                    }
                    if self.groupName != nil {
                        map["GroupName"] = self.groupName!
                    }
                    if self.maxWorkerQuantity != nil {
                        map["MaxWorkerQuantity"] = self.maxWorkerQuantity!
                    }
                    if self.minWorkerQuantity != nil {
                        map["MinWorkerQuantity"] = self.minWorkerQuantity!
                    }
                    if self.workerDiskCapacity != nil {
                        map["WorkerDiskCapacity"] = self.workerDiskCapacity!
                    }
                    if self.workerSpecName != nil {
                        map["WorkerSpecName"] = self.workerSpecName!
                    }
                    if self.workerSpecType != nil {
                        map["WorkerSpecType"] = self.workerSpecType!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AllocateUnit"] as? String {
                        self.allocateUnit = value
                    }
                    if let value = dict["GroupName"] as? String {
                        self.groupName = value
                    }
                    if let value = dict["MaxWorkerQuantity"] as? Int32 {
                        self.maxWorkerQuantity = value
                    }
                    if let value = dict["MinWorkerQuantity"] as? Int32 {
                        self.minWorkerQuantity = value
                    }
                    if let value = dict["WorkerDiskCapacity"] as? String {
                        self.workerDiskCapacity = value
                    }
                    if let value = dict["WorkerSpecName"] as? String {
                        self.workerSpecName = value
                    }
                    if let value = dict["WorkerSpecType"] as? String {
                        self.workerSpecType = value
                    }
                }
            }
            public var category: String?

            public var headDiskCapacity: String?

            public var headSpec: String?

            public var headSpecType: String?

            public var rayClusterAddress: String?

            public var rayDashboardAddress: String?

            public var rayGrafanaAddress: String?

            public var workerGroups: [DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayConfig.WorkerGroups]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.category != nil {
                    map["Category"] = self.category!
                }
                if self.headDiskCapacity != nil {
                    map["HeadDiskCapacity"] = self.headDiskCapacity!
                }
                if self.headSpec != nil {
                    map["HeadSpec"] = self.headSpec!
                }
                if self.headSpecType != nil {
                    map["HeadSpecType"] = self.headSpecType!
                }
                if self.rayClusterAddress != nil {
                    map["RayClusterAddress"] = self.rayClusterAddress!
                }
                if self.rayDashboardAddress != nil {
                    map["RayDashboardAddress"] = self.rayDashboardAddress!
                }
                if self.rayGrafanaAddress != nil {
                    map["RayGrafanaAddress"] = self.rayGrafanaAddress!
                }
                if self.workerGroups != nil {
                    var tmp : [Any] = []
                    for k in self.workerGroups! {
                        tmp.append(k.toMap())
                    }
                    map["WorkerGroups"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Category"] as? String {
                    self.category = value
                }
                if let value = dict["HeadDiskCapacity"] as? String {
                    self.headDiskCapacity = value
                }
                if let value = dict["HeadSpec"] as? String {
                    self.headSpec = value
                }
                if let value = dict["HeadSpecType"] as? String {
                    self.headSpecType = value
                }
                if let value = dict["RayClusterAddress"] as? String {
                    self.rayClusterAddress = value
                }
                if let value = dict["RayDashboardAddress"] as? String {
                    self.rayDashboardAddress = value
                }
                if let value = dict["RayGrafanaAddress"] as? String {
                    self.rayGrafanaAddress = value
                }
                if let value = dict["WorkerGroups"] as? [Any?] {
                    var tmp : [DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayConfig.WorkerGroups] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayConfig.WorkerGroups()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.workerGroups = tmp
                }
            }
        }
        public class RayTrainConfig : Tea.TeaModel {
            public class GpuSpecs : Tea.TeaModel {
                public var allocateUnit: String?

                public var count: Int64?

                public var specName: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.allocateUnit != nil {
                        map["AllocateUnit"] = self.allocateUnit!
                    }
                    if self.count != nil {
                        map["Count"] = self.count!
                    }
                    if self.specName != nil {
                        map["SpecName"] = self.specName!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AllocateUnit"] as? String {
                        self.allocateUnit = value
                    }
                    if let value = dict["Count"] as? Int64 {
                        self.count = value
                    }
                    if let value = dict["SpecName"] as? String {
                        self.specName = value
                    }
                }
            }
            public class TerminalConfig : Tea.TeaModel {
                public class AcrConfig : Tea.TeaModel {
                    public var instanceId: String?

                    public var namespaces: [String]?

                    public var registry: String?

                    public override init() {
                        super.init()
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
                        if self.namespaces != nil {
                            map["Namespaces"] = self.namespaces!
                        }
                        if self.registry != nil {
                            map["Registry"] = self.registry!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["InstanceId"] as? String {
                            self.instanceId = value
                        }
                        if let value = dict["Namespaces"] as? [String] {
                            self.namespaces = value
                        }
                        if let value = dict["Registry"] as? String {
                            self.registry = value
                        }
                    }
                }
                public var acrConfig: DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig.TerminalConfig.AcrConfig?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.acrConfig?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.acrConfig != nil {
                        map["AcrConfig"] = self.acrConfig?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AcrConfig"] as? [String: Any?] {
                        var model = DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig.TerminalConfig.AcrConfig()
                        model.fromMap(value)
                        self.acrConfig = model
                    }
                }
            }
            public var cpuAcu: Int64?

            public var gpuSpecs: [DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig.GpuSpecs]?

            public var terminalConfig: DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig.TerminalConfig?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.terminalConfig?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.cpuAcu != nil {
                    map["CpuAcu"] = self.cpuAcu!
                }
                if self.gpuSpecs != nil {
                    var tmp : [Any] = []
                    for k in self.gpuSpecs! {
                        tmp.append(k.toMap())
                    }
                    map["GpuSpecs"] = tmp
                }
                if self.terminalConfig != nil {
                    map["TerminalConfig"] = self.terminalConfig?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CpuAcu"] as? Int64 {
                    self.cpuAcu = value
                }
                if let value = dict["GpuSpecs"] as? [Any?] {
                    var tmp : [DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig.GpuSpecs] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig.GpuSpecs()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.gpuSpecs = tmp
                }
                if let value = dict["TerminalConfig"] as? [String: Any?] {
                    var model = DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig.TerminalConfig()
                    model.fromMap(value)
                    self.terminalConfig = model
                }
            }
        }
        public var createTime: Int64?

        public var eapConfig: DescribeEmbodiedAIPlatformsResponseBody.Platforms.EapConfig?

        public var lakeCacheClusterName: String?

        public var ossBucketName: String?

        public var platformName: String?

        public var rayConfig: DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayConfig?

        public var rayTrainConfig: DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig?

        public var state: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.eapConfig?.validate()
            try self.rayConfig?.validate()
            try self.rayTrainConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.createTime != nil {
                map["CreateTime"] = self.createTime!
            }
            if self.eapConfig != nil {
                map["EapConfig"] = self.eapConfig?.toMap()
            }
            if self.lakeCacheClusterName != nil {
                map["LakeCacheClusterName"] = self.lakeCacheClusterName!
            }
            if self.ossBucketName != nil {
                map["OssBucketName"] = self.ossBucketName!
            }
            if self.platformName != nil {
                map["PlatformName"] = self.platformName!
            }
            if self.rayConfig != nil {
                map["RayConfig"] = self.rayConfig?.toMap()
            }
            if self.rayTrainConfig != nil {
                map["RayTrainConfig"] = self.rayTrainConfig?.toMap()
            }
            if self.state != nil {
                map["State"] = self.state!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CreateTime"] as? Int64 {
                self.createTime = value
            }
            if let value = dict["EapConfig"] as? [String: Any?] {
                var model = DescribeEmbodiedAIPlatformsResponseBody.Platforms.EapConfig()
                model.fromMap(value)
                self.eapConfig = model
            }
            if let value = dict["LakeCacheClusterName"] as? String {
                self.lakeCacheClusterName = value
            }
            if let value = dict["OssBucketName"] as? String {
                self.ossBucketName = value
            }
            if let value = dict["PlatformName"] as? String {
                self.platformName = value
            }
            if let value = dict["RayConfig"] as? [String: Any?] {
                var model = DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayConfig()
                model.fromMap(value)
                self.rayConfig = model
            }
            if let value = dict["RayTrainConfig"] as? [String: Any?] {
                var model = DescribeEmbodiedAIPlatformsResponseBody.Platforms.RayTrainConfig()
                model.fromMap(value)
                self.rayTrainConfig = model
            }
            if let value = dict["State"] as? String {
                self.state = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var platforms: [DescribeEmbodiedAIPlatformsResponseBody.Platforms]?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.platforms != nil {
            var tmp : [Any] = []
            for k in self.platforms! {
                tmp.append(k.toMap())
            }
            map["Platforms"] = tmp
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
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["Platforms"] as? [Any?] {
            var tmp : [DescribeEmbodiedAIPlatformsResponseBody.Platforms] = []
            for v in value {
                if v != nil {
                    var model = DescribeEmbodiedAIPlatformsResponseBody.Platforms()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.platforms = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeEmbodiedAIPlatformsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeEmbodiedAIPlatformsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeEmbodiedAIPlatformsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetEmbodiedAIPlatformResourceUsageInfoRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var endTime: String?

    public var platformName: String?

    public var regionId: String?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class GetEmbodiedAIPlatformResourceUsageInfoResponseBody : Tea.TeaModel {
    public class AcuDetails : Tea.TeaModel {
        public var eapWebserverACUCount: Double?

        public var rayHeadACUCount: Double?

        public var rayWorkerACUCount: Double?

        public var totalACUCount: Double?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.eapWebserverACUCount != nil {
                map["EapWebserverACUCount"] = self.eapWebserverACUCount!
            }
            if self.rayHeadACUCount != nil {
                map["RayHeadACUCount"] = self.rayHeadACUCount!
            }
            if self.rayWorkerACUCount != nil {
                map["RayWorkerACUCount"] = self.rayWorkerACUCount!
            }
            if self.totalACUCount != nil {
                map["TotalACUCount"] = self.totalACUCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["EapWebserverACUCount"] as? Double {
                self.eapWebserverACUCount = value
            }
            if let value = dict["RayHeadACUCount"] as? Double {
                self.rayHeadACUCount = value
            }
            if let value = dict["RayWorkerACUCount"] as? Double {
                self.rayWorkerACUCount = value
            }
            if let value = dict["TotalACUCount"] as? Double {
                self.totalACUCount = value
            }
        }
    }
    public class GpuDetails : Tea.TeaModel {
        public var allocatedUnit: Int32?

        public var gpuModel: String?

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
            if self.allocatedUnit != nil {
                map["AllocatedUnit"] = self.allocatedUnit!
            }
            if self.gpuModel != nil {
                map["GpuModel"] = self.gpuModel!
            }
            if self.totalCount != nil {
                map["TotalCount"] = self.totalCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AllocatedUnit"] as? Int32 {
                self.allocatedUnit = value
            }
            if let value = dict["GpuModel"] as? String {
                self.gpuModel = value
            }
            if let value = dict["TotalCount"] as? Int32 {
                self.totalCount = value
            }
        }
    }
    public class SlbTraffic : Tea.TeaModel {
        public var totalBytesIn: Int64?

        public var totalBytesOut: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.totalBytesIn != nil {
                map["TotalBytesIn"] = self.totalBytesIn!
            }
            if self.totalBytesOut != nil {
                map["TotalBytesOut"] = self.totalBytesOut!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TotalBytesIn"] as? Int64 {
                self.totalBytesIn = value
            }
            if let value = dict["TotalBytesOut"] as? Int64 {
                self.totalBytesOut = value
            }
        }
    }
    public class StorageUsage : Tea.TeaModel {
        public class Nas : Tea.TeaModel {
            public var meteredSize: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.meteredSize != nil {
                    map["MeteredSize"] = self.meteredSize!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MeteredSize"] as? Int64 {
                    self.meteredSize = value
                }
            }
        }
        public class Oss : Tea.TeaModel {
            public var standardStorageSize: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.standardStorageSize != nil {
                    map["StandardStorageSize"] = self.standardStorageSize!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["StandardStorageSize"] as? Int64 {
                    self.standardStorageSize = value
                }
            }
        }
        public var nas: GetEmbodiedAIPlatformResourceUsageInfoResponseBody.StorageUsage.Nas?

        public var oss: GetEmbodiedAIPlatformResourceUsageInfoResponseBody.StorageUsage.Oss?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.nas?.validate()
            try self.oss?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.nas != nil {
                map["Nas"] = self.nas?.toMap()
            }
            if self.oss != nil {
                map["Oss"] = self.oss?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Nas"] as? [String: Any?] {
                var model = GetEmbodiedAIPlatformResourceUsageInfoResponseBody.StorageUsage.Nas()
                model.fromMap(value)
                self.nas = model
            }
            if let value = dict["Oss"] as? [String: Any?] {
                var model = GetEmbodiedAIPlatformResourceUsageInfoResponseBody.StorageUsage.Oss()
                model.fromMap(value)
                self.oss = model
            }
        }
    }
    public var acuDetails: GetEmbodiedAIPlatformResourceUsageInfoResponseBody.AcuDetails?

    public var gpuDetails: [GetEmbodiedAIPlatformResourceUsageInfoResponseBody.GpuDetails]?

    public var maxRegisteredDevices: Int64?

    public var registeredDeviceCount: Int64?

    public var requestId: String?

    public var slbTraffic: GetEmbodiedAIPlatformResourceUsageInfoResponseBody.SlbTraffic?

    public var storageUsage: GetEmbodiedAIPlatformResourceUsageInfoResponseBody.StorageUsage?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.acuDetails?.validate()
        try self.slbTraffic?.validate()
        try self.storageUsage?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acuDetails != nil {
            map["AcuDetails"] = self.acuDetails?.toMap()
        }
        if self.gpuDetails != nil {
            var tmp : [Any] = []
            for k in self.gpuDetails! {
                tmp.append(k.toMap())
            }
            map["GpuDetails"] = tmp
        }
        if self.maxRegisteredDevices != nil {
            map["MaxRegisteredDevices"] = self.maxRegisteredDevices!
        }
        if self.registeredDeviceCount != nil {
            map["RegisteredDeviceCount"] = self.registeredDeviceCount!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.slbTraffic != nil {
            map["SlbTraffic"] = self.slbTraffic?.toMap()
        }
        if self.storageUsage != nil {
            map["StorageUsage"] = self.storageUsage?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AcuDetails"] as? [String: Any?] {
            var model = GetEmbodiedAIPlatformResourceUsageInfoResponseBody.AcuDetails()
            model.fromMap(value)
            self.acuDetails = model
        }
        if let value = dict["GpuDetails"] as? [Any?] {
            var tmp : [GetEmbodiedAIPlatformResourceUsageInfoResponseBody.GpuDetails] = []
            for v in value {
                if v != nil {
                    var model = GetEmbodiedAIPlatformResourceUsageInfoResponseBody.GpuDetails()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.gpuDetails = tmp
        }
        if let value = dict["MaxRegisteredDevices"] as? Int64 {
            self.maxRegisteredDevices = value
        }
        if let value = dict["RegisteredDeviceCount"] as? Int64 {
            self.registeredDeviceCount = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SlbTraffic"] as? [String: Any?] {
            var model = GetEmbodiedAIPlatformResourceUsageInfoResponseBody.SlbTraffic()
            model.fromMap(value)
            self.slbTraffic = model
        }
        if let value = dict["StorageUsage"] as? [String: Any?] {
            var model = GetEmbodiedAIPlatformResourceUsageInfoResponseBody.StorageUsage()
            model.fromMap(value)
            self.storageUsage = model
        }
    }
}

public class GetEmbodiedAIPlatformResourceUsageInfoResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetEmbodiedAIPlatformResourceUsageInfoResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetEmbodiedAIPlatformResourceUsageInfoResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class LockEmbodiedAIPlatformRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var platformName: String?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class LockEmbodiedAIPlatformResponseBody : Tea.TeaModel {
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

public class LockEmbodiedAIPlatformResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: LockEmbodiedAIPlatformResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = LockEmbodiedAIPlatformResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyAgentPlatformRequest : Tea.TeaModel {
    public class AiPlatformConfig : Tea.TeaModel {
        public var serveApiKey: String?

        public var serveEmbeddingEndpoint: String?

        public var serveEmbeddingModelName: String?

        public var serveEndpoint: String?

        public var serveModelName: String?

        public var specName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.serveApiKey != nil {
                map["ServeApiKey"] = self.serveApiKey!
            }
            if self.serveEmbeddingEndpoint != nil {
                map["ServeEmbeddingEndpoint"] = self.serveEmbeddingEndpoint!
            }
            if self.serveEmbeddingModelName != nil {
                map["ServeEmbeddingModelName"] = self.serveEmbeddingModelName!
            }
            if self.serveEndpoint != nil {
                map["ServeEndpoint"] = self.serveEndpoint!
            }
            if self.serveModelName != nil {
                map["ServeModelName"] = self.serveModelName!
            }
            if self.specName != nil {
                map["SpecName"] = self.specName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ServeApiKey"] as? String {
                self.serveApiKey = value
            }
            if let value = dict["ServeEmbeddingEndpoint"] as? String {
                self.serveEmbeddingEndpoint = value
            }
            if let value = dict["ServeEmbeddingModelName"] as? String {
                self.serveEmbeddingModelName = value
            }
            if let value = dict["ServeEndpoint"] as? String {
                self.serveEndpoint = value
            }
            if let value = dict["ServeModelName"] as? String {
                self.serveModelName = value
            }
            if let value = dict["SpecName"] as? String {
                self.specName = value
            }
        }
    }
    public var aiPlatformConfig: ModifyAgentPlatformRequest.AiPlatformConfig?

    public var DBClusterId: String?

    public var name: String?

    public var regionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.aiPlatformConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aiPlatformConfig != nil {
            map["AiPlatformConfig"] = self.aiPlatformConfig?.toMap()
        }
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AiPlatformConfig"] as? [String: Any?] {
            var model = ModifyAgentPlatformRequest.AiPlatformConfig()
            model.fromMap(value)
            self.aiPlatformConfig = model
        }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class ModifyAgentPlatformShrinkRequest : Tea.TeaModel {
    public var aiPlatformConfigShrink: String?

    public var DBClusterId: String?

    public var name: String?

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
        if self.aiPlatformConfigShrink != nil {
            map["AiPlatformConfig"] = self.aiPlatformConfigShrink!
        }
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AiPlatformConfig"] as? String {
            self.aiPlatformConfigShrink = value
        }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class ModifyAgentPlatformResponseBody : Tea.TeaModel {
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

public class ModifyAgentPlatformResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ModifyAgentPlatformResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ModifyAgentPlatformResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyEmbodiedAIPlatformRequest : Tea.TeaModel {
    public class RayConfig : Tea.TeaModel {
        public class WorkerGroups : Tea.TeaModel {
            public var allocateUnit: String?

            public var groupName: String?

            public var maxWorkerQuantity: Int32?

            public var minWorkerQuantity: Int32?

            public var workerDiskCapacity: String?

            public var workerSpecName: String?

            public var workerSpecType: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allocateUnit != nil {
                    map["AllocateUnit"] = self.allocateUnit!
                }
                if self.groupName != nil {
                    map["GroupName"] = self.groupName!
                }
                if self.maxWorkerQuantity != nil {
                    map["MaxWorkerQuantity"] = self.maxWorkerQuantity!
                }
                if self.minWorkerQuantity != nil {
                    map["MinWorkerQuantity"] = self.minWorkerQuantity!
                }
                if self.workerDiskCapacity != nil {
                    map["WorkerDiskCapacity"] = self.workerDiskCapacity!
                }
                if self.workerSpecName != nil {
                    map["WorkerSpecName"] = self.workerSpecName!
                }
                if self.workerSpecType != nil {
                    map["WorkerSpecType"] = self.workerSpecType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllocateUnit"] as? String {
                    self.allocateUnit = value
                }
                if let value = dict["GroupName"] as? String {
                    self.groupName = value
                }
                if let value = dict["MaxWorkerQuantity"] as? Int32 {
                    self.maxWorkerQuantity = value
                }
                if let value = dict["MinWorkerQuantity"] as? Int32 {
                    self.minWorkerQuantity = value
                }
                if let value = dict["WorkerDiskCapacity"] as? String {
                    self.workerDiskCapacity = value
                }
                if let value = dict["WorkerSpecName"] as? String {
                    self.workerSpecName = value
                }
                if let value = dict["WorkerSpecType"] as? String {
                    self.workerSpecType = value
                }
            }
        }
        public var category: String?

        public var headSpec: String?

        public var workerGroups: [ModifyEmbodiedAIPlatformRequest.RayConfig.WorkerGroups]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.category != nil {
                map["Category"] = self.category!
            }
            if self.headSpec != nil {
                map["HeadSpec"] = self.headSpec!
            }
            if self.workerGroups != nil {
                var tmp : [Any] = []
                for k in self.workerGroups! {
                    tmp.append(k.toMap())
                }
                map["WorkerGroups"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Category"] as? String {
                self.category = value
            }
            if let value = dict["HeadSpec"] as? String {
                self.headSpec = value
            }
            if let value = dict["WorkerGroups"] as? [Any?] {
                var tmp : [ModifyEmbodiedAIPlatformRequest.RayConfig.WorkerGroups] = []
                for v in value {
                    if v != nil {
                        var model = ModifyEmbodiedAIPlatformRequest.RayConfig.WorkerGroups()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.workerGroups = tmp
            }
        }
    }
    public class RayTrainConfig : Tea.TeaModel {
        public class GpuSpecs : Tea.TeaModel {
            public var allocateUnit: String?

            public var count: Int64?

            public var specName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allocateUnit != nil {
                    map["AllocateUnit"] = self.allocateUnit!
                }
                if self.count != nil {
                    map["Count"] = self.count!
                }
                if self.specName != nil {
                    map["SpecName"] = self.specName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllocateUnit"] as? String {
                    self.allocateUnit = value
                }
                if let value = dict["Count"] as? Int64 {
                    self.count = value
                }
                if let value = dict["SpecName"] as? String {
                    self.specName = value
                }
            }
        }
        public class TerminalConfig : Tea.TeaModel {
            public class AcrConfig : Tea.TeaModel {
                public var instanceId: String?

                public var namespaces: [String]?

                public var registry: String?

                public override init() {
                    super.init()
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
                    if self.namespaces != nil {
                        map["Namespaces"] = self.namespaces!
                    }
                    if self.registry != nil {
                        map["Registry"] = self.registry!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["InstanceId"] as? String {
                        self.instanceId = value
                    }
                    if let value = dict["Namespaces"] as? [String] {
                        self.namespaces = value
                    }
                    if let value = dict["Registry"] as? String {
                        self.registry = value
                    }
                }
            }
            public var acrConfig: ModifyEmbodiedAIPlatformRequest.RayTrainConfig.TerminalConfig.AcrConfig?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.acrConfig?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.acrConfig != nil {
                    map["AcrConfig"] = self.acrConfig?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AcrConfig"] as? [String: Any?] {
                    var model = ModifyEmbodiedAIPlatformRequest.RayTrainConfig.TerminalConfig.AcrConfig()
                    model.fromMap(value)
                    self.acrConfig = model
                }
            }
        }
        public var cpuAcu: Int64?

        public var gpuSpecs: [ModifyEmbodiedAIPlatformRequest.RayTrainConfig.GpuSpecs]?

        public var terminalConfig: ModifyEmbodiedAIPlatformRequest.RayTrainConfig.TerminalConfig?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.terminalConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cpuAcu != nil {
                map["CpuAcu"] = self.cpuAcu!
            }
            if self.gpuSpecs != nil {
                var tmp : [Any] = []
                for k in self.gpuSpecs! {
                    tmp.append(k.toMap())
                }
                map["GpuSpecs"] = tmp
            }
            if self.terminalConfig != nil {
                map["TerminalConfig"] = self.terminalConfig?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CpuAcu"] as? Int64 {
                self.cpuAcu = value
            }
            if let value = dict["GpuSpecs"] as? [Any?] {
                var tmp : [ModifyEmbodiedAIPlatformRequest.RayTrainConfig.GpuSpecs] = []
                for v in value {
                    if v != nil {
                        var model = ModifyEmbodiedAIPlatformRequest.RayTrainConfig.GpuSpecs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.gpuSpecs = tmp
            }
            if let value = dict["TerminalConfig"] as? [String: Any?] {
                var model = ModifyEmbodiedAIPlatformRequest.RayTrainConfig.TerminalConfig()
                model.fromMap(value)
                self.terminalConfig = model
            }
        }
    }
    public var DBClusterId: String?

    public var deviceCount: String?

    public var platformName: String?

    public var rayConfig: ModifyEmbodiedAIPlatformRequest.RayConfig?

    public var rayTrainConfig: ModifyEmbodiedAIPlatformRequest.RayTrainConfig?

    public var regionId: String?

    public var webserverSpecName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.rayConfig?.validate()
        try self.rayTrainConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.deviceCount != nil {
            map["DeviceCount"] = self.deviceCount!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.rayConfig != nil {
            map["RayConfig"] = self.rayConfig?.toMap()
        }
        if self.rayTrainConfig != nil {
            map["RayTrainConfig"] = self.rayTrainConfig?.toMap()
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.webserverSpecName != nil {
            map["WebserverSpecName"] = self.webserverSpecName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["DeviceCount"] as? String {
            self.deviceCount = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RayConfig"] as? [String: Any?] {
            var model = ModifyEmbodiedAIPlatformRequest.RayConfig()
            model.fromMap(value)
            self.rayConfig = model
        }
        if let value = dict["RayTrainConfig"] as? [String: Any?] {
            var model = ModifyEmbodiedAIPlatformRequest.RayTrainConfig()
            model.fromMap(value)
            self.rayTrainConfig = model
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["WebserverSpecName"] as? String {
            self.webserverSpecName = value
        }
    }
}

public class ModifyEmbodiedAIPlatformShrinkRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var deviceCount: String?

    public var platformName: String?

    public var rayConfigShrink: String?

    public var rayTrainConfigShrink: String?

    public var regionId: String?

    public var webserverSpecName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.deviceCount != nil {
            map["DeviceCount"] = self.deviceCount!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.rayConfigShrink != nil {
            map["RayConfig"] = self.rayConfigShrink!
        }
        if self.rayTrainConfigShrink != nil {
            map["RayTrainConfig"] = self.rayTrainConfigShrink!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.webserverSpecName != nil {
            map["WebserverSpecName"] = self.webserverSpecName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["DeviceCount"] as? String {
            self.deviceCount = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RayConfig"] as? String {
            self.rayConfigShrink = value
        }
        if let value = dict["RayTrainConfig"] as? String {
            self.rayTrainConfigShrink = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["WebserverSpecName"] as? String {
            self.webserverSpecName = value
        }
    }
}

public class ModifyEmbodiedAIPlatformResponseBody : Tea.TeaModel {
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

public class ModifyEmbodiedAIPlatformResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ModifyEmbodiedAIPlatformResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ModifyEmbodiedAIPlatformResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ResetEmbodiedAIPlatformPasswordRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var password: String?

    public var platformName: String?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.password != nil {
            map["Password"] = self.password!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["Password"] as? String {
            self.password = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class ResetEmbodiedAIPlatformPasswordResponseBody : Tea.TeaModel {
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

public class ResetEmbodiedAIPlatformPasswordResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ResetEmbodiedAIPlatformPasswordResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ResetEmbodiedAIPlatformPasswordResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UnlockEmbodiedAIPlatformRequest : Tea.TeaModel {
    public var DBClusterId: String?

    public var platformName: String?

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
        if self.DBClusterId != nil {
            map["DBClusterId"] = self.DBClusterId!
        }
        if self.platformName != nil {
            map["PlatformName"] = self.platformName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DBClusterId"] as? String {
            self.DBClusterId = value
        }
        if let value = dict["PlatformName"] as? String {
            self.platformName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
    }
}

public class UnlockEmbodiedAIPlatformResponseBody : Tea.TeaModel {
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

public class UnlockEmbodiedAIPlatformResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UnlockEmbodiedAIPlatformResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UnlockEmbodiedAIPlatformResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
