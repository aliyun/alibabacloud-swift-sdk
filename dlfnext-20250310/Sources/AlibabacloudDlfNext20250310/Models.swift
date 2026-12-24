import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AskDlfUsageSummary : Tea.TeaModel {
    public class Groups : Tea.TeaModel {
        public var cacheCreationTokens: String?

        public var cacheMode: String?

        public var cachedTokens: String?

        public var date: String?

        public var deploymentScope: String?

        public var imageTokens: String?

        public var inputTier: String?

        public var inputTokens: String?

        public var model: String?

        public var outputTokens: String?

        public var protocol_: String?

        public var providerRegion: String?

        public var regularInputTokens: String?

        public var requestCount: String?

        public var sourceSystem: String?

        public var textTokens: String?

        public var usageScene: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cacheCreationTokens != nil {
                map["cacheCreationTokens"] = self.cacheCreationTokens!
            }
            if self.cacheMode != nil {
                map["cacheMode"] = self.cacheMode!
            }
            if self.cachedTokens != nil {
                map["cachedTokens"] = self.cachedTokens!
            }
            if self.date != nil {
                map["date"] = self.date!
            }
            if self.deploymentScope != nil {
                map["deploymentScope"] = self.deploymentScope!
            }
            if self.imageTokens != nil {
                map["imageTokens"] = self.imageTokens!
            }
            if self.inputTier != nil {
                map["inputTier"] = self.inputTier!
            }
            if self.inputTokens != nil {
                map["inputTokens"] = self.inputTokens!
            }
            if self.model != nil {
                map["model"] = self.model!
            }
            if self.outputTokens != nil {
                map["outputTokens"] = self.outputTokens!
            }
            if self.protocol_ != nil {
                map["protocol"] = self.protocol_!
            }
            if self.providerRegion != nil {
                map["providerRegion"] = self.providerRegion!
            }
            if self.regularInputTokens != nil {
                map["regularInputTokens"] = self.regularInputTokens!
            }
            if self.requestCount != nil {
                map["requestCount"] = self.requestCount!
            }
            if self.sourceSystem != nil {
                map["sourceSystem"] = self.sourceSystem!
            }
            if self.textTokens != nil {
                map["textTokens"] = self.textTokens!
            }
            if self.usageScene != nil {
                map["usageScene"] = self.usageScene!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cacheCreationTokens"] as? String {
                self.cacheCreationTokens = value
            }
            if let value = dict["cacheMode"] as? String {
                self.cacheMode = value
            }
            if let value = dict["cachedTokens"] as? String {
                self.cachedTokens = value
            }
            if let value = dict["date"] as? String {
                self.date = value
            }
            if let value = dict["deploymentScope"] as? String {
                self.deploymentScope = value
            }
            if let value = dict["imageTokens"] as? String {
                self.imageTokens = value
            }
            if let value = dict["inputTier"] as? String {
                self.inputTier = value
            }
            if let value = dict["inputTokens"] as? String {
                self.inputTokens = value
            }
            if let value = dict["model"] as? String {
                self.model = value
            }
            if let value = dict["outputTokens"] as? String {
                self.outputTokens = value
            }
            if let value = dict["protocol"] as? String {
                self.protocol_ = value
            }
            if let value = dict["providerRegion"] as? String {
                self.providerRegion = value
            }
            if let value = dict["regularInputTokens"] as? String {
                self.regularInputTokens = value
            }
            if let value = dict["requestCount"] as? String {
                self.requestCount = value
            }
            if let value = dict["sourceSystem"] as? String {
                self.sourceSystem = value
            }
            if let value = dict["textTokens"] as? String {
                self.textTokens = value
            }
            if let value = dict["usageScene"] as? String {
                self.usageScene = value
            }
        }
    }
    public var dataAsOf: Int64?

    public var groups: [AskDlfUsageSummary.Groups]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dataAsOf != nil {
            map["dataAsOf"] = self.dataAsOf!
        }
        if self.groups != nil {
            var tmp : [Any] = []
            for k in self.groups! {
                tmp.append(k.toMap())
            }
            map["groups"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["dataAsOf"] as? Int64 {
            self.dataAsOf = value
        }
        if let value = dict["groups"] as? [Any?] {
            var tmp : [AskDlfUsageSummary.Groups] = []
            for v in value {
                if v != nil {
                    var model = AskDlfUsageSummary.Groups()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.groups = tmp
        }
    }
}

public class CacheCluster : Tea.TeaModel {
    public class VSwitches : Tea.TeaModel {
        public var vSwitchId: String?

        public var zone: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.vSwitchId != nil {
                map["vSwitchId"] = self.vSwitchId!
            }
            if self.zone != nil {
                map["zone"] = self.zone!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["vSwitchId"] as? String {
                self.vSwitchId = value
            }
            if let value = dict["zone"] as? String {
                self.zone = value
            }
        }
    }
    public var clusterId: String?

    public var clusterName: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var deployInstanceVersion: String?

    public var deployOptionsVersion: Int64?

    public var instanceVersion: String?

    public var options: [String: String]?

    public var optionsVersion: Int64?

    public var status: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public var vSwitches: [CacheCluster.VSwitches]?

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
        if self.clusterId != nil {
            map["clusterId"] = self.clusterId!
        }
        if self.clusterName != nil {
            map["clusterName"] = self.clusterName!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.deployInstanceVersion != nil {
            map["deployInstanceVersion"] = self.deployInstanceVersion!
        }
        if self.deployOptionsVersion != nil {
            map["deployOptionsVersion"] = self.deployOptionsVersion!
        }
        if self.instanceVersion != nil {
            map["instanceVersion"] = self.instanceVersion!
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.optionsVersion != nil {
            map["optionsVersion"] = self.optionsVersion!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        if self.vSwitches != nil {
            var tmp : [Any] = []
            for k in self.vSwitches! {
                tmp.append(k.toMap())
            }
            map["vSwitches"] = tmp
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["clusterName"] as? String {
            self.clusterName = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["deployInstanceVersion"] as? String {
            self.deployInstanceVersion = value
        }
        if let value = dict["deployOptionsVersion"] as? Int64 {
            self.deployOptionsVersion = value
        }
        if let value = dict["instanceVersion"] as? String {
            self.instanceVersion = value
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["optionsVersion"] as? Int64 {
            self.optionsVersion = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
        if let value = dict["vSwitches"] as? [Any?] {
            var tmp : [CacheCluster.VSwitches] = []
            for v in value {
                if v != nil {
                    var model = CacheCluster.VSwitches()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.vSwitches = tmp
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class CacheLoadTaskInfo : Tea.TeaModel {
    public var catalogId: String?

    public var completedFiles: Int64?

    public var database: String?

    public var enumeratedFiles: Int64?

    public var enumerationDone: Bool?

    public var extraOptions: [String: String]?

    public var failedFiles: Int64?

    public var lastError: String?

    public var loadedBytes: Int64?

    public var path: String?

    public var startedAt: Int64?

    public var status: String?

    public var table: String?

    public var taskId: String?

    public var taskUpdatedAt: Int64?

    public var totalBytes: Int64?

    public var totalFiles: Int64?

    public override init() {
        super.init()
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
        if self.completedFiles != nil {
            map["completedFiles"] = self.completedFiles!
        }
        if self.database != nil {
            map["database"] = self.database!
        }
        if self.enumeratedFiles != nil {
            map["enumeratedFiles"] = self.enumeratedFiles!
        }
        if self.enumerationDone != nil {
            map["enumerationDone"] = self.enumerationDone!
        }
        if self.extraOptions != nil {
            map["extraOptions"] = self.extraOptions!
        }
        if self.failedFiles != nil {
            map["failedFiles"] = self.failedFiles!
        }
        if self.lastError != nil {
            map["lastError"] = self.lastError!
        }
        if self.loadedBytes != nil {
            map["loadedBytes"] = self.loadedBytes!
        }
        if self.path != nil {
            map["path"] = self.path!
        }
        if self.startedAt != nil {
            map["startedAt"] = self.startedAt!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.table != nil {
            map["table"] = self.table!
        }
        if self.taskId != nil {
            map["taskId"] = self.taskId!
        }
        if self.taskUpdatedAt != nil {
            map["taskUpdatedAt"] = self.taskUpdatedAt!
        }
        if self.totalBytes != nil {
            map["totalBytes"] = self.totalBytes!
        }
        if self.totalFiles != nil {
            map["totalFiles"] = self.totalFiles!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["completedFiles"] as? Int64 {
            self.completedFiles = value
        }
        if let value = dict["database"] as? String {
            self.database = value
        }
        if let value = dict["enumeratedFiles"] as? Int64 {
            self.enumeratedFiles = value
        }
        if let value = dict["enumerationDone"] as? Bool {
            self.enumerationDone = value
        }
        if let value = dict["extraOptions"] as? [String: String] {
            self.extraOptions = value
        }
        if let value = dict["failedFiles"] as? Int64 {
            self.failedFiles = value
        }
        if let value = dict["lastError"] as? String {
            self.lastError = value
        }
        if let value = dict["loadedBytes"] as? Int64 {
            self.loadedBytes = value
        }
        if let value = dict["path"] as? String {
            self.path = value
        }
        if let value = dict["startedAt"] as? Int64 {
            self.startedAt = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["table"] as? String {
            self.table = value
        }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
        if let value = dict["taskUpdatedAt"] as? Int64 {
            self.taskUpdatedAt = value
        }
        if let value = dict["totalBytes"] as? Int64 {
            self.totalBytes = value
        }
        if let value = dict["totalFiles"] as? Int64 {
            self.totalFiles = value
        }
    }
}

public class Catalog : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var id: String?

    public var isShared: Bool?

    public var name: String?

    public var options: [String: String]?

    public var owner: String?

    public var shareId: String?

    public var status: String?

    public var type: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.isShared != nil {
            map["isShared"] = self.isShared!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.shareId != nil {
            map["shareId"] = self.shareId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["isShared"] as? Bool {
            self.isShared = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["shareId"] as? String {
            self.shareId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class CatalogSummary : Tea.TeaModel {
    public var apiVisitCountMonthly: Int64?

    public var databaseCount: MoMValues?

    public var fileAccessCountMonthly: Int64?

    public var generatedDate: String?

    public var objTypeArchiveSize: Int64?

    public var objTypeColdArchiveSize: Int64?

    public var objTypeIaSize: Int64?

    public var objTypeStandardSize: Int64?

    public var partitionCount: MoMValues?

    public var tableCount: MoMValues?

    public var throughputMonthly: Int64?

    public var totalFileCount: MoMValues?

    public var totalFileSizeInBytes: MoMValues?

    public var totalMetaFileCount: MoMValues?

    public var totalMetaSizeInBytes: MoMValues?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.databaseCount?.validate()
        try self.partitionCount?.validate()
        try self.tableCount?.validate()
        try self.totalFileCount?.validate()
        try self.totalFileSizeInBytes?.validate()
        try self.totalMetaFileCount?.validate()
        try self.totalMetaSizeInBytes?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiVisitCountMonthly != nil {
            map["apiVisitCountMonthly"] = self.apiVisitCountMonthly!
        }
        if self.databaseCount != nil {
            map["databaseCount"] = self.databaseCount?.toMap()
        }
        if self.fileAccessCountMonthly != nil {
            map["fileAccessCountMonthly"] = self.fileAccessCountMonthly!
        }
        if self.generatedDate != nil {
            map["generatedDate"] = self.generatedDate!
        }
        if self.objTypeArchiveSize != nil {
            map["objTypeArchiveSize"] = self.objTypeArchiveSize!
        }
        if self.objTypeColdArchiveSize != nil {
            map["objTypeColdArchiveSize"] = self.objTypeColdArchiveSize!
        }
        if self.objTypeIaSize != nil {
            map["objTypeIaSize"] = self.objTypeIaSize!
        }
        if self.objTypeStandardSize != nil {
            map["objTypeStandardSize"] = self.objTypeStandardSize!
        }
        if self.partitionCount != nil {
            map["partitionCount"] = self.partitionCount?.toMap()
        }
        if self.tableCount != nil {
            map["tableCount"] = self.tableCount?.toMap()
        }
        if self.throughputMonthly != nil {
            map["throughputMonthly"] = self.throughputMonthly!
        }
        if self.totalFileCount != nil {
            map["totalFileCount"] = self.totalFileCount?.toMap()
        }
        if self.totalFileSizeInBytes != nil {
            map["totalFileSizeInBytes"] = self.totalFileSizeInBytes?.toMap()
        }
        if self.totalMetaFileCount != nil {
            map["totalMetaFileCount"] = self.totalMetaFileCount?.toMap()
        }
        if self.totalMetaSizeInBytes != nil {
            map["totalMetaSizeInBytes"] = self.totalMetaSizeInBytes?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiVisitCountMonthly"] as? Int64 {
            self.apiVisitCountMonthly = value
        }
        if let value = dict["databaseCount"] as? [String: Any?] {
            var model = MoMValues()
            model.fromMap(value)
            self.databaseCount = model
        }
        if let value = dict["fileAccessCountMonthly"] as? Int64 {
            self.fileAccessCountMonthly = value
        }
        if let value = dict["generatedDate"] as? String {
            self.generatedDate = value
        }
        if let value = dict["objTypeArchiveSize"] as? Int64 {
            self.objTypeArchiveSize = value
        }
        if let value = dict["objTypeColdArchiveSize"] as? Int64 {
            self.objTypeColdArchiveSize = value
        }
        if let value = dict["objTypeIaSize"] as? Int64 {
            self.objTypeIaSize = value
        }
        if let value = dict["objTypeStandardSize"] as? Int64 {
            self.objTypeStandardSize = value
        }
        if let value = dict["partitionCount"] as? [String: Any?] {
            var model = MoMValues()
            model.fromMap(value)
            self.partitionCount = model
        }
        if let value = dict["tableCount"] as? [String: Any?] {
            var model = MoMValues()
            model.fromMap(value)
            self.tableCount = model
        }
        if let value = dict["throughputMonthly"] as? Int64 {
            self.throughputMonthly = value
        }
        if let value = dict["totalFileCount"] as? [String: Any?] {
            var model = MoMValues()
            model.fromMap(value)
            self.totalFileCount = model
        }
        if let value = dict["totalFileSizeInBytes"] as? [String: Any?] {
            var model = MoMValues()
            model.fromMap(value)
            self.totalFileSizeInBytes = model
        }
        if let value = dict["totalMetaFileCount"] as? [String: Any?] {
            var model = MoMValues()
            model.fromMap(value)
            self.totalMetaFileCount = model
        }
        if let value = dict["totalMetaSizeInBytes"] as? [String: Any?] {
            var model = MoMValues()
            model.fromMap(value)
            self.totalMetaSizeInBytes = model
        }
    }
}

public class CatalogSummaryTrend : Tea.TeaModel {
    public var apiVisitCount: [DateSummary]?

    public var fileAccessCount: [DateSummary]?

    public var throughput: [DateSummary]?

    public var totalFileCount: [DateSummary]?

    public var totalFileSizeInBytes: [DateSummary]?

    public var totalMetaCount: [DateSummary]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiVisitCount != nil {
            var tmp : [Any] = []
            for k in self.apiVisitCount! {
                tmp.append(k.toMap())
            }
            map["apiVisitCount"] = tmp
        }
        if self.fileAccessCount != nil {
            var tmp : [Any] = []
            for k in self.fileAccessCount! {
                tmp.append(k.toMap())
            }
            map["fileAccessCount"] = tmp
        }
        if self.throughput != nil {
            var tmp : [Any] = []
            for k in self.throughput! {
                tmp.append(k.toMap())
            }
            map["throughput"] = tmp
        }
        if self.totalFileCount != nil {
            var tmp : [Any] = []
            for k in self.totalFileCount! {
                tmp.append(k.toMap())
            }
            map["totalFileCount"] = tmp
        }
        if self.totalFileSizeInBytes != nil {
            var tmp : [Any] = []
            for k in self.totalFileSizeInBytes! {
                tmp.append(k.toMap())
            }
            map["totalFileSizeInBytes"] = tmp
        }
        if self.totalMetaCount != nil {
            var tmp : [Any] = []
            for k in self.totalMetaCount! {
                tmp.append(k.toMap())
            }
            map["totalMetaCount"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["apiVisitCount"] as? [Any?] {
            var tmp : [DateSummary] = []
            for v in value {
                if v != nil {
                    var model = DateSummary()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.apiVisitCount = tmp
        }
        if let value = dict["fileAccessCount"] as? [Any?] {
            var tmp : [DateSummary] = []
            for v in value {
                if v != nil {
                    var model = DateSummary()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.fileAccessCount = tmp
        }
        if let value = dict["throughput"] as? [Any?] {
            var tmp : [DateSummary] = []
            for v in value {
                if v != nil {
                    var model = DateSummary()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.throughput = tmp
        }
        if let value = dict["totalFileCount"] as? [Any?] {
            var tmp : [DateSummary] = []
            for v in value {
                if v != nil {
                    var model = DateSummary()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.totalFileCount = tmp
        }
        if let value = dict["totalFileSizeInBytes"] as? [Any?] {
            var tmp : [DateSummary] = []
            for v in value {
                if v != nil {
                    var model = DateSummary()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.totalFileSizeInBytes = tmp
        }
        if let value = dict["totalMetaCount"] as? [Any?] {
            var tmp : [DateSummary] = []
            for v in value {
                if v != nil {
                    var model = DateSummary()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.totalMetaCount = tmp
        }
    }
}

public class CleanRoom : Tea.TeaModel {
    public var allowedRuntimes: [String]?

    public var callerAlias: String?

    public var callerCanExecute: Bool?

    public var callerCanManage: Bool?

    public var callerStatus: String?

    public var cleanRoomId: String?

    public var cleanRoomName: String?

    public var collaborators: [CleanRoomCollaborator]?

    public var comment: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var outputDestinations: [CleanRoomOutputDestination]?

    public var owner: String?

    public var ownerTenantId: Int64?

    public var status: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.allowedRuntimes != nil {
            map["allowedRuntimes"] = self.allowedRuntimes!
        }
        if self.callerAlias != nil {
            map["callerAlias"] = self.callerAlias!
        }
        if self.callerCanExecute != nil {
            map["callerCanExecute"] = self.callerCanExecute!
        }
        if self.callerCanManage != nil {
            map["callerCanManage"] = self.callerCanManage!
        }
        if self.callerStatus != nil {
            map["callerStatus"] = self.callerStatus!
        }
        if self.cleanRoomId != nil {
            map["cleanRoomId"] = self.cleanRoomId!
        }
        if self.cleanRoomName != nil {
            map["cleanRoomName"] = self.cleanRoomName!
        }
        if self.collaborators != nil {
            var tmp : [Any] = []
            for k in self.collaborators! {
                tmp.append(k.toMap())
            }
            map["collaborators"] = tmp
        }
        if self.comment != nil {
            map["comment"] = self.comment!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.outputDestinations != nil {
            var tmp : [Any] = []
            for k in self.outputDestinations! {
                tmp.append(k.toMap())
            }
            map["outputDestinations"] = tmp
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.ownerTenantId != nil {
            map["ownerTenantId"] = self.ownerTenantId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["allowedRuntimes"] as? [String] {
            self.allowedRuntimes = value
        }
        if let value = dict["callerAlias"] as? String {
            self.callerAlias = value
        }
        if let value = dict["callerCanExecute"] as? Bool {
            self.callerCanExecute = value
        }
        if let value = dict["callerCanManage"] as? Bool {
            self.callerCanManage = value
        }
        if let value = dict["callerStatus"] as? String {
            self.callerStatus = value
        }
        if let value = dict["cleanRoomId"] as? String {
            self.cleanRoomId = value
        }
        if let value = dict["cleanRoomName"] as? String {
            self.cleanRoomName = value
        }
        if let value = dict["collaborators"] as? [Any?] {
            var tmp : [CleanRoomCollaborator] = []
            for v in value {
                if v != nil {
                    var model = CleanRoomCollaborator()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.collaborators = tmp
        }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["outputDestinations"] as? [Any?] {
            var tmp : [CleanRoomOutputDestination] = []
            for v in value {
                if v != nil {
                    var model = CleanRoomOutputDestination()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.outputDestinations = tmp
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["ownerTenantId"] as? Int64 {
            self.ownerTenantId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class CleanRoomAnalysis : Tea.TeaModel {
    public var analysisId: String?

    public var approvalStatus: String?

    public var cleanRoomId: String?

    public var content: String?

    public var contentSha256: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var latestRevision: Int32?

    public var name: String?

    public var outputs: [CleanRoomAnalysisOutput]?

    public var parameters: [CleanRoomAnalysisParameter]?

    public var referencedAssets: [String]?

    public var reviews: [CleanRoomReview]?

    public var runnerAlias: String?

    public var runtimeType: String?

    public var type: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public var uploaderAlias: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analysisId != nil {
            map["analysisId"] = self.analysisId!
        }
        if self.approvalStatus != nil {
            map["approvalStatus"] = self.approvalStatus!
        }
        if self.cleanRoomId != nil {
            map["cleanRoomId"] = self.cleanRoomId!
        }
        if self.content != nil {
            map["content"] = self.content!
        }
        if self.contentSha256 != nil {
            map["contentSha256"] = self.contentSha256!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.latestRevision != nil {
            map["latestRevision"] = self.latestRevision!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.outputs != nil {
            var tmp : [Any] = []
            for k in self.outputs! {
                tmp.append(k.toMap())
            }
            map["outputs"] = tmp
        }
        if self.parameters != nil {
            var tmp : [Any] = []
            for k in self.parameters! {
                tmp.append(k.toMap())
            }
            map["parameters"] = tmp
        }
        if self.referencedAssets != nil {
            map["referencedAssets"] = self.referencedAssets!
        }
        if self.reviews != nil {
            var tmp : [Any] = []
            for k in self.reviews! {
                tmp.append(k.toMap())
            }
            map["reviews"] = tmp
        }
        if self.runnerAlias != nil {
            map["runnerAlias"] = self.runnerAlias!
        }
        if self.runtimeType != nil {
            map["runtimeType"] = self.runtimeType!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        if self.uploaderAlias != nil {
            map["uploaderAlias"] = self.uploaderAlias!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["analysisId"] as? String {
            self.analysisId = value
        }
        if let value = dict["approvalStatus"] as? String {
            self.approvalStatus = value
        }
        if let value = dict["cleanRoomId"] as? String {
            self.cleanRoomId = value
        }
        if let value = dict["content"] as? String {
            self.content = value
        }
        if let value = dict["contentSha256"] as? String {
            self.contentSha256 = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["latestRevision"] as? Int32 {
            self.latestRevision = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["outputs"] as? [Any?] {
            var tmp : [CleanRoomAnalysisOutput] = []
            for v in value {
                if v != nil {
                    var model = CleanRoomAnalysisOutput()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.outputs = tmp
        }
        if let value = dict["parameters"] as? [Any?] {
            var tmp : [CleanRoomAnalysisParameter] = []
            for v in value {
                if v != nil {
                    var model = CleanRoomAnalysisParameter()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.parameters = tmp
        }
        if let value = dict["referencedAssets"] as? [String] {
            self.referencedAssets = value
        }
        if let value = dict["reviews"] as? [Any?] {
            var tmp : [CleanRoomReview] = []
            for v in value {
                if v != nil {
                    var model = CleanRoomReview()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.reviews = tmp
        }
        if let value = dict["runnerAlias"] as? String {
            self.runnerAlias = value
        }
        if let value = dict["runtimeType"] as? String {
            self.runtimeType = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
        if let value = dict["uploaderAlias"] as? String {
            self.uploaderAlias = value
        }
    }
}

public class CleanRoomAnalysisOutput : Tea.TeaModel {
    public var maxRows: Int64?

    public var name: String?

    public var outputDestination: CleanRoomOutputDestination?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.outputDestination?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.maxRows != nil {
            map["maxRows"] = self.maxRows!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.outputDestination != nil {
            map["outputDestination"] = self.outputDestination?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxRows"] as? Int64 {
            self.maxRows = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["outputDestination"] as? [String: Any?] {
            var model = CleanRoomOutputDestination()
            model.fromMap(value)
            self.outputDestination = model
        }
    }
}

public class CleanRoomAnalysisParameter : Tea.TeaModel {
    public var defaultValue: String?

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
        if self.defaultValue != nil {
            map["defaultValue"] = self.defaultValue!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["defaultValue"] as? String {
            self.defaultValue = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class CleanRoomAsset : Tea.TeaModel {
    public var alias: String?

    public var allColumns: Bool?

    public var assetId: String?

    public var assetType: String?

    public var assetVersion: Int32?

    public var cleanRoomId: String?

    public var columns: [CleanRoomAssetColumn]?

    public var createdAt: Int64?

    public var createdBy: String?

    public var dataLevel: String?

    public var ownerAlias: String?

    public var sourceCatalogId: String?

    public var sourceDatabaseName: String?

    public var sourceTableName: String?

    public var status: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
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
        if self.allColumns != nil {
            map["allColumns"] = self.allColumns!
        }
        if self.assetId != nil {
            map["assetId"] = self.assetId!
        }
        if self.assetType != nil {
            map["assetType"] = self.assetType!
        }
        if self.assetVersion != nil {
            map["assetVersion"] = self.assetVersion!
        }
        if self.cleanRoomId != nil {
            map["cleanRoomId"] = self.cleanRoomId!
        }
        if self.columns != nil {
            var tmp : [Any] = []
            for k in self.columns! {
                tmp.append(k.toMap())
            }
            map["columns"] = tmp
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.dataLevel != nil {
            map["dataLevel"] = self.dataLevel!
        }
        if self.ownerAlias != nil {
            map["ownerAlias"] = self.ownerAlias!
        }
        if self.sourceCatalogId != nil {
            map["sourceCatalogId"] = self.sourceCatalogId!
        }
        if self.sourceDatabaseName != nil {
            map["sourceDatabaseName"] = self.sourceDatabaseName!
        }
        if self.sourceTableName != nil {
            map["sourceTableName"] = self.sourceTableName!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["alias"] as? String {
            self.alias = value
        }
        if let value = dict["allColumns"] as? Bool {
            self.allColumns = value
        }
        if let value = dict["assetId"] as? String {
            self.assetId = value
        }
        if let value = dict["assetType"] as? String {
            self.assetType = value
        }
        if let value = dict["assetVersion"] as? Int32 {
            self.assetVersion = value
        }
        if let value = dict["cleanRoomId"] as? String {
            self.cleanRoomId = value
        }
        if let value = dict["columns"] as? [Any?] {
            var tmp : [CleanRoomAssetColumn] = []
            for v in value {
                if v != nil {
                    var model = CleanRoomAssetColumn()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.columns = tmp
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["dataLevel"] as? String {
            self.dataLevel = value
        }
        if let value = dict["ownerAlias"] as? String {
            self.ownerAlias = value
        }
        if let value = dict["sourceCatalogId"] as? String {
            self.sourceCatalogId = value
        }
        if let value = dict["sourceDatabaseName"] as? String {
            self.sourceDatabaseName = value
        }
        if let value = dict["sourceTableName"] as? String {
            self.sourceTableName = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class CleanRoomAssetColumn : Tea.TeaModel {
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
        if self.name != nil {
            map["name"] = self.name!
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
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class CleanRoomAssetSpec : Tea.TeaModel {
    public var alias: String?

    public var allColumns: Bool?

    public var assetType: String?

    public var catalogId: String?

    public var columns: [String]?

    public var dataLevel: String?

    public var databaseName: String?

    public var tableName: String?

    public override init() {
        super.init()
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
        if self.allColumns != nil {
            map["allColumns"] = self.allColumns!
        }
        if self.assetType != nil {
            map["assetType"] = self.assetType!
        }
        if self.catalogId != nil {
            map["catalogId"] = self.catalogId!
        }
        if self.columns != nil {
            map["columns"] = self.columns!
        }
        if self.dataLevel != nil {
            map["dataLevel"] = self.dataLevel!
        }
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.tableName != nil {
            map["tableName"] = self.tableName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["alias"] as? String {
            self.alias = value
        }
        if let value = dict["allColumns"] as? Bool {
            self.allColumns = value
        }
        if let value = dict["assetType"] as? String {
            self.assetType = value
        }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["columns"] as? [String] {
            self.columns = value
        }
        if let value = dict["dataLevel"] as? String {
            self.dataLevel = value
        }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["tableName"] as? String {
            self.tableName = value
        }
    }
}

public class CleanRoomCollaborator : Tea.TeaModel {
    public var alias: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var role: String?

    public var status: String?

    public var tenantId: Int64?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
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
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.role != nil {
            map["role"] = self.role!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tenantId != nil {
            map["tenantId"] = self.tenantId!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["alias"] as? String {
            self.alias = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["role"] as? String {
            self.role = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tenantId"] as? Int64 {
            self.tenantId = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class CleanRoomCollaboratorSpec : Tea.TeaModel {
    public var alias: String?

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
        if self.alias != nil {
            map["alias"] = self.alias!
        }
        if self.tenantId != nil {
            map["tenantId"] = self.tenantId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["alias"] as? String {
            self.alias = value
        }
        if let value = dict["tenantId"] as? Int64 {
            self.tenantId = value
        }
    }
}

public class CleanRoomOutputDelivery : Tea.TeaModel {
    public var catalogId: String?

    public var databaseName: String?

    public var destinationType: String?

    public var tableFormat: String?

    public var tableId: String?

    public var tableName: String?

    public override init() {
        super.init()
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
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.destinationType != nil {
            map["destinationType"] = self.destinationType!
        }
        if self.tableFormat != nil {
            map["tableFormat"] = self.tableFormat!
        }
        if self.tableId != nil {
            map["tableId"] = self.tableId!
        }
        if self.tableName != nil {
            map["tableName"] = self.tableName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["destinationType"] as? String {
            self.destinationType = value
        }
        if let value = dict["tableFormat"] as? String {
            self.tableFormat = value
        }
        if let value = dict["tableId"] as? String {
            self.tableId = value
        }
        if let value = dict["tableName"] as? String {
            self.tableName = value
        }
    }
}

public class CleanRoomOutputDestination : Tea.TeaModel {
    public var catalogId: String?

    public var catalogName: String?

    public var databaseId: String?

    public var databaseName: String?

    public var destinationType: String?

    public var tableFormat: String?

    public override init() {
        super.init()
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
        if self.catalogName != nil {
            map["catalogName"] = self.catalogName!
        }
        if self.databaseId != nil {
            map["databaseId"] = self.databaseId!
        }
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.destinationType != nil {
            map["destinationType"] = self.destinationType!
        }
        if self.tableFormat != nil {
            map["tableFormat"] = self.tableFormat!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["catalogName"] as? String {
            self.catalogName = value
        }
        if let value = dict["databaseId"] as? String {
            self.databaseId = value
        }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["destinationType"] as? String {
            self.destinationType = value
        }
        if let value = dict["tableFormat"] as? String {
            self.tableFormat = value
        }
    }
}

public class CleanRoomOutputDestinationSpec : Tea.TeaModel {
    public var catalogId: String?

    public var databaseName: String?

    public var destinationType: String?

    public var tableFormat: String?

    public override init() {
        super.init()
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
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.destinationType != nil {
            map["destinationType"] = self.destinationType!
        }
        if self.tableFormat != nil {
            map["tableFormat"] = self.tableFormat!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["destinationType"] as? String {
            self.destinationType = value
        }
        if let value = dict["tableFormat"] as? String {
            self.tableFormat = value
        }
    }
}

public class CleanRoomPermission : Tea.TeaModel {
    public var principal: String?

    public var privilege: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.principal != nil {
            map["principal"] = self.principal!
        }
        if self.privilege != nil {
            map["privilege"] = self.privilege!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["principal"] as? String {
            self.principal = value
        }
        if let value = dict["privilege"] as? String {
            self.privilege = value
        }
    }
}

public class CleanRoomReview : Tea.TeaModel {
    public var comment: String?

    public var createdAt: Int64?

    public var decision: String?

    public var reviewerAlias: String?

    public var revision: Int32?

    public override init() {
        super.init()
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
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.decision != nil {
            map["decision"] = self.decision!
        }
        if self.reviewerAlias != nil {
            map["reviewerAlias"] = self.reviewerAlias!
        }
        if self.revision != nil {
            map["revision"] = self.revision!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["decision"] as? String {
            self.decision = value
        }
        if let value = dict["reviewerAlias"] as? String {
            self.reviewerAlias = value
        }
        if let value = dict["revision"] as? Int32 {
            self.revision = value
        }
    }
}

public class CleanRoomRun : Tea.TeaModel {
    public var analysisName: String?

    public var assets: [CleanRoomRunAsset]?

    public var cleanRoomId: String?

    public var contentSha256: String?

    public var createdAt: Int64?

    public var errorMessage: String?

    public var finishedAt: Int64?

    public var outputs: [CleanRoomRunOutput]?

    public var parameters: [String: String]?

    public var revision: Int32?

    public var runId: String?

    public var runnerAlias: String?

    public var runtimeType: String?

    public var startedAt: Int64?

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
        if self.analysisName != nil {
            map["analysisName"] = self.analysisName!
        }
        if self.assets != nil {
            var tmp : [Any] = []
            for k in self.assets! {
                tmp.append(k.toMap())
            }
            map["assets"] = tmp
        }
        if self.cleanRoomId != nil {
            map["cleanRoomId"] = self.cleanRoomId!
        }
        if self.contentSha256 != nil {
            map["contentSha256"] = self.contentSha256!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.finishedAt != nil {
            map["finishedAt"] = self.finishedAt!
        }
        if self.outputs != nil {
            var tmp : [Any] = []
            for k in self.outputs! {
                tmp.append(k.toMap())
            }
            map["outputs"] = tmp
        }
        if self.parameters != nil {
            map["parameters"] = self.parameters!
        }
        if self.revision != nil {
            map["revision"] = self.revision!
        }
        if self.runId != nil {
            map["runId"] = self.runId!
        }
        if self.runnerAlias != nil {
            map["runnerAlias"] = self.runnerAlias!
        }
        if self.runtimeType != nil {
            map["runtimeType"] = self.runtimeType!
        }
        if self.startedAt != nil {
            map["startedAt"] = self.startedAt!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["analysisName"] as? String {
            self.analysisName = value
        }
        if let value = dict["assets"] as? [Any?] {
            var tmp : [CleanRoomRunAsset] = []
            for v in value {
                if v != nil {
                    var model = CleanRoomRunAsset()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.assets = tmp
        }
        if let value = dict["cleanRoomId"] as? String {
            self.cleanRoomId = value
        }
        if let value = dict["contentSha256"] as? String {
            self.contentSha256 = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["finishedAt"] as? Int64 {
            self.finishedAt = value
        }
        if let value = dict["outputs"] as? [Any?] {
            var tmp : [CleanRoomRunOutput] = []
            for v in value {
                if v != nil {
                    var model = CleanRoomRunOutput()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.outputs = tmp
        }
        if let value = dict["parameters"] as? [String: String] {
            self.parameters = value
        }
        if let value = dict["revision"] as? Int32 {
            self.revision = value
        }
        if let value = dict["runId"] as? String {
            self.runId = value
        }
        if let value = dict["runnerAlias"] as? String {
            self.runnerAlias = value
        }
        if let value = dict["runtimeType"] as? String {
            self.runtimeType = value
        }
        if let value = dict["startedAt"] as? Int64 {
            self.startedAt = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class CleanRoomRunAsset : Tea.TeaModel {
    public var assetVersion: Int32?

    public var ref: String?

    public var snapshotId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.assetVersion != nil {
            map["assetVersion"] = self.assetVersion!
        }
        if self.ref != nil {
            map["ref"] = self.ref!
        }
        if self.snapshotId != nil {
            map["snapshotId"] = self.snapshotId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["assetVersion"] as? Int32 {
            self.assetVersion = value
        }
        if let value = dict["ref"] as? String {
            self.ref = value
        }
        if let value = dict["snapshotId"] as? Int64 {
            self.snapshotId = value
        }
    }
}

public class CleanRoomRunOutput : Tea.TeaModel {
    public var delivery: CleanRoomOutputDelivery?

    public var publishedAt: Int64?

    public var recordCount: Int64?

    public var status: String?

    public var tableName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.delivery?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.delivery != nil {
            map["delivery"] = self.delivery?.toMap()
        }
        if self.publishedAt != nil {
            map["publishedAt"] = self.publishedAt!
        }
        if self.recordCount != nil {
            map["recordCount"] = self.recordCount!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tableName != nil {
            map["tableName"] = self.tableName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["delivery"] as? [String: Any?] {
            var model = CleanRoomOutputDelivery()
            model.fromMap(value)
            self.delivery = model
        }
        if let value = dict["publishedAt"] as? Int64 {
            self.publishedAt = value
        }
        if let value = dict["recordCount"] as? Int64 {
            self.recordCount = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tableName"] as? String {
            self.tableName = value
        }
    }
}

public class ColumnMask : Tea.TeaModel {
    public var expression: String?

    public var transform: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expression != nil {
            map["expression"] = self.expression!
        }
        if self.transform != nil {
            map["transform"] = self.transform!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["expression"] as? String {
            self.expression = value
        }
        if let value = dict["transform"] as? String {
            self.transform = value
        }
    }
}

public class DataField : Tea.TeaModel {
    public var description_: String?

    public var id: Int32?

    public var name: String?

    public var type: FullDataType?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.type?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.type != nil {
            map["type"] = self.type?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["id"] as? Int32 {
            self.id = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["type"] as? [String: Any?] {
            var model = FullDataType()
            model.fromMap(value)
            self.type = model
        }
    }
}

public class Database : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var id: String?

    public var location: String?

    public var name: String?

    public var options: [String: String]?

    public var owner: String?

    public var status: String?

    public var tableCount: Int64?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.location != nil {
            map["location"] = self.location!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tableCount != nil {
            map["tableCount"] = self.tableCount!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["location"] as? String {
            self.location = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tableCount"] as? Int64 {
            self.tableCount = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class DatabaseSummary : Tea.TeaModel {
    public var createdAt: Int64?

    public var databaseName: String?

    public var generatedDate: String?

    public var location: String?

    public var objTypeArchiveSize: Int64?

    public var objTypeColdArchiveSize: Int64?

    public var objTypeIaSize: Int64?

    public var objTypeStandardSize: Int64?

    public var partitionCount: Int64?

    public var tableCount: Int64?

    public var totalFileCount: Int64?

    public var totalFileSizeInBytes: Int64?

    public var totalMetaFileCount: Int64?

    public var totalMetaSizeInBytes: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.generatedDate != nil {
            map["generatedDate"] = self.generatedDate!
        }
        if self.location != nil {
            map["location"] = self.location!
        }
        if self.objTypeArchiveSize != nil {
            map["objTypeArchiveSize"] = self.objTypeArchiveSize!
        }
        if self.objTypeColdArchiveSize != nil {
            map["objTypeColdArchiveSize"] = self.objTypeColdArchiveSize!
        }
        if self.objTypeIaSize != nil {
            map["objTypeIaSize"] = self.objTypeIaSize!
        }
        if self.objTypeStandardSize != nil {
            map["objTypeStandardSize"] = self.objTypeStandardSize!
        }
        if self.partitionCount != nil {
            map["partitionCount"] = self.partitionCount!
        }
        if self.tableCount != nil {
            map["tableCount"] = self.tableCount!
        }
        if self.totalFileCount != nil {
            map["totalFileCount"] = self.totalFileCount!
        }
        if self.totalFileSizeInBytes != nil {
            map["totalFileSizeInBytes"] = self.totalFileSizeInBytes!
        }
        if self.totalMetaFileCount != nil {
            map["totalMetaFileCount"] = self.totalMetaFileCount!
        }
        if self.totalMetaSizeInBytes != nil {
            map["totalMetaSizeInBytes"] = self.totalMetaSizeInBytes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["generatedDate"] as? String {
            self.generatedDate = value
        }
        if let value = dict["location"] as? String {
            self.location = value
        }
        if let value = dict["objTypeArchiveSize"] as? Int64 {
            self.objTypeArchiveSize = value
        }
        if let value = dict["objTypeColdArchiveSize"] as? Int64 {
            self.objTypeColdArchiveSize = value
        }
        if let value = dict["objTypeIaSize"] as? Int64 {
            self.objTypeIaSize = value
        }
        if let value = dict["objTypeStandardSize"] as? Int64 {
            self.objTypeStandardSize = value
        }
        if let value = dict["partitionCount"] as? Int64 {
            self.partitionCount = value
        }
        if let value = dict["tableCount"] as? Int64 {
            self.tableCount = value
        }
        if let value = dict["totalFileCount"] as? Int64 {
            self.totalFileCount = value
        }
        if let value = dict["totalFileSizeInBytes"] as? Int64 {
            self.totalFileSizeInBytes = value
        }
        if let value = dict["totalMetaFileCount"] as? Int64 {
            self.totalMetaFileCount = value
        }
        if let value = dict["totalMetaSizeInBytes"] as? Int64 {
            self.totalMetaSizeInBytes = value
        }
    }
}

public class DateSummary : Tea.TeaModel {
    public var date: String?

    public var value: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.date != nil {
            map["date"] = self.date!
        }
        if self.value != nil {
            map["value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["date"] as? String {
            self.date = value
        }
        if let value = dict["value"] as? Int64 {
            self.value = value
        }
    }
}

public class ErrorResponse : Tea.TeaModel {
    public var code: Int32?

    public var message: String?

    public var resourceName: String?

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
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.resourceName != nil {
            map["resourceName"] = self.resourceName!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? Int32 {
            self.code = value
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["resourceName"] as? String {
            self.resourceName = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
    }
}

public class FailurePermission : Tea.TeaModel {
    public var errorCode: String?

    public var errorMessage: String?

    public var permission: Permission?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.permission?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.permission != nil {
            map["permission"] = self.permission?.toMap()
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
        if let value = dict["permission"] as? [String: Any?] {
            var model = Permission()
            model.fromMap(value)
            self.permission = model
        }
    }
}

public class FieldRef : Tea.TeaModel {
    public var index: Int32?

    public var name: String?

    public var type: FullDataType?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.type?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.index != nil {
            map["index"] = self.index!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.type != nil {
            map["type"] = self.type?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["index"] as? Int32 {
            self.index = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["type"] as? [String: Any?] {
            var model = FullDataType()
            model.fromMap(value)
            self.type = model
        }
    }
}

public class FullDataType : Tea.TeaModel {
    public var element: FullDataType?

    public var fields: [DataField]?

    public var key: FullDataType?

    public var type: String?

    public var value: FullDataType?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.element?.validate()
        try self.key?.validate()
        try self.value?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.element != nil {
            map["element"] = self.element?.toMap()
        }
        if self.fields != nil {
            var tmp : [Any] = []
            for k in self.fields! {
                tmp.append(k.toMap())
            }
            map["fields"] = tmp
        }
        if self.key != nil {
            map["key"] = self.key?.toMap()
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.value != nil {
            map["value"] = self.value?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["element"] as? [String: Any?] {
            var model = FullDataType()
            model.fromMap(value)
            self.element = model
        }
        if let value = dict["fields"] as? [Any?] {
            var tmp : [DataField] = []
            for v in value {
                if v != nil {
                    var model = DataField()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.fields = tmp
        }
        if let value = dict["key"] as? [String: Any?] {
            var model = FullDataType()
            model.fromMap(value)
            self.key = model
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["value"] as? [String: Any?] {
            var model = FullDataType()
            model.fromMap(value)
            self.value = model
        }
    }
}

public class FullInstant : Tea.TeaModel {
    public var snapshotId: Int64?

    public var tagName: String?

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
        if self.snapshotId != nil {
            map["snapshotId"] = self.snapshotId!
        }
        if self.tagName != nil {
            map["tagName"] = self.tagName!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["snapshotId"] as? Int64 {
            self.snapshotId = value
        }
        if let value = dict["tagName"] as? String {
            self.tagName = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class FullSchemaChange : Tea.TeaModel {
    public var action: String?

    public var comment: String?

    public var dataType: FullDataType?

    public var fieldNames: [String]?

    public var keepNullability: Bool?

    public var key: String?

    public var move: Move?

    public var newComment: String?

    public var newDataType: FullDataType?

    public var newName: String?

    public var newNullability: Bool?

    public var value: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.dataType?.validate()
        try self.move?.validate()
        try self.newDataType?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.action != nil {
            map["action"] = self.action!
        }
        if self.comment != nil {
            map["comment"] = self.comment!
        }
        if self.dataType != nil {
            map["dataType"] = self.dataType?.toMap()
        }
        if self.fieldNames != nil {
            map["fieldNames"] = self.fieldNames!
        }
        if self.keepNullability != nil {
            map["keepNullability"] = self.keepNullability!
        }
        if self.key != nil {
            map["key"] = self.key!
        }
        if self.move != nil {
            map["move"] = self.move?.toMap()
        }
        if self.newComment != nil {
            map["newComment"] = self.newComment!
        }
        if self.newDataType != nil {
            map["newDataType"] = self.newDataType?.toMap()
        }
        if self.newName != nil {
            map["newName"] = self.newName!
        }
        if self.newNullability != nil {
            map["newNullability"] = self.newNullability!
        }
        if self.value != nil {
            map["value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["dataType"] as? [String: Any?] {
            var model = FullDataType()
            model.fromMap(value)
            self.dataType = model
        }
        if let value = dict["fieldNames"] as? [String] {
            self.fieldNames = value
        }
        if let value = dict["keepNullability"] as? Bool {
            self.keepNullability = value
        }
        if let value = dict["key"] as? String {
            self.key = value
        }
        if let value = dict["move"] as? [String: Any?] {
            var model = Move()
            model.fromMap(value)
            self.move = model
        }
        if let value = dict["newComment"] as? String {
            self.newComment = value
        }
        if let value = dict["newDataType"] as? [String: Any?] {
            var model = FullDataType()
            model.fromMap(value)
            self.newDataType = model
        }
        if let value = dict["newName"] as? String {
            self.newName = value
        }
        if let value = dict["newNullability"] as? Bool {
            self.newNullability = value
        }
        if let value = dict["value"] as? String {
            self.value = value
        }
    }
}

public class Function : Tea.TeaModel {
    public var comment: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var definitions: [String: FunctionDefinition]?

    public var deterministic: Bool?

    public var id: String?

    public var inputParams: [DataField]?

    public var name: String?

    public var options: [String: String]?

    public var owner: String?

    public var returnParams: [DataField]?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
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
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.definitions != nil {
            var tmp : [String: Any] = [:]
            for (k, v) in self.definitions! {
                tmp[k] = v.toMap()
            }
            map["definitions"] = tmp
        }
        if self.deterministic != nil {
            map["deterministic"] = self.deterministic!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.inputParams != nil {
            var tmp : [Any] = []
            for k in self.inputParams! {
                tmp.append(k.toMap())
            }
            map["inputParams"] = tmp
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.returnParams != nil {
            var tmp : [Any] = []
            for k in self.returnParams! {
                tmp.append(k.toMap())
            }
            map["returnParams"] = tmp
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["definitions"] as? [String: Any?] {
            var tmp : [String: FunctionDefinition] = [:]
            for (k, v) in value {
                if v != nil {
                    var model = FunctionDefinition()
                    model.fromMap(v as? [String: Any?])
                    tmp[k] = model
                }
            }
            self.definitions = tmp
        }
        if let value = dict["deterministic"] as? Bool {
            self.deterministic = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["inputParams"] as? [Any?] {
            var tmp : [DataField] = []
            for v in value {
                if v != nil {
                    var model = DataField()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.inputParams = tmp
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["returnParams"] as? [Any?] {
            var tmp : [DataField] = []
            for v in value {
                if v != nil {
                    var model = DataField()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.returnParams = tmp
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class FunctionChange : Tea.TeaModel {
    public var action: String?

    public var comment: String?

    public var definition: FunctionDefinition?

    public var key: String?

    public var name: String?

    public var value: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.definition?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.action != nil {
            map["action"] = self.action!
        }
        if self.comment != nil {
            map["comment"] = self.comment!
        }
        if self.definition != nil {
            map["definition"] = self.definition?.toMap()
        }
        if self.key != nil {
            map["key"] = self.key!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.value != nil {
            map["value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["definition"] as? [String: Any?] {
            var model = FunctionDefinition()
            model.fromMap(value)
            self.definition = model
        }
        if let value = dict["key"] as? String {
            self.key = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["value"] as? String {
            self.value = value
        }
    }
}

public class FunctionDefinition : Tea.TeaModel {
    public var className: String?

    public var definition: String?

    public var fileResources: [FunctionFileResource]?

    public var functionName: String?

    public var language: String?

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
        if self.className != nil {
            map["className"] = self.className!
        }
        if self.definition != nil {
            map["definition"] = self.definition!
        }
        if self.fileResources != nil {
            var tmp : [Any] = []
            for k in self.fileResources! {
                tmp.append(k.toMap())
            }
            map["fileResources"] = tmp
        }
        if self.functionName != nil {
            map["functionName"] = self.functionName!
        }
        if self.language != nil {
            map["language"] = self.language!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["className"] as? String {
            self.className = value
        }
        if let value = dict["definition"] as? String {
            self.definition = value
        }
        if let value = dict["fileResources"] as? [Any?] {
            var tmp : [FunctionFileResource] = []
            for v in value {
                if v != nil {
                    var model = FunctionFileResource()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.fileResources = tmp
        }
        if let value = dict["functionName"] as? String {
            self.functionName = value
        }
        if let value = dict["language"] as? String {
            self.language = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class FunctionFileResource : Tea.TeaModel {
    public var resourceType: String?

    public var uri: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.uri != nil {
            map["uri"] = self.uri!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["uri"] as? String {
            self.uri = value
        }
    }
}

public class IcebergNestedField : Tea.TeaModel {
    public var doc: String?

    public var id: Int64?

    public var name: String?

    public var optional_: Bool?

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
        if self.doc != nil {
            map["doc"] = self.doc!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.optional_ != nil {
            map["optional"] = self.optional_!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["doc"] as? String {
            self.doc = value
        }
        if let value = dict["id"] as? Int64 {
            self.id = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["optional"] as? Bool {
            self.optional_ = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class IcebergPartitionField : Tea.TeaModel {
    public var fieldId: Int64?

    public var name: String?

    public var sourceId: Int64?

    public var transform: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.fieldId != nil {
            map["fieldId"] = self.fieldId!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.sourceId != nil {
            map["sourceId"] = self.sourceId!
        }
        if self.transform != nil {
            map["transform"] = self.transform!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["fieldId"] as? Int64 {
            self.fieldId = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["sourceId"] as? Int64 {
            self.sourceId = value
        }
        if let value = dict["transform"] as? String {
            self.transform = value
        }
    }
}

public class IcebergSnapshot : Tea.TeaModel {
    public var addedRows: Int64?

    public var id: Int64?

    public var idString: String?

    public var operation: String?

    public var parentId: Int64?

    public var parentIdString: String?

    public var schemaId: Int64?

    public var sequenceNumber: Int64?

    public var summary: [String: String]?

    public var timestampMillis: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.addedRows != nil {
            map["addedRows"] = self.addedRows!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.idString != nil {
            map["idString"] = self.idString!
        }
        if self.operation != nil {
            map["operation"] = self.operation!
        }
        if self.parentId != nil {
            map["parentId"] = self.parentId!
        }
        if self.parentIdString != nil {
            map["parentIdString"] = self.parentIdString!
        }
        if self.schemaId != nil {
            map["schemaId"] = self.schemaId!
        }
        if self.sequenceNumber != nil {
            map["sequenceNumber"] = self.sequenceNumber!
        }
        if self.summary != nil {
            map["summary"] = self.summary!
        }
        if self.timestampMillis != nil {
            map["timestampMillis"] = self.timestampMillis!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["addedRows"] as? Int64 {
            self.addedRows = value
        }
        if let value = dict["id"] as? Int64 {
            self.id = value
        }
        if let value = dict["idString"] as? String {
            self.idString = value
        }
        if let value = dict["operation"] as? String {
            self.operation = value
        }
        if let value = dict["parentId"] as? Int64 {
            self.parentId = value
        }
        if let value = dict["parentIdString"] as? String {
            self.parentIdString = value
        }
        if let value = dict["schemaId"] as? Int64 {
            self.schemaId = value
        }
        if let value = dict["sequenceNumber"] as? Int64 {
            self.sequenceNumber = value
        }
        if let value = dict["summary"] as? [String: String] {
            self.summary = value
        }
        if let value = dict["timestampMillis"] as? Int64 {
            self.timestampMillis = value
        }
    }
}

public class IcebergTable : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var icebergTableMetadata: IcebergTableMetadata?

    public var id: String?

    public var name: String?

    public var owner: String?

    public var path: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public var version: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.icebergTableMetadata?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.icebergTableMetadata != nil {
            map["icebergTableMetadata"] = self.icebergTableMetadata?.toMap()
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.path != nil {
            map["path"] = self.path!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["icebergTableMetadata"] as? [String: Any?] {
            var model = IcebergTableMetadata()
            model.fromMap(value)
            self.icebergTableMetadata = model
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["path"] as? String {
            self.path = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
        if let value = dict["version"] as? Int64 {
            self.version = value
        }
    }
}

public class IcebergTableMetadata : Tea.TeaModel {
    public var currentSnapshot: IcebergSnapshot?

    public var fields: [IcebergNestedField]?

    public var identifierFieldIds: [Int32]?

    public var partitionFields: [IcebergPartitionField]?

    public var properties: [String: String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.currentSnapshot?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.currentSnapshot != nil {
            map["currentSnapshot"] = self.currentSnapshot?.toMap()
        }
        if self.fields != nil {
            var tmp : [Any] = []
            for k in self.fields! {
                tmp.append(k.toMap())
            }
            map["fields"] = tmp
        }
        if self.identifierFieldIds != nil {
            map["identifierFieldIds"] = self.identifierFieldIds!
        }
        if self.partitionFields != nil {
            var tmp : [Any] = []
            for k in self.partitionFields! {
                tmp.append(k.toMap())
            }
            map["partitionFields"] = tmp
        }
        if self.properties != nil {
            map["properties"] = self.properties!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["currentSnapshot"] as? [String: Any?] {
            var model = IcebergSnapshot()
            model.fromMap(value)
            self.currentSnapshot = model
        }
        if let value = dict["fields"] as? [Any?] {
            var tmp : [IcebergNestedField] = []
            for v in value {
                if v != nil {
                    var model = IcebergNestedField()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.fields = tmp
        }
        if let value = dict["identifierFieldIds"] as? [Int32] {
            self.identifierFieldIds = value
        }
        if let value = dict["partitionFields"] as? [Any?] {
            var tmp : [IcebergPartitionField] = []
            for v in value {
                if v != nil {
                    var model = IcebergPartitionField()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.partitionFields = tmp
        }
        if let value = dict["properties"] as? [String: String] {
            self.properties = value
        }
    }
}

public class Identifier : Tea.TeaModel {
    public var database: String?

    public var object: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.database != nil {
            map["database"] = self.database!
        }
        if self.object != nil {
            map["object"] = self.object!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["database"] as? String {
            self.database = value
        }
        if let value = dict["object"] as? String {
            self.object = value
        }
    }
}

public class JuiceMeta : Tea.TeaModel {
    public var catalogId: String?

    public var comment: String?

    public var createdAt: Int64?

    public var location: String?

    public var metaAddress: String?

    public var name: String?

    public var status: String?

    public var vpcId: String?

    public var vswitchId: String?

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
        if self.catalogId != nil {
            map["catalogId"] = self.catalogId!
        }
        if self.comment != nil {
            map["comment"] = self.comment!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.location != nil {
            map["location"] = self.location!
        }
        if self.metaAddress != nil {
            map["metaAddress"] = self.metaAddress!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        if self.vswitchId != nil {
            map["vswitchId"] = self.vswitchId!
        }
        if self.zoneId != nil {
            map["zoneId"] = self.zoneId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["location"] as? String {
            self.location = value
        }
        if let value = dict["metaAddress"] as? String {
            self.metaAddress = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
        if let value = dict["vswitchId"] as? String {
            self.vswitchId = value
        }
        if let value = dict["zoneId"] as? String {
            self.zoneId = value
        }
    }
}

public class LanceTableTask : Tea.TeaModel {
    public var branch: String?

    public var catalogId: String?

    public var compactEnabled: Bool?

    public var config: [String: String]?

    public var configVersion: Int64?

    public var deploymentId: String?

    public var due: Bool?

    public var indexEnabled: Bool?

    public var intervalSeconds: Int32?

    public var namespaceName: String?

    public var nextRunAt: Int64?

    public var status: String?

    public var tableName: String?

    public var tableUri: String?

    public var updatedAt: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.branch != nil {
            map["branch"] = self.branch!
        }
        if self.catalogId != nil {
            map["catalogId"] = self.catalogId!
        }
        if self.compactEnabled != nil {
            map["compactEnabled"] = self.compactEnabled!
        }
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.configVersion != nil {
            map["configVersion"] = self.configVersion!
        }
        if self.deploymentId != nil {
            map["deploymentId"] = self.deploymentId!
        }
        if self.due != nil {
            map["due"] = self.due!
        }
        if self.indexEnabled != nil {
            map["indexEnabled"] = self.indexEnabled!
        }
        if self.intervalSeconds != nil {
            map["intervalSeconds"] = self.intervalSeconds!
        }
        if self.namespaceName != nil {
            map["namespaceName"] = self.namespaceName!
        }
        if self.nextRunAt != nil {
            map["nextRunAt"] = self.nextRunAt!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tableName != nil {
            map["tableName"] = self.tableName!
        }
        if self.tableUri != nil {
            map["tableUri"] = self.tableUri!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["branch"] as? String {
            self.branch = value
        }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["compactEnabled"] as? Bool {
            self.compactEnabled = value
        }
        if let value = dict["config"] as? [String: String] {
            self.config = value
        }
        if let value = dict["configVersion"] as? Int64 {
            self.configVersion = value
        }
        if let value = dict["deploymentId"] as? String {
            self.deploymentId = value
        }
        if let value = dict["due"] as? Bool {
            self.due = value
        }
        if let value = dict["indexEnabled"] as? Bool {
            self.indexEnabled = value
        }
        if let value = dict["intervalSeconds"] as? Int32 {
            self.intervalSeconds = value
        }
        if let value = dict["namespaceName"] as? String {
            self.namespaceName = value
        }
        if let value = dict["nextRunAt"] as? Int64 {
            self.nextRunAt = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tableName"] as? String {
            self.tableName = value
        }
        if let value = dict["tableUri"] as? String {
            self.tableUri = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class MoMValues : Tea.TeaModel {
    public var currentValue: Int64?

    public var lastDayValue: Int64?

    public var lastMonthValue: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.currentValue != nil {
            map["currentValue"] = self.currentValue!
        }
        if self.lastDayValue != nil {
            map["lastDayValue"] = self.lastDayValue!
        }
        if self.lastMonthValue != nil {
            map["lastMonthValue"] = self.lastMonthValue!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["currentValue"] as? Int64 {
            self.currentValue = value
        }
        if let value = dict["lastDayValue"] as? Int64 {
            self.lastDayValue = value
        }
        if let value = dict["lastMonthValue"] as? Int64 {
            self.lastMonthValue = value
        }
    }
}

public class Move : Tea.TeaModel {
    public var fieldName: String?

    public var referenceFieldName: String?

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
        if self.fieldName != nil {
            map["fieldName"] = self.fieldName!
        }
        if self.referenceFieldName != nil {
            map["referenceFieldName"] = self.referenceFieldName!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["fieldName"] as? String {
            self.fieldName = value
        }
        if let value = dict["referenceFieldName"] as? String {
            self.referenceFieldName = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class Namespace : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var id: String?

    public var location: String?

    public var name: String?

    public var options: [String: String]?

    public var owner: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.location != nil {
            map["location"] = self.location!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["location"] as? String {
            self.location = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class Partition : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var done: Bool?

    public var fileCount: Int64?

    public var fileSizeInBytes: Int64?

    public var lastFileCreationTime: Int64?

    public var options: [String: String]?

    public var recordCount: Int64?

    public var spec: [String: Any]?

    public var storageAction: String?

    public var storageActionParams: [String: String]?

    public var storageActionTimestamp: Int64?

    public var storageClass: String?

    public var storageRefreshStatus: String?

    public var totalBuckets: Int32?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.done != nil {
            map["done"] = self.done!
        }
        if self.fileCount != nil {
            map["fileCount"] = self.fileCount!
        }
        if self.fileSizeInBytes != nil {
            map["fileSizeInBytes"] = self.fileSizeInBytes!
        }
        if self.lastFileCreationTime != nil {
            map["lastFileCreationTime"] = self.lastFileCreationTime!
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.recordCount != nil {
            map["recordCount"] = self.recordCount!
        }
        if self.spec != nil {
            map["spec"] = self.spec!
        }
        if self.storageAction != nil {
            map["storageAction"] = self.storageAction!
        }
        if self.storageActionParams != nil {
            map["storageActionParams"] = self.storageActionParams!
        }
        if self.storageActionTimestamp != nil {
            map["storageActionTimestamp"] = self.storageActionTimestamp!
        }
        if self.storageClass != nil {
            map["storageClass"] = self.storageClass!
        }
        if self.storageRefreshStatus != nil {
            map["storageRefreshStatus"] = self.storageRefreshStatus!
        }
        if self.totalBuckets != nil {
            map["totalBuckets"] = self.totalBuckets!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["done"] as? Bool {
            self.done = value
        }
        if let value = dict["fileCount"] as? Int64 {
            self.fileCount = value
        }
        if let value = dict["fileSizeInBytes"] as? Int64 {
            self.fileSizeInBytes = value
        }
        if let value = dict["lastFileCreationTime"] as? Int64 {
            self.lastFileCreationTime = value
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["recordCount"] as? Int64 {
            self.recordCount = value
        }
        if let value = dict["spec"] as? [String: Any] {
            self.spec = value
        }
        if let value = dict["storageAction"] as? String {
            self.storageAction = value
        }
        if let value = dict["storageActionParams"] as? [String: String] {
            self.storageActionParams = value
        }
        if let value = dict["storageActionTimestamp"] as? Int64 {
            self.storageActionTimestamp = value
        }
        if let value = dict["storageClass"] as? String {
            self.storageClass = value
        }
        if let value = dict["storageRefreshStatus"] as? String {
            self.storageRefreshStatus = value
        }
        if let value = dict["totalBuckets"] as? Int32 {
            self.totalBuckets = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class PartitionSummaries : Tea.TeaModel {
    public var nextPageToken: String?

    public var partitions: [PartitionSummary]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.partitions != nil {
            var tmp : [Any] = []
            for k in self.partitions! {
                tmp.append(k.toMap())
            }
            map["partitions"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["partitions"] as? [Any?] {
            var tmp : [PartitionSummary] = []
            for v in value {
                if v != nil {
                    var model = PartitionSummary()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.partitions = tmp
        }
    }
}

public class PartitionSummary : Tea.TeaModel {
    public var createdAt: Int64?

    public var databaseName: String?

    public var lastAccessTime: Int64?

    public var lastRequester: String?

    public var partitionName: String?

    public var storageActionParams: [String: String]?

    public var storageActionTimestamp: Int64?

    public var storageClass: String?

    public var tableName: String?

    public var topRequester: String?

    public var totalFileAccessNum: Int64?

    public var totalFileAccessNum30d: Int64?

    public var totalFileAccessNum7d: Int64?

    public var totalFileCount: Int64?

    public var totalFileSizeInBytes: Int64?

    public var updatedAt: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.lastAccessTime != nil {
            map["lastAccessTime"] = self.lastAccessTime!
        }
        if self.lastRequester != nil {
            map["lastRequester"] = self.lastRequester!
        }
        if self.partitionName != nil {
            map["partitionName"] = self.partitionName!
        }
        if self.storageActionParams != nil {
            map["storageActionParams"] = self.storageActionParams!
        }
        if self.storageActionTimestamp != nil {
            map["storageActionTimestamp"] = self.storageActionTimestamp!
        }
        if self.storageClass != nil {
            map["storageClass"] = self.storageClass!
        }
        if self.tableName != nil {
            map["tableName"] = self.tableName!
        }
        if self.topRequester != nil {
            map["topRequester"] = self.topRequester!
        }
        if self.totalFileAccessNum != nil {
            map["totalFileAccessNum"] = self.totalFileAccessNum!
        }
        if self.totalFileAccessNum30d != nil {
            map["totalFileAccessNum30d"] = self.totalFileAccessNum30d!
        }
        if self.totalFileAccessNum7d != nil {
            map["totalFileAccessNum7d"] = self.totalFileAccessNum7d!
        }
        if self.totalFileCount != nil {
            map["totalFileCount"] = self.totalFileCount!
        }
        if self.totalFileSizeInBytes != nil {
            map["totalFileSizeInBytes"] = self.totalFileSizeInBytes!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["lastAccessTime"] as? Int64 {
            self.lastAccessTime = value
        }
        if let value = dict["lastRequester"] as? String {
            self.lastRequester = value
        }
        if let value = dict["partitionName"] as? String {
            self.partitionName = value
        }
        if let value = dict["storageActionParams"] as? [String: String] {
            self.storageActionParams = value
        }
        if let value = dict["storageActionTimestamp"] as? Int64 {
            self.storageActionTimestamp = value
        }
        if let value = dict["storageClass"] as? String {
            self.storageClass = value
        }
        if let value = dict["tableName"] as? String {
            self.tableName = value
        }
        if let value = dict["topRequester"] as? String {
            self.topRequester = value
        }
        if let value = dict["totalFileAccessNum"] as? Int64 {
            self.totalFileAccessNum = value
        }
        if let value = dict["totalFileAccessNum30d"] as? Int64 {
            self.totalFileAccessNum30d = value
        }
        if let value = dict["totalFileAccessNum7d"] as? Int64 {
            self.totalFileAccessNum7d = value
        }
        if let value = dict["totalFileCount"] as? Int64 {
            self.totalFileCount = value
        }
        if let value = dict["totalFileSizeInBytes"] as? Int64 {
            self.totalFileSizeInBytes = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class Permission : Tea.TeaModel {
    public class Columns : Tea.TeaModel {
        public var columnNames: [String]?

        public var excludedColumnNames: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.columnNames != nil {
                map["columnNames"] = self.columnNames!
            }
            if self.excludedColumnNames != nil {
                map["excludedColumnNames"] = self.excludedColumnNames!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["columnNames"] as? [String] {
                self.columnNames = value
            }
            if let value = dict["excludedColumnNames"] as? [String] {
                self.excludedColumnNames = value
            }
        }
    }
    public var access: String?

    public var columnMasking: [String: ColumnMask]?

    public var columns: Permission.Columns?

    public var database: String?

    public var expireTime: String?

    public var function: String?

    public var principal: String?

    public var resourceType: String?

    public var rowFilter: RowFilter?

    public var table: String?

    public var view: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.columns?.validate()
        try self.rowFilter?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.access != nil {
            map["access"] = self.access!
        }
        if self.columnMasking != nil {
            var tmp : [String: Any] = [:]
            for (k, v) in self.columnMasking! {
                tmp[k] = v.toMap()
            }
            map["columnMasking"] = tmp
        }
        if self.columns != nil {
            map["columns"] = self.columns?.toMap()
        }
        if self.database != nil {
            map["database"] = self.database!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.function != nil {
            map["function"] = self.function!
        }
        if self.principal != nil {
            map["principal"] = self.principal!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.rowFilter != nil {
            map["rowFilter"] = self.rowFilter?.toMap()
        }
        if self.table != nil {
            map["table"] = self.table!
        }
        if self.view != nil {
            map["view"] = self.view!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["access"] as? String {
            self.access = value
        }
        if let value = dict["columnMasking"] as? [String: Any?] {
            var tmp : [String: ColumnMask] = [:]
            for (k, v) in value {
                if v != nil {
                    var model = ColumnMask()
                    model.fromMap(v as? [String: Any?])
                    tmp[k] = model
                }
            }
            self.columnMasking = tmp
        }
        if let value = dict["columns"] as? [String: Any?] {
            var model = Permission.Columns()
            model.fromMap(value)
            self.columns = model
        }
        if let value = dict["database"] as? String {
            self.database = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["function"] as? String {
            self.function = value
        }
        if let value = dict["principal"] as? String {
            self.principal = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["rowFilter"] as? [String: Any?] {
            var model = RowFilter()
            model.fromMap(value)
            self.rowFilter = model
        }
        if let value = dict["table"] as? String {
            self.table = value
        }
        if let value = dict["view"] as? String {
            self.view = value
        }
    }
}

public class Predicate : Tea.TeaModel {
    public var children: [Predicate]?

    public var function: String?

    public var kind: String?

    public var literals: [Any]?

    public var transform: Transform?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.transform?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.children != nil {
            var tmp : [Any] = []
            for k in self.children! {
                tmp.append(k.toMap())
            }
            map["children"] = tmp
        }
        if self.function != nil {
            map["function"] = self.function!
        }
        if self.kind != nil {
            map["kind"] = self.kind!
        }
        if self.literals != nil {
            map["literals"] = self.literals!
        }
        if self.transform != nil {
            map["transform"] = self.transform?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["children"] as? [Any?] {
            var tmp : [Predicate] = []
            for v in value {
                if v != nil {
                    var model = Predicate()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.children = tmp
        }
        if let value = dict["function"] as? String {
            self.function = value
        }
        if let value = dict["kind"] as? String {
            self.kind = value
        }
        if let value = dict["literals"] as? [Any] {
            self.literals = value
        }
        if let value = dict["transform"] as? [String: Any?] {
            var model = Transform()
            model.fromMap(value)
            self.transform = model
        }
    }
}

public class PrepayResource : Tea.TeaModel {
    public var catalogId: String?

    public var catalogName: String?

    public var cu: Int32?

    public var expireTime: Int64?

    public var gmtCreate: Int64?

    public var instanceId: String?

    public var instanceStatus: String?

    public override init() {
        super.init()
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
        if self.catalogName != nil {
            map["catalogName"] = self.catalogName!
        }
        if self.cu != nil {
            map["cu"] = self.cu!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.gmtCreate != nil {
            map["gmtCreate"] = self.gmtCreate!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.instanceStatus != nil {
            map["instanceStatus"] = self.instanceStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["catalogName"] as? String {
            self.catalogName = value
        }
        if let value = dict["cu"] as? Int32 {
            self.cu = value
        }
        if let value = dict["expireTime"] as? Int64 {
            self.expireTime = value
        }
        if let value = dict["gmtCreate"] as? Int64 {
            self.gmtCreate = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["instanceStatus"] as? String {
            self.instanceStatus = value
        }
    }
}

public class ReceivedShare : Tea.TeaModel {
    public var catalogName: String?

    public var comment: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var enableWrite: Bool?

    public var owner: String?

    public var providerTenantId: Int64?

    public var shareId: String?

    public var shareName: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.catalogName != nil {
            map["catalogName"] = self.catalogName!
        }
        if self.comment != nil {
            map["comment"] = self.comment!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.enableWrite != nil {
            map["enableWrite"] = self.enableWrite!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.providerTenantId != nil {
            map["providerTenantId"] = self.providerTenantId!
        }
        if self.shareId != nil {
            map["shareId"] = self.shareId!
        }
        if self.shareName != nil {
            map["shareName"] = self.shareName!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogName"] as? String {
            self.catalogName = value
        }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["enableWrite"] as? Bool {
            self.enableWrite = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["providerTenantId"] as? Int64 {
            self.providerTenantId = value
        }
        if let value = dict["shareId"] as? String {
            self.shareId = value
        }
        if let value = dict["shareName"] as? String {
            self.shareName = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class Receiver : Tea.TeaModel {
    public var comment: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var receiverName: String?

    public var receiverTenantId: Int64?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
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
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.receiverName != nil {
            map["receiverName"] = self.receiverName!
        }
        if self.receiverTenantId != nil {
            map["receiverTenantId"] = self.receiverTenantId!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["receiverName"] as? String {
            self.receiverName = value
        }
        if let value = dict["receiverTenantId"] as? Int64 {
            self.receiverTenantId = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class ResourceTag : Tea.TeaModel {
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

public class Role : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var description_: String?

    public var displayName: String?

    public var isPredefined: String?

    public var roleName: String?

    public var rolePrincipal: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public var users: [User]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.isPredefined != nil {
            map["isPredefined"] = self.isPredefined!
        }
        if self.roleName != nil {
            map["roleName"] = self.roleName!
        }
        if self.rolePrincipal != nil {
            map["rolePrincipal"] = self.rolePrincipal!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        if self.users != nil {
            var tmp : [Any] = []
            for k in self.users! {
                tmp.append(k.toMap())
            }
            map["users"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["isPredefined"] as? String {
            self.isPredefined = value
        }
        if let value = dict["roleName"] as? String {
            self.roleName = value
        }
        if let value = dict["rolePrincipal"] as? String {
            self.rolePrincipal = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
        if let value = dict["users"] as? [Any?] {
            var tmp : [User] = []
            for v in value {
                if v != nil {
                    var model = User()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.users = tmp
        }
    }
}

public class RowFilter : Tea.TeaModel {
    public var expression: String?

    public var predicate: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expression != nil {
            map["expression"] = self.expression!
        }
        if self.predicate != nil {
            map["predicate"] = self.predicate!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["expression"] as? String {
            self.expression = value
        }
        if let value = dict["predicate"] as? String {
            self.predicate = value
        }
    }
}

public class SavedQuery : Tea.TeaModel {
    public var categoryId: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var defaultCatalog: String?

    public var defaultDatabase: String?

    public var id: String?

    public var name: String?

    public var resource: SavedQueryResource?

    public var sql: String?

    public var type: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public var version: Int64?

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
        if self.categoryId != nil {
            map["categoryId"] = self.categoryId!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.defaultCatalog != nil {
            map["defaultCatalog"] = self.defaultCatalog!
        }
        if self.defaultDatabase != nil {
            map["defaultDatabase"] = self.defaultDatabase!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.resource != nil {
            map["resource"] = self.resource?.toMap()
        }
        if self.sql != nil {
            map["sql"] = self.sql!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["categoryId"] as? String {
            self.categoryId = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["defaultCatalog"] as? String {
            self.defaultCatalog = value
        }
        if let value = dict["defaultDatabase"] as? String {
            self.defaultDatabase = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["resource"] as? [String: Any?] {
            var model = SavedQueryResource()
            model.fromMap(value)
            self.resource = model
        }
        if let value = dict["sql"] as? String {
            self.sql = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
        if let value = dict["version"] as? Int64 {
            self.version = value
        }
    }
}

public class SavedQueryResource : Tea.TeaModel {
    public var provider: String?

    public var spec: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.provider != nil {
            map["provider"] = self.provider!
        }
        if self.spec != nil {
            map["spec"] = self.spec!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["provider"] as? String {
            self.provider = value
        }
        if let value = dict["spec"] as? String {
            self.spec = value
        }
    }
}

public class SavedQuerySummary : Tea.TeaModel {
    public var categoryId: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var defaultCatalog: String?

    public var defaultDatabase: String?

    public var id: String?

    public var name: String?

    public var resource: SavedQueryResource?

    public var type: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public var version: Int64?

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
        if self.categoryId != nil {
            map["categoryId"] = self.categoryId!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.defaultCatalog != nil {
            map["defaultCatalog"] = self.defaultCatalog!
        }
        if self.defaultDatabase != nil {
            map["defaultDatabase"] = self.defaultDatabase!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.resource != nil {
            map["resource"] = self.resource?.toMap()
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["categoryId"] as? String {
            self.categoryId = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["defaultCatalog"] as? String {
            self.defaultCatalog = value
        }
        if let value = dict["defaultDatabase"] as? String {
            self.defaultDatabase = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["resource"] as? [String: Any?] {
            var model = SavedQueryResource()
            model.fromMap(value)
            self.resource = model
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
        if let value = dict["version"] as? Int64 {
            self.version = value
        }
    }
}

public class Schema : Tea.TeaModel {
    public var comment: String?

    public var fields: [DataField]?

    public var options: [String: String]?

    public var partitionKeys: [String]?

    public var primaryKeys: [String]?

    public override init() {
        super.init()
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
        if self.fields != nil {
            var tmp : [Any] = []
            for k in self.fields! {
                tmp.append(k.toMap())
            }
            map["fields"] = tmp
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.partitionKeys != nil {
            map["partitionKeys"] = self.partitionKeys!
        }
        if self.primaryKeys != nil {
            map["primaryKeys"] = self.primaryKeys!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["fields"] as? [Any?] {
            var tmp : [DataField] = []
            for v in value {
                if v != nil {
                    var model = DataField()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.fields = tmp
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["partitionKeys"] as? [String] {
            self.partitionKeys = value
        }
        if let value = dict["primaryKeys"] as? [String] {
            self.primaryKeys = value
        }
    }
}

public class Share : Tea.TeaModel {
    public var comment: String?

    public var createdAt: Int64?

    public var createdBy: String?

    public var enableWrite: Bool?

    public var owner: String?

    public var providerTenantId: Int64?

    public var shareId: String?

    public var shareName: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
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
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.enableWrite != nil {
            map["enableWrite"] = self.enableWrite!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.providerTenantId != nil {
            map["providerTenantId"] = self.providerTenantId!
        }
        if self.shareId != nil {
            map["shareId"] = self.shareId!
        }
        if self.shareName != nil {
            map["shareName"] = self.shareName!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["enableWrite"] as? Bool {
            self.enableWrite = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["providerTenantId"] as? Int64 {
            self.providerTenantId = value
        }
        if let value = dict["shareId"] as? String {
            self.shareId = value
        }
        if let value = dict["shareName"] as? String {
            self.shareName = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class ShareOptions : Tea.TeaModel {
    public var catalogSizeLimit: Int32?

    public var receiverSizeLimit: Int32?

    public var shareResourceSizeLimit: Int32?

    public var shareSizeLimit: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.catalogSizeLimit != nil {
            map["catalogSizeLimit"] = self.catalogSizeLimit!
        }
        if self.receiverSizeLimit != nil {
            map["receiverSizeLimit"] = self.receiverSizeLimit!
        }
        if self.shareResourceSizeLimit != nil {
            map["shareResourceSizeLimit"] = self.shareResourceSizeLimit!
        }
        if self.shareSizeLimit != nil {
            map["shareSizeLimit"] = self.shareSizeLimit!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogSizeLimit"] as? Int32 {
            self.catalogSizeLimit = value
        }
        if let value = dict["receiverSizeLimit"] as? Int32 {
            self.receiverSizeLimit = value
        }
        if let value = dict["shareResourceSizeLimit"] as? Int32 {
            self.shareResourceSizeLimit = value
        }
        if let value = dict["shareSizeLimit"] as? Int32 {
            self.shareSizeLimit = value
        }
    }
}

public class ShareResource : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var databaseName: String?

    public var shareType: String?

    public var tableName: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.shareType != nil {
            map["shareType"] = self.shareType!
        }
        if self.tableName != nil {
            map["tableName"] = self.tableName!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["shareType"] as? String {
            self.shareType = value
        }
        if let value = dict["tableName"] as? String {
            self.tableName = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class Snapshot : Tea.TeaModel {
    public var baseManifestList: String?

    public var changelogManifestList: String?

    public var changelogRecordCount: Int64?

    public var commitIdentifier: Int64?

    public var commitKind: String?

    public var commitUser: String?

    public var deltaManifestList: String?

    public var deltaRecordCount: Int64?

    public var id: Int64?

    public var idString: String?

    public var indexManifest: String?

    public var logOffsets: [String: Int64]?

    public var parentIdString: String?

    public var schemaId: Int64?

    public var sequenceNumber: Int64?

    public var statistics: String?

    public var summary: [String: String]?

    public var timeMillis: Int64?

    public var totalRecordCount: Int64?

    public var version: Int32?

    public var watermark: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.baseManifestList != nil {
            map["baseManifestList"] = self.baseManifestList!
        }
        if self.changelogManifestList != nil {
            map["changelogManifestList"] = self.changelogManifestList!
        }
        if self.changelogRecordCount != nil {
            map["changelogRecordCount"] = self.changelogRecordCount!
        }
        if self.commitIdentifier != nil {
            map["commitIdentifier"] = self.commitIdentifier!
        }
        if self.commitKind != nil {
            map["commitKind"] = self.commitKind!
        }
        if self.commitUser != nil {
            map["commitUser"] = self.commitUser!
        }
        if self.deltaManifestList != nil {
            map["deltaManifestList"] = self.deltaManifestList!
        }
        if self.deltaRecordCount != nil {
            map["deltaRecordCount"] = self.deltaRecordCount!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.idString != nil {
            map["idString"] = self.idString!
        }
        if self.indexManifest != nil {
            map["indexManifest"] = self.indexManifest!
        }
        if self.logOffsets != nil {
            map["logOffsets"] = self.logOffsets!
        }
        if self.parentIdString != nil {
            map["parentIdString"] = self.parentIdString!
        }
        if self.schemaId != nil {
            map["schemaId"] = self.schemaId!
        }
        if self.sequenceNumber != nil {
            map["sequenceNumber"] = self.sequenceNumber!
        }
        if self.statistics != nil {
            map["statistics"] = self.statistics!
        }
        if self.summary != nil {
            map["summary"] = self.summary!
        }
        if self.timeMillis != nil {
            map["timeMillis"] = self.timeMillis!
        }
        if self.totalRecordCount != nil {
            map["totalRecordCount"] = self.totalRecordCount!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        if self.watermark != nil {
            map["watermark"] = self.watermark!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["baseManifestList"] as? String {
            self.baseManifestList = value
        }
        if let value = dict["changelogManifestList"] as? String {
            self.changelogManifestList = value
        }
        if let value = dict["changelogRecordCount"] as? Int64 {
            self.changelogRecordCount = value
        }
        if let value = dict["commitIdentifier"] as? Int64 {
            self.commitIdentifier = value
        }
        if let value = dict["commitKind"] as? String {
            self.commitKind = value
        }
        if let value = dict["commitUser"] as? String {
            self.commitUser = value
        }
        if let value = dict["deltaManifestList"] as? String {
            self.deltaManifestList = value
        }
        if let value = dict["deltaRecordCount"] as? Int64 {
            self.deltaRecordCount = value
        }
        if let value = dict["id"] as? Int64 {
            self.id = value
        }
        if let value = dict["idString"] as? String {
            self.idString = value
        }
        if let value = dict["indexManifest"] as? String {
            self.indexManifest = value
        }
        if let value = dict["logOffsets"] as? [String: Int64] {
            self.logOffsets = value
        }
        if let value = dict["parentIdString"] as? String {
            self.parentIdString = value
        }
        if let value = dict["schemaId"] as? Int64 {
            self.schemaId = value
        }
        if let value = dict["sequenceNumber"] as? Int64 {
            self.sequenceNumber = value
        }
        if let value = dict["statistics"] as? String {
            self.statistics = value
        }
        if let value = dict["summary"] as? [String: String] {
            self.summary = value
        }
        if let value = dict["timeMillis"] as? Int64 {
            self.timeMillis = value
        }
        if let value = dict["totalRecordCount"] as? Int64 {
            self.totalRecordCount = value
        }
        if let value = dict["version"] as? Int32 {
            self.version = value
        }
        if let value = dict["watermark"] as? Int64 {
            self.watermark = value
        }
    }
}

public class StatementResult : Tea.TeaModel {
    public class Schema : Tea.TeaModel {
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
            if self.name != nil {
                map["name"] = self.name!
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
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var downloadUrl: String?

    public var error: String?

    public var errorCode: String?

    public var executionTime: Int64?

    public var index: Int32?

    public var rowCount: Int32?

    public var schema: [StatementResult.Schema]?

    public var sql: String?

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
        if self.downloadUrl != nil {
            map["downloadUrl"] = self.downloadUrl!
        }
        if self.error != nil {
            map["error"] = self.error!
        }
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
        }
        if self.executionTime != nil {
            map["executionTime"] = self.executionTime!
        }
        if self.index != nil {
            map["index"] = self.index!
        }
        if self.rowCount != nil {
            map["rowCount"] = self.rowCount!
        }
        if self.schema != nil {
            var tmp : [Any] = []
            for k in self.schema! {
                tmp.append(k.toMap())
            }
            map["schema"] = tmp
        }
        if self.sql != nil {
            map["sql"] = self.sql!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["downloadUrl"] as? String {
            self.downloadUrl = value
        }
        if let value = dict["error"] as? String {
            self.error = value
        }
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["executionTime"] as? Int64 {
            self.executionTime = value
        }
        if let value = dict["index"] as? Int32 {
            self.index = value
        }
        if let value = dict["rowCount"] as? Int32 {
            self.rowCount = value
        }
        if let value = dict["schema"] as? [Any?] {
            var tmp : [StatementResult.Schema] = []
            for v in value {
                if v != nil {
                    var model = StatementResult.Schema()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.schema = tmp
        }
        if let value = dict["sql"] as? String {
            self.sql = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class Table : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var icebergTableMetadata: IcebergTableMetadata?

    public var id: String?

    public var isExternal: Bool?

    public var name: String?

    public var owner: String?

    public var path: String?

    public var schema: Schema?

    public var schemaId: Int64?

    public var status: String?

    public var storageAction: String?

    public var storageActionParams: [String: String]?

    public var storageActionTimestamp: Int64?

    public var storageClass: String?

    public var storageRefreshStatus: String?

    public var type: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.icebergTableMetadata?.validate()
        try self.schema?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.icebergTableMetadata != nil {
            map["icebergTableMetadata"] = self.icebergTableMetadata?.toMap()
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.isExternal != nil {
            map["isExternal"] = self.isExternal!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.path != nil {
            map["path"] = self.path!
        }
        if self.schema != nil {
            map["schema"] = self.schema?.toMap()
        }
        if self.schemaId != nil {
            map["schemaId"] = self.schemaId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.storageAction != nil {
            map["storageAction"] = self.storageAction!
        }
        if self.storageActionParams != nil {
            map["storageActionParams"] = self.storageActionParams!
        }
        if self.storageActionTimestamp != nil {
            map["storageActionTimestamp"] = self.storageActionTimestamp!
        }
        if self.storageClass != nil {
            map["storageClass"] = self.storageClass!
        }
        if self.storageRefreshStatus != nil {
            map["storageRefreshStatus"] = self.storageRefreshStatus!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["icebergTableMetadata"] as? [String: Any?] {
            var model = IcebergTableMetadata()
            model.fromMap(value)
            self.icebergTableMetadata = model
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["isExternal"] as? Bool {
            self.isExternal = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["path"] as? String {
            self.path = value
        }
        if let value = dict["schema"] as? [String: Any?] {
            var model = Schema()
            model.fromMap(value)
            self.schema = model
        }
        if let value = dict["schemaId"] as? Int64 {
            self.schemaId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["storageAction"] as? String {
            self.storageAction = value
        }
        if let value = dict["storageActionParams"] as? [String: String] {
            self.storageActionParams = value
        }
        if let value = dict["storageActionTimestamp"] as? Int64 {
            self.storageActionTimestamp = value
        }
        if let value = dict["storageClass"] as? String {
            self.storageClass = value
        }
        if let value = dict["storageRefreshStatus"] as? String {
            self.storageRefreshStatus = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class TableCompaction : Tea.TeaModel {
    public var catalogId: String?

    public var cuUsage: Double?

    public var lastCompactedFileTime: Int64?

    public var latencyFileEarliestTime: Int64?

    public var maxLevel0FileCount: String?

    public var tableId: String?

    public override init() {
        super.init()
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
        if self.cuUsage != nil {
            map["cuUsage"] = self.cuUsage!
        }
        if self.lastCompactedFileTime != nil {
            map["lastCompactedFileTime"] = self.lastCompactedFileTime!
        }
        if self.latencyFileEarliestTime != nil {
            map["latencyFileEarliestTime"] = self.latencyFileEarliestTime!
        }
        if self.maxLevel0FileCount != nil {
            map["maxLevel0FileCount"] = self.maxLevel0FileCount!
        }
        if self.tableId != nil {
            map["tableId"] = self.tableId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["cuUsage"] as? Double {
            self.cuUsage = value
        }
        if let value = dict["lastCompactedFileTime"] as? Int64 {
            self.lastCompactedFileTime = value
        }
        if let value = dict["latencyFileEarliestTime"] as? Int64 {
            self.latencyFileEarliestTime = value
        }
        if let value = dict["maxLevel0FileCount"] as? String {
            self.maxLevel0FileCount = value
        }
        if let value = dict["tableId"] as? String {
            self.tableId = value
        }
    }
}

public class TableCompactionHistory : Tea.TeaModel {
    public var afterFilesCount: Int64?

    public var afterFilesSize: Int64?

    public var beforeFilesCount: Int64?

    public var beforeFilesLastCreationTime: Int64?

    public var beforeFilesSize: Int64?

    public var catalogId: String?

    public var commitTime: Int64?

    public var snapshotId: Int64?

    public var tableId: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.afterFilesCount != nil {
            map["afterFilesCount"] = self.afterFilesCount!
        }
        if self.afterFilesSize != nil {
            map["afterFilesSize"] = self.afterFilesSize!
        }
        if self.beforeFilesCount != nil {
            map["beforeFilesCount"] = self.beforeFilesCount!
        }
        if self.beforeFilesLastCreationTime != nil {
            map["beforeFilesLastCreationTime"] = self.beforeFilesLastCreationTime!
        }
        if self.beforeFilesSize != nil {
            map["beforeFilesSize"] = self.beforeFilesSize!
        }
        if self.catalogId != nil {
            map["catalogId"] = self.catalogId!
        }
        if self.commitTime != nil {
            map["commitTime"] = self.commitTime!
        }
        if self.snapshotId != nil {
            map["snapshotId"] = self.snapshotId!
        }
        if self.tableId != nil {
            map["tableId"] = self.tableId!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["afterFilesCount"] as? Int64 {
            self.afterFilesCount = value
        }
        if let value = dict["afterFilesSize"] as? Int64 {
            self.afterFilesSize = value
        }
        if let value = dict["beforeFilesCount"] as? Int64 {
            self.beforeFilesCount = value
        }
        if let value = dict["beforeFilesLastCreationTime"] as? Int64 {
            self.beforeFilesLastCreationTime = value
        }
        if let value = dict["beforeFilesSize"] as? Int64 {
            self.beforeFilesSize = value
        }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["commitTime"] as? Int64 {
            self.commitTime = value
        }
        if let value = dict["snapshotId"] as? Int64 {
            self.snapshotId = value
        }
        if let value = dict["tableId"] as? String {
            self.tableId = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class TableConsumer : Tea.TeaModel {
    public var consumerId: String?

    public var lastModifiedTime: Int64?

    public var nextSnapshot: Int64?

    public override init() {
        super.init()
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
        if self.lastModifiedTime != nil {
            map["lastModifiedTime"] = self.lastModifiedTime!
        }
        if self.nextSnapshot != nil {
            map["nextSnapshot"] = self.nextSnapshot!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["consumerId"] as? String {
            self.consumerId = value
        }
        if let value = dict["lastModifiedTime"] as? Int64 {
            self.lastModifiedTime = value
        }
        if let value = dict["nextSnapshot"] as? Int64 {
            self.nextSnapshot = value
        }
    }
}

public class TableSnapshot : Tea.TeaModel {
    public var fileCount: Int64?

    public var fileSizeInBytes: Int64?

    public var lastFileCreationTime: Int64?

    public var partitionCount: Int64?

    public var recordCount: Int64?

    public var snapshot: Snapshot?

    public var totalBuckets: Int32?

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
        if self.fileCount != nil {
            map["fileCount"] = self.fileCount!
        }
        if self.fileSizeInBytes != nil {
            map["fileSizeInBytes"] = self.fileSizeInBytes!
        }
        if self.lastFileCreationTime != nil {
            map["lastFileCreationTime"] = self.lastFileCreationTime!
        }
        if self.partitionCount != nil {
            map["partitionCount"] = self.partitionCount!
        }
        if self.recordCount != nil {
            map["recordCount"] = self.recordCount!
        }
        if self.snapshot != nil {
            map["snapshot"] = self.snapshot?.toMap()
        }
        if self.totalBuckets != nil {
            map["totalBuckets"] = self.totalBuckets!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["fileCount"] as? Int64 {
            self.fileCount = value
        }
        if let value = dict["fileSizeInBytes"] as? Int64 {
            self.fileSizeInBytes = value
        }
        if let value = dict["lastFileCreationTime"] as? Int64 {
            self.lastFileCreationTime = value
        }
        if let value = dict["partitionCount"] as? Int64 {
            self.partitionCount = value
        }
        if let value = dict["recordCount"] as? Int64 {
            self.recordCount = value
        }
        if let value = dict["snapshot"] as? [String: Any?] {
            var model = Snapshot()
            model.fromMap(value)
            self.snapshot = model
        }
        if let value = dict["totalBuckets"] as? Int32 {
            self.totalBuckets = value
        }
    }
}

public class TableSummary : Tea.TeaModel {
    public var createdAt: Int64?

    public var databaseName: String?

    public var generatedDate: String?

    public var lastAccessTime: Int64?

    public var lastRequester: String?

    public var latestSnapshotDataSizeInBytes: Int64?

    public var objTypeArchiveSize: Int64?

    public var objTypeColdArchiveSize: Int64?

    public var objTypeIaSize: Int64?

    public var objTypeStandardSize: Int64?

    public var partitionCount: Int64?

    public var path: String?

    public var storageActionParams: [String: String]?

    public var storageActionTimestamp: Int64?

    public var storageClass: String?

    public var tableName: String?

    public var topRequester: String?

    public var totalFileAccessNum: Int64?

    public var totalFileAccessNum30d: Int64?

    public var totalFileAccessNum7d: Int64?

    public var totalFileCount: Int64?

    public var totalFileSizeInBytes: Int64?

    public var totalMetaFileCount: Int64?

    public var totalMetaSizeInBytes: Int64?

    public var unaccessedStdIaPartitionCount180d: Int64?

    public var unaccessedStdPartitionCount30d: Int64?

    public var updatedAt: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.generatedDate != nil {
            map["generatedDate"] = self.generatedDate!
        }
        if self.lastAccessTime != nil {
            map["lastAccessTime"] = self.lastAccessTime!
        }
        if self.lastRequester != nil {
            map["lastRequester"] = self.lastRequester!
        }
        if self.latestSnapshotDataSizeInBytes != nil {
            map["latestSnapshotDataSizeInBytes"] = self.latestSnapshotDataSizeInBytes!
        }
        if self.objTypeArchiveSize != nil {
            map["objTypeArchiveSize"] = self.objTypeArchiveSize!
        }
        if self.objTypeColdArchiveSize != nil {
            map["objTypeColdArchiveSize"] = self.objTypeColdArchiveSize!
        }
        if self.objTypeIaSize != nil {
            map["objTypeIaSize"] = self.objTypeIaSize!
        }
        if self.objTypeStandardSize != nil {
            map["objTypeStandardSize"] = self.objTypeStandardSize!
        }
        if self.partitionCount != nil {
            map["partitionCount"] = self.partitionCount!
        }
        if self.path != nil {
            map["path"] = self.path!
        }
        if self.storageActionParams != nil {
            map["storageActionParams"] = self.storageActionParams!
        }
        if self.storageActionTimestamp != nil {
            map["storageActionTimestamp"] = self.storageActionTimestamp!
        }
        if self.storageClass != nil {
            map["storageClass"] = self.storageClass!
        }
        if self.tableName != nil {
            map["tableName"] = self.tableName!
        }
        if self.topRequester != nil {
            map["topRequester"] = self.topRequester!
        }
        if self.totalFileAccessNum != nil {
            map["totalFileAccessNum"] = self.totalFileAccessNum!
        }
        if self.totalFileAccessNum30d != nil {
            map["totalFileAccessNum30d"] = self.totalFileAccessNum30d!
        }
        if self.totalFileAccessNum7d != nil {
            map["totalFileAccessNum7d"] = self.totalFileAccessNum7d!
        }
        if self.totalFileCount != nil {
            map["totalFileCount"] = self.totalFileCount!
        }
        if self.totalFileSizeInBytes != nil {
            map["totalFileSizeInBytes"] = self.totalFileSizeInBytes!
        }
        if self.totalMetaFileCount != nil {
            map["totalMetaFileCount"] = self.totalMetaFileCount!
        }
        if self.totalMetaSizeInBytes != nil {
            map["totalMetaSizeInBytes"] = self.totalMetaSizeInBytes!
        }
        if self.unaccessedStdIaPartitionCount180d != nil {
            map["unaccessedStdIaPartitionCount180d"] = self.unaccessedStdIaPartitionCount180d!
        }
        if self.unaccessedStdPartitionCount30d != nil {
            map["unaccessedStdPartitionCount30d"] = self.unaccessedStdPartitionCount30d!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["generatedDate"] as? String {
            self.generatedDate = value
        }
        if let value = dict["lastAccessTime"] as? Int64 {
            self.lastAccessTime = value
        }
        if let value = dict["lastRequester"] as? String {
            self.lastRequester = value
        }
        if let value = dict["latestSnapshotDataSizeInBytes"] as? Int64 {
            self.latestSnapshotDataSizeInBytes = value
        }
        if let value = dict["objTypeArchiveSize"] as? Int64 {
            self.objTypeArchiveSize = value
        }
        if let value = dict["objTypeColdArchiveSize"] as? Int64 {
            self.objTypeColdArchiveSize = value
        }
        if let value = dict["objTypeIaSize"] as? Int64 {
            self.objTypeIaSize = value
        }
        if let value = dict["objTypeStandardSize"] as? Int64 {
            self.objTypeStandardSize = value
        }
        if let value = dict["partitionCount"] as? Int64 {
            self.partitionCount = value
        }
        if let value = dict["path"] as? String {
            self.path = value
        }
        if let value = dict["storageActionParams"] as? [String: String] {
            self.storageActionParams = value
        }
        if let value = dict["storageActionTimestamp"] as? Int64 {
            self.storageActionTimestamp = value
        }
        if let value = dict["storageClass"] as? String {
            self.storageClass = value
        }
        if let value = dict["tableName"] as? String {
            self.tableName = value
        }
        if let value = dict["topRequester"] as? String {
            self.topRequester = value
        }
        if let value = dict["totalFileAccessNum"] as? Int64 {
            self.totalFileAccessNum = value
        }
        if let value = dict["totalFileAccessNum30d"] as? Int64 {
            self.totalFileAccessNum30d = value
        }
        if let value = dict["totalFileAccessNum7d"] as? Int64 {
            self.totalFileAccessNum7d = value
        }
        if let value = dict["totalFileCount"] as? Int64 {
            self.totalFileCount = value
        }
        if let value = dict["totalFileSizeInBytes"] as? Int64 {
            self.totalFileSizeInBytes = value
        }
        if let value = dict["totalMetaFileCount"] as? Int64 {
            self.totalMetaFileCount = value
        }
        if let value = dict["totalMetaSizeInBytes"] as? Int64 {
            self.totalMetaSizeInBytes = value
        }
        if let value = dict["unaccessedStdIaPartitionCount180d"] as? Int64 {
            self.unaccessedStdIaPartitionCount180d = value
        }
        if let value = dict["unaccessedStdPartitionCount30d"] as? Int64 {
            self.unaccessedStdPartitionCount30d = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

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

public class Transform : Tea.TeaModel {
    public var castType: FullDataType?

    public var fieldRef: FieldRef?

    public var inputs: [TransformInput]?

    public var name: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.castType?.validate()
        try self.fieldRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.castType != nil {
            map["castType"] = self.castType?.toMap()
        }
        if self.fieldRef != nil {
            map["fieldRef"] = self.fieldRef?.toMap()
        }
        if self.inputs != nil {
            var tmp : [Any] = []
            for k in self.inputs! {
                tmp.append(k.toMap())
            }
            map["inputs"] = tmp
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["castType"] as? [String: Any?] {
            var model = FullDataType()
            model.fromMap(value)
            self.castType = model
        }
        if let value = dict["fieldRef"] as? [String: Any?] {
            var model = FieldRef()
            model.fromMap(value)
            self.fieldRef = model
        }
        if let value = dict["inputs"] as? [Any?] {
            var tmp : [TransformInput] = []
            for v in value {
                if v != nil {
                    var model = TransformInput()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.inputs = tmp
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
    }
}

public class TransformInput : Tea.TeaModel {
    public var input: Any?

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
        if self.input != nil {
            map["input"] = self.input!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["input"] as? Any {
            self.input = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class User : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var displayName: String?

    public var type: String?

    public var updatedAt: Int64?

    public var updatedBy: String?

    public var userId: String?

    public var userName: String?

    public var userPrincipal: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        if self.userName != nil {
            map["userName"] = self.userName!
        }
        if self.userPrincipal != nil {
            map["userPrincipal"] = self.userPrincipal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
        if let value = dict["userName"] as? String {
            self.userName = value
        }
        if let value = dict["userPrincipal"] as? String {
            self.userPrincipal = value
        }
    }
}

public class View : Tea.TeaModel {
    public var createdAt: Int64?

    public var createdBy: String?

    public var id: String?

    public var name: String?

    public var owner: String?

    public var schema: ViewSchema?

    public var updatedAt: Int64?

    public var updatedBy: String?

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
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.createdBy != nil {
            map["createdBy"] = self.createdBy!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.owner != nil {
            map["owner"] = self.owner!
        }
        if self.schema != nil {
            map["schema"] = self.schema?.toMap()
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.updatedBy != nil {
            map["updatedBy"] = self.updatedBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["createdBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["owner"] as? String {
            self.owner = value
        }
        if let value = dict["schema"] as? [String: Any?] {
            var model = ViewSchema()
            model.fromMap(value)
            self.schema = model
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["updatedBy"] as? String {
            self.updatedBy = value
        }
    }
}

public class ViewChange : Tea.TeaModel {
    public var action: String?

    public var comment: String?

    public var dialect: String?

    public var key: String?

    public var query: String?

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
        if self.action != nil {
            map["action"] = self.action!
        }
        if self.comment != nil {
            map["comment"] = self.comment!
        }
        if self.dialect != nil {
            map["dialect"] = self.dialect!
        }
        if self.key != nil {
            map["key"] = self.key!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        if self.value != nil {
            map["value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["dialect"] as? String {
            self.dialect = value
        }
        if let value = dict["key"] as? String {
            self.key = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
        if let value = dict["value"] as? String {
            self.value = value
        }
    }
}

public class ViewSchema : Tea.TeaModel {
    public var comment: String?

    public var dialects: [String: String]?

    public var fields: [DataField]?

    public var options: [String: String]?

    public var query: String?

    public override init() {
        super.init()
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
        if self.dialects != nil {
            map["dialects"] = self.dialects!
        }
        if self.fields != nil {
            var tmp : [Any] = []
            for k in self.fields! {
                tmp.append(k.toMap())
            }
            map["fields"] = tmp
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["dialects"] as? [String: String] {
            self.dialects = value
        }
        if let value = dict["fields"] as? [Any?] {
            var tmp : [DataField] = []
            for v in value {
                if v != nil {
                    var model = DataField()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.fields = tmp
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
    }
}

public class ViewSchemaChange : Tea.TeaModel {
    public var action: String?

    public var comment: String?

    public var dialect: String?

    public var key: String?

    public var query: String?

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
        if self.action != nil {
            map["action"] = self.action!
        }
        if self.comment != nil {
            map["comment"] = self.comment!
        }
        if self.dialect != nil {
            map["dialect"] = self.dialect!
        }
        if self.key != nil {
            map["key"] = self.key!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        if self.value != nil {
            map["value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["dialect"] as? String {
            self.dialect = value
        }
        if let value = dict["key"] as? String {
            self.key = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
        if let value = dict["value"] as? String {
            self.value = value
        }
    }
}

public class AlterCatalogRequest : Tea.TeaModel {
    public var removals: [String]?

    public var updates: [String: String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.removals != nil {
            map["removals"] = self.removals!
        }
        if self.updates != nil {
            map["updates"] = self.updates!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["removals"] as? [String] {
            self.removals = value
        }
        if let value = dict["updates"] as? [String: String] {
            self.updates = value
        }
    }
}

public class AlterCatalogResponseBody : Tea.TeaModel {
    public var missing: [String]?

    public var removed: [String]?

    public var updated: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.missing != nil {
            map["missing"] = self.missing!
        }
        if self.removed != nil {
            map["removed"] = self.removed!
        }
        if self.updated != nil {
            map["updated"] = self.updated!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["missing"] as? [String] {
            self.missing = value
        }
        if let value = dict["removed"] as? [String] {
            self.removed = value
        }
        if let value = dict["updated"] as? [String] {
            self.updated = value
        }
    }
}

public class AlterCatalogResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AlterCatalogResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AlterCatalogResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class AlterDatabaseRequest : Tea.TeaModel {
    public var removals: [String]?

    public var updates: [String: String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.removals != nil {
            map["removals"] = self.removals!
        }
        if self.updates != nil {
            map["updates"] = self.updates!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["removals"] as? [String] {
            self.removals = value
        }
        if let value = dict["updates"] as? [String: String] {
            self.updates = value
        }
    }
}

public class AlterDatabaseResponseBody : Tea.TeaModel {
    public var missing: [String]?

    public var removed: [String]?

    public var updated: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.missing != nil {
            map["missing"] = self.missing!
        }
        if self.removed != nil {
            map["removed"] = self.removed!
        }
        if self.updated != nil {
            map["updated"] = self.updated!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["missing"] as? [String] {
            self.missing = value
        }
        if let value = dict["removed"] as? [String] {
            self.removed = value
        }
        if let value = dict["updated"] as? [String] {
            self.updated = value
        }
    }
}

public class AlterDatabaseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AlterDatabaseResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AlterDatabaseResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class AlterPartitionStorageRequest : Tea.TeaModel {
    public var partitionName: String?

    public var storageAction: String?

    public var storageActionParams: [String: String]?

    public var storageClass: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.partitionName != nil {
            map["partitionName"] = self.partitionName!
        }
        if self.storageAction != nil {
            map["storageAction"] = self.storageAction!
        }
        if self.storageActionParams != nil {
            map["storageActionParams"] = self.storageActionParams!
        }
        if self.storageClass != nil {
            map["storageClass"] = self.storageClass!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["partitionName"] as? String {
            self.partitionName = value
        }
        if let value = dict["storageAction"] as? String {
            self.storageAction = value
        }
        if let value = dict["storageActionParams"] as? [String: String] {
            self.storageActionParams = value
        }
        if let value = dict["storageClass"] as? String {
            self.storageClass = value
        }
    }
}

public class AlterPartitionStorageResponse : Tea.TeaModel {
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

public class AlterReceiverRequest : Tea.TeaModel {
    public var comment: String?

    public var receiverName: String?

    public override init() {
        super.init()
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
        if self.receiverName != nil {
            map["receiverName"] = self.receiverName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["receiverName"] as? String {
            self.receiverName = value
        }
    }
}

public class AlterReceiverResponse : Tea.TeaModel {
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

public class AlterShareRequest : Tea.TeaModel {
    public var comment: String?

    public var enableWrite: Bool?

    public var shareName: String?

    public override init() {
        super.init()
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
        if self.enableWrite != nil {
            map["enableWrite"] = self.enableWrite!
        }
        if self.shareName != nil {
            map["shareName"] = self.shareName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["enableWrite"] as? Bool {
            self.enableWrite = value
        }
        if let value = dict["shareName"] as? String {
            self.shareName = value
        }
    }
}

public class AlterShareResponse : Tea.TeaModel {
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

public class AlterShareReceiversRequest : Tea.TeaModel {
    public var addedReceivers: [String]?

    public var removedReceivers: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.addedReceivers != nil {
            map["addedReceivers"] = self.addedReceivers!
        }
        if self.removedReceivers != nil {
            map["removedReceivers"] = self.removedReceivers!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["addedReceivers"] as? [String] {
            self.addedReceivers = value
        }
        if let value = dict["removedReceivers"] as? [String] {
            self.removedReceivers = value
        }
    }
}

public class AlterShareReceiversResponse : Tea.TeaModel {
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

public class AlterShareResourcesRequest : Tea.TeaModel {
    public var catalogId: String?

    public var shareResourceList: [ShareResource]?

    public override init() {
        super.init()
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
        if self.shareResourceList != nil {
            var tmp : [Any] = []
            for k in self.shareResourceList! {
                tmp.append(k.toMap())
            }
            map["shareResourceList"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["shareResourceList"] as? [Any?] {
            var tmp : [ShareResource] = []
            for v in value {
                if v != nil {
                    var model = ShareResource()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.shareResourceList = tmp
        }
    }
}

public class AlterShareResourcesResponse : Tea.TeaModel {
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

public class AlterTableRequest : Tea.TeaModel {
    public var changes: [FullSchemaChange]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.changes != nil {
            var tmp : [Any] = []
            for k in self.changes! {
                tmp.append(k.toMap())
            }
            map["changes"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["changes"] as? [Any?] {
            var tmp : [FullSchemaChange] = []
            for v in value {
                if v != nil {
                    var model = FullSchemaChange()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.changes = tmp
        }
    }
}

public class AlterTableResponse : Tea.TeaModel {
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

public class AlterTableSchemaRequest : Tea.TeaModel {
    public var schema: Schema?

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
        if self.schema != nil {
            map["schema"] = self.schema?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["schema"] as? [String: Any?] {
            var model = Schema()
            model.fromMap(value)
            self.schema = model
        }
    }
}

public class AlterTableSchemaResponse : Tea.TeaModel {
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

public class AlterTableStorageRequest : Tea.TeaModel {
    public var storageAction: String?

    public var storageActionParams: [String: String]?

    public var storageClass: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.storageAction != nil {
            map["storageAction"] = self.storageAction!
        }
        if self.storageActionParams != nil {
            map["storageActionParams"] = self.storageActionParams!
        }
        if self.storageClass != nil {
            map["storageClass"] = self.storageClass!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["storageAction"] as? String {
            self.storageAction = value
        }
        if let value = dict["storageActionParams"] as? [String: String] {
            self.storageActionParams = value
        }
        if let value = dict["storageClass"] as? String {
            self.storageClass = value
        }
    }
}

public class AlterTableStorageResponse : Tea.TeaModel {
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

public class BatchGrantPermissionsRequest : Tea.TeaModel {
    public var permissions: [Permission]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.permissions != nil {
            var tmp : [Any] = []
            for k in self.permissions! {
                tmp.append(k.toMap())
            }
            map["permissions"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["permissions"] as? [Any?] {
            var tmp : [Permission] = []
            for v in value {
                if v != nil {
                    var model = Permission()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.permissions = tmp
        }
    }
}

public class BatchGrantPermissionsResponseBody : Tea.TeaModel {
    public var errorMessage: String?

    public var failurePermissions: [FailurePermission]?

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
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.failurePermissions != nil {
            var tmp : [Any] = []
            for k in self.failurePermissions! {
                tmp.append(k.toMap())
            }
            map["failurePermissions"] = tmp
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["failurePermissions"] as? [Any?] {
            var tmp : [FailurePermission] = []
            for v in value {
                if v != nil {
                    var model = FailurePermission()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.failurePermissions = tmp
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class BatchGrantPermissionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: BatchGrantPermissionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = BatchGrantPermissionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class BatchRevokePermissionsRequest : Tea.TeaModel {
    public var permissions: [Permission]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.permissions != nil {
            var tmp : [Any] = []
            for k in self.permissions! {
                tmp.append(k.toMap())
            }
            map["permissions"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["permissions"] as? [Any?] {
            var tmp : [Permission] = []
            for v in value {
                if v != nil {
                    var model = Permission()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.permissions = tmp
        }
    }
}

public class BatchRevokePermissionsResponseBody : Tea.TeaModel {
    public var errorMessage: String?

    public var failurePermissions: [FailurePermission]?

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
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.failurePermissions != nil {
            var tmp : [Any] = []
            for k in self.failurePermissions! {
                tmp.append(k.toMap())
            }
            map["failurePermissions"] = tmp
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["failurePermissions"] as? [Any?] {
            var tmp : [FailurePermission] = []
            for v in value {
                if v != nil {
                    var model = FailurePermission()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.failurePermissions = tmp
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class BatchRevokePermissionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: BatchRevokePermissionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = BatchRevokePermissionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateCatalogRequest : Tea.TeaModel {
    public var isShared: Bool?

    public var name: String?

    public var options: [String: String]?

    public var shareId: String?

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
        if self.isShared != nil {
            map["isShared"] = self.isShared!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.options != nil {
            map["options"] = self.options!
        }
        if self.shareId != nil {
            map["shareId"] = self.shareId!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["isShared"] as? Bool {
            self.isShared = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
        if let value = dict["shareId"] as? String {
            self.shareId = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class CreateCatalogResponseBody : Tea.TeaModel {
    public var catalogId: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
    }
}

public class CreateCatalogResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateCatalogResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateCatalogResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDatabaseRequest : Tea.TeaModel {
    public var name: String?

    public var options: [String: String]?

    public override init() {
        super.init()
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
        if self.options != nil {
            map["options"] = self.options!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["options"] as? [String: String] {
            self.options = value
        }
    }
}

public class CreateDatabaseResponse : Tea.TeaModel {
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

public class CreateReceiverRequest : Tea.TeaModel {
    public var comment: String?

    public var receiverName: String?

    public var receiverTenantId: Int64?

    public override init() {
        super.init()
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
        if self.receiverName != nil {
            map["receiverName"] = self.receiverName!
        }
        if self.receiverTenantId != nil {
            map["receiverTenantId"] = self.receiverTenantId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["receiverName"] as? String {
            self.receiverName = value
        }
        if let value = dict["receiverTenantId"] as? Int64 {
            self.receiverTenantId = value
        }
    }
}

public class CreateReceiverResponse : Tea.TeaModel {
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

public class CreateRoleRequest : Tea.TeaModel {
    public var description_: String?

    public var displayName: String?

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
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.roleName != nil {
            map["roleName"] = self.roleName!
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
        if let value = dict["roleName"] as? String {
            self.roleName = value
        }
    }
}

public class CreateRoleResponse : Tea.TeaModel {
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

public class CreateShareRequest : Tea.TeaModel {
    public var comment: String?

    public var enableWrite: Bool?

    public var shareName: String?

    public override init() {
        super.init()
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
        if self.enableWrite != nil {
            map["enableWrite"] = self.enableWrite!
        }
        if self.shareName != nil {
            map["shareName"] = self.shareName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["enableWrite"] as? Bool {
            self.enableWrite = value
        }
        if let value = dict["shareName"] as? String {
            self.shareName = value
        }
    }
}

public class CreateShareResponse : Tea.TeaModel {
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

public class CreateTableRequest : Tea.TeaModel {
    public var identifier: Identifier?

    public var schema: Schema?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.identifier?.validate()
        try self.schema?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.identifier != nil {
            map["identifier"] = self.identifier?.toMap()
        }
        if self.schema != nil {
            map["schema"] = self.schema?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["identifier"] as? [String: Any?] {
            var model = Identifier()
            model.fromMap(value)
            self.identifier = model
        }
        if let value = dict["schema"] as? [String: Any?] {
            var model = Schema()
            model.fromMap(value)
            self.schema = model
        }
    }
}

public class CreateTableResponse : Tea.TeaModel {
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

public class DeleteRoleRequest : Tea.TeaModel {
    public var rolePrincipal: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.rolePrincipal != nil {
            map["rolePrincipal"] = self.rolePrincipal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["rolePrincipal"] as? String {
            self.rolePrincipal = value
        }
    }
}

public class DeleteRoleResponse : Tea.TeaModel {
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

public class DescribeRegionsResponseBody : Tea.TeaModel {
    public class Regions : Tea.TeaModel {
        public var description_: String?

        public var name: String?

        public var showName: String?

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
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.showName != nil {
                map["showName"] = self.showName!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["showName"] as? String {
                self.showName = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var regions: [DescribeRegionsResponseBody.Regions]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.regions != nil {
            var tmp : [Any] = []
            for k in self.regions! {
                tmp.append(k.toMap())
            }
            map["regions"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["regions"] as? [Any?] {
            var tmp : [DescribeRegionsResponseBody.Regions] = []
            for v in value {
                if v != nil {
                    var model = DescribeRegionsResponseBody.Regions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.regions = tmp
        }
    }
}

public class DescribeRegionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeRegionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeRegionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DropCatalogResponse : Tea.TeaModel {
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

public class DropDatabaseResponse : Tea.TeaModel {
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

public class DropReceiverResponse : Tea.TeaModel {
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

public class DropShareResponse : Tea.TeaModel {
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

public class DropTableResponse : Tea.TeaModel {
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

public class GetAccessControlSettingsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetAccessControlSettingsResponseBody : Tea.TeaModel {
    public var canManage: Bool?

    public var catalogVisibilityEnabled: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.canManage != nil {
            map["canManage"] = self.canManage!
        }
        if self.catalogVisibilityEnabled != nil {
            map["catalogVisibilityEnabled"] = self.catalogVisibilityEnabled!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["canManage"] as? Bool {
            self.canManage = value
        }
        if let value = dict["catalogVisibilityEnabled"] as? Bool {
            self.catalogVisibilityEnabled = value
        }
    }
}

public class GetAccessControlSettingsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAccessControlSettingsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAccessControlSettingsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCatalogResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Catalog?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Catalog()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCatalogByIdResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Catalog?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Catalog()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCatalogKmsGrantsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetCatalogKmsGrantsResponseBody : Tea.TeaModel {
    public var dataAccessRoleArn: String?

    public var keyPolicyStatement: String?

    public var region: String?

    public var workflowRoleArn: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dataAccessRoleArn != nil {
            map["dataAccessRoleArn"] = self.dataAccessRoleArn!
        }
        if self.keyPolicyStatement != nil {
            map["keyPolicyStatement"] = self.keyPolicyStatement!
        }
        if self.region != nil {
            map["region"] = self.region!
        }
        if self.workflowRoleArn != nil {
            map["workflowRoleArn"] = self.workflowRoleArn!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["dataAccessRoleArn"] as? String {
            self.dataAccessRoleArn = value
        }
        if let value = dict["keyPolicyStatement"] as? String {
            self.keyPolicyStatement = value
        }
        if let value = dict["region"] as? String {
            self.region = value
        }
        if let value = dict["workflowRoleArn"] as? String {
            self.workflowRoleArn = value
        }
    }
}

public class GetCatalogKmsGrantsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCatalogKmsGrantsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCatalogKmsGrantsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCatalogSummaryRequest : Tea.TeaModel {
    public var date: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.date != nil {
            map["date"] = self.date!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["date"] as? String {
            self.date = value
        }
    }
}

public class GetCatalogSummaryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CatalogSummary?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CatalogSummary()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCatalogSummaryTrendRequest : Tea.TeaModel {
    public var endDate: String?

    public var startDate: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.endDate != nil {
            map["endDate"] = self.endDate!
        }
        if self.startDate != nil {
            map["startDate"] = self.startDate!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endDate"] as? String {
            self.endDate = value
        }
        if let value = dict["startDate"] as? String {
            self.startDate = value
        }
    }
}

public class GetCatalogSummaryTrendResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CatalogSummaryTrend?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CatalogSummaryTrend()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCatalogTokenResponseBody : Tea.TeaModel {
    public var expiresAtMillis: Int64?

    public var token: [String: String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expiresAtMillis != nil {
            map["expiresAtMillis"] = self.expiresAtMillis!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["expiresAtMillis"] as? Int64 {
            self.expiresAtMillis = value
        }
        if let value = dict["token"] as? [String: String] {
            self.token = value
        }
    }
}

public class GetCatalogTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCatalogTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCatalogTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDatabaseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Database?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Database()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDatabaseSummaryRequest : Tea.TeaModel {
    public var date: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.date != nil {
            map["date"] = self.date!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["date"] as? String {
            self.date = value
        }
    }
}

public class GetDatabaseSummaryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DatabaseSummary?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DatabaseSummary()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetIcebergNamespaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Namespace?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Namespace()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetIcebergTableResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: IcebergTable?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = IcebergTable()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetQueryRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetQueryResponseBody : Tea.TeaModel {
    public var completedAt: Int64?

    public var createdAt: Int64?

    public var queryId: String?

    public var results: [StatementResult]?

    public var sql: String?

    public var status: String?

    public var tier: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.completedAt != nil {
            map["completedAt"] = self.completedAt!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.queryId != nil {
            map["queryId"] = self.queryId!
        }
        if self.results != nil {
            var tmp : [Any] = []
            for k in self.results! {
                tmp.append(k.toMap())
            }
            map["results"] = tmp
        }
        if self.sql != nil {
            map["sql"] = self.sql!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tier != nil {
            map["tier"] = self.tier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["completedAt"] as? Int64 {
            self.completedAt = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["queryId"] as? String {
            self.queryId = value
        }
        if let value = dict["results"] as? [Any?] {
            var tmp : [StatementResult] = []
            for v in value {
                if v != nil {
                    var model = StatementResult()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.results = tmp
        }
        if let value = dict["sql"] as? String {
            self.sql = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tier"] as? String {
            self.tier = value
        }
    }
}

public class GetQueryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetQueryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetQueryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetReceiverResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Receiver?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Receiver()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRegionStatusResponseBody : Tea.TeaModel {
    public var serviceRoleExists: Bool?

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
        if self.serviceRoleExists != nil {
            map["serviceRoleExists"] = self.serviceRoleExists!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["serviceRoleExists"] as? Bool {
            self.serviceRoleExists = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class GetRegionStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRegionStatusResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRegionStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRoleRequest : Tea.TeaModel {
    public var rolePrincipal: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.rolePrincipal != nil {
            map["rolePrincipal"] = self.rolePrincipal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["rolePrincipal"] as? String {
            self.rolePrincipal = value
        }
    }
}

public class GetRoleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Role?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Role()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetShareResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Share?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Share()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTableResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Table?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Table()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTableCompactionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TableCompaction?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TableCompaction()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTableSnapshotResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TableSnapshot?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TableSnapshot()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTableSummaryRequest : Tea.TeaModel {
    public var date: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.date != nil {
            map["date"] = self.date!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["date"] as? String {
            self.date = value
        }
    }
}

public class GetTableSummaryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TableSummary?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TableSummary()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTableTokenRequest : Tea.TeaModel {
    public var isInternal: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.isInternal != nil {
            map["isInternal"] = self.isInternal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["isInternal"] as? Bool {
            self.isInternal = value
        }
    }
}

public class GetTableTokenResponseBody : Tea.TeaModel {
    public var expiresAtMillis: Int64?

    public var token: [String: String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expiresAtMillis != nil {
            map["expiresAtMillis"] = self.expiresAtMillis!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["expiresAtMillis"] as? Int64 {
            self.expiresAtMillis = value
        }
        if let value = dict["token"] as? [String: String] {
            self.token = value
        }
    }
}

public class GetTableTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTableTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetTableTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetUserRequest : Tea.TeaModel {
    public var userPrincipal: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.userPrincipal != nil {
            map["userPrincipal"] = self.userPrincipal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["userPrincipal"] as? String {
            self.userPrincipal = value
        }
    }
}

public class GetUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: User?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = User()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetVpcConfigResponseBody : Tea.TeaModel {
    public class TrustedVpcs : Tea.TeaModel {
        public var createdAt: Int64?

        public var extendedOptions: [String: String]?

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
            if self.createdAt != nil {
                map["createdAt"] = self.createdAt!
            }
            if self.extendedOptions != nil {
                map["extendedOptions"] = self.extendedOptions!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createdAt"] as? Int64 {
                self.createdAt = value
            }
            if let value = dict["extendedOptions"] as? [String: String] {
                self.extendedOptions = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
        }
    }
    public var trustedVpcs: [GetVpcConfigResponseBody.TrustedVpcs]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.trustedVpcs != nil {
            var tmp : [Any] = []
            for k in self.trustedVpcs! {
                tmp.append(k.toMap())
            }
            map["trustedVpcs"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["trustedVpcs"] as? [Any?] {
            var tmp : [GetVpcConfigResponseBody.TrustedVpcs] = []
            for v in value {
                if v != nil {
                    var model = GetVpcConfigResponseBody.TrustedVpcs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.trustedVpcs = tmp
        }
    }
}

public class GetVpcConfigResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetVpcConfigResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetVpcConfigResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GrantRoleToUsersRequest : Tea.TeaModel {
    public var rolePrincipal: String?

    public var userPrincipals: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.rolePrincipal != nil {
            map["rolePrincipal"] = self.rolePrincipal!
        }
        if self.userPrincipals != nil {
            map["userPrincipals"] = self.userPrincipals!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["rolePrincipal"] as? String {
            self.rolePrincipal = value
        }
        if let value = dict["userPrincipals"] as? [String] {
            self.userPrincipals = value
        }
    }
}

public class GrantRoleToUsersResponse : Tea.TeaModel {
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

public class ListCatalogsRequest : Tea.TeaModel {
    public var catalogNamePattern: String?

    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.catalogNamePattern != nil {
            map["catalogNamePattern"] = self.catalogNamePattern!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogNamePattern"] as? String {
            self.catalogNamePattern = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListCatalogsResponseBody : Tea.TeaModel {
    public var catalogs: [Catalog]?

    public var nextPageToken: String?

    public var prepayResource: [PrepayResource]?

    public override init() {
        super.init()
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
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.prepayResource != nil {
            var tmp : [Any] = []
            for k in self.prepayResource! {
                tmp.append(k.toMap())
            }
            map["prepayResource"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogs"] as? [Any?] {
            var tmp : [Catalog] = []
            for v in value {
                if v != nil {
                    var model = Catalog()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.catalogs = tmp
        }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["prepayResource"] as? [Any?] {
            var tmp : [PrepayResource] = []
            for v in value {
                if v != nil {
                    var model = PrepayResource()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.prepayResource = tmp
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

public class ListDatabaseDetailsRequest : Tea.TeaModel {
    public var databaseNamePattern: String?

    public var maxResults: Int32?

    public var pageToken: String?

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
        if self.databaseNamePattern != nil {
            map["databaseNamePattern"] = self.databaseNamePattern!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["databaseNamePattern"] as? String {
            self.databaseNamePattern = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class ListDatabaseDetailsResponseBody : Tea.TeaModel {
    public var databaseDetails: [Database]?

    public var nextPageToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.databaseDetails != nil {
            var tmp : [Any] = []
            for k in self.databaseDetails! {
                tmp.append(k.toMap())
            }
            map["databaseDetails"] = tmp
        }
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["databaseDetails"] as? [Any?] {
            var tmp : [Database] = []
            for v in value {
                if v != nil {
                    var model = Database()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.databaseDetails = tmp
        }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
    }
}

public class ListDatabaseDetailsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDatabaseDetailsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDatabaseDetailsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDatabasesRequest : Tea.TeaModel {
    public var databaseNamePattern: String?

    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.databaseNamePattern != nil {
            map["databaseNamePattern"] = self.databaseNamePattern!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["databaseNamePattern"] as? String {
            self.databaseNamePattern = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListDatabasesResponseBody : Tea.TeaModel {
    public var databases: [String]?

    public var nextPageToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.databases != nil {
            map["databases"] = self.databases!
        }
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["databases"] as? [String] {
            self.databases = value
        }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
    }
}

public class ListDatabasesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDatabasesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDatabasesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListFunctionsRequest : Tea.TeaModel {
    public var functionNamePattern: String?

    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.functionNamePattern != nil {
            map["functionNamePattern"] = self.functionNamePattern!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["functionNamePattern"] as? String {
            self.functionNamePattern = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListFunctionsResponseBody : Tea.TeaModel {
    public var functions: [String]?

    public var nextPageToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.functions != nil {
            map["functions"] = self.functions!
        }
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["functions"] as? [String] {
            self.functions = value
        }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
    }
}

public class ListFunctionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListFunctionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListFunctionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListIcebergNamespaceDetailsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var namespaceNamePattern: String?

    public var pageToken: String?

    public override init() {
        super.init()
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
        if self.namespaceNamePattern != nil {
            map["namespaceNamePattern"] = self.namespaceNamePattern!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["namespaceNamePattern"] as? String {
            self.namespaceNamePattern = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListIcebergNamespaceDetailsResponseBody : Tea.TeaModel {
    public var namespaceDetails: [Namespace]?

    public var nextPageToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.namespaceDetails != nil {
            var tmp : [Any] = []
            for k in self.namespaceDetails! {
                tmp.append(k.toMap())
            }
            map["namespaceDetails"] = tmp
        }
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["namespaceDetails"] as? [Any?] {
            var tmp : [Namespace] = []
            for v in value {
                if v != nil {
                    var model = Namespace()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.namespaceDetails = tmp
        }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
    }
}

public class ListIcebergNamespaceDetailsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListIcebergNamespaceDetailsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListIcebergNamespaceDetailsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListIcebergSnapshotsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListIcebergSnapshotsResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var snapshots: [IcebergSnapshot]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.snapshots != nil {
            var tmp : [Any] = []
            for k in self.snapshots! {
                tmp.append(k.toMap())
            }
            map["snapshots"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["snapshots"] as? [Any?] {
            var tmp : [IcebergSnapshot] = []
            for v in value {
                if v != nil {
                    var model = IcebergSnapshot()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.snapshots = tmp
        }
    }
}

public class ListIcebergSnapshotsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListIcebergSnapshotsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListIcebergSnapshotsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListIcebergTableDetailsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var tableNamePattern: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.tableNamePattern != nil {
            map["tableNamePattern"] = self.tableNamePattern!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["tableNamePattern"] as? String {
            self.tableNamePattern = value
        }
    }
}

public class ListIcebergTableDetailsResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var tableDetails: [IcebergTable]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.tableDetails != nil {
            var tmp : [Any] = []
            for k in self.tableDetails! {
                tmp.append(k.toMap())
            }
            map["tableDetails"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["tableDetails"] as? [Any?] {
            var tmp : [IcebergTable] = []
            for v in value {
                if v != nil {
                    var model = IcebergTable()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tableDetails = tmp
        }
    }
}

public class ListIcebergTableDetailsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListIcebergTableDetailsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListIcebergTableDetailsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListPartitionSummariesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var partitionNamePattern: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.partitionNamePattern != nil {
            map["partitionNamePattern"] = self.partitionNamePattern!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["partitionNamePattern"] as? String {
            self.partitionNamePattern = value
        }
    }
}

public class ListPartitionSummariesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PartitionSummaries?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PartitionSummaries()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListPartitionsRequest : Tea.TeaModel {
    public var maxResults: Int64?

    public var pageToken: String?

    public var partitionNamePattern: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.partitionNamePattern != nil {
            map["partitionNamePattern"] = self.partitionNamePattern!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int64 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["partitionNamePattern"] as? String {
            self.partitionNamePattern = value
        }
    }
}

public class ListPartitionsResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var partitions: [Partition]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.partitions != nil {
            var tmp : [Any] = []
            for k in self.partitions! {
                tmp.append(k.toMap())
            }
            map["partitions"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["partitions"] as? [Any?] {
            var tmp : [Partition] = []
            for v in value {
                if v != nil {
                    var model = Partition()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.partitions = tmp
        }
    }
}

public class ListPartitionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListPartitionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListPartitionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListPartitionsByNamesRequest : Tea.TeaModel {
    public var specs: [[String: String]]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.specs != nil {
            map["specs"] = self.specs!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["specs"] as? [[String: String]] {
            self.specs = value
        }
    }
}

public class ListPartitionsByNamesResponseBody : Tea.TeaModel {
    public var partitions: [Partition]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.partitions != nil {
            var tmp : [Any] = []
            for k in self.partitions! {
                tmp.append(k.toMap())
            }
            map["partitions"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["partitions"] as? [Any?] {
            var tmp : [Partition] = []
            for v in value {
                if v != nil {
                    var model = Partition()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.partitions = tmp
        }
    }
}

public class ListPartitionsByNamesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListPartitionsByNamesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListPartitionsByNamesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListPermissionsRequest : Tea.TeaModel {
    public var database: String?

    public var function: String?

    public var maxResults: Int32?

    public var pageToken: String?

    public var principal: String?

    public var resourceType: String?

    public var table: String?

    public var view: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.database != nil {
            map["database"] = self.database!
        }
        if self.function != nil {
            map["function"] = self.function!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.principal != nil {
            map["principal"] = self.principal!
        }
        if self.resourceType != nil {
            map["resourceType"] = self.resourceType!
        }
        if self.table != nil {
            map["table"] = self.table!
        }
        if self.view != nil {
            map["view"] = self.view!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["database"] as? String {
            self.database = value
        }
        if let value = dict["function"] as? String {
            self.function = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["principal"] as? String {
            self.principal = value
        }
        if let value = dict["resourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["table"] as? String {
            self.table = value
        }
        if let value = dict["view"] as? String {
            self.view = value
        }
    }
}

public class ListPermissionsResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var permissions: [Permission]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.permissions != nil {
            var tmp : [Any] = []
            for k in self.permissions! {
                tmp.append(k.toMap())
            }
            map["permissions"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["permissions"] as? [Any?] {
            var tmp : [Permission] = []
            for v in value {
                if v != nil {
                    var model = Permission()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.permissions = tmp
        }
    }
}

public class ListPermissionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListPermissionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListPermissionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListProvidedSharesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListProvidedSharesResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var shares: [Share]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.shares != nil {
            var tmp : [Any] = []
            for k in self.shares! {
                tmp.append(k.toMap())
            }
            map["shares"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["shares"] as? [Any?] {
            var tmp : [Share] = []
            for v in value {
                if v != nil {
                    var model = Share()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.shares = tmp
        }
    }
}

public class ListProvidedSharesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListProvidedSharesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListProvidedSharesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListReceivedSharesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListReceivedSharesResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var shares: [ReceivedShare]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.shares != nil {
            var tmp : [Any] = []
            for k in self.shares! {
                tmp.append(k.toMap())
            }
            map["shares"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["shares"] as? [Any?] {
            var tmp : [ReceivedShare] = []
            for v in value {
                if v != nil {
                    var model = ReceivedShare()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.shares = tmp
        }
    }
}

public class ListReceivedSharesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListReceivedSharesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListReceivedSharesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListReceiversRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var receiverName: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.receiverName != nil {
            map["receiverName"] = self.receiverName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["receiverName"] as? String {
            self.receiverName = value
        }
    }
}

public class ListReceiversResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var receivers: [Receiver]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.receivers != nil {
            var tmp : [Any] = []
            for k in self.receivers! {
                tmp.append(k.toMap())
            }
            map["receivers"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["receivers"] as? [Any?] {
            var tmp : [Receiver] = []
            for v in value {
                if v != nil {
                    var model = Receiver()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.receivers = tmp
        }
    }
}

public class ListReceiversResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListReceiversResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListReceiversResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRoleUsersRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var rolePrincipal: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.rolePrincipal != nil {
            map["rolePrincipal"] = self.rolePrincipal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["rolePrincipal"] as? String {
            self.rolePrincipal = value
        }
    }
}

public class ListRoleUsersResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var users: [User]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.users != nil {
            var tmp : [Any] = []
            for k in self.users! {
                tmp.append(k.toMap())
            }
            map["users"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["users"] as? [Any?] {
            var tmp : [User] = []
            for v in value {
                if v != nil {
                    var model = User()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.users = tmp
        }
    }
}

public class ListRoleUsersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRoleUsersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRoleUsersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRolesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.roleName != nil {
            map["roleName"] = self.roleName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["roleName"] as? String {
            self.roleName = value
        }
    }
}

public class ListRolesResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var roles: [Role]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.roles != nil {
            var tmp : [Any] = []
            for k in self.roles! {
                tmp.append(k.toMap())
            }
            map["roles"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["roles"] as? [Any?] {
            var tmp : [Role] = []
            for v in value {
                if v != nil {
                    var model = Role()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.roles = tmp
        }
    }
}

public class ListRolesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRolesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRolesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListShareReceiversRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListShareReceiversResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var receivers: [Receiver]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.receivers != nil {
            var tmp : [Any] = []
            for k in self.receivers! {
                tmp.append(k.toMap())
            }
            map["receivers"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["receivers"] as? [Any?] {
            var tmp : [Receiver] = []
            for v in value {
                if v != nil {
                    var model = Receiver()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.receivers = tmp
        }
    }
}

public class ListShareReceiversResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListShareReceiversResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListShareReceiversResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListShareResourcesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListShareResourcesResponseBody : Tea.TeaModel {
    public var catalogId: String?

    public var nextPageToken: String?

    public var shareResources: [ShareResource]?

    public override init() {
        super.init()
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
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.shareResources != nil {
            var tmp : [Any] = []
            for k in self.shareResources! {
                tmp.append(k.toMap())
            }
            map["shareResources"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogId"] as? String {
            self.catalogId = value
        }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["shareResources"] as? [Any?] {
            var tmp : [ShareResource] = []
            for v in value {
                if v != nil {
                    var model = ShareResource()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.shareResources = tmp
        }
    }
}

public class ListShareResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListShareResourcesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListShareResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSnapshotsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
    }
}

public class ListSnapshotsResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var snapshots: [Snapshot]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.snapshots != nil {
            var tmp : [Any] = []
            for k in self.snapshots! {
                tmp.append(k.toMap())
            }
            map["snapshots"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["snapshots"] as? [Any?] {
            var tmp : [Snapshot] = []
            for v in value {
                if v != nil {
                    var model = Snapshot()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.snapshots = tmp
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

public class ListTableDetailsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var status: String?

    public var tableNamePattern: String?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tableNamePattern != nil {
            map["tableNamePattern"] = self.tableNamePattern!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tableNamePattern"] as? String {
            self.tableNamePattern = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class ListTableDetailsResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var tableDetails: [Table]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.tableDetails != nil {
            var tmp : [Any] = []
            for k in self.tableDetails! {
                tmp.append(k.toMap())
            }
            map["tableDetails"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["tableDetails"] as? [Any?] {
            var tmp : [Table] = []
            for v in value {
                if v != nil {
                    var model = Table()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tableDetails = tmp
        }
    }
}

public class ListTableDetailsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTableDetailsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListTableDetailsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTablesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var tableNamePattern: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.tableNamePattern != nil {
            map["tableNamePattern"] = self.tableNamePattern!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["tableNamePattern"] as? String {
            self.tableNamePattern = value
        }
    }
}

public class ListTablesResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var tables: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.tables != nil {
            map["tables"] = self.tables!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["tables"] as? [String] {
            self.tables = value
        }
    }
}

public class ListTablesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTablesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListTablesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListUserRolesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var userPrincipal: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.userPrincipal != nil {
            map["userPrincipal"] = self.userPrincipal!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["userPrincipal"] as? String {
            self.userPrincipal = value
        }
    }
}

public class ListUserRolesResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var roles: [Role]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.roles != nil {
            var tmp : [Any] = []
            for k in self.roles! {
                tmp.append(k.toMap())
            }
            map["roles"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["roles"] as? [Any?] {
            var tmp : [Role] = []
            for v in value {
                if v != nil {
                    var model = Role()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.roles = tmp
        }
    }
}

public class ListUserRolesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListUserRolesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListUserRolesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListUsersRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var type: String?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.userName != nil {
            map["userName"] = self.userName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["userName"] as? String {
            self.userName = value
        }
    }
}

public class ListUsersResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var users: [User]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.users != nil {
            var tmp : [Any] = []
            for k in self.users! {
                tmp.append(k.toMap())
            }
            map["users"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["users"] as? [Any?] {
            var tmp : [User] = []
            for v in value {
                if v != nil {
                    var model = User()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.users = tmp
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

public class ListViewDetailsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var viewNamePattern: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.viewNamePattern != nil {
            map["viewNamePattern"] = self.viewNamePattern!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["viewNamePattern"] as? String {
            self.viewNamePattern = value
        }
    }
}

public class ListViewDetailsResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var viewDetails: [View]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.viewDetails != nil {
            var tmp : [Any] = []
            for k in self.viewDetails! {
                tmp.append(k.toMap())
            }
            map["viewDetails"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["viewDetails"] as? [Any?] {
            var tmp : [View] = []
            for v in value {
                if v != nil {
                    var model = View()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.viewDetails = tmp
        }
    }
}

public class ListViewDetailsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListViewDetailsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListViewDetailsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListViewsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var pageToken: String?

    public var viewNamePattern: String?

    public override init() {
        super.init()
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
        if self.pageToken != nil {
            map["pageToken"] = self.pageToken!
        }
        if self.viewNamePattern != nil {
            map["viewNamePattern"] = self.viewNamePattern!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["pageToken"] as? String {
            self.pageToken = value
        }
        if let value = dict["viewNamePattern"] as? String {
            self.viewNamePattern = value
        }
    }
}

public class ListViewsResponseBody : Tea.TeaModel {
    public var nextPageToken: String?

    public var views: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextPageToken != nil {
            map["nextPageToken"] = self.nextPageToken!
        }
        if self.views != nil {
            map["views"] = self.views!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["nextPageToken"] as? String {
            self.nextPageToken = value
        }
        if let value = dict["views"] as? [String] {
            self.views = value
        }
    }
}

public class ListViewsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListViewsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListViewsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RefreshPartitionStorageRequest : Tea.TeaModel {
    public var partitionName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.partitionName != nil {
            map["partitionName"] = self.partitionName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["partitionName"] as? String {
            self.partitionName = value
        }
    }
}

public class RefreshPartitionStorageResponse : Tea.TeaModel {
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

public class RefreshTableStorageRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class RefreshTableStorageResponse : Tea.TeaModel {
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

public class RefreshUserSyncResponse : Tea.TeaModel {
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

public class RevokeRoleFromUsersRequest : Tea.TeaModel {
    public var rolePrincipal: String?

    public var userPrincipals: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.rolePrincipal != nil {
            map["rolePrincipal"] = self.rolePrincipal!
        }
        if self.userPrincipals != nil {
            map["userPrincipals"] = self.userPrincipals!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["rolePrincipal"] as? String {
            self.rolePrincipal = value
        }
        if let value = dict["userPrincipals"] as? [String] {
            self.userPrincipals = value
        }
    }
}

public class RevokeRoleFromUsersResponse : Tea.TeaModel {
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

public class RollbackTableRequest : Tea.TeaModel {
    public var instant: FullInstant?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.instant?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.instant != nil {
            map["instant"] = self.instant?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["instant"] as? [String: Any?] {
            var model = FullInstant()
            model.fromMap(value)
            self.instant = model
        }
    }
}

public class RollbackTableResponse : Tea.TeaModel {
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

public class SubmitQueryRequest : Tea.TeaModel {
    public var defaultCatalog: String?

    public var defaultDatabase: String?

    public var limit: Int32?

    public var sql: String?

    public var tier: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.defaultCatalog != nil {
            map["defaultCatalog"] = self.defaultCatalog!
        }
        if self.defaultDatabase != nil {
            map["defaultDatabase"] = self.defaultDatabase!
        }
        if self.limit != nil {
            map["limit"] = self.limit!
        }
        if self.sql != nil {
            map["sql"] = self.sql!
        }
        if self.tier != nil {
            map["tier"] = self.tier!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["defaultCatalog"] as? String {
            self.defaultCatalog = value
        }
        if let value = dict["defaultDatabase"] as? String {
            self.defaultDatabase = value
        }
        if let value = dict["limit"] as? Int32 {
            self.limit = value
        }
        if let value = dict["sql"] as? String {
            self.sql = value
        }
        if let value = dict["tier"] as? String {
            self.tier = value
        }
    }
}

public class SubmitQueryResponseBody : Tea.TeaModel {
    public var queryId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.queryId != nil {
            map["queryId"] = self.queryId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["queryId"] as? String {
            self.queryId = value
        }
    }
}

public class SubmitQueryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SubmitQueryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SubmitQueryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SubscribeResponse : Tea.TeaModel {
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

public class UntagResourcesRequest : Tea.TeaModel {
    public var all: Bool?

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

public class UntagResourcesResponse : Tea.TeaModel {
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

public class UpdateAccessControlSettingsRequest : Tea.TeaModel {
    public var catalogVisibilityEnabled: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.catalogVisibilityEnabled != nil {
            map["catalogVisibilityEnabled"] = self.catalogVisibilityEnabled!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["catalogVisibilityEnabled"] as? Bool {
            self.catalogVisibilityEnabled = value
        }
    }
}

public class UpdateAccessControlSettingsResponse : Tea.TeaModel {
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

public class UpdateRoleRequest : Tea.TeaModel {
    public var description_: String?

    public var displayName: String?

    public var rolePrincipal: String?

    public override init() {
        super.init()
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
        if self.rolePrincipal != nil {
            map["rolePrincipal"] = self.rolePrincipal!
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
        if let value = dict["rolePrincipal"] as? String {
            self.rolePrincipal = value
        }
    }
}

public class UpdateRoleResponse : Tea.TeaModel {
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

public class UpdateRoleUsersRequest : Tea.TeaModel {
    public var rolePrincipal: String?

    public var userPrincipals: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.rolePrincipal != nil {
            map["rolePrincipal"] = self.rolePrincipal!
        }
        if self.userPrincipals != nil {
            map["userPrincipals"] = self.userPrincipals!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["rolePrincipal"] as? String {
            self.rolePrincipal = value
        }
        if let value = dict["userPrincipals"] as? [String] {
            self.userPrincipals = value
        }
    }
}

public class UpdateRoleUsersResponse : Tea.TeaModel {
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

public class UpdateVpcConfigRequest : Tea.TeaModel {
    public class Updates : Tea.TeaModel {
        public var extendedOptions: [String: String]?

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
            if self.extendedOptions != nil {
                map["extendedOptions"] = self.extendedOptions!
            }
            if self.vpcId != nil {
                map["vpcId"] = self.vpcId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["extendedOptions"] as? [String: String] {
                self.extendedOptions = value
            }
            if let value = dict["vpcId"] as? String {
                self.vpcId = value
            }
        }
    }
    public var removals: [String]?

    public var updates: [UpdateVpcConfigRequest.Updates]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.removals != nil {
            map["removals"] = self.removals!
        }
        if self.updates != nil {
            var tmp : [Any] = []
            for k in self.updates! {
                tmp.append(k.toMap())
            }
            map["updates"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["removals"] as? [String] {
            self.removals = value
        }
        if let value = dict["updates"] as? [Any?] {
            var tmp : [UpdateVpcConfigRequest.Updates] = []
            for v in value {
                if v != nil {
                    var model = UpdateVpcConfigRequest.Updates()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.updates = tmp
        }
    }
}

public class UpdateVpcConfigResponse : Tea.TeaModel {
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

public class VerifyCatalogKmsRequest : Tea.TeaModel {
    public var kmsKeyId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.kmsKeyId != nil {
            map["kmsKeyId"] = self.kmsKeyId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["kmsKeyId"] as? String {
            self.kmsKeyId = value
        }
    }
}

public class VerifyCatalogKmsResponseBody : Tea.TeaModel {
    public var errorCode: String?

    public var hint: String?

    public var kmsKeyId: String?

    public var serverSideEncryption: String?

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
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
        }
        if self.hint != nil {
            map["hint"] = self.hint!
        }
        if self.kmsKeyId != nil {
            map["kmsKeyId"] = self.kmsKeyId!
        }
        if self.serverSideEncryption != nil {
            map["serverSideEncryption"] = self.serverSideEncryption!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["hint"] as? String {
            self.hint = value
        }
        if let value = dict["kmsKeyId"] as? String {
            self.kmsKeyId = value
        }
        if let value = dict["serverSideEncryption"] as? String {
            self.serverSideEncryption = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class VerifyCatalogKmsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VerifyCatalogKmsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VerifyCatalogKmsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
