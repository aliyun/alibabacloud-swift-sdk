import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class ComponentCapacityConstraint : Tea.TeaModel {
    public var componentType: String?

    public var maxCapacity: Int32?

    public var minCapacity: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.componentType != nil {
            map["componentType"] = self.componentType!
        }
        if self.maxCapacity != nil {
            map["maxCapacity"] = self.maxCapacity!
        }
        if self.minCapacity != nil {
            map["minCapacity"] = self.minCapacity!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["componentType"] as? String {
            self.componentType = value
        }
        if let value = dict["maxCapacity"] as? Int32 {
            self.maxCapacity = value
        }
        if let value = dict["minCapacity"] as? Int32 {
            self.minCapacity = value
        }
    }
}

public class DBVersionDetail : Tea.TeaModel {
    public class Specs : Tea.TeaModel {
        public class ComponentSpecs : Tea.TeaModel {
            public var defaultReplicas: Int32?

            public var maxReplicas: Int32?

            public var minReplicas: Int32?

            public var name: String?

            public var specs: [String]?

            public var step: Int32?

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
                if self.defaultReplicas != nil {
                    map["defaultReplicas"] = self.defaultReplicas!
                }
                if self.maxReplicas != nil {
                    map["maxReplicas"] = self.maxReplicas!
                }
                if self.minReplicas != nil {
                    map["minReplicas"] = self.minReplicas!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.specs != nil {
                    map["specs"] = self.specs!
                }
                if self.step != nil {
                    map["step"] = self.step!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["defaultReplicas"] as? Int32 {
                    self.defaultReplicas = value
                }
                if let value = dict["maxReplicas"] as? Int32 {
                    self.maxReplicas = value
                }
                if let value = dict["minReplicas"] as? Int32 {
                    self.minReplicas = value
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["specs"] as? [String] {
                    self.specs = value
                }
                if let value = dict["step"] as? Int32 {
                    self.step = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var componentSpecs: [DBVersionDetail.Specs.ComponentSpecs]?

        public var isHA: Bool?

        public var isStandalone: Bool?

        public var isStandalonePro: Bool?

        public var zoneMode: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.componentSpecs != nil {
                var tmp : [Any] = []
                for k in self.componentSpecs! {
                    tmp.append(k.toMap())
                }
                map["componentSpecs"] = tmp
            }
            if self.isHA != nil {
                map["isHA"] = self.isHA!
            }
            if self.isStandalone != nil {
                map["isStandalone"] = self.isStandalone!
            }
            if self.isStandalonePro != nil {
                map["isStandalonePro"] = self.isStandalonePro!
            }
            if self.zoneMode != nil {
                map["zoneMode"] = self.zoneMode!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["componentSpecs"] as? [Any?] {
                var tmp : [DBVersionDetail.Specs.ComponentSpecs] = []
                for v in value {
                    if v != nil {
                        var model = DBVersionDetail.Specs.ComponentSpecs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.componentSpecs = tmp
            }
            if let value = dict["isHA"] as? Bool {
                self.isHA = value
            }
            if let value = dict["isStandalone"] as? Bool {
                self.isStandalone = value
            }
            if let value = dict["isStandalonePro"] as? Bool {
                self.isStandalonePro = value
            }
            if let value = dict["zoneMode"] as? String {
                self.zoneMode = value
            }
        }
    }
    public var specs: [DBVersionDetail.Specs]?

    public var status: String?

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
        if self.specs != nil {
            var tmp : [Any] = []
            for k in self.specs! {
                tmp.append(k.toMap())
            }
            map["specs"] = tmp
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["specs"] as? [Any?] {
            var tmp : [DBVersionDetail.Specs] = []
            for v in value {
                if v != nil {
                    var model = DBVersionDetail.Specs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.specs = tmp
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class DlfDatabase : Tea.TeaModel {
    public var databaseName: String?

    public var description_: String?

    public var tableCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.databaseName != nil {
            map["databaseName"] = self.databaseName!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.tableCount != nil {
            map["tableCount"] = self.tableCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["databaseName"] as? String {
            self.databaseName = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["tableCount"] as? Int32 {
            self.tableCount = value
        }
    }
}

public class DlfFieldSchema : Tea.TeaModel {
    public var comment: String?

    public var dimension: Int32?

    public var dlfFieldType: String?

    public var fieldName: String?

    public var isPrimaryKey: Bool?

    public var isSupported: Bool?

    public var isVectorField: Bool?

    public var milvusFieldType: String?

    public var nullable: Bool?

    public var unsupportedReason: String?

    public override init() {
        super.init()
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
        if self.dimension != nil {
            map["dimension"] = self.dimension!
        }
        if self.dlfFieldType != nil {
            map["dlfFieldType"] = self.dlfFieldType!
        }
        if self.fieldName != nil {
            map["fieldName"] = self.fieldName!
        }
        if self.isPrimaryKey != nil {
            map["isPrimaryKey"] = self.isPrimaryKey!
        }
        if self.isSupported != nil {
            map["isSupported"] = self.isSupported!
        }
        if self.isVectorField != nil {
            map["isVectorField"] = self.isVectorField!
        }
        if self.milvusFieldType != nil {
            map["milvusFieldType"] = self.milvusFieldType!
        }
        if self.nullable != nil {
            map["nullable"] = self.nullable!
        }
        if self.unsupportedReason != nil {
            map["unsupportedReason"] = self.unsupportedReason!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["comment"] as? String {
            self.comment = value
        }
        if let value = dict["dimension"] as? Int32 {
            self.dimension = value
        }
        if let value = dict["dlfFieldType"] as? String {
            self.dlfFieldType = value
        }
        if let value = dict["fieldName"] as? String {
            self.fieldName = value
        }
        if let value = dict["isPrimaryKey"] as? Bool {
            self.isPrimaryKey = value
        }
        if let value = dict["isSupported"] as? Bool {
            self.isSupported = value
        }
        if let value = dict["isVectorField"] as? Bool {
            self.isVectorField = value
        }
        if let value = dict["milvusFieldType"] as? String {
            self.milvusFieldType = value
        }
        if let value = dict["nullable"] as? Bool {
            self.nullable = value
        }
        if let value = dict["unsupportedReason"] as? String {
            self.unsupportedReason = value
        }
    }
}

public class DlfInstance : Tea.TeaModel {
    public var instanceId: String?

    public var instanceName: String?

    public var instanceType: String?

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
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.instanceName != nil {
            map["instanceName"] = self.instanceName!
        }
        if self.instanceType != nil {
            map["instanceType"] = self.instanceType!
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
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["instanceName"] as? String {
            self.instanceName = value
        }
        if let value = dict["instanceType"] as? String {
            self.instanceType = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class DlfTable : Tea.TeaModel {
    public var description_: String?

    public var location: String?

    public var tableFormat: String?

    public var tableName: String?

    public var tableType: String?

    public override init() {
        super.init()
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
        if self.location != nil {
            map["location"] = self.location!
        }
        if self.tableFormat != nil {
            map["tableFormat"] = self.tableFormat!
        }
        if self.tableName != nil {
            map["tableName"] = self.tableName!
        }
        if self.tableType != nil {
            map["tableType"] = self.tableType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["location"] as? String {
            self.location = value
        }
        if let value = dict["tableFormat"] as? String {
            self.tableFormat = value
        }
        if let value = dict["tableName"] as? String {
            self.tableName = value
        }
        if let value = dict["tableType"] as? String {
            self.tableType = value
        }
    }
}

public class InstanceDetail : Tea.TeaModel {
    public class Components : Tea.TeaModel {
        public class DataDisk : Tea.TeaModel {
            public var enabled: Bool?

            public var performanceLevel: String?

            public var size: Int32?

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
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.performanceLevel != nil {
                    map["performanceLevel"] = self.performanceLevel!
                }
                if self.size != nil {
                    map["size"] = self.size!
                }
                if self.storageClass != nil {
                    map["storageClass"] = self.storageClass!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["performanceLevel"] as? String {
                    self.performanceLevel = value
                }
                if let value = dict["size"] as? Int32 {
                    self.size = value
                }
                if let value = dict["storageClass"] as? String {
                    self.storageClass = value
                }
            }
        }
        public class PodsList : Tea.TeaModel {
            public var podId: String?

            public var podName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.podId != nil {
                    map["podId"] = self.podId!
                }
                if self.podName != nil {
                    map["podName"] = self.podName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["podId"] as? String {
                    self.podId = value
                }
                if let value = dict["podName"] as? String {
                    self.podName = value
                }
            }
        }
        public var cuNum: Int32?

        public var cuType: String?

        public var dataDisk: InstanceDetail.Components.DataDisk?

        public var diskSizeType: String?

        public var payType: String?

        public var podsList: [InstanceDetail.Components.PodsList]?

        public var replica: Int32?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.dataDisk?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cuNum != nil {
                map["cuNum"] = self.cuNum!
            }
            if self.cuType != nil {
                map["cuType"] = self.cuType!
            }
            if self.dataDisk != nil {
                map["dataDisk"] = self.dataDisk?.toMap()
            }
            if self.diskSizeType != nil {
                map["diskSizeType"] = self.diskSizeType!
            }
            if self.payType != nil {
                map["payType"] = self.payType!
            }
            if self.podsList != nil {
                var tmp : [Any] = []
                for k in self.podsList! {
                    tmp.append(k.toMap())
                }
                map["podsList"] = tmp
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cuNum"] as? Int32 {
                self.cuNum = value
            }
            if let value = dict["cuType"] as? String {
                self.cuType = value
            }
            if let value = dict["dataDisk"] as? [String: Any?] {
                var model = InstanceDetail.Components.DataDisk()
                model.fromMap(value)
                self.dataDisk = model
            }
            if let value = dict["diskSizeType"] as? String {
                self.diskSizeType = value
            }
            if let value = dict["payType"] as? String {
                self.payType = value
            }
            if let value = dict["podsList"] as? [Any?] {
                var tmp : [InstanceDetail.Components.PodsList] = []
                for v in value {
                    if v != nil {
                        var model = InstanceDetail.Components.PodsList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.podsList = tmp
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
            if let value = dict["type"] as? String {
                self.type = value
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
    public class VSwitchIds : Tea.TeaModel {
        public var vswId: String?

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
            if self.vswId != nil {
                map["vswId"] = self.vswId!
            }
            if self.zoneId != nil {
                map["zoneId"] = self.zoneId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["vswId"] as? String {
                self.vswId = value
            }
            if let value = dict["zoneId"] as? String {
                self.zoneId = value
            }
        }
    }
    public var autoBackup: Bool?

    public var components: [InstanceDetail.Components]?

    public var configuration: String?

    public var createTime: String?

    public var dbVersion: String?

    public var encrypted: Bool?

    public var expireTime: String?

    public var ha: Bool?

    public var instanceId: String?

    public var instanceName: String?

    public var kmsKeyId: String?

    public var multiZoneMode: String?

    public var orderId: String?

    public var paymentType: String?

    public var regionId: String?

    public var resourceGroupId: String?

    public var runningTime: Int64?

    public var securityGroupIds: [String]?

    public var status: String?

    public var tags: [InstanceDetail.Tags]?

    public var vSwitchIds: [InstanceDetail.VSwitchIds]?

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
        if self.autoBackup != nil {
            map["autoBackup"] = self.autoBackup!
        }
        if self.components != nil {
            var tmp : [Any] = []
            for k in self.components! {
                tmp.append(k.toMap())
            }
            map["components"] = tmp
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.dbVersion != nil {
            map["dbVersion"] = self.dbVersion!
        }
        if self.encrypted != nil {
            map["encrypted"] = self.encrypted!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.ha != nil {
            map["ha"] = self.ha!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.instanceName != nil {
            map["instanceName"] = self.instanceName!
        }
        if self.kmsKeyId != nil {
            map["kmsKeyId"] = self.kmsKeyId!
        }
        if self.multiZoneMode != nil {
            map["multiZoneMode"] = self.multiZoneMode!
        }
        if self.orderId != nil {
            map["orderId"] = self.orderId!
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
        if self.runningTime != nil {
            map["runningTime"] = self.runningTime!
        }
        if self.securityGroupIds != nil {
            map["securityGroupIds"] = self.securityGroupIds!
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
        if self.vSwitchIds != nil {
            var tmp : [Any] = []
            for k in self.vSwitchIds! {
                tmp.append(k.toMap())
            }
            map["vSwitchIds"] = tmp
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        if self.zoneId != nil {
            map["zoneId"] = self.zoneId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["autoBackup"] as? Bool {
            self.autoBackup = value
        }
        if let value = dict["components"] as? [Any?] {
            var tmp : [InstanceDetail.Components] = []
            for v in value {
                if v != nil {
                    var model = InstanceDetail.Components()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.components = tmp
        }
        if let value = dict["configuration"] as? String {
            self.configuration = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["dbVersion"] as? String {
            self.dbVersion = value
        }
        if let value = dict["encrypted"] as? Bool {
            self.encrypted = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["ha"] as? Bool {
            self.ha = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["instanceName"] as? String {
            self.instanceName = value
        }
        if let value = dict["kmsKeyId"] as? String {
            self.kmsKeyId = value
        }
        if let value = dict["multiZoneMode"] as? String {
            self.multiZoneMode = value
        }
        if let value = dict["orderId"] as? String {
            self.orderId = value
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
        if let value = dict["runningTime"] as? Int64 {
            self.runningTime = value
        }
        if let value = dict["securityGroupIds"] as? [String] {
            self.securityGroupIds = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [InstanceDetail.Tags] = []
            for v in value {
                if v != nil {
                    var model = InstanceDetail.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["vSwitchIds"] as? [Any?] {
            var tmp : [InstanceDetail.VSwitchIds] = []
            for v in value {
                if v != nil {
                    var model = InstanceDetail.VSwitchIds()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.vSwitchIds = tmp
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
        if let value = dict["zoneId"] as? String {
            self.zoneId = value
        }
    }
}

public class MigrationSource : Tea.TeaModel {
    public class AuthInfo : Tea.TeaModel {
        public var authType: String?

        public var password: String?

        public var token: String?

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
            if self.authType != nil {
                map["authType"] = self.authType!
            }
            if self.password != nil {
                map["password"] = self.password!
            }
            if self.token != nil {
                map["token"] = self.token!
            }
            if self.username != nil {
                map["username"] = self.username!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["authType"] as? String {
                self.authType = value
            }
            if let value = dict["password"] as? String {
                self.password = value
            }
            if let value = dict["token"] as? String {
                self.token = value
            }
            if let value = dict["username"] as? String {
                self.username = value
            }
        }
    }
    public class Endpoint : Tea.TeaModel {
        public var endpoint: String?

        public var port: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.endpoint != nil {
                map["endpoint"] = self.endpoint!
            }
            if self.port != nil {
                map["port"] = self.port!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["endpoint"] as? String {
                self.endpoint = value
            }
            if let value = dict["port"] as? String {
                self.port = value
            }
        }
    }
    public var authInfo: MigrationSource.AuthInfo?

    public var database: String?

    public var endpoint: MigrationSource.Endpoint?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.authInfo?.validate()
        try self.endpoint?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authInfo != nil {
            map["authInfo"] = self.authInfo?.toMap()
        }
        if self.database != nil {
            map["database"] = self.database!
        }
        if self.endpoint != nil {
            map["endpoint"] = self.endpoint?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["authInfo"] as? [String: Any?] {
            var model = MigrationSource.AuthInfo()
            model.fromMap(value)
            self.authInfo = model
        }
        if let value = dict["database"] as? String {
            self.database = value
        }
        if let value = dict["endpoint"] as? [String: Any?] {
            var model = MigrationSource.Endpoint()
            model.fromMap(value)
            self.endpoint = model
        }
    }
}

public class PriceInfo : Tea.TeaModel {
    public class MaxPriceModules : Tea.TeaModel {
        public var originalAmount: String?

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
            if self.originalAmount != nil {
                map["originalAmount"] = self.originalAmount!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["originalAmount"] as? String {
                self.originalAmount = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public class PriceModules : Tea.TeaModel {
        public var originalAmount: String?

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
            if self.originalAmount != nil {
                map["originalAmount"] = self.originalAmount!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["originalAmount"] as? String {
                self.originalAmount = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public class Rules : Tea.TeaModel {
        public var amount: String?

        public var name: String?

        public var ruleId: String?

        public override init() {
            super.init()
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
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.ruleId != nil {
                map["ruleId"] = self.ruleId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["amount"] as? String {
                self.amount = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["ruleId"] as? String {
                self.ruleId = value
            }
        }
    }
    public var currency: String?

    public var discountAmount: String?

    public var maxCu: Int32?

    public var maxDiscountAmount: String?

    public var maxOriginalAmount: String?

    public var maxPriceModules: [PriceInfo.MaxPriceModules]?

    public var maxTaxAmount: String?

    public var maxTradeAmount: String?

    public var minCu: Int32?

    public var optionalPromotions: [PromotionInfo]?

    public var originalAmount: String?

    public var priceModules: [PriceInfo.PriceModules]?

    public var resizeDirection: String?

    public var resizeItems: [String: String]?

    public var resizePreviewId: String?

    public var rules: [PriceInfo.Rules]?

    public var taxAmount: String?

    public var tradeAmount: String?

    public override init() {
        super.init()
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
        if self.discountAmount != nil {
            map["discountAmount"] = self.discountAmount!
        }
        if self.maxCu != nil {
            map["maxCu"] = self.maxCu!
        }
        if self.maxDiscountAmount != nil {
            map["maxDiscountAmount"] = self.maxDiscountAmount!
        }
        if self.maxOriginalAmount != nil {
            map["maxOriginalAmount"] = self.maxOriginalAmount!
        }
        if self.maxPriceModules != nil {
            var tmp : [Any] = []
            for k in self.maxPriceModules! {
                tmp.append(k.toMap())
            }
            map["maxPriceModules"] = tmp
        }
        if self.maxTaxAmount != nil {
            map["maxTaxAmount"] = self.maxTaxAmount!
        }
        if self.maxTradeAmount != nil {
            map["maxTradeAmount"] = self.maxTradeAmount!
        }
        if self.minCu != nil {
            map["minCu"] = self.minCu!
        }
        if self.optionalPromotions != nil {
            var tmp : [Any] = []
            for k in self.optionalPromotions! {
                tmp.append(k.toMap())
            }
            map["optionalPromotions"] = tmp
        }
        if self.originalAmount != nil {
            map["originalAmount"] = self.originalAmount!
        }
        if self.priceModules != nil {
            var tmp : [Any] = []
            for k in self.priceModules! {
                tmp.append(k.toMap())
            }
            map["priceModules"] = tmp
        }
        if self.resizeDirection != nil {
            map["resizeDirection"] = self.resizeDirection!
        }
        if self.resizeItems != nil {
            map["resizeItems"] = self.resizeItems!
        }
        if self.resizePreviewId != nil {
            map["resizePreviewId"] = self.resizePreviewId!
        }
        if self.rules != nil {
            var tmp : [Any] = []
            for k in self.rules! {
                tmp.append(k.toMap())
            }
            map["rules"] = tmp
        }
        if self.taxAmount != nil {
            map["taxAmount"] = self.taxAmount!
        }
        if self.tradeAmount != nil {
            map["tradeAmount"] = self.tradeAmount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["currency"] as? String {
            self.currency = value
        }
        if let value = dict["discountAmount"] as? String {
            self.discountAmount = value
        }
        if let value = dict["maxCu"] as? Int32 {
            self.maxCu = value
        }
        if let value = dict["maxDiscountAmount"] as? String {
            self.maxDiscountAmount = value
        }
        if let value = dict["maxOriginalAmount"] as? String {
            self.maxOriginalAmount = value
        }
        if let value = dict["maxPriceModules"] as? [Any?] {
            var tmp : [PriceInfo.MaxPriceModules] = []
            for v in value {
                if v != nil {
                    var model = PriceInfo.MaxPriceModules()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.maxPriceModules = tmp
        }
        if let value = dict["maxTaxAmount"] as? String {
            self.maxTaxAmount = value
        }
        if let value = dict["maxTradeAmount"] as? String {
            self.maxTradeAmount = value
        }
        if let value = dict["minCu"] as? Int32 {
            self.minCu = value
        }
        if let value = dict["optionalPromotions"] as? [Any?] {
            var tmp : [PromotionInfo] = []
            for v in value {
                if v != nil {
                    var model = PromotionInfo()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.optionalPromotions = tmp
        }
        if let value = dict["originalAmount"] as? String {
            self.originalAmount = value
        }
        if let value = dict["priceModules"] as? [Any?] {
            var tmp : [PriceInfo.PriceModules] = []
            for v in value {
                if v != nil {
                    var model = PriceInfo.PriceModules()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.priceModules = tmp
        }
        if let value = dict["resizeDirection"] as? String {
            self.resizeDirection = value
        }
        if let value = dict["resizeItems"] as? [String: String] {
            self.resizeItems = value
        }
        if let value = dict["resizePreviewId"] as? String {
            self.resizePreviewId = value
        }
        if let value = dict["rules"] as? [Any?] {
            var tmp : [PriceInfo.Rules] = []
            for v in value {
                if v != nil {
                    var model = PriceInfo.Rules()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rules = tmp
        }
        if let value = dict["taxAmount"] as? String {
            self.taxAmount = value
        }
        if let value = dict["tradeAmount"] as? String {
            self.tradeAmount = value
        }
    }
}

public class PromotionInfo : Tea.TeaModel {
    public var canPromFee: String?

    public var isSelected: Bool?

    public var promotionDesc: String?

    public var promotionName: String?

    public var promotionOptionCode: String?

    public var promotionOptionNo: String?

    public var selected: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.canPromFee != nil {
            map["canPromFee"] = self.canPromFee!
        }
        if self.isSelected != nil {
            map["isSelected"] = self.isSelected!
        }
        if self.promotionDesc != nil {
            map["promotionDesc"] = self.promotionDesc!
        }
        if self.promotionName != nil {
            map["promotionName"] = self.promotionName!
        }
        if self.promotionOptionCode != nil {
            map["promotionOptionCode"] = self.promotionOptionCode!
        }
        if self.promotionOptionNo != nil {
            map["promotionOptionNo"] = self.promotionOptionNo!
        }
        if self.selected != nil {
            map["selected"] = self.selected!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["canPromFee"] as? String {
            self.canPromFee = value
        }
        if let value = dict["isSelected"] as? Bool {
            self.isSelected = value
        }
        if let value = dict["promotionDesc"] as? String {
            self.promotionDesc = value
        }
        if let value = dict["promotionName"] as? String {
            self.promotionName = value
        }
        if let value = dict["promotionOptionCode"] as? String {
            self.promotionOptionCode = value
        }
        if let value = dict["promotionOptionNo"] as? String {
            self.promotionOptionNo = value
        }
        if let value = dict["selected"] as? Bool {
            self.selected = value
        }
    }
}

public class RamAccount : Tea.TeaModel {
    public var bindable: Bool?

    public var displayName: String?

    public var uid: String?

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
        if self.bindable != nil {
            map["bindable"] = self.bindable!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.uid != nil {
            map["uid"] = self.uid!
        }
        if self.userName != nil {
            map["userName"] = self.userName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["bindable"] as? Bool {
            self.bindable = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["uid"] as? String {
            self.uid = value
        }
        if let value = dict["userName"] as? String {
            self.userName = value
        }
    }
}

public class RamBindingEntry : Tea.TeaModel {
    public var boundUid: String?

    public var boundUserName: String?

    public var milvusUsername: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.boundUid != nil {
            map["boundUid"] = self.boundUid!
        }
        if self.boundUserName != nil {
            map["boundUserName"] = self.boundUserName!
        }
        if self.milvusUsername != nil {
            map["milvusUsername"] = self.milvusUsername!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["boundUid"] as? String {
            self.boundUid = value
        }
        if let value = dict["boundUserName"] as? String {
            self.boundUserName = value
        }
        if let value = dict["milvusUsername"] as? String {
            self.milvusUsername = value
        }
    }
}

public class ScalingActivity : Tea.TeaModel {
    public var componentTypes: String?

    public var description_: String?

    public var endTime: String?

    public var instanceId: String?

    public var policyType: String?

    public var scalingActivityId: String?

    public var scalingActivityState: String?

    public var scalingPolicyId: String?

    public var scalingRuleDetail: String?

    public var scalingRuleId: String?

    public var scalingRuleName: String?

    public var startTime: String?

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
        if self.componentTypes != nil {
            map["componentTypes"] = self.componentTypes!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.endTime != nil {
            map["endTime"] = self.endTime!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.policyType != nil {
            map["policyType"] = self.policyType!
        }
        if self.scalingActivityId != nil {
            map["scalingActivityId"] = self.scalingActivityId!
        }
        if self.scalingActivityState != nil {
            map["scalingActivityState"] = self.scalingActivityState!
        }
        if self.scalingPolicyId != nil {
            map["scalingPolicyId"] = self.scalingPolicyId!
        }
        if self.scalingRuleDetail != nil {
            map["scalingRuleDetail"] = self.scalingRuleDetail!
        }
        if self.scalingRuleId != nil {
            map["scalingRuleId"] = self.scalingRuleId!
        }
        if self.scalingRuleName != nil {
            map["scalingRuleName"] = self.scalingRuleName!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.timeZone != nil {
            map["timeZone"] = self.timeZone!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["componentTypes"] as? String {
            self.componentTypes = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["endTime"] as? String {
            self.endTime = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["policyType"] as? String {
            self.policyType = value
        }
        if let value = dict["scalingActivityId"] as? String {
            self.scalingActivityId = value
        }
        if let value = dict["scalingActivityState"] as? String {
            self.scalingActivityState = value
        }
        if let value = dict["scalingPolicyId"] as? String {
            self.scalingPolicyId = value
        }
        if let value = dict["scalingRuleDetail"] as? String {
            self.scalingRuleDetail = value
        }
        if let value = dict["scalingRuleId"] as? String {
            self.scalingRuleId = value
        }
        if let value = dict["scalingRuleName"] as? String {
            self.scalingRuleName = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["timeZone"] as? String {
            self.timeZone = value
        }
    }
}

public class ScalingRule : Tea.TeaModel {
    public class AdjustInfos : Tea.TeaModel {
        public var componentType: String?

        public var targetValue: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.componentType != nil {
                map["componentType"] = self.componentType!
            }
            if self.targetValue != nil {
                map["targetValue"] = self.targetValue!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["componentType"] as? String {
                self.componentType = value
            }
            if let value = dict["targetValue"] as? String {
                self.targetValue = value
            }
        }
    }
    public var adjustInfos: [ScalingRule.AdjustInfos]?

    public var cronStr: String?

    public var disabled: Bool?

    public var endTime: Int64?

    public var ruleId: String?

    public var scalingRuleName: String?

    public var startTime: Int64?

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
        if self.adjustInfos != nil {
            var tmp : [Any] = []
            for k in self.adjustInfos! {
                tmp.append(k.toMap())
            }
            map["adjustInfos"] = tmp
        }
        if self.cronStr != nil {
            map["cronStr"] = self.cronStr!
        }
        if self.disabled != nil {
            map["disabled"] = self.disabled!
        }
        if self.endTime != nil {
            map["endTime"] = self.endTime!
        }
        if self.ruleId != nil {
            map["ruleId"] = self.ruleId!
        }
        if self.scalingRuleName != nil {
            map["scalingRuleName"] = self.scalingRuleName!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.timeZone != nil {
            map["timeZone"] = self.timeZone!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["adjustInfos"] as? [Any?] {
            var tmp : [ScalingRule.AdjustInfos] = []
            for v in value {
                if v != nil {
                    var model = ScalingRule.AdjustInfos()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.adjustInfos = tmp
        }
        if let value = dict["cronStr"] as? String {
            self.cronStr = value
        }
        if let value = dict["disabled"] as? Bool {
            self.disabled = value
        }
        if let value = dict["endTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["ruleId"] as? String {
            self.ruleId = value
        }
        if let value = dict["scalingRuleName"] as? String {
            self.scalingRuleName = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["timeZone"] as? String {
            self.timeZone = value
        }
    }
}

public class OpenStructDlfSnapshotDto : Tea.TeaModel {
    public var changelogRecordCount: Int64?

    public var commitKind: String?

    public var deltaRecordCount: Int64?

    public var schemaId: Int64?

    public var snapshotId: Int64?

    public var snapshotIdString: String?

    public var timeMillis: Int64?

    public var totalRecordCount: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.changelogRecordCount != nil {
            map["changelogRecordCount"] = self.changelogRecordCount!
        }
        if self.commitKind != nil {
            map["commitKind"] = self.commitKind!
        }
        if self.deltaRecordCount != nil {
            map["deltaRecordCount"] = self.deltaRecordCount!
        }
        if self.schemaId != nil {
            map["schemaId"] = self.schemaId!
        }
        if self.snapshotId != nil {
            map["snapshotId"] = self.snapshotId!
        }
        if self.snapshotIdString != nil {
            map["snapshotIdString"] = self.snapshotIdString!
        }
        if self.timeMillis != nil {
            map["timeMillis"] = self.timeMillis!
        }
        if self.totalRecordCount != nil {
            map["totalRecordCount"] = self.totalRecordCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["changelogRecordCount"] as? Int64 {
            self.changelogRecordCount = value
        }
        if let value = dict["commitKind"] as? String {
            self.commitKind = value
        }
        if let value = dict["deltaRecordCount"] as? Int64 {
            self.deltaRecordCount = value
        }
        if let value = dict["schemaId"] as? Int64 {
            self.schemaId = value
        }
        if let value = dict["snapshotId"] as? Int64 {
            self.snapshotId = value
        }
        if let value = dict["snapshotIdString"] as? String {
            self.snapshotIdString = value
        }
        if let value = dict["timeMillis"] as? Int64 {
            self.timeMillis = value
        }
        if let value = dict["totalRecordCount"] as? Int64 {
            self.totalRecordCount = value
        }
    }
}

public class OpenStructDlfTagDto : Tea.TeaModel {
    public var snapshotId: Int64?

    public var snapshotIdString: String?

    public var tagName: String?

    public var timeMillis: Int64?

    public var totalRecordCount: Int64?

    public override init() {
        super.init()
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
        if self.snapshotIdString != nil {
            map["snapshotIdString"] = self.snapshotIdString!
        }
        if self.tagName != nil {
            map["tagName"] = self.tagName!
        }
        if self.timeMillis != nil {
            map["timeMillis"] = self.timeMillis!
        }
        if self.totalRecordCount != nil {
            map["totalRecordCount"] = self.totalRecordCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["snapshotId"] as? Int64 {
            self.snapshotId = value
        }
        if let value = dict["snapshotIdString"] as? String {
            self.snapshotIdString = value
        }
        if let value = dict["tagName"] as? String {
            self.tagName = value
        }
        if let value = dict["timeMillis"] as? Int64 {
            self.timeMillis = value
        }
        if let value = dict["totalRecordCount"] as? Int64 {
            self.totalRecordCount = value
        }
    }
}

public class ChangeResourceGroupRequest : Tea.TeaModel {
    public var newResourceGroupId: String?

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
        if self.newResourceGroupId != nil {
            map["NewResourceGroupId"] = self.newResourceGroupId!
        }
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
        if let value = dict["NewResourceGroupId"] as? String {
            self.newResourceGroupId = value
        }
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

public class ChangeResourceGroupResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: Bool?

    public var errCode: String?

    public var errMessage: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.errCode != nil {
            map["ErrCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? Bool {
            self.data = value
        }
        if let value = dict["ErrCode"] as? String {
            self.errCode = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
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

public class CreateAclGroupRequest : Tea.TeaModel {
    public var cidrs: String?

    public var groupName: String?

    public var instanceId: String?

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
        if self.cidrs != nil {
            map["cidrs"] = self.cidrs!
        }
        if self.groupName != nil {
            map["groupName"] = self.groupName!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cidrs"] as? String {
            self.cidrs = value
        }
        if let value = dict["groupName"] as? String {
            self.groupName = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class CreateAclGroupResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: Bool?

    public var errCode: String?

    public var errMessage: String?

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
        if self.accessDeniedDetail != nil {
            map["accessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["data"] = self.data!
        }
        if self.errCode != nil {
            map["errCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["errMessage"] = self.errMessage!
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
        if let value = dict["accessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["data"] as? Bool {
            self.data = value
        }
        if let value = dict["errCode"] as? String {
            self.errCode = value
        }
        if let value = dict["errMessage"] as? String {
            self.errMessage = value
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

public class CreateAclGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateAclGroupResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateAclGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDefaultRoleResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: Bool?

    public var errCode: String?

    public var errMessage: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.errCode != nil {
            map["ErrCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? Bool {
            self.data = value
        }
        if let value = dict["ErrCode"] as? String {
            self.errCode = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateDefaultRoleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDefaultRoleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateDefaultRoleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateInstanceRequest : Tea.TeaModel {
    public class BackupRestoreInfo : Tea.TeaModel {
        public var backupId: String?

        public var backupName: String?

        public var sourceClusterId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.backupId != nil {
                map["backupId"] = self.backupId!
            }
            if self.backupName != nil {
                map["backupName"] = self.backupName!
            }
            if self.sourceClusterId != nil {
                map["sourceClusterId"] = self.sourceClusterId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["backupId"] as? String {
                self.backupId = value
            }
            if let value = dict["backupName"] as? String {
                self.backupName = value
            }
            if let value = dict["sourceClusterId"] as? String {
                self.sourceClusterId = value
            }
        }
    }
    public class Components : Tea.TeaModel {
        public class DataDisk : Tea.TeaModel {
            public var enabled: Bool?

            public var performanceLevel: String?

            public var size: Int32?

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
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.performanceLevel != nil {
                    map["performanceLevel"] = self.performanceLevel!
                }
                if self.size != nil {
                    map["size"] = self.size!
                }
                if self.storageClass != nil {
                    map["storageClass"] = self.storageClass!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["performanceLevel"] as? String {
                    self.performanceLevel = value
                }
                if let value = dict["size"] as? Int32 {
                    self.size = value
                }
                if let value = dict["storageClass"] as? String {
                    self.storageClass = value
                }
            }
        }
        public var cuNum: Int32?

        public var cuType: String?

        public var dataDisk: CreateInstanceRequest.Components.DataDisk?

        public var diskSizeType: String?

        public var replica: Int32?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.dataDisk?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cuNum != nil {
                map["cuNum"] = self.cuNum!
            }
            if self.cuType != nil {
                map["cuType"] = self.cuType!
            }
            if self.dataDisk != nil {
                map["dataDisk"] = self.dataDisk?.toMap()
            }
            if self.diskSizeType != nil {
                map["diskSizeType"] = self.diskSizeType!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cuNum"] as? Int32 {
                self.cuNum = value
            }
            if let value = dict["cuType"] as? String {
                self.cuType = value
            }
            if let value = dict["dataDisk"] as? [String: Any?] {
                var model = CreateInstanceRequest.Components.DataDisk()
                model.fromMap(value)
                self.dataDisk = model
            }
            if let value = dict["diskSizeType"] as? String {
                self.diskSizeType = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
            if let value = dict["type"] as? String {
                self.type = value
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
    public class VSwitchIds : Tea.TeaModel {
        public var vswId: String?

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
            if self.vswId != nil {
                map["vswId"] = self.vswId!
            }
            if self.zoneId != nil {
                map["zoneId"] = self.zoneId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["vswId"] as? String {
                self.vswId = value
            }
            if let value = dict["zoneId"] as? String {
                self.zoneId = value
            }
        }
    }
    public var dryRun: Bool?

    public var regionId: String?

    public var aiFunction: Bool?

    public var autoBackup: Bool?

    public var autoPay: Bool?

    public var autoRenew: Bool?

    public var backupRestoreInfo: CreateInstanceRequest.BackupRestoreInfo?

    public var components: [CreateInstanceRequest.Components]?

    public var configuration: String?

    public var dbAdminPassword: String?

    public var dbVersion: String?

    public var encrypted: Bool?

    public var ha: Bool?

    public var instanceName: String?

    public var isMultiAzStorage: Bool?

    public var kmsKeyId: String?

    public var loadReplicas: Int32?

    public var multiZoneMode: String?

    public var nodeType: String?

    public var paymentDuration: Int32?

    public var paymentDurationUnit: String?

    public var paymentType: String?

    public var promotionNo: String?

    public var resourceGroupId: String?

    public var tags: [CreateInstanceRequest.Tags]?

    public var vSwitchIds: [CreateInstanceRequest.VSwitchIds]?

    public var vpcId: String?

    public var zoneId: String?

    public var clientToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.backupRestoreInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.aiFunction != nil {
            map["aiFunction"] = self.aiFunction!
        }
        if self.autoBackup != nil {
            map["autoBackup"] = self.autoBackup!
        }
        if self.autoPay != nil {
            map["autoPay"] = self.autoPay!
        }
        if self.autoRenew != nil {
            map["autoRenew"] = self.autoRenew!
        }
        if self.backupRestoreInfo != nil {
            map["backupRestoreInfo"] = self.backupRestoreInfo?.toMap()
        }
        if self.components != nil {
            var tmp : [Any] = []
            for k in self.components! {
                tmp.append(k.toMap())
            }
            map["components"] = tmp
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration!
        }
        if self.dbAdminPassword != nil {
            map["dbAdminPassword"] = self.dbAdminPassword!
        }
        if self.dbVersion != nil {
            map["dbVersion"] = self.dbVersion!
        }
        if self.encrypted != nil {
            map["encrypted"] = self.encrypted!
        }
        if self.ha != nil {
            map["ha"] = self.ha!
        }
        if self.instanceName != nil {
            map["instanceName"] = self.instanceName!
        }
        if self.isMultiAzStorage != nil {
            map["isMultiAzStorage"] = self.isMultiAzStorage!
        }
        if self.kmsKeyId != nil {
            map["kmsKeyId"] = self.kmsKeyId!
        }
        if self.loadReplicas != nil {
            map["loadReplicas"] = self.loadReplicas!
        }
        if self.multiZoneMode != nil {
            map["multiZoneMode"] = self.multiZoneMode!
        }
        if self.nodeType != nil {
            map["nodeType"] = self.nodeType!
        }
        if self.paymentDuration != nil {
            map["paymentDuration"] = self.paymentDuration!
        }
        if self.paymentDurationUnit != nil {
            map["paymentDurationUnit"] = self.paymentDurationUnit!
        }
        if self.paymentType != nil {
            map["paymentType"] = self.paymentType!
        }
        if self.promotionNo != nil {
            map["promotionNo"] = self.promotionNo!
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
        if self.vSwitchIds != nil {
            var tmp : [Any] = []
            for k in self.vSwitchIds! {
                tmp.append(k.toMap())
            }
            map["vSwitchIds"] = tmp
        }
        if self.vpcId != nil {
            map["vpcId"] = self.vpcId!
        }
        if self.zoneId != nil {
            map["zoneId"] = self.zoneId!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["aiFunction"] as? Bool {
            self.aiFunction = value
        }
        if let value = dict["autoBackup"] as? Bool {
            self.autoBackup = value
        }
        if let value = dict["autoPay"] as? Bool {
            self.autoPay = value
        }
        if let value = dict["autoRenew"] as? Bool {
            self.autoRenew = value
        }
        if let value = dict["backupRestoreInfo"] as? [String: Any?] {
            var model = CreateInstanceRequest.BackupRestoreInfo()
            model.fromMap(value)
            self.backupRestoreInfo = model
        }
        if let value = dict["components"] as? [Any?] {
            var tmp : [CreateInstanceRequest.Components] = []
            for v in value {
                if v != nil {
                    var model = CreateInstanceRequest.Components()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.components = tmp
        }
        if let value = dict["configuration"] as? String {
            self.configuration = value
        }
        if let value = dict["dbAdminPassword"] as? String {
            self.dbAdminPassword = value
        }
        if let value = dict["dbVersion"] as? String {
            self.dbVersion = value
        }
        if let value = dict["encrypted"] as? Bool {
            self.encrypted = value
        }
        if let value = dict["ha"] as? Bool {
            self.ha = value
        }
        if let value = dict["instanceName"] as? String {
            self.instanceName = value
        }
        if let value = dict["isMultiAzStorage"] as? Bool {
            self.isMultiAzStorage = value
        }
        if let value = dict["kmsKeyId"] as? String {
            self.kmsKeyId = value
        }
        if let value = dict["loadReplicas"] as? Int32 {
            self.loadReplicas = value
        }
        if let value = dict["multiZoneMode"] as? String {
            self.multiZoneMode = value
        }
        if let value = dict["nodeType"] as? String {
            self.nodeType = value
        }
        if let value = dict["paymentDuration"] as? Int32 {
            self.paymentDuration = value
        }
        if let value = dict["paymentDurationUnit"] as? String {
            self.paymentDurationUnit = value
        }
        if let value = dict["paymentType"] as? String {
            self.paymentType = value
        }
        if let value = dict["promotionNo"] as? String {
            self.promotionNo = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [CreateInstanceRequest.Tags] = []
            for v in value {
                if v != nil {
                    var model = CreateInstanceRequest.Tags()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tags = tmp
        }
        if let value = dict["vSwitchIds"] as? [Any?] {
            var tmp : [CreateInstanceRequest.VSwitchIds] = []
            for v in value {
                if v != nil {
                    var model = CreateInstanceRequest.VSwitchIds()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.vSwitchIds = tmp
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
        if let value = dict["zoneId"] as? String {
            self.zoneId = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateInstanceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var instanceId: String?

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
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.orderId != nil {
                map["orderId"] = self.orderId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["orderId"] as? String {
                self.orderId = value
            }
        }
    }
    public var requestId: String?

    public var data: CreateInstanceResponseBody.Data?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateInstanceResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateInstanceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateInstanceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateInstanceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteInstanceRequest : Tea.TeaModel {
    public var regionId: String?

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
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class DeleteInstanceResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var instanceId: String?

    public var orderId: String?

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
            map["RequestId"] = self.requestId!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.orderId != nil {
            map["orderId"] = self.orderId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["orderId"] as? String {
            self.orderId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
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

public class DescribeAccessControlListRequest : Tea.TeaModel {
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
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class DescribeAccessControlListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var aclId: String?

        public var cidr: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aclId != nil {
                map["AclId"] = self.aclId!
            }
            if self.cidr != nil {
                map["Cidr"] = self.cidr!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AclId"] as? String {
                self.aclId = value
            }
            if let value = dict["Cidr"] as? [String] {
                self.cidr = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var data: DescribeAccessControlListResponseBody.Data?

    public var errMessage: String?

    public var errorCode: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.errorCode != nil {
            map["ErrorCode"] = self.errorCode!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = DescribeAccessControlListResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["ErrorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeAccessControlListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeAccessControlListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeAccessControlListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeInstanceConfigsRequest : Tea.TeaModel {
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
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class DescribeInstanceConfigsResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: [UInt8]?

    public var errCode: String?

    public var errMessage: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.errCode != nil {
            map["ErrCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? [UInt8] {
            self.data = value
        }
        if let value = dict["ErrCode"] as? String {
            self.errCode = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeInstanceConfigsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeInstanceConfigsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeInstanceConfigsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetInstanceRequest : Tea.TeaModel {
    public var regionId: String?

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
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class GetInstanceResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var instance: InstanceDetail?

    public var success: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.instance?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.instance != nil {
            map["instance"] = self.instance?.toMap()
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["instance"] as? [String: Any?] {
            var model = InstanceDetail()
            model.fromMap(value)
            self.instance = model
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
    }
}

public class GetInstanceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetInstanceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetInstanceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetInstanceDetailRequest : Tea.TeaModel {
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
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class GetInstanceDetailResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ClusterInfo : Tea.TeaModel {
            public class MilvusResourceInfoList : Tea.TeaModel {
                public class PodsList : Tea.TeaModel {
                    public var podId: String?

                    public var podName: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.podId != nil {
                            map["podId"] = self.podId!
                        }
                        if self.podName != nil {
                            map["podName"] = self.podName!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["podId"] as? String {
                            self.podId = value
                        }
                        if let value = dict["podName"] as? String {
                            self.podName = value
                        }
                    }
                }
                public var componentType: String?

                public var cuNum: Int32?

                public var cuRatio: Int32?

                public var diskSize: Int32?

                public var diskType: String?

                public var payType: String?

                public var replica: Int32?

                public var zoneId: String?

                public var dataDiskEnabled: Bool?

                public var dataDiskSize: Int32?

                public var dataDiskStorageClass: String?

                public var podsList: [GetInstanceDetailResponseBody.Data.ClusterInfo.MilvusResourceInfoList.PodsList]?

                public var serviceLocalDisk: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.componentType != nil {
                        map["ComponentType"] = self.componentType!
                    }
                    if self.cuNum != nil {
                        map["CuNum"] = self.cuNum!
                    }
                    if self.cuRatio != nil {
                        map["CuRatio"] = self.cuRatio!
                    }
                    if self.diskSize != nil {
                        map["DiskSize"] = self.diskSize!
                    }
                    if self.diskType != nil {
                        map["DiskType"] = self.diskType!
                    }
                    if self.payType != nil {
                        map["PayType"] = self.payType!
                    }
                    if self.replica != nil {
                        map["Replica"] = self.replica!
                    }
                    if self.zoneId != nil {
                        map["ZoneId"] = self.zoneId!
                    }
                    if self.dataDiskEnabled != nil {
                        map["dataDiskEnabled"] = self.dataDiskEnabled!
                    }
                    if self.dataDiskSize != nil {
                        map["dataDiskSize"] = self.dataDiskSize!
                    }
                    if self.dataDiskStorageClass != nil {
                        map["dataDiskStorageClass"] = self.dataDiskStorageClass!
                    }
                    if self.podsList != nil {
                        var tmp : [Any] = []
                        for k in self.podsList! {
                            tmp.append(k.toMap())
                        }
                        map["podsList"] = tmp
                    }
                    if self.serviceLocalDisk != nil {
                        map["serviceLocalDisk"] = self.serviceLocalDisk!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ComponentType"] as? String {
                        self.componentType = value
                    }
                    if let value = dict["CuNum"] as? Int32 {
                        self.cuNum = value
                    }
                    if let value = dict["CuRatio"] as? Int32 {
                        self.cuRatio = value
                    }
                    if let value = dict["DiskSize"] as? Int32 {
                        self.diskSize = value
                    }
                    if let value = dict["DiskType"] as? String {
                        self.diskType = value
                    }
                    if let value = dict["PayType"] as? String {
                        self.payType = value
                    }
                    if let value = dict["Replica"] as? Int32 {
                        self.replica = value
                    }
                    if let value = dict["ZoneId"] as? String {
                        self.zoneId = value
                    }
                    if let value = dict["dataDiskEnabled"] as? Bool {
                        self.dataDiskEnabled = value
                    }
                    if let value = dict["dataDiskSize"] as? Int32 {
                        self.dataDiskSize = value
                    }
                    if let value = dict["dataDiskStorageClass"] as? String {
                        self.dataDiskStorageClass = value
                    }
                    if let value = dict["podsList"] as? [Any?] {
                        var tmp : [GetInstanceDetailResponseBody.Data.ClusterInfo.MilvusResourceInfoList.PodsList] = []
                        for v in value {
                            if v != nil {
                                var model = GetInstanceDetailResponseBody.Data.ClusterInfo.MilvusResourceInfoList.PodsList()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.podsList = tmp
                    }
                    if let value = dict["serviceLocalDisk"] as? Bool {
                        self.serviceLocalDisk = value
                    }
                }
            }
            public var attuPort: Int32?

            public var caCertUrl: String?

            public var certificateTrust: String?

            public var internetUrl: String?

            public var intranetUrl: String?

            public var milvusResourceInfoList: [GetInstanceDetailResponseBody.Data.ClusterInfo.MilvusResourceInfoList]?

            public var ossStorageSize: String?

            public var ossStorageTimestamp: Int64?

            public var proxyPort: Int32?

            public var secureInternetUrl: String?

            public var secureIntranetUrl: String?

            public var secureProxyPort: Int32?

            public var totalCuNum: Int32?

            public var totalDiskSize: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.attuPort != nil {
                    map["AttuPort"] = self.attuPort!
                }
                if self.caCertUrl != nil {
                    map["CaCertUrl"] = self.caCertUrl!
                }
                if self.certificateTrust != nil {
                    map["CertificateTrust"] = self.certificateTrust!
                }
                if self.internetUrl != nil {
                    map["InternetUrl"] = self.internetUrl!
                }
                if self.intranetUrl != nil {
                    map["IntranetUrl"] = self.intranetUrl!
                }
                if self.milvusResourceInfoList != nil {
                    var tmp : [Any] = []
                    for k in self.milvusResourceInfoList! {
                        tmp.append(k.toMap())
                    }
                    map["MilvusResourceInfoList"] = tmp
                }
                if self.ossStorageSize != nil {
                    map["OssStorageSize"] = self.ossStorageSize!
                }
                if self.ossStorageTimestamp != nil {
                    map["OssStorageTimestamp"] = self.ossStorageTimestamp!
                }
                if self.proxyPort != nil {
                    map["ProxyPort"] = self.proxyPort!
                }
                if self.secureInternetUrl != nil {
                    map["SecureInternetUrl"] = self.secureInternetUrl!
                }
                if self.secureIntranetUrl != nil {
                    map["SecureIntranetUrl"] = self.secureIntranetUrl!
                }
                if self.secureProxyPort != nil {
                    map["SecureProxyPort"] = self.secureProxyPort!
                }
                if self.totalCuNum != nil {
                    map["TotalCuNum"] = self.totalCuNum!
                }
                if self.totalDiskSize != nil {
                    map["TotalDiskSize"] = self.totalDiskSize!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AttuPort"] as? Int32 {
                    self.attuPort = value
                }
                if let value = dict["CaCertUrl"] as? String {
                    self.caCertUrl = value
                }
                if let value = dict["CertificateTrust"] as? String {
                    self.certificateTrust = value
                }
                if let value = dict["InternetUrl"] as? String {
                    self.internetUrl = value
                }
                if let value = dict["IntranetUrl"] as? String {
                    self.intranetUrl = value
                }
                if let value = dict["MilvusResourceInfoList"] as? [Any?] {
                    var tmp : [GetInstanceDetailResponseBody.Data.ClusterInfo.MilvusResourceInfoList] = []
                    for v in value {
                        if v != nil {
                            var model = GetInstanceDetailResponseBody.Data.ClusterInfo.MilvusResourceInfoList()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.milvusResourceInfoList = tmp
                }
                if let value = dict["OssStorageSize"] as? String {
                    self.ossStorageSize = value
                }
                if let value = dict["OssStorageTimestamp"] as? Int64 {
                    self.ossStorageTimestamp = value
                }
                if let value = dict["ProxyPort"] as? Int32 {
                    self.proxyPort = value
                }
                if let value = dict["SecureInternetUrl"] as? String {
                    self.secureInternetUrl = value
                }
                if let value = dict["SecureIntranetUrl"] as? String {
                    self.secureIntranetUrl = value
                }
                if let value = dict["SecureProxyPort"] as? Int32 {
                    self.secureProxyPort = value
                }
                if let value = dict["TotalCuNum"] as? Int32 {
                    self.totalCuNum = value
                }
                if let value = dict["TotalDiskSize"] as? Int32 {
                    self.totalDiskSize = value
                }
            }
        }
        public class HighAvailability : Tea.TeaModel {
            public var currentActiveAZ: String?

            public var mode: String?

            public var primaryZoneId: String?

            public var secondaryZoneId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.currentActiveAZ != nil {
                    map["CurrentActiveAZ"] = self.currentActiveAZ!
                }
                if self.mode != nil {
                    map["Mode"] = self.mode!
                }
                if self.primaryZoneId != nil {
                    map["PrimaryZoneId"] = self.primaryZoneId!
                }
                if self.secondaryZoneId != nil {
                    map["SecondaryZoneId"] = self.secondaryZoneId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CurrentActiveAZ"] as? String {
                    self.currentActiveAZ = value
                }
                if let value = dict["Mode"] as? String {
                    self.mode = value
                }
                if let value = dict["PrimaryZoneId"] as? String {
                    self.primaryZoneId = value
                }
                if let value = dict["SecondaryZoneId"] as? String {
                    self.secondaryZoneId = value
                }
            }
        }
        public class MeasureConfig : Tea.TeaModel {
            public var dataNodeCuNum: Int32?

            public var dataNodeReplica: Int32?

            public var indexNodeCuNum: Int32?

            public var indexNodeReplica: Int32?

            public var mixCoodinatorNodeCuNum: Int32?

            public var mixCoodinatorNodeReplica: Int32?

            public var proxyNodeCuNum: Int32?

            public var proxyNodeReplica: Int32?

            public var queryNodeCuNum: Int32?

            public var queryNodeReplica: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.dataNodeCuNum != nil {
                    map["DataNodeCuNum"] = self.dataNodeCuNum!
                }
                if self.dataNodeReplica != nil {
                    map["DataNodeReplica"] = self.dataNodeReplica!
                }
                if self.indexNodeCuNum != nil {
                    map["IndexNodeCuNum"] = self.indexNodeCuNum!
                }
                if self.indexNodeReplica != nil {
                    map["IndexNodeReplica"] = self.indexNodeReplica!
                }
                if self.mixCoodinatorNodeCuNum != nil {
                    map["MixCoodinatorNodeCuNum"] = self.mixCoodinatorNodeCuNum!
                }
                if self.mixCoodinatorNodeReplica != nil {
                    map["MixCoodinatorNodeReplica"] = self.mixCoodinatorNodeReplica!
                }
                if self.proxyNodeCuNum != nil {
                    map["ProxyNodeCuNum"] = self.proxyNodeCuNum!
                }
                if self.proxyNodeReplica != nil {
                    map["ProxyNodeReplica"] = self.proxyNodeReplica!
                }
                if self.queryNodeCuNum != nil {
                    map["QueryNodeCuNum"] = self.queryNodeCuNum!
                }
                if self.queryNodeReplica != nil {
                    map["QueryNodeReplica"] = self.queryNodeReplica!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DataNodeCuNum"] as? Int32 {
                    self.dataNodeCuNum = value
                }
                if let value = dict["DataNodeReplica"] as? Int32 {
                    self.dataNodeReplica = value
                }
                if let value = dict["IndexNodeCuNum"] as? Int32 {
                    self.indexNodeCuNum = value
                }
                if let value = dict["IndexNodeReplica"] as? Int32 {
                    self.indexNodeReplica = value
                }
                if let value = dict["MixCoodinatorNodeCuNum"] as? Int32 {
                    self.mixCoodinatorNodeCuNum = value
                }
                if let value = dict["MixCoodinatorNodeReplica"] as? Int32 {
                    self.mixCoodinatorNodeReplica = value
                }
                if let value = dict["ProxyNodeCuNum"] as? Int32 {
                    self.proxyNodeCuNum = value
                }
                if let value = dict["ProxyNodeReplica"] as? Int32 {
                    self.proxyNodeReplica = value
                }
                if let value = dict["QueryNodeCuNum"] as? Int32 {
                    self.queryNodeCuNum = value
                }
                if let value = dict["QueryNodeReplica"] as? Int32 {
                    self.queryNodeReplica = value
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
        public class VSwitches : Tea.TeaModel {
            public var vswId: String?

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
                if self.vswId != nil {
                    map["VswId"] = self.vswId!
                }
                if self.zoneId != nil {
                    map["ZoneId"] = self.zoneId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["VswId"] as? String {
                    self.vswId = value
                }
                if let value = dict["ZoneId"] as? String {
                    self.zoneId = value
                }
            }
        }
        public var aclId: String?

        public var beginTime: Int64?

        public var bucketName: String?

        public var bucketPath: String?

        public var clusterInfo: GetInstanceDetailResponseBody.Data.ClusterInfo?

        public var clusterName: String?

        public var enableHa: Bool?

        public var encrypted: String?

        public var expireTime: Int64?

        public var highAvailability: GetInstanceDetailResponseBody.Data.HighAvailability?

        public var instanceId: String?

        public var instanceStatus: String?

        public var kmsKeyId: String?

        public var maintainablePeriod: String?

        public var measureConfig: GetInstanceDetailResponseBody.Data.MeasureConfig?

        public var multiZoneMode: String?

        public var nodeType: String?

        public var openPublicNet: Bool?

        public var packageType: String?

        public var payType: Int32?

        public var productCode: String?

        public var regionId: String?

        public var resourceGroupId: String?

        public var runningTime: Int64?

        public var sgId: String?

        public var tags: [GetInstanceDetailResponseBody.Data.Tags]?

        public var templateVersion: String?

        public var userConfig: String?

        public var vSwitches: [GetInstanceDetailResponseBody.Data.VSwitches]?

        public var version: String?

        public var vpcId: String?

        public var vswId: String?

        public var zoneId: String?

        public var maintainablePeriodTimeZone: String?

        public var resourceOwnerId: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.clusterInfo?.validate()
            try self.highAvailability?.validate()
            try self.measureConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aclId != nil {
                map["AclId"] = self.aclId!
            }
            if self.beginTime != nil {
                map["BeginTime"] = self.beginTime!
            }
            if self.bucketName != nil {
                map["BucketName"] = self.bucketName!
            }
            if self.bucketPath != nil {
                map["BucketPath"] = self.bucketPath!
            }
            if self.clusterInfo != nil {
                map["ClusterInfo"] = self.clusterInfo?.toMap()
            }
            if self.clusterName != nil {
                map["ClusterName"] = self.clusterName!
            }
            if self.enableHa != nil {
                map["EnableHa"] = self.enableHa!
            }
            if self.encrypted != nil {
                map["Encrypted"] = self.encrypted!
            }
            if self.expireTime != nil {
                map["ExpireTime"] = self.expireTime!
            }
            if self.highAvailability != nil {
                map["HighAvailability"] = self.highAvailability?.toMap()
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.instanceStatus != nil {
                map["InstanceStatus"] = self.instanceStatus!
            }
            if self.kmsKeyId != nil {
                map["KmsKeyId"] = self.kmsKeyId!
            }
            if self.maintainablePeriod != nil {
                map["MaintainablePeriod"] = self.maintainablePeriod!
            }
            if self.measureConfig != nil {
                map["MeasureConfig"] = self.measureConfig?.toMap()
            }
            if self.multiZoneMode != nil {
                map["MultiZoneMode"] = self.multiZoneMode!
            }
            if self.nodeType != nil {
                map["NodeType"] = self.nodeType!
            }
            if self.openPublicNet != nil {
                map["OpenPublicNet"] = self.openPublicNet!
            }
            if self.packageType != nil {
                map["PackageType"] = self.packageType!
            }
            if self.payType != nil {
                map["PayType"] = self.payType!
            }
            if self.productCode != nil {
                map["ProductCode"] = self.productCode!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.resourceGroupId != nil {
                map["ResourceGroupId"] = self.resourceGroupId!
            }
            if self.runningTime != nil {
                map["RunningTime"] = self.runningTime!
            }
            if self.sgId != nil {
                map["SgId"] = self.sgId!
            }
            if self.tags != nil {
                var tmp : [Any] = []
                for k in self.tags! {
                    tmp.append(k.toMap())
                }
                map["Tags"] = tmp
            }
            if self.templateVersion != nil {
                map["TemplateVersion"] = self.templateVersion!
            }
            if self.userConfig != nil {
                map["UserConfig"] = self.userConfig!
            }
            if self.vSwitches != nil {
                var tmp : [Any] = []
                for k in self.vSwitches! {
                    tmp.append(k.toMap())
                }
                map["VSwitches"] = tmp
            }
            if self.version != nil {
                map["Version"] = self.version!
            }
            if self.vpcId != nil {
                map["VpcId"] = self.vpcId!
            }
            if self.vswId != nil {
                map["VswId"] = self.vswId!
            }
            if self.zoneId != nil {
                map["ZoneId"] = self.zoneId!
            }
            if self.maintainablePeriodTimeZone != nil {
                map["maintainablePeriodTimeZone"] = self.maintainablePeriodTimeZone!
            }
            if self.resourceOwnerId != nil {
                map["resourceOwnerId"] = self.resourceOwnerId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AclId"] as? String {
                self.aclId = value
            }
            if let value = dict["BeginTime"] as? Int64 {
                self.beginTime = value
            }
            if let value = dict["BucketName"] as? String {
                self.bucketName = value
            }
            if let value = dict["BucketPath"] as? String {
                self.bucketPath = value
            }
            if let value = dict["ClusterInfo"] as? [String: Any?] {
                var model = GetInstanceDetailResponseBody.Data.ClusterInfo()
                model.fromMap(value)
                self.clusterInfo = model
            }
            if let value = dict["ClusterName"] as? String {
                self.clusterName = value
            }
            if let value = dict["EnableHa"] as? Bool {
                self.enableHa = value
            }
            if let value = dict["Encrypted"] as? String {
                self.encrypted = value
            }
            if let value = dict["ExpireTime"] as? Int64 {
                self.expireTime = value
            }
            if let value = dict["HighAvailability"] as? [String: Any?] {
                var model = GetInstanceDetailResponseBody.Data.HighAvailability()
                model.fromMap(value)
                self.highAvailability = model
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["InstanceStatus"] as? String {
                self.instanceStatus = value
            }
            if let value = dict["KmsKeyId"] as? String {
                self.kmsKeyId = value
            }
            if let value = dict["MaintainablePeriod"] as? String {
                self.maintainablePeriod = value
            }
            if let value = dict["MeasureConfig"] as? [String: Any?] {
                var model = GetInstanceDetailResponseBody.Data.MeasureConfig()
                model.fromMap(value)
                self.measureConfig = model
            }
            if let value = dict["MultiZoneMode"] as? String {
                self.multiZoneMode = value
            }
            if let value = dict["NodeType"] as? String {
                self.nodeType = value
            }
            if let value = dict["OpenPublicNet"] as? Bool {
                self.openPublicNet = value
            }
            if let value = dict["PackageType"] as? String {
                self.packageType = value
            }
            if let value = dict["PayType"] as? Int32 {
                self.payType = value
            }
            if let value = dict["ProductCode"] as? String {
                self.productCode = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["ResourceGroupId"] as? String {
                self.resourceGroupId = value
            }
            if let value = dict["RunningTime"] as? Int64 {
                self.runningTime = value
            }
            if let value = dict["SgId"] as? String {
                self.sgId = value
            }
            if let value = dict["Tags"] as? [Any?] {
                var tmp : [GetInstanceDetailResponseBody.Data.Tags] = []
                for v in value {
                    if v != nil {
                        var model = GetInstanceDetailResponseBody.Data.Tags()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tags = tmp
            }
            if let value = dict["TemplateVersion"] as? String {
                self.templateVersion = value
            }
            if let value = dict["UserConfig"] as? String {
                self.userConfig = value
            }
            if let value = dict["VSwitches"] as? [Any?] {
                var tmp : [GetInstanceDetailResponseBody.Data.VSwitches] = []
                for v in value {
                    if v != nil {
                        var model = GetInstanceDetailResponseBody.Data.VSwitches()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.vSwitches = tmp
            }
            if let value = dict["Version"] as? String {
                self.version = value
            }
            if let value = dict["VpcId"] as? String {
                self.vpcId = value
            }
            if let value = dict["VswId"] as? String {
                self.vswId = value
            }
            if let value = dict["ZoneId"] as? String {
                self.zoneId = value
            }
            if let value = dict["maintainablePeriodTimeZone"] as? String {
                self.maintainablePeriodTimeZone = value
            }
            if let value = dict["resourceOwnerId"] as? Int64 {
                self.resourceOwnerId = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var data: GetInstanceDetailResponseBody.Data?

    public var errCode: String?

    public var errMessage: String?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.errCode != nil {
            map["ErrCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetInstanceDetailResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["ErrCode"] as? String {
            self.errCode = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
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

public class ListAclGroupsRequest : Tea.TeaModel {
    public var instanceId: String?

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
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
    }
}

public class ListAclGroupsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var cidrs: [String]?

        public var createTime: String?

        public var groupName: String?

        public var id: Int64?

        public var instanceId: String?

        public var uid: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cidrs != nil {
                map["cidrs"] = self.cidrs!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.groupName != nil {
                map["groupName"] = self.groupName!
            }
            if self.id != nil {
                map["id"] = self.id!
            }
            if self.instanceId != nil {
                map["instanceId"] = self.instanceId!
            }
            if self.uid != nil {
                map["uid"] = self.uid!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cidrs"] as? [String] {
                self.cidrs = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["groupName"] as? String {
                self.groupName = value
            }
            if let value = dict["id"] as? Int64 {
                self.id = value
            }
            if let value = dict["instanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["uid"] as? Int64 {
                self.uid = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var data: [ListAclGroupsResponseBody.Data]?

    public var httpStatusCode: Int64?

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
        if self.accessDeniedDetail != nil {
            map["accessDeniedDetail"] = self.accessDeniedDetail!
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
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["accessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["data"] as? [Any?] {
            var tmp : [ListAclGroupsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListAclGroupsResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["httpStatusCode"] as? Int64 {
            self.httpStatusCode = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListAclGroupsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAclGroupsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListAclGroupsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListInstancesRequest : Tea.TeaModel {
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
    public var clusterId: String?

    public var clusterName: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var regionId: String?

    public var resourceGroupId: String?

    public var tag: [ListInstancesRequest.Tag]?

    public var dbVersion: String?

    public var excludeDbVersion: String?

    public override init() {
        super.init()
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
            map["ClusterId"] = self.clusterId!
        }
        if self.clusterName != nil {
            map["ClusterName"] = self.clusterName!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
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
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["Tag"] = tmp
        }
        if self.dbVersion != nil {
            map["dbVersion"] = self.dbVersion!
        }
        if self.excludeDbVersion != nil {
            map["excludeDbVersion"] = self.excludeDbVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["ClusterName"] as? String {
            self.clusterName = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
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
        if let value = dict["Tag"] as? [Any?] {
            var tmp : [ListInstancesRequest.Tag] = []
            for v in value {
                if v != nil {
                    var model = ListInstancesRequest.Tag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tag = tmp
        }
        if let value = dict["dbVersion"] as? String {
            self.dbVersion = value
        }
        if let value = dict["excludeDbVersion"] as? String {
            self.excludeDbVersion = value
        }
    }
}

public class ListInstancesShrinkRequest : Tea.TeaModel {
    public var clusterId: String?

    public var clusterName: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var regionId: String?

    public var resourceGroupId: String?

    public var tagShrink: String?

    public var dbVersion: String?

    public var excludeDbVersion: String?

    public override init() {
        super.init()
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
            map["ClusterId"] = self.clusterId!
        }
        if self.clusterName != nil {
            map["ClusterName"] = self.clusterName!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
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
        if self.tagShrink != nil {
            map["Tag"] = self.tagShrink!
        }
        if self.dbVersion != nil {
            map["dbVersion"] = self.dbVersion!
        }
        if self.excludeDbVersion != nil {
            map["excludeDbVersion"] = self.excludeDbVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["ClusterName"] as? String {
            self.clusterName = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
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
        if let value = dict["Tag"] as? String {
            self.tagShrink = value
        }
        if let value = dict["dbVersion"] as? String {
            self.dbVersion = value
        }
        if let value = dict["excludeDbVersion"] as? String {
            self.excludeDbVersion = value
        }
    }
}

public class ListInstancesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ClusterInfo : Tea.TeaModel {
            public class MilvusResourceInfoList : Tea.TeaModel {
                public var componentType: String?

                public var cuNum: Int32?

                public var diskSize: Int32?

                public var diskType: String?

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
                    if self.componentType != nil {
                        map["ComponentType"] = self.componentType!
                    }
                    if self.cuNum != nil {
                        map["CuNum"] = self.cuNum!
                    }
                    if self.diskSize != nil {
                        map["DiskSize"] = self.diskSize!
                    }
                    if self.diskType != nil {
                        map["DiskType"] = self.diskType!
                    }
                    if self.replica != nil {
                        map["Replica"] = self.replica!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ComponentType"] as? String {
                        self.componentType = value
                    }
                    if let value = dict["CuNum"] as? Int32 {
                        self.cuNum = value
                    }
                    if let value = dict["DiskSize"] as? Int32 {
                        self.diskSize = value
                    }
                    if let value = dict["DiskType"] as? String {
                        self.diskType = value
                    }
                    if let value = dict["Replica"] as? Int32 {
                        self.replica = value
                    }
                }
            }
            public var attuPort: Int32?

            public var internetUrl: String?

            public var intranetUrl: String?

            public var milvusResourceInfoList: [ListInstancesResponseBody.Data.ClusterInfo.MilvusResourceInfoList]?

            public var proxyPort: Int32?

            public var resourceOwnerId: String?

            public var totalCuNum: Int32?

            public var totalDiskSize: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.attuPort != nil {
                    map["AttuPort"] = self.attuPort!
                }
                if self.internetUrl != nil {
                    map["InternetUrl"] = self.internetUrl!
                }
                if self.intranetUrl != nil {
                    map["IntranetUrl"] = self.intranetUrl!
                }
                if self.milvusResourceInfoList != nil {
                    var tmp : [Any] = []
                    for k in self.milvusResourceInfoList! {
                        tmp.append(k.toMap())
                    }
                    map["MilvusResourceInfoList"] = tmp
                }
                if self.proxyPort != nil {
                    map["ProxyPort"] = self.proxyPort!
                }
                if self.resourceOwnerId != nil {
                    map["ResourceOwnerId"] = self.resourceOwnerId!
                }
                if self.totalCuNum != nil {
                    map["TotalCuNum"] = self.totalCuNum!
                }
                if self.totalDiskSize != nil {
                    map["TotalDiskSize"] = self.totalDiskSize!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AttuPort"] as? Int32 {
                    self.attuPort = value
                }
                if let value = dict["InternetUrl"] as? String {
                    self.internetUrl = value
                }
                if let value = dict["IntranetUrl"] as? String {
                    self.intranetUrl = value
                }
                if let value = dict["MilvusResourceInfoList"] as? [Any?] {
                    var tmp : [ListInstancesResponseBody.Data.ClusterInfo.MilvusResourceInfoList] = []
                    for v in value {
                        if v != nil {
                            var model = ListInstancesResponseBody.Data.ClusterInfo.MilvusResourceInfoList()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.milvusResourceInfoList = tmp
                }
                if let value = dict["ProxyPort"] as? Int32 {
                    self.proxyPort = value
                }
                if let value = dict["ResourceOwnerId"] as? String {
                    self.resourceOwnerId = value
                }
                if let value = dict["TotalCuNum"] as? Int32 {
                    self.totalCuNum = value
                }
                if let value = dict["TotalDiskSize"] as? Int32 {
                    self.totalDiskSize = value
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
        public var autoBackup: Bool?

        public var beginTime: Int64?

        public var clusterInfo: ListInstancesResponseBody.Data.ClusterInfo?

        public var clusterName: String?

        public var expireTime: Int64?

        public var instanceId: String?

        public var instanceStatus: String?

        public var nodeType: String?

        public var openPublicNet: Bool?

        public var packageType: String?

        public var payType: Int32?

        public var productCode: String?

        public var regionId: String?

        public var resourceGroupId: String?

        public var resourceOwnerId: String?

        public var runningTime: Int32?

        public var sgId: String?

        public var tags: [ListInstancesResponseBody.Data.Tags]?

        public var templateVersion: String?

        public var version: String?

        public var vpcId: String?

        public var vswId: String?

        public var zoneId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.clusterInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.autoBackup != nil {
                map["AutoBackup"] = self.autoBackup!
            }
            if self.beginTime != nil {
                map["BeginTime"] = self.beginTime!
            }
            if self.clusterInfo != nil {
                map["ClusterInfo"] = self.clusterInfo?.toMap()
            }
            if self.clusterName != nil {
                map["ClusterName"] = self.clusterName!
            }
            if self.expireTime != nil {
                map["ExpireTime"] = self.expireTime!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.instanceStatus != nil {
                map["InstanceStatus"] = self.instanceStatus!
            }
            if self.nodeType != nil {
                map["NodeType"] = self.nodeType!
            }
            if self.openPublicNet != nil {
                map["OpenPublicNet"] = self.openPublicNet!
            }
            if self.packageType != nil {
                map["PackageType"] = self.packageType!
            }
            if self.payType != nil {
                map["PayType"] = self.payType!
            }
            if self.productCode != nil {
                map["ProductCode"] = self.productCode!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.resourceGroupId != nil {
                map["ResourceGroupId"] = self.resourceGroupId!
            }
            if self.resourceOwnerId != nil {
                map["ResourceOwnerId"] = self.resourceOwnerId!
            }
            if self.runningTime != nil {
                map["RunningTime"] = self.runningTime!
            }
            if self.sgId != nil {
                map["SgId"] = self.sgId!
            }
            if self.tags != nil {
                var tmp : [Any] = []
                for k in self.tags! {
                    tmp.append(k.toMap())
                }
                map["Tags"] = tmp
            }
            if self.templateVersion != nil {
                map["TemplateVersion"] = self.templateVersion!
            }
            if self.version != nil {
                map["Version"] = self.version!
            }
            if self.vpcId != nil {
                map["VpcId"] = self.vpcId!
            }
            if self.vswId != nil {
                map["VswId"] = self.vswId!
            }
            if self.zoneId != nil {
                map["ZoneId"] = self.zoneId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AutoBackup"] as? Bool {
                self.autoBackup = value
            }
            if let value = dict["BeginTime"] as? Int64 {
                self.beginTime = value
            }
            if let value = dict["ClusterInfo"] as? [String: Any?] {
                var model = ListInstancesResponseBody.Data.ClusterInfo()
                model.fromMap(value)
                self.clusterInfo = model
            }
            if let value = dict["ClusterName"] as? String {
                self.clusterName = value
            }
            if let value = dict["ExpireTime"] as? Int64 {
                self.expireTime = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["InstanceStatus"] as? String {
                self.instanceStatus = value
            }
            if let value = dict["NodeType"] as? String {
                self.nodeType = value
            }
            if let value = dict["OpenPublicNet"] as? Bool {
                self.openPublicNet = value
            }
            if let value = dict["PackageType"] as? String {
                self.packageType = value
            }
            if let value = dict["PayType"] as? Int32 {
                self.payType = value
            }
            if let value = dict["ProductCode"] as? String {
                self.productCode = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["ResourceGroupId"] as? String {
                self.resourceGroupId = value
            }
            if let value = dict["ResourceOwnerId"] as? String {
                self.resourceOwnerId = value
            }
            if let value = dict["RunningTime"] as? Int32 {
                self.runningTime = value
            }
            if let value = dict["SgId"] as? String {
                self.sgId = value
            }
            if let value = dict["Tags"] as? [Any?] {
                var tmp : [ListInstancesResponseBody.Data.Tags] = []
                for v in value {
                    if v != nil {
                        var model = ListInstancesResponseBody.Data.Tags()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tags = tmp
            }
            if let value = dict["TemplateVersion"] as? String {
                self.templateVersion = value
            }
            if let value = dict["Version"] as? String {
                self.version = value
            }
            if let value = dict["VpcId"] as? String {
                self.vpcId = value
            }
            if let value = dict["VswId"] as? String {
                self.vswId = value
            }
            if let value = dict["ZoneId"] as? String {
                self.zoneId = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var data: [ListInstancesResponseBody.Data]?

    public var errCode: String?

    public var errMessage: String?

    public var httpStatusCode: Int32?

    public var requestId: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.errCode != nil {
            map["ErrCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListInstancesResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListInstancesResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["ErrCode"] as? String {
            self.errCode = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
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

public class ListInstancesV2Request : Tea.TeaModel {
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

    public var instanceId: String?

    public var instanceName: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var resourceGroupId: String?

    public var tag: [ListInstancesV2Request.Tag]?

    public override init() {
        super.init()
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
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.instanceName != nil {
            map["instanceName"] = self.instanceName!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.pageNumber != nil {
            map["pageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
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
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["instanceName"] as? String {
            self.instanceName = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["pageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["tag"] as? [Any?] {
            var tmp : [ListInstancesV2Request.Tag] = []
            for v in value {
                if v != nil {
                    var model = ListInstancesV2Request.Tag()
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

public class ListInstancesV2ShrinkRequest : Tea.TeaModel {
    public var regionId: String?

    public var instanceId: String?

    public var instanceName: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var resourceGroupId: String?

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
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.instanceName != nil {
            map["instanceName"] = self.instanceName!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.pageNumber != nil {
            map["pageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.resourceGroupId != nil {
            map["resourceGroupId"] = self.resourceGroupId!
        }
        if self.tagShrink != nil {
            map["tag"] = self.tagShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["instanceName"] as? String {
            self.instanceName = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["pageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["resourceGroupId"] as? String {
            self.resourceGroupId = value
        }
        if let value = dict["tag"] as? String {
            self.tagShrink = value
        }
    }
}

public class ListInstancesV2ResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var instances: [InstanceDetail]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.instances != nil {
            var tmp : [Any] = []
            for k in self.instances! {
                tmp.append(k.toMap())
            }
            map["instances"] = tmp
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        if self.total != nil {
            map["total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["instances"] as? [Any?] {
            var tmp : [InstanceDetail] = []
            for v in value {
                if v != nil {
                    var model = InstanceDetail()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.instances = tmp
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListInstancesV2Response : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListInstancesV2ResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListInstancesV2ResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyInstanceConfigRequest : Tea.TeaModel {
    public class Body : Tea.TeaModel {
        public var userConfig: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.userConfig != nil {
                map["userConfig"] = self.userConfig!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["userConfig"] as? String {
                self.userConfig = value
            }
        }
    }
    public var instanceId: String?

    public var reason: String?

    public var userConfig: String?

    public var body: ModifyInstanceConfigRequest.Body?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.reason != nil {
            map["Reason"] = self.reason!
        }
        if self.userConfig != nil {
            map["UserConfig"] = self.userConfig!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Reason"] as? String {
            self.reason = value
        }
        if let value = dict["UserConfig"] as? String {
            self.userConfig = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ModifyInstanceConfigRequest.Body()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyInstanceConfigShrinkRequest : Tea.TeaModel {
    public var instanceId: String?

    public var reason: String?

    public var userConfig: String?

    public var bodyShrink: String?

    public override init() {
        super.init()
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
        if self.reason != nil {
            map["Reason"] = self.reason!
        }
        if self.userConfig != nil {
            map["UserConfig"] = self.userConfig!
        }
        if self.bodyShrink != nil {
            map["body"] = self.bodyShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["Reason"] as? String {
            self.reason = value
        }
        if let value = dict["UserConfig"] as? String {
            self.userConfig = value
        }
        if let value = dict["body"] as? String {
            self.bodyShrink = value
        }
    }
}

public class ModifyInstanceConfigResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: Bool?

    public var errCode: String?

    public var errMessage: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.errCode != nil {
            map["ErrCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? Bool {
            self.data = value
        }
        if let value = dict["ErrCode"] as? String {
            self.errCode = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class ModifyInstanceConfigResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ModifyInstanceConfigResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ModifyInstanceConfigResponseBody()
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

public class UnTagResourcesRequest : Tea.TeaModel {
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

public class UnTagResourcesShrinkRequest : Tea.TeaModel {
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
            map["All"] = self.all!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.resourceIdShrink != nil {
            map["ResourceId"] = self.resourceIdShrink!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.tagKeyShrink != nil {
            map["TagKey"] = self.tagKeyShrink!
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
        if let value = dict["ResourceId"] as? String {
            self.resourceIdShrink = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["TagKey"] as? String {
            self.tagKeyShrink = value
        }
    }
}

public class UnTagResourcesResponseBody : Tea.TeaModel {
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

public class UnTagResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UnTagResourcesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UnTagResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateAccessControlListRequest : Tea.TeaModel {
    public var aclId: String?

    public var cidr: String?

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
        if self.aclId != nil {
            map["AclId"] = self.aclId!
        }
        if self.cidr != nil {
            map["Cidr"] = self.cidr!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AclId"] as? String {
            self.aclId = value
        }
        if let value = dict["Cidr"] as? String {
            self.cidr = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class UpdateAccessControlListResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: Bool?

    public var errMessage: String?

    public var errorCode: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.errorCode != nil {
            map["ErrorCode"] = self.errorCode!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? Bool {
            self.data = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["ErrorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class UpdateAccessControlListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateAccessControlListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateAccessControlListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateAclGroupCidrsRequest : Tea.TeaModel {
    public var groupName: String?

    public var instanceId: String?

    public var newCidrs: String?

    public override init() {
        super.init()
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
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.newCidrs != nil {
            map["newCidrs"] = self.newCidrs!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["groupName"] as? String {
            self.groupName = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["newCidrs"] as? String {
            self.newCidrs = value
        }
    }
}

public class UpdateAclGroupCidrsResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: Bool?

    public var errCode: String?

    public var errMessage: String?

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
        if self.accessDeniedDetail != nil {
            map["accessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["data"] = self.data!
        }
        if self.errCode != nil {
            map["errCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["errMessage"] = self.errMessage!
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
        if let value = dict["accessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["data"] as? Bool {
            self.data = value
        }
        if let value = dict["errCode"] as? String {
            self.errCode = value
        }
        if let value = dict["errMessage"] as? String {
            self.errMessage = value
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

public class UpdateAclGroupCidrsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateAclGroupCidrsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateAclGroupCidrsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateInstanceRequest : Tea.TeaModel {
    public class Components : Tea.TeaModel {
        public class DataDisk : Tea.TeaModel {
            public var enabled: Bool?

            public var performanceLevel: String?

            public var size: Int32?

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
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.performanceLevel != nil {
                    map["performanceLevel"] = self.performanceLevel!
                }
                if self.size != nil {
                    map["size"] = self.size!
                }
                if self.storageClass != nil {
                    map["storageClass"] = self.storageClass!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["performanceLevel"] as? String {
                    self.performanceLevel = value
                }
                if let value = dict["size"] as? Int32 {
                    self.size = value
                }
                if let value = dict["storageClass"] as? String {
                    self.storageClass = value
                }
            }
        }
        public var cuNum: Int32?

        public var cuType: String?

        public var dataDisk: UpdateInstanceRequest.Components.DataDisk?

        public var payType: String?

        public var replica: Int32?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.dataDisk?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cuNum != nil {
                map["cuNum"] = self.cuNum!
            }
            if self.cuType != nil {
                map["cuType"] = self.cuType!
            }
            if self.dataDisk != nil {
                map["dataDisk"] = self.dataDisk?.toMap()
            }
            if self.payType != nil {
                map["payType"] = self.payType!
            }
            if self.replica != nil {
                map["replica"] = self.replica!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["cuNum"] as? Int32 {
                self.cuNum = value
            }
            if let value = dict["cuType"] as? String {
                self.cuType = value
            }
            if let value = dict["dataDisk"] as? [String: Any?] {
                var model = UpdateInstanceRequest.Components.DataDisk()
                model.fromMap(value)
                self.dataDisk = model
            }
            if let value = dict["payType"] as? String {
                self.payType = value
            }
            if let value = dict["replica"] as? Int32 {
                self.replica = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var regionId: String?

    public var autoBackup: Bool?

    public var autoPay: Bool?

    public var components: [UpdateInstanceRequest.Components]?

    public var configuration: String?

    public var ha: Bool?

    public var instanceId: String?

    public var instanceName: String?

    public var resizePreviewId: String?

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
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.autoBackup != nil {
            map["autoBackup"] = self.autoBackup!
        }
        if self.autoPay != nil {
            map["autoPay"] = self.autoPay!
        }
        if self.components != nil {
            var tmp : [Any] = []
            for k in self.components! {
                tmp.append(k.toMap())
            }
            map["components"] = tmp
        }
        if self.configuration != nil {
            map["configuration"] = self.configuration!
        }
        if self.ha != nil {
            map["ha"] = self.ha!
        }
        if self.instanceId != nil {
            map["instanceId"] = self.instanceId!
        }
        if self.instanceName != nil {
            map["instanceName"] = self.instanceName!
        }
        if self.resizePreviewId != nil {
            map["resizePreviewId"] = self.resizePreviewId!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["autoBackup"] as? Bool {
            self.autoBackup = value
        }
        if let value = dict["autoPay"] as? Bool {
            self.autoPay = value
        }
        if let value = dict["components"] as? [Any?] {
            var tmp : [UpdateInstanceRequest.Components] = []
            for v in value {
                if v != nil {
                    var model = UpdateInstanceRequest.Components()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.components = tmp
        }
        if let value = dict["configuration"] as? String {
            self.configuration = value
        }
        if let value = dict["ha"] as? Bool {
            self.ha = value
        }
        if let value = dict["instanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["instanceName"] as? String {
            self.instanceName = value
        }
        if let value = dict["resizePreviewId"] as? String {
            self.resizePreviewId = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateInstanceResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var data: Bool?

    public var orderId: String?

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
            map["RequestId"] = self.requestId!
        }
        if self.data != nil {
            map["data"] = self.data!
        }
        if self.orderId != nil {
            map["orderId"] = self.orderId!
        }
        if self.success != nil {
            map["success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["data"] as? Bool {
            self.data = value
        }
        if let value = dict["orderId"] as? String {
            self.orderId = value
        }
        if let value = dict["success"] as? Bool {
            self.success = value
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

public class UpdateInstanceNameRequest : Tea.TeaModel {
    public var clusterName: String?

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
        if self.clusterName != nil {
            map["ClusterName"] = self.clusterName!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClusterName"] as? String {
            self.clusterName = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
    }
}

public class UpdateInstanceNameResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: Bool?

    public var errCode: String?

    public var errMessage: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.errCode != nil {
            map["ErrCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? Bool {
            self.data = value
        }
        if let value = dict["ErrCode"] as? String {
            self.errCode = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class UpdateInstanceNameResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateInstanceNameResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateInstanceNameResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdatePublicNetworkStatusRequest : Tea.TeaModel {
    public var cidr: String?

    public var componentType: String?

    public var instanceId: String?

    public var publicNetworkEnabled: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cidr != nil {
            map["Cidr"] = self.cidr!
        }
        if self.componentType != nil {
            map["ComponentType"] = self.componentType!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.publicNetworkEnabled != nil {
            map["PublicNetworkEnabled"] = self.publicNetworkEnabled!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Cidr"] as? String {
            self.cidr = value
        }
        if let value = dict["ComponentType"] as? String {
            self.componentType = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["PublicNetworkEnabled"] as? Bool {
            self.publicNetworkEnabled = value
        }
    }
}

public class UpdatePublicNetworkStatusResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var data: Bool?

    public var errCode: String?

    public var errMessage: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.errCode != nil {
            map["ErrCode"] = self.errCode!
        }
        if self.errMessage != nil {
            map["ErrMessage"] = self.errMessage!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Data"] as? Bool {
            self.data = value
        }
        if let value = dict["ErrCode"] as? String {
            self.errCode = value
        }
        if let value = dict["ErrMessage"] as? String {
            self.errMessage = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class UpdatePublicNetworkStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdatePublicNetworkStatusResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdatePublicNetworkStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
