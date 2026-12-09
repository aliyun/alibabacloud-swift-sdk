import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AddProtectionEntitiesIntoGroupRequest : Tea.TeaModel {
    public var agentPort: Int32?

    public var deletionProtection: Bool?

    public var groupId: String?

    public var instanceIds: String?

    public var storageSetId: String?

    public var storageSetPartitionNumber: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentPort != nil {
            map["AgentPort"] = self.agentPort!
        }
        if self.deletionProtection != nil {
            map["DeletionProtection"] = self.deletionProtection!
        }
        if self.groupId != nil {
            map["GroupId"] = self.groupId!
        }
        if self.instanceIds != nil {
            map["InstanceIds"] = self.instanceIds!
        }
        if self.storageSetId != nil {
            map["StorageSetId"] = self.storageSetId!
        }
        if self.storageSetPartitionNumber != nil {
            map["StorageSetPartitionNumber"] = self.storageSetPartitionNumber!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentPort"] as? Int32 {
            self.agentPort = value
        }
        if let value = dict["DeletionProtection"] as? Bool {
            self.deletionProtection = value
        }
        if let value = dict["GroupId"] as? String {
            self.groupId = value
        }
        if let value = dict["InstanceIds"] as? String {
            self.instanceIds = value
        }
        if let value = dict["StorageSetId"] as? String {
            self.storageSetId = value
        }
        if let value = dict["StorageSetPartitionNumber"] as? Int32 {
            self.storageSetPartitionNumber = value
        }
    }
}

public class AddProtectionEntitiesIntoGroupResponseBody : Tea.TeaModel {
    public var code: String?

    public var entityIds: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public var taskType: String?

    public override init() {
        super.init()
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
        if self.entityIds != nil {
            map["EntityIds"] = self.entityIds!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.taskType != nil {
            map["TaskType"] = self.taskType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["EntityIds"] as? String {
            self.entityIds = value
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
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["TaskType"] as? String {
            self.taskType = value
        }
    }
}

public class AddProtectionEntitiesIntoGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AddProtectionEntitiesIntoGroupResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AddProtectionEntitiesIntoGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ChangeRecoveryPointRequest : Tea.TeaModel {
    public var eipAddressId: String?

    public var recoveryCpu: Int32?

    public var recoveryEssdPerformanceLevel: String?

    public var recoveryInstanceName: String?

    public var recoveryInstanceType: String?

    public var recoveryIpAddress: String?

    public var recoveryMemory: Int64?

    public var recoveryNetwork: String?

    public var recoveryPointId: String?

    public var recoveryPointTime: Int64?

    public var recoveryPostScriptContent: String?

    public var recoveryPostScriptType: String?

    public var recoveryReserveIp: Bool?

    public var recoveryUseDhcp: Bool?

    public var recoveryUseEssd: Bool?

    public var recoveryUseSsd: Bool?

    public var securityToken: String?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.eipAddressId != nil {
            map["EipAddressId"] = self.eipAddressId!
        }
        if self.recoveryCpu != nil {
            map["RecoveryCpu"] = self.recoveryCpu!
        }
        if self.recoveryEssdPerformanceLevel != nil {
            map["RecoveryEssdPerformanceLevel"] = self.recoveryEssdPerformanceLevel!
        }
        if self.recoveryInstanceName != nil {
            map["RecoveryInstanceName"] = self.recoveryInstanceName!
        }
        if self.recoveryInstanceType != nil {
            map["RecoveryInstanceType"] = self.recoveryInstanceType!
        }
        if self.recoveryIpAddress != nil {
            map["RecoveryIpAddress"] = self.recoveryIpAddress!
        }
        if self.recoveryMemory != nil {
            map["RecoveryMemory"] = self.recoveryMemory!
        }
        if self.recoveryNetwork != nil {
            map["RecoveryNetwork"] = self.recoveryNetwork!
        }
        if self.recoveryPointId != nil {
            map["RecoveryPointId"] = self.recoveryPointId!
        }
        if self.recoveryPointTime != nil {
            map["RecoveryPointTime"] = self.recoveryPointTime!
        }
        if self.recoveryPostScriptContent != nil {
            map["RecoveryPostScriptContent"] = self.recoveryPostScriptContent!
        }
        if self.recoveryPostScriptType != nil {
            map["RecoveryPostScriptType"] = self.recoveryPostScriptType!
        }
        if self.recoveryReserveIp != nil {
            map["RecoveryReserveIp"] = self.recoveryReserveIp!
        }
        if self.recoveryUseDhcp != nil {
            map["RecoveryUseDhcp"] = self.recoveryUseDhcp!
        }
        if self.recoveryUseEssd != nil {
            map["RecoveryUseEssd"] = self.recoveryUseEssd!
        }
        if self.recoveryUseSsd != nil {
            map["RecoveryUseSsd"] = self.recoveryUseSsd!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EipAddressId"] as? String {
            self.eipAddressId = value
        }
        if let value = dict["RecoveryCpu"] as? Int32 {
            self.recoveryCpu = value
        }
        if let value = dict["RecoveryEssdPerformanceLevel"] as? String {
            self.recoveryEssdPerformanceLevel = value
        }
        if let value = dict["RecoveryInstanceName"] as? String {
            self.recoveryInstanceName = value
        }
        if let value = dict["RecoveryInstanceType"] as? String {
            self.recoveryInstanceType = value
        }
        if let value = dict["RecoveryIpAddress"] as? String {
            self.recoveryIpAddress = value
        }
        if let value = dict["RecoveryMemory"] as? Int64 {
            self.recoveryMemory = value
        }
        if let value = dict["RecoveryNetwork"] as? String {
            self.recoveryNetwork = value
        }
        if let value = dict["RecoveryPointId"] as? String {
            self.recoveryPointId = value
        }
        if let value = dict["RecoveryPointTime"] as? Int64 {
            self.recoveryPointTime = value
        }
        if let value = dict["RecoveryPostScriptContent"] as? String {
            self.recoveryPostScriptContent = value
        }
        if let value = dict["RecoveryPostScriptType"] as? String {
            self.recoveryPostScriptType = value
        }
        if let value = dict["RecoveryReserveIp"] as? Bool {
            self.recoveryReserveIp = value
        }
        if let value = dict["RecoveryUseDhcp"] as? Bool {
            self.recoveryUseDhcp = value
        }
        if let value = dict["RecoveryUseEssd"] as? Bool {
            self.recoveryUseEssd = value
        }
        if let value = dict["RecoveryUseSsd"] as? Bool {
            self.recoveryUseSsd = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class ChangeRecoveryPointResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class ChangeRecoveryPointResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ChangeRecoveryPointResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ChangeRecoveryPointResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CommitFailoverRequest : Tea.TeaModel {
    public var securityToken: String?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class CommitFailoverResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class CommitFailoverResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CommitFailoverResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CommitFailoverResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDrSitePairRequest : Tea.TeaModel {
    public var autoCreateDrVpc: Bool?

    public var primarySiteCloudId: String?

    public var primarySiteName: String?

    public var primarySiteRegionId: String?

    public var primarySiteType: String?

    public var primarySiteVpcId: String?

    public var primarySiteZoneId: String?

    public var replicationType: String?

    public var secondarySiteCloudId: String?

    public var secondarySiteName: String?

    public var secondarySiteRegionId: String?

    public var secondarySiteType: String?

    public var secondarySiteVpcId: String?

    public var secondarySiteZoneId: String?

    public var sitePairType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoCreateDrVpc != nil {
            map["AutoCreateDrVpc"] = self.autoCreateDrVpc!
        }
        if self.primarySiteCloudId != nil {
            map["PrimarySiteCloudId"] = self.primarySiteCloudId!
        }
        if self.primarySiteName != nil {
            map["PrimarySiteName"] = self.primarySiteName!
        }
        if self.primarySiteRegionId != nil {
            map["PrimarySiteRegionId"] = self.primarySiteRegionId!
        }
        if self.primarySiteType != nil {
            map["PrimarySiteType"] = self.primarySiteType!
        }
        if self.primarySiteVpcId != nil {
            map["PrimarySiteVpcId"] = self.primarySiteVpcId!
        }
        if self.primarySiteZoneId != nil {
            map["PrimarySiteZoneId"] = self.primarySiteZoneId!
        }
        if self.replicationType != nil {
            map["ReplicationType"] = self.replicationType!
        }
        if self.secondarySiteCloudId != nil {
            map["SecondarySiteCloudId"] = self.secondarySiteCloudId!
        }
        if self.secondarySiteName != nil {
            map["SecondarySiteName"] = self.secondarySiteName!
        }
        if self.secondarySiteRegionId != nil {
            map["SecondarySiteRegionId"] = self.secondarySiteRegionId!
        }
        if self.secondarySiteType != nil {
            map["SecondarySiteType"] = self.secondarySiteType!
        }
        if self.secondarySiteVpcId != nil {
            map["SecondarySiteVpcId"] = self.secondarySiteVpcId!
        }
        if self.secondarySiteZoneId != nil {
            map["SecondarySiteZoneId"] = self.secondarySiteZoneId!
        }
        if self.sitePairType != nil {
            map["SitePairType"] = self.sitePairType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoCreateDrVpc"] as? Bool {
            self.autoCreateDrVpc = value
        }
        if let value = dict["PrimarySiteCloudId"] as? String {
            self.primarySiteCloudId = value
        }
        if let value = dict["PrimarySiteName"] as? String {
            self.primarySiteName = value
        }
        if let value = dict["PrimarySiteRegionId"] as? String {
            self.primarySiteRegionId = value
        }
        if let value = dict["PrimarySiteType"] as? String {
            self.primarySiteType = value
        }
        if let value = dict["PrimarySiteVpcId"] as? String {
            self.primarySiteVpcId = value
        }
        if let value = dict["PrimarySiteZoneId"] as? String {
            self.primarySiteZoneId = value
        }
        if let value = dict["ReplicationType"] as? String {
            self.replicationType = value
        }
        if let value = dict["SecondarySiteCloudId"] as? String {
            self.secondarySiteCloudId = value
        }
        if let value = dict["SecondarySiteName"] as? String {
            self.secondarySiteName = value
        }
        if let value = dict["SecondarySiteRegionId"] as? String {
            self.secondarySiteRegionId = value
        }
        if let value = dict["SecondarySiteType"] as? String {
            self.secondarySiteType = value
        }
        if let value = dict["SecondarySiteVpcId"] as? String {
            self.secondarySiteVpcId = value
        }
        if let value = dict["SecondarySiteZoneId"] as? String {
            self.secondarySiteZoneId = value
        }
        if let value = dict["SitePairType"] as? String {
            self.sitePairType = value
        }
    }
}

public class CreateDrSitePairResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var sitePairId: String?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateDrSitePairResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDrSitePairResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateDrSitePairResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateNetworkMappingRequest : Tea.TeaModel {
    public var primaryInfrastructureId: String?

    public var primaryNetworkId: String?

    public var secondaryInfrastructureId: String?

    public var secondaryNetworkId: String?

    public var sitePairId: String?

    public var siteScopeType: String?

    public var zoneMappingId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.primaryInfrastructureId != nil {
            map["PrimaryInfrastructureId"] = self.primaryInfrastructureId!
        }
        if self.primaryNetworkId != nil {
            map["PrimaryNetworkId"] = self.primaryNetworkId!
        }
        if self.secondaryInfrastructureId != nil {
            map["SecondaryInfrastructureId"] = self.secondaryInfrastructureId!
        }
        if self.secondaryNetworkId != nil {
            map["SecondaryNetworkId"] = self.secondaryNetworkId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        if self.zoneMappingId != nil {
            map["ZoneMappingId"] = self.zoneMappingId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PrimaryInfrastructureId"] as? String {
            self.primaryInfrastructureId = value
        }
        if let value = dict["PrimaryNetworkId"] as? String {
            self.primaryNetworkId = value
        }
        if let value = dict["SecondaryInfrastructureId"] as? String {
            self.secondaryInfrastructureId = value
        }
        if let value = dict["SecondaryNetworkId"] as? String {
            self.secondaryNetworkId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
        if let value = dict["ZoneMappingId"] as? String {
            self.zoneMappingId = value
        }
    }
}

public class CreateNetworkMappingResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var networkMappingId: String?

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
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.networkMappingId != nil {
            map["NetworkMappingId"] = self.networkMappingId!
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["NetworkMappingId"] as? String {
            self.networkMappingId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateNetworkMappingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateNetworkMappingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateNetworkMappingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateProtectionGroupRequest : Tea.TeaModel {
    public var drStorageSetId: String?

    public var name: String?

    public var primaryInfrastructureId: String?

    public var primaryZoneId: String?

    public var productStorageSetId: String?

    public var replicaBandwidth: Int64?

    public var rpo: Int64?

    public var secondaryInfrastructureId: String?

    public var secondaryZoneId: String?

    public var sitePairId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.drStorageSetId != nil {
            map["DrStorageSetId"] = self.drStorageSetId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.primaryInfrastructureId != nil {
            map["PrimaryInfrastructureId"] = self.primaryInfrastructureId!
        }
        if self.primaryZoneId != nil {
            map["PrimaryZoneId"] = self.primaryZoneId!
        }
        if self.productStorageSetId != nil {
            map["ProductStorageSetId"] = self.productStorageSetId!
        }
        if self.replicaBandwidth != nil {
            map["ReplicaBandwidth"] = self.replicaBandwidth!
        }
        if self.rpo != nil {
            map["Rpo"] = self.rpo!
        }
        if self.secondaryInfrastructureId != nil {
            map["SecondaryInfrastructureId"] = self.secondaryInfrastructureId!
        }
        if self.secondaryZoneId != nil {
            map["SecondaryZoneId"] = self.secondaryZoneId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DrStorageSetId"] as? String {
            self.drStorageSetId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["PrimaryInfrastructureId"] as? String {
            self.primaryInfrastructureId = value
        }
        if let value = dict["PrimaryZoneId"] as? String {
            self.primaryZoneId = value
        }
        if let value = dict["ProductStorageSetId"] as? String {
            self.productStorageSetId = value
        }
        if let value = dict["ReplicaBandwidth"] as? Int64 {
            self.replicaBandwidth = value
        }
        if let value = dict["Rpo"] as? Int64 {
            self.rpo = value
        }
        if let value = dict["SecondaryInfrastructureId"] as? String {
            self.secondaryInfrastructureId = value
        }
        if let value = dict["SecondaryZoneId"] as? String {
            self.secondaryZoneId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class CreateProtectionGroupResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var protectionGroupId: String?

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
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.protectionGroupId != nil {
            map["ProtectionGroupId"] = self.protectionGroupId!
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["ProtectionGroupId"] as? String {
            self.protectionGroupId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateProtectionGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateProtectionGroupResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateProtectionGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateRecoveryPlanRequest : Tea.TeaModel {
    public var content: String?

    public var direction: String?

    public var name: String?

    public var sitePairId: String?

    public override init() {
        super.init()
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
            map["Content"] = self.content!
        }
        if self.direction != nil {
            map["Direction"] = self.direction!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Direction"] as? String {
            self.direction = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class CreateRecoveryPlanResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class CreateRecoveryPlanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateRecoveryPlanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateRecoveryPlanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSecurityGroupMappingRequest : Tea.TeaModel {
    public var autoCreateSecurityGroup: Bool?

    public var autoSyncRule: Bool?

    public var createSecurityGroupName: String?

    public var primaryInfrastructureId: String?

    public var primarySecurityGroupId: String?

    public var secondaryInfrastructureId: String?

    public var secondarySecurityGroupId: String?

    public var sitePairId: String?

    public var siteScopeType: String?

    public var zoneMappingId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoCreateSecurityGroup != nil {
            map["AutoCreateSecurityGroup"] = self.autoCreateSecurityGroup!
        }
        if self.autoSyncRule != nil {
            map["AutoSyncRule"] = self.autoSyncRule!
        }
        if self.createSecurityGroupName != nil {
            map["CreateSecurityGroupName"] = self.createSecurityGroupName!
        }
        if self.primaryInfrastructureId != nil {
            map["PrimaryInfrastructureId"] = self.primaryInfrastructureId!
        }
        if self.primarySecurityGroupId != nil {
            map["PrimarySecurityGroupId"] = self.primarySecurityGroupId!
        }
        if self.secondaryInfrastructureId != nil {
            map["SecondaryInfrastructureId"] = self.secondaryInfrastructureId!
        }
        if self.secondarySecurityGroupId != nil {
            map["SecondarySecurityGroupId"] = self.secondarySecurityGroupId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        if self.zoneMappingId != nil {
            map["ZoneMappingId"] = self.zoneMappingId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoCreateSecurityGroup"] as? Bool {
            self.autoCreateSecurityGroup = value
        }
        if let value = dict["AutoSyncRule"] as? Bool {
            self.autoSyncRule = value
        }
        if let value = dict["CreateSecurityGroupName"] as? String {
            self.createSecurityGroupName = value
        }
        if let value = dict["PrimaryInfrastructureId"] as? String {
            self.primaryInfrastructureId = value
        }
        if let value = dict["PrimarySecurityGroupId"] as? String {
            self.primarySecurityGroupId = value
        }
        if let value = dict["SecondaryInfrastructureId"] as? String {
            self.secondaryInfrastructureId = value
        }
        if let value = dict["SecondarySecurityGroupId"] as? String {
            self.secondarySecurityGroupId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
        if let value = dict["ZoneMappingId"] as? String {
            self.zoneMappingId = value
        }
    }
}

public class CreateSecurityGroupMappingResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var securityGroupMappingId: String?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.securityGroupMappingId != nil {
            map["SecurityGroupMappingId"] = self.securityGroupMappingId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SecurityGroupMappingId"] as? String {
            self.securityGroupMappingId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateSecurityGroupMappingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSecurityGroupMappingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSecurityGroupMappingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSitePairRequest : Tea.TeaModel {
    public var primarySiteName: String?

    public var primarySiteRegionId: String?

    public var primarySiteType: String?

    public var primarySiteVpcId: String?

    public var primarySiteZoneId: String?

    public var secondarySiteName: String?

    public var secondarySiteRegionId: String?

    public var secondarySiteType: String?

    public var secondarySiteVpcId: String?

    public var secondarySiteZoneId: String?

    public var securityToken: String?

    public var sitePairType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.primarySiteName != nil {
            map["PrimarySiteName"] = self.primarySiteName!
        }
        if self.primarySiteRegionId != nil {
            map["PrimarySiteRegionId"] = self.primarySiteRegionId!
        }
        if self.primarySiteType != nil {
            map["PrimarySiteType"] = self.primarySiteType!
        }
        if self.primarySiteVpcId != nil {
            map["PrimarySiteVpcId"] = self.primarySiteVpcId!
        }
        if self.primarySiteZoneId != nil {
            map["PrimarySiteZoneId"] = self.primarySiteZoneId!
        }
        if self.secondarySiteName != nil {
            map["SecondarySiteName"] = self.secondarySiteName!
        }
        if self.secondarySiteRegionId != nil {
            map["SecondarySiteRegionId"] = self.secondarySiteRegionId!
        }
        if self.secondarySiteType != nil {
            map["SecondarySiteType"] = self.secondarySiteType!
        }
        if self.secondarySiteVpcId != nil {
            map["SecondarySiteVpcId"] = self.secondarySiteVpcId!
        }
        if self.secondarySiteZoneId != nil {
            map["SecondarySiteZoneId"] = self.secondarySiteZoneId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.sitePairType != nil {
            map["SitePairType"] = self.sitePairType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PrimarySiteName"] as? String {
            self.primarySiteName = value
        }
        if let value = dict["PrimarySiteRegionId"] as? String {
            self.primarySiteRegionId = value
        }
        if let value = dict["PrimarySiteType"] as? String {
            self.primarySiteType = value
        }
        if let value = dict["PrimarySiteVpcId"] as? String {
            self.primarySiteVpcId = value
        }
        if let value = dict["PrimarySiteZoneId"] as? String {
            self.primarySiteZoneId = value
        }
        if let value = dict["SecondarySiteName"] as? String {
            self.secondarySiteName = value
        }
        if let value = dict["SecondarySiteRegionId"] as? String {
            self.secondarySiteRegionId = value
        }
        if let value = dict["SecondarySiteType"] as? String {
            self.secondarySiteType = value
        }
        if let value = dict["SecondarySiteVpcId"] as? String {
            self.secondarySiteVpcId = value
        }
        if let value = dict["SecondarySiteZoneId"] as? String {
            self.secondarySiteZoneId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SitePairType"] as? String {
            self.sitePairType = value
        }
    }
}

public class CreateSitePairResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var primarySiteId: String?

    public var requestId: String?

    public var secondarySiteId: String?

    public var sitePairId: String?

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
        if self.primarySiteId != nil {
            map["PrimarySiteId"] = self.primarySiteId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.secondarySiteId != nil {
            map["SecondarySiteId"] = self.secondarySiteId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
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
        if let value = dict["PrimarySiteId"] as? String {
            self.primarySiteId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SecondarySiteId"] as? String {
            self.secondarySiteId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateSitePairResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSitePairResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSitePairResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateZoneMappingRequest : Tea.TeaModel {
    public var primaryZoneId: String?

    public var secondaryZoneId: String?

    public var sitePairId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.primaryZoneId != nil {
            map["PrimaryZoneId"] = self.primaryZoneId!
        }
        if self.secondaryZoneId != nil {
            map["SecondaryZoneId"] = self.secondaryZoneId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PrimaryZoneId"] as? String {
            self.primaryZoneId = value
        }
        if let value = dict["SecondaryZoneId"] as? String {
            self.secondaryZoneId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class CreateZoneMappingResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var zoneMappingId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.zoneMappingId != nil {
            map["ZoneMappingId"] = self.zoneMappingId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["ZoneMappingId"] as? String {
            self.zoneMappingId = value
        }
    }
}

public class CreateZoneMappingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateZoneMappingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateZoneMappingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDrSitePairRequest : Tea.TeaModel {
    public var sitePairId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class DeleteDrSitePairResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DeleteDrSitePairResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDrSitePairResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteDrSitePairResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteNetworkMappingRequest : Tea.TeaModel {
    public var networkMappingId: String?

    public var sitePairId: String?

    public var siteScopeType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.networkMappingId != nil {
            map["NetworkMappingId"] = self.networkMappingId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["NetworkMappingId"] as? String {
            self.networkMappingId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
    }
}

public class DeleteNetworkMappingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DeleteNetworkMappingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteNetworkMappingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteNetworkMappingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteProtectionGroupRequest : Tea.TeaModel {
    public var groupId: String?

    public var sitePairId: String?

    public override init() {
        super.init()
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
            map["GroupId"] = self.groupId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GroupId"] as? String {
            self.groupId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class DeleteProtectionGroupResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DeleteProtectionGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteProtectionGroupResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteProtectionGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteRecoveryPlanRequest : Tea.TeaModel {
    public var recoveryPlanId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.recoveryPlanId != nil {
            map["RecoveryPlanId"] = self.recoveryPlanId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RecoveryPlanId"] as? String {
            self.recoveryPlanId = value
        }
    }
}

public class DeleteRecoveryPlanResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DeleteRecoveryPlanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteRecoveryPlanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteRecoveryPlanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteSecurityGroupMappingRequest : Tea.TeaModel {
    public var securityGroupMappingId: String?

    public var sitePairId: String?

    public var siteScopeType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityGroupMappingId != nil {
            map["SecurityGroupMappingId"] = self.securityGroupMappingId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityGroupMappingId"] as? String {
            self.securityGroupMappingId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
    }
}

public class DeleteSecurityGroupMappingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DeleteSecurityGroupMappingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteSecurityGroupMappingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteSecurityGroupMappingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteSitePairRequest : Tea.TeaModel {
    public var securityToken: String?

    public var sitePairId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class DeleteSitePairResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DeleteSitePairResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteSitePairResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteSitePairResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteZoneMappingRequest : Tea.TeaModel {
    public var sitePairId: String?

    public var zoneMappingId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.zoneMappingId != nil {
            map["ZoneMappingId"] = self.zoneMappingId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["ZoneMappingId"] as? String {
            self.zoneMappingId = value
        }
    }
}

public class DeleteZoneMappingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DeleteZoneMappingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteZoneMappingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteZoneMappingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeAvailableInstanceTypesRequest : Tea.TeaModel {
    public var chargeType: String?

    public var diskType: String?

    public var filter: String?

    public var ioOptimized: Bool?

    public var network: String?

    public var order: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var region: String?

    public var securityToken: String?

    public var sortBy: String?

    public var userClient: Bool?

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
        if self.chargeType != nil {
            map["ChargeType"] = self.chargeType!
        }
        if self.diskType != nil {
            map["DiskType"] = self.diskType!
        }
        if self.filter != nil {
            map["Filter"] = self.filter!
        }
        if self.ioOptimized != nil {
            map["IoOptimized"] = self.ioOptimized!
        }
        if self.network != nil {
            map["Network"] = self.network!
        }
        if self.order != nil {
            map["Order"] = self.order!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.region != nil {
            map["Region"] = self.region!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        if self.userClient != nil {
            map["UserClient"] = self.userClient!
        }
        if self.zoneId != nil {
            map["ZoneId"] = self.zoneId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ChargeType"] as? String {
            self.chargeType = value
        }
        if let value = dict["DiskType"] as? String {
            self.diskType = value
        }
        if let value = dict["Filter"] as? String {
            self.filter = value
        }
        if let value = dict["IoOptimized"] as? Bool {
            self.ioOptimized = value
        }
        if let value = dict["Network"] as? String {
            self.network = value
        }
        if let value = dict["Order"] as? String {
            self.order = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["Region"] as? String {
            self.region = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
        if let value = dict["UserClient"] as? Bool {
            self.userClient = value
        }
        if let value = dict["ZoneId"] as? String {
            self.zoneId = value
        }
    }
}

public class DescribeAvailableInstanceTypesResponseBody : Tea.TeaModel {
    public class InstanceTypes : Tea.TeaModel {
        public var instanceType: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.instanceType != nil {
                map["instanceType"] = self.instanceType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["instanceType"] as? [String] {
                self.instanceType = value
            }
        }
    }
    public var code: String?

    public var instanceTypes: DescribeAvailableInstanceTypesResponseBody.InstanceTypes?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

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
        try self.instanceTypes?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.instanceTypes != nil {
            map["InstanceTypes"] = self.instanceTypes?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["InstanceTypes"] as? [String: Any?] {
            var model = DescribeAvailableInstanceTypesResponseBody.InstanceTypes()
            model.fromMap(value)
            self.instanceTypes = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeAvailableInstanceTypesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeAvailableInstanceTypesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeAvailableInstanceTypesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeDrSitePairsRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var sitePairIds: String?

    public var sitePairType: String?

    public var statistics: Bool?

    public override init() {
        super.init()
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
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.sitePairIds != nil {
            map["SitePairIds"] = self.sitePairIds!
        }
        if self.sitePairType != nil {
            map["SitePairType"] = self.sitePairType!
        }
        if self.statistics != nil {
            map["Statistics"] = self.statistics!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SitePairIds"] as? String {
            self.sitePairIds = value
        }
        if let value = dict["SitePairType"] as? String {
            self.sitePairType = value
        }
        if let value = dict["Statistics"] as? Bool {
            self.statistics = value
        }
    }
}

public class DescribeDrSitePairsResponseBody : Tea.TeaModel {
    public class SitePairs : Tea.TeaModel {
        public class SitePair : Tea.TeaModel {
            public class PrimarySiteInfo : Tea.TeaModel {
                public var diskSizeOfProtectedServers: Int64?

                public var diskSizeOfShadowServers: Int64?

                public var numberOfProtectedServers: Int32?

                public var numberOfRecoveryPoints: Int32?

                public var numberOfShadowServers: Int32?

                public var numberOfUnProtectedServers: Int32?

                public var userSecurityGroupId: String?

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
                    if self.diskSizeOfProtectedServers != nil {
                        map["DiskSizeOfProtectedServers"] = self.diskSizeOfProtectedServers!
                    }
                    if self.diskSizeOfShadowServers != nil {
                        map["DiskSizeOfShadowServers"] = self.diskSizeOfShadowServers!
                    }
                    if self.numberOfProtectedServers != nil {
                        map["NumberOfProtectedServers"] = self.numberOfProtectedServers!
                    }
                    if self.numberOfRecoveryPoints != nil {
                        map["NumberOfRecoveryPoints"] = self.numberOfRecoveryPoints!
                    }
                    if self.numberOfShadowServers != nil {
                        map["NumberOfShadowServers"] = self.numberOfShadowServers!
                    }
                    if self.numberOfUnProtectedServers != nil {
                        map["NumberOfUnProtectedServers"] = self.numberOfUnProtectedServers!
                    }
                    if self.userSecurityGroupId != nil {
                        map["UserSecurityGroupId"] = self.userSecurityGroupId!
                    }
                    if self.zoneId != nil {
                        map["ZoneId"] = self.zoneId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["DiskSizeOfProtectedServers"] as? Int64 {
                        self.diskSizeOfProtectedServers = value
                    }
                    if let value = dict["DiskSizeOfShadowServers"] as? Int64 {
                        self.diskSizeOfShadowServers = value
                    }
                    if let value = dict["NumberOfProtectedServers"] as? Int32 {
                        self.numberOfProtectedServers = value
                    }
                    if let value = dict["NumberOfRecoveryPoints"] as? Int32 {
                        self.numberOfRecoveryPoints = value
                    }
                    if let value = dict["NumberOfShadowServers"] as? Int32 {
                        self.numberOfShadowServers = value
                    }
                    if let value = dict["NumberOfUnProtectedServers"] as? Int32 {
                        self.numberOfUnProtectedServers = value
                    }
                    if let value = dict["UserSecurityGroupId"] as? String {
                        self.userSecurityGroupId = value
                    }
                    if let value = dict["ZoneId"] as? String {
                        self.zoneId = value
                    }
                }
            }
            public class SecondarySiteInfo : Tea.TeaModel {
                public var diskSizeOfProtectedServers: Int64?

                public var diskSizeOfShadowServers: Int64?

                public var numberOfProtectedServers: Int32?

                public var numberOfRecoveryPoints: Int32?

                public var numberOfShadowServers: Int32?

                public var numberOfUnProtectedServers: Int32?

                public var userSecurityGroupId: String?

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
                    if self.diskSizeOfProtectedServers != nil {
                        map["DiskSizeOfProtectedServers"] = self.diskSizeOfProtectedServers!
                    }
                    if self.diskSizeOfShadowServers != nil {
                        map["DiskSizeOfShadowServers"] = self.diskSizeOfShadowServers!
                    }
                    if self.numberOfProtectedServers != nil {
                        map["NumberOfProtectedServers"] = self.numberOfProtectedServers!
                    }
                    if self.numberOfRecoveryPoints != nil {
                        map["NumberOfRecoveryPoints"] = self.numberOfRecoveryPoints!
                    }
                    if self.numberOfShadowServers != nil {
                        map["NumberOfShadowServers"] = self.numberOfShadowServers!
                    }
                    if self.numberOfUnProtectedServers != nil {
                        map["NumberOfUnProtectedServers"] = self.numberOfUnProtectedServers!
                    }
                    if self.userSecurityGroupId != nil {
                        map["UserSecurityGroupId"] = self.userSecurityGroupId!
                    }
                    if self.zoneId != nil {
                        map["ZoneId"] = self.zoneId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["DiskSizeOfProtectedServers"] as? Int64 {
                        self.diskSizeOfProtectedServers = value
                    }
                    if let value = dict["DiskSizeOfShadowServers"] as? Int64 {
                        self.diskSizeOfShadowServers = value
                    }
                    if let value = dict["NumberOfProtectedServers"] as? Int32 {
                        self.numberOfProtectedServers = value
                    }
                    if let value = dict["NumberOfRecoveryPoints"] as? Int32 {
                        self.numberOfRecoveryPoints = value
                    }
                    if let value = dict["NumberOfShadowServers"] as? Int32 {
                        self.numberOfShadowServers = value
                    }
                    if let value = dict["NumberOfUnProtectedServers"] as? Int32 {
                        self.numberOfUnProtectedServers = value
                    }
                    if let value = dict["UserSecurityGroupId"] as? String {
                        self.userSecurityGroupId = value
                    }
                    if let value = dict["ZoneId"] as? String {
                        self.zoneId = value
                    }
                }
            }
            public class Statistics : Tea.TeaModel {
                public var diskCountOfProtectedServers: Int32?

                public var diskCountOfUnprotectedServers: Int32?

                public var diskSizeOfProtectedServers: Int64?

                public var diskSizeOfShadowServers: Int64?

                public var diskSizeOfUnprotectedServers: Int64?

                public var numberOfProtectedServers: Int32?

                public var numberOfProtectionGroups: Int32?

                public var numberOfRecoveryPoints: Int32?

                public var numberOfShadowServers: Int32?

                public var numberOfUnProtectedServers: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.diskCountOfProtectedServers != nil {
                        map["DiskCountOfProtectedServers"] = self.diskCountOfProtectedServers!
                    }
                    if self.diskCountOfUnprotectedServers != nil {
                        map["DiskCountOfUnprotectedServers"] = self.diskCountOfUnprotectedServers!
                    }
                    if self.diskSizeOfProtectedServers != nil {
                        map["DiskSizeOfProtectedServers"] = self.diskSizeOfProtectedServers!
                    }
                    if self.diskSizeOfShadowServers != nil {
                        map["DiskSizeOfShadowServers"] = self.diskSizeOfShadowServers!
                    }
                    if self.diskSizeOfUnprotectedServers != nil {
                        map["DiskSizeOfUnprotectedServers"] = self.diskSizeOfUnprotectedServers!
                    }
                    if self.numberOfProtectedServers != nil {
                        map["NumberOfProtectedServers"] = self.numberOfProtectedServers!
                    }
                    if self.numberOfProtectionGroups != nil {
                        map["NumberOfProtectionGroups"] = self.numberOfProtectionGroups!
                    }
                    if self.numberOfRecoveryPoints != nil {
                        map["NumberOfRecoveryPoints"] = self.numberOfRecoveryPoints!
                    }
                    if self.numberOfShadowServers != nil {
                        map["NumberOfShadowServers"] = self.numberOfShadowServers!
                    }
                    if self.numberOfUnProtectedServers != nil {
                        map["NumberOfUnProtectedServers"] = self.numberOfUnProtectedServers!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["DiskCountOfProtectedServers"] as? Int32 {
                        self.diskCountOfProtectedServers = value
                    }
                    if let value = dict["DiskCountOfUnprotectedServers"] as? Int32 {
                        self.diskCountOfUnprotectedServers = value
                    }
                    if let value = dict["DiskSizeOfProtectedServers"] as? Int64 {
                        self.diskSizeOfProtectedServers = value
                    }
                    if let value = dict["DiskSizeOfShadowServers"] as? Int64 {
                        self.diskSizeOfShadowServers = value
                    }
                    if let value = dict["DiskSizeOfUnprotectedServers"] as? Int64 {
                        self.diskSizeOfUnprotectedServers = value
                    }
                    if let value = dict["NumberOfProtectedServers"] as? Int32 {
                        self.numberOfProtectedServers = value
                    }
                    if let value = dict["NumberOfProtectionGroups"] as? Int32 {
                        self.numberOfProtectionGroups = value
                    }
                    if let value = dict["NumberOfRecoveryPoints"] as? Int32 {
                        self.numberOfRecoveryPoints = value
                    }
                    if let value = dict["NumberOfShadowServers"] as? Int32 {
                        self.numberOfShadowServers = value
                    }
                    if let value = dict["NumberOfUnProtectedServers"] as? Int32 {
                        self.numberOfUnProtectedServers = value
                    }
                }
            }
            public var allowActions: [String]?

            public var createTime: String?

            public var createdTime: Int64?

            public var organizationId: String?

            public var primaryCloudId: String?

            public var primaryRegionId: String?

            public var primarySiteInfo: DescribeDrSitePairsResponseBody.SitePairs.SitePair.PrimarySiteInfo?

            public var primarySiteName: String?

            public var primarySiteType: String?

            public var primaryVpcId: String?

            public var replicationType: String?

            public var resourceGroupId: String?

            public var secondaryCloudId: String?

            public var secondaryRegionId: String?

            public var secondarySiteInfo: DescribeDrSitePairsResponseBody.SitePairs.SitePair.SecondarySiteInfo?

            public var secondarySiteName: String?

            public var secondarySiteType: String?

            public var secondaryVpcId: String?

            public var serverCount: Int32?

            public var sitePairId: String?

            public var sitePairType: String?

            public var statistics: DescribeDrSitePairsResponseBody.SitePairs.SitePair.Statistics?

            public var upgradeStatus: String?

            public var version: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.primarySiteInfo?.validate()
                try self.secondarySiteInfo?.validate()
                try self.statistics?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allowActions != nil {
                    map["AllowActions"] = self.allowActions!
                }
                if self.createTime != nil {
                    map["CreateTime"] = self.createTime!
                }
                if self.createdTime != nil {
                    map["CreatedTime"] = self.createdTime!
                }
                if self.organizationId != nil {
                    map["OrganizationId"] = self.organizationId!
                }
                if self.primaryCloudId != nil {
                    map["PrimaryCloudId"] = self.primaryCloudId!
                }
                if self.primaryRegionId != nil {
                    map["PrimaryRegionId"] = self.primaryRegionId!
                }
                if self.primarySiteInfo != nil {
                    map["PrimarySiteInfo"] = self.primarySiteInfo?.toMap()
                }
                if self.primarySiteName != nil {
                    map["PrimarySiteName"] = self.primarySiteName!
                }
                if self.primarySiteType != nil {
                    map["PrimarySiteType"] = self.primarySiteType!
                }
                if self.primaryVpcId != nil {
                    map["PrimaryVpcId"] = self.primaryVpcId!
                }
                if self.replicationType != nil {
                    map["ReplicationType"] = self.replicationType!
                }
                if self.resourceGroupId != nil {
                    map["ResourceGroupId"] = self.resourceGroupId!
                }
                if self.secondaryCloudId != nil {
                    map["SecondaryCloudId"] = self.secondaryCloudId!
                }
                if self.secondaryRegionId != nil {
                    map["SecondaryRegionId"] = self.secondaryRegionId!
                }
                if self.secondarySiteInfo != nil {
                    map["SecondarySiteInfo"] = self.secondarySiteInfo?.toMap()
                }
                if self.secondarySiteName != nil {
                    map["SecondarySiteName"] = self.secondarySiteName!
                }
                if self.secondarySiteType != nil {
                    map["SecondarySiteType"] = self.secondarySiteType!
                }
                if self.secondaryVpcId != nil {
                    map["SecondaryVpcId"] = self.secondaryVpcId!
                }
                if self.serverCount != nil {
                    map["ServerCount"] = self.serverCount!
                }
                if self.sitePairId != nil {
                    map["SitePairId"] = self.sitePairId!
                }
                if self.sitePairType != nil {
                    map["SitePairType"] = self.sitePairType!
                }
                if self.statistics != nil {
                    map["Statistics"] = self.statistics?.toMap()
                }
                if self.upgradeStatus != nil {
                    map["UpgradeStatus"] = self.upgradeStatus!
                }
                if self.version != nil {
                    map["Version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllowActions"] as? [String] {
                    self.allowActions = value
                }
                if let value = dict["CreateTime"] as? String {
                    self.createTime = value
                }
                if let value = dict["CreatedTime"] as? Int64 {
                    self.createdTime = value
                }
                if let value = dict["OrganizationId"] as? String {
                    self.organizationId = value
                }
                if let value = dict["PrimaryCloudId"] as? String {
                    self.primaryCloudId = value
                }
                if let value = dict["PrimaryRegionId"] as? String {
                    self.primaryRegionId = value
                }
                if let value = dict["PrimarySiteInfo"] as? [String: Any?] {
                    var model = DescribeDrSitePairsResponseBody.SitePairs.SitePair.PrimarySiteInfo()
                    model.fromMap(value)
                    self.primarySiteInfo = model
                }
                if let value = dict["PrimarySiteName"] as? String {
                    self.primarySiteName = value
                }
                if let value = dict["PrimarySiteType"] as? String {
                    self.primarySiteType = value
                }
                if let value = dict["PrimaryVpcId"] as? String {
                    self.primaryVpcId = value
                }
                if let value = dict["ReplicationType"] as? String {
                    self.replicationType = value
                }
                if let value = dict["ResourceGroupId"] as? String {
                    self.resourceGroupId = value
                }
                if let value = dict["SecondaryCloudId"] as? String {
                    self.secondaryCloudId = value
                }
                if let value = dict["SecondaryRegionId"] as? String {
                    self.secondaryRegionId = value
                }
                if let value = dict["SecondarySiteInfo"] as? [String: Any?] {
                    var model = DescribeDrSitePairsResponseBody.SitePairs.SitePair.SecondarySiteInfo()
                    model.fromMap(value)
                    self.secondarySiteInfo = model
                }
                if let value = dict["SecondarySiteName"] as? String {
                    self.secondarySiteName = value
                }
                if let value = dict["SecondarySiteType"] as? String {
                    self.secondarySiteType = value
                }
                if let value = dict["SecondaryVpcId"] as? String {
                    self.secondaryVpcId = value
                }
                if let value = dict["ServerCount"] as? Int32 {
                    self.serverCount = value
                }
                if let value = dict["SitePairId"] as? String {
                    self.sitePairId = value
                }
                if let value = dict["SitePairType"] as? String {
                    self.sitePairType = value
                }
                if let value = dict["Statistics"] as? [String: Any?] {
                    var model = DescribeDrSitePairsResponseBody.SitePairs.SitePair.Statistics()
                    model.fromMap(value)
                    self.statistics = model
                }
                if let value = dict["UpgradeStatus"] as? String {
                    self.upgradeStatus = value
                }
                if let value = dict["Version"] as? String {
                    self.version = value
                }
            }
        }
        public var sitePair: [DescribeDrSitePairsResponseBody.SitePairs.SitePair]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.sitePair != nil {
                var tmp : [Any] = []
                for k in self.sitePair! {
                    tmp.append(k.toMap())
                }
                map["SitePair"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["SitePair"] as? [Any?] {
                var tmp : [DescribeDrSitePairsResponseBody.SitePairs.SitePair] = []
                for v in value {
                    if v != nil {
                        var model = DescribeDrSitePairsResponseBody.SitePairs.SitePair()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.sitePair = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var sitePairs: DescribeDrSitePairsResponseBody.SitePairs?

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
        try self.sitePairs?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.sitePairs != nil {
            map["SitePairs"] = self.sitePairs?.toMap()
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SitePairs"] as? [String: Any?] {
            var model = DescribeDrSitePairsResponseBody.SitePairs()
            model.fromMap(value)
            self.sitePairs = model
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeDrSitePairsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeDrSitePairsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeDrSitePairsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeInfrastructuresRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public var siteId: String?

    public override init() {
        super.init()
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
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.siteId != nil {
            map["SiteId"] = self.siteId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SiteId"] as? String {
            self.siteId = value
        }
    }
}

public class DescribeInfrastructuresResponseBody : Tea.TeaModel {
    public class Infrastructures : Tea.TeaModel {
        public class Infrastructure : Tea.TeaModel {
            public var errno: String?

            public var infrastructureId: String?

            public var ipAddress: String?

            public var name: String?

            public var status: String?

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
                if self.errno != nil {
                    map["Errno"] = self.errno!
                }
                if self.infrastructureId != nil {
                    map["InfrastructureId"] = self.infrastructureId!
                }
                if self.ipAddress != nil {
                    map["IpAddress"] = self.ipAddress!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Errno"] as? String {
                    self.errno = value
                }
                if let value = dict["InfrastructureId"] as? String {
                    self.infrastructureId = value
                }
                if let value = dict["IpAddress"] as? String {
                    self.ipAddress = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var infrastructure: [DescribeInfrastructuresResponseBody.Infrastructures.Infrastructure]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.infrastructure != nil {
                var tmp : [Any] = []
                for k in self.infrastructure! {
                    tmp.append(k.toMap())
                }
                map["infrastructure"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["infrastructure"] as? [Any?] {
                var tmp : [DescribeInfrastructuresResponseBody.Infrastructures.Infrastructure] = []
                for v in value {
                    if v != nil {
                        var model = DescribeInfrastructuresResponseBody.Infrastructures.Infrastructure()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.infrastructure = tmp
            }
        }
    }
    public var code: String?

    public var infrastructures: DescribeInfrastructuresResponseBody.Infrastructures?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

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
        try self.infrastructures?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.infrastructures != nil {
            map["Infrastructures"] = self.infrastructures?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Infrastructures"] as? [String: Any?] {
            var model = DescribeInfrastructuresResponseBody.Infrastructures()
            model.fromMap(value)
            self.infrastructures = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeInfrastructuresResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeInfrastructuresResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeInfrastructuresResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeNetworkMappingsRequest : Tea.TeaModel {
    public var networkMappingId: String?

    public var sitePairId: String?

    public var siteScopeType: String?

    public var zoneMappingId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.networkMappingId != nil {
            map["NetworkMappingId"] = self.networkMappingId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        if self.zoneMappingId != nil {
            map["ZoneMappingId"] = self.zoneMappingId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["NetworkMappingId"] as? String {
            self.networkMappingId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
        if let value = dict["ZoneMappingId"] as? String {
            self.zoneMappingId = value
        }
    }
}

public class DescribeNetworkMappingsResponseBody : Tea.TeaModel {
    public class NetworkMappings : Tea.TeaModel {
        public class NetworkMapping : Tea.TeaModel {
            public var createTime: String?

            public var errorCode: String?

            public var errorParams: String?

            public var networkMappingId: String?

            public var primaryInfrastructureId: String?

            public var primaryNetworkDetail: String?

            public var primaryNetworkId: String?

            public var primaryNetworkName: String?

            public var secondaryInfrastructureId: String?

            public var secondaryNetworkDetail: String?

            public var secondaryNetworkId: String?

            public var secondaryNetworkName: String?

            public var sitePairId: String?

            public var siteScopeType: String?

            public var status: String?

            public var zoneMappingId: String?

            public override init() {
                super.init()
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
                    map["CreateTime"] = self.createTime!
                }
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorParams != nil {
                    map["ErrorParams"] = self.errorParams!
                }
                if self.networkMappingId != nil {
                    map["NetworkMappingId"] = self.networkMappingId!
                }
                if self.primaryInfrastructureId != nil {
                    map["PrimaryInfrastructureId"] = self.primaryInfrastructureId!
                }
                if self.primaryNetworkDetail != nil {
                    map["PrimaryNetworkDetail"] = self.primaryNetworkDetail!
                }
                if self.primaryNetworkId != nil {
                    map["PrimaryNetworkId"] = self.primaryNetworkId!
                }
                if self.primaryNetworkName != nil {
                    map["PrimaryNetworkName"] = self.primaryNetworkName!
                }
                if self.secondaryInfrastructureId != nil {
                    map["SecondaryInfrastructureId"] = self.secondaryInfrastructureId!
                }
                if self.secondaryNetworkDetail != nil {
                    map["SecondaryNetworkDetail"] = self.secondaryNetworkDetail!
                }
                if self.secondaryNetworkId != nil {
                    map["SecondaryNetworkId"] = self.secondaryNetworkId!
                }
                if self.secondaryNetworkName != nil {
                    map["SecondaryNetworkName"] = self.secondaryNetworkName!
                }
                if self.sitePairId != nil {
                    map["SitePairId"] = self.sitePairId!
                }
                if self.siteScopeType != nil {
                    map["SiteScopeType"] = self.siteScopeType!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.zoneMappingId != nil {
                    map["ZoneMappingId"] = self.zoneMappingId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CreateTime"] as? String {
                    self.createTime = value
                }
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorParams"] as? String {
                    self.errorParams = value
                }
                if let value = dict["NetworkMappingId"] as? String {
                    self.networkMappingId = value
                }
                if let value = dict["PrimaryInfrastructureId"] as? String {
                    self.primaryInfrastructureId = value
                }
                if let value = dict["PrimaryNetworkDetail"] as? String {
                    self.primaryNetworkDetail = value
                }
                if let value = dict["PrimaryNetworkId"] as? String {
                    self.primaryNetworkId = value
                }
                if let value = dict["PrimaryNetworkName"] as? String {
                    self.primaryNetworkName = value
                }
                if let value = dict["SecondaryInfrastructureId"] as? String {
                    self.secondaryInfrastructureId = value
                }
                if let value = dict["SecondaryNetworkDetail"] as? String {
                    self.secondaryNetworkDetail = value
                }
                if let value = dict["SecondaryNetworkId"] as? String {
                    self.secondaryNetworkId = value
                }
                if let value = dict["SecondaryNetworkName"] as? String {
                    self.secondaryNetworkName = value
                }
                if let value = dict["SitePairId"] as? String {
                    self.sitePairId = value
                }
                if let value = dict["SiteScopeType"] as? String {
                    self.siteScopeType = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["ZoneMappingId"] as? String {
                    self.zoneMappingId = value
                }
            }
        }
        public var networkMapping: [DescribeNetworkMappingsResponseBody.NetworkMappings.NetworkMapping]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.networkMapping != nil {
                var tmp : [Any] = []
                for k in self.networkMapping! {
                    tmp.append(k.toMap())
                }
                map["NetworkMapping"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["NetworkMapping"] as? [Any?] {
                var tmp : [DescribeNetworkMappingsResponseBody.NetworkMappings.NetworkMapping] = []
                for v in value {
                    if v != nil {
                        var model = DescribeNetworkMappingsResponseBody.NetworkMappings.NetworkMapping()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.networkMapping = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var networkMappings: DescribeNetworkMappingsResponseBody.NetworkMappings?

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
        try self.networkMappings?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.networkMappings != nil {
            map["NetworkMappings"] = self.networkMappings?.toMap()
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["NetworkMappings"] as? [String: Any?] {
            var model = DescribeNetworkMappingsResponseBody.NetworkMappings()
            model.fromMap(value)
            self.networkMappings = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeNetworkMappingsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeNetworkMappingsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeNetworkMappingsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeProtectionEntitiesRequest : Tea.TeaModel {
    public var groupId: String?

    public var instanceId: String?

    public var instanceName: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var protectionInstanceId: String?

    public var statuses: String?

    public override init() {
        super.init()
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
            map["GroupId"] = self.groupId!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.instanceName != nil {
            map["InstanceName"] = self.instanceName!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.protectionInstanceId != nil {
            map["ProtectionInstanceId"] = self.protectionInstanceId!
        }
        if self.statuses != nil {
            map["Statuses"] = self.statuses!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GroupId"] as? String {
            self.groupId = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["InstanceName"] as? String {
            self.instanceName = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ProtectionInstanceId"] as? String {
            self.protectionInstanceId = value
        }
        if let value = dict["Statuses"] as? String {
            self.statuses = value
        }
    }
}

public class DescribeProtectionEntitiesResponseBody : Tea.TeaModel {
    public class ProtectionEntities : Tea.TeaModel {
        public class ProtectionEntity : Tea.TeaModel {
            public class CdrExtendDTO : Tea.TeaModel {
                public var protectionInstanceId: String?

                public var recoveryCpu: Int32?

                public var recoveryDiskCategory: String?

                public var recoveryEipAddressId: String?

                public var recoveryInstanceName: String?

                public var recoveryInstanceType: String?

                public var recoveryMemory: Int64?

                public var recoveryPointId: String?

                public var recoveryPointTime: Int64?

                public var recoveryPostScriptContent: String?

                public var recoveryPostScriptType: String?

                public var recoveryStorageSetId: String?

                public var recoveryStorageSetPartitionNumber: Int32?

                public var replicationUseOriginalInstance: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.protectionInstanceId != nil {
                        map["ProtectionInstanceId"] = self.protectionInstanceId!
                    }
                    if self.recoveryCpu != nil {
                        map["RecoveryCpu"] = self.recoveryCpu!
                    }
                    if self.recoveryDiskCategory != nil {
                        map["RecoveryDiskCategory"] = self.recoveryDiskCategory!
                    }
                    if self.recoveryEipAddressId != nil {
                        map["RecoveryEipAddressId"] = self.recoveryEipAddressId!
                    }
                    if self.recoveryInstanceName != nil {
                        map["RecoveryInstanceName"] = self.recoveryInstanceName!
                    }
                    if self.recoveryInstanceType != nil {
                        map["RecoveryInstanceType"] = self.recoveryInstanceType!
                    }
                    if self.recoveryMemory != nil {
                        map["RecoveryMemory"] = self.recoveryMemory!
                    }
                    if self.recoveryPointId != nil {
                        map["RecoveryPointId"] = self.recoveryPointId!
                    }
                    if self.recoveryPointTime != nil {
                        map["RecoveryPointTime"] = self.recoveryPointTime!
                    }
                    if self.recoveryPostScriptContent != nil {
                        map["RecoveryPostScriptContent"] = self.recoveryPostScriptContent!
                    }
                    if self.recoveryPostScriptType != nil {
                        map["RecoveryPostScriptType"] = self.recoveryPostScriptType!
                    }
                    if self.recoveryStorageSetId != nil {
                        map["RecoveryStorageSetId"] = self.recoveryStorageSetId!
                    }
                    if self.recoveryStorageSetPartitionNumber != nil {
                        map["RecoveryStorageSetPartitionNumber"] = self.recoveryStorageSetPartitionNumber!
                    }
                    if self.replicationUseOriginalInstance != nil {
                        map["ReplicationUseOriginalInstance"] = self.replicationUseOriginalInstance!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ProtectionInstanceId"] as? String {
                        self.protectionInstanceId = value
                    }
                    if let value = dict["RecoveryCpu"] as? Int32 {
                        self.recoveryCpu = value
                    }
                    if let value = dict["RecoveryDiskCategory"] as? String {
                        self.recoveryDiskCategory = value
                    }
                    if let value = dict["RecoveryEipAddressId"] as? String {
                        self.recoveryEipAddressId = value
                    }
                    if let value = dict["RecoveryInstanceName"] as? String {
                        self.recoveryInstanceName = value
                    }
                    if let value = dict["RecoveryInstanceType"] as? String {
                        self.recoveryInstanceType = value
                    }
                    if let value = dict["RecoveryMemory"] as? Int64 {
                        self.recoveryMemory = value
                    }
                    if let value = dict["RecoveryPointId"] as? String {
                        self.recoveryPointId = value
                    }
                    if let value = dict["RecoveryPointTime"] as? Int64 {
                        self.recoveryPointTime = value
                    }
                    if let value = dict["RecoveryPostScriptContent"] as? String {
                        self.recoveryPostScriptContent = value
                    }
                    if let value = dict["RecoveryPostScriptType"] as? String {
                        self.recoveryPostScriptType = value
                    }
                    if let value = dict["RecoveryStorageSetId"] as? String {
                        self.recoveryStorageSetId = value
                    }
                    if let value = dict["RecoveryStorageSetPartitionNumber"] as? Int32 {
                        self.recoveryStorageSetPartitionNumber = value
                    }
                    if let value = dict["ReplicationUseOriginalInstance"] as? Bool {
                        self.replicationUseOriginalInstance = value
                    }
                }
            }
            public class Events : Tea.TeaModel {
                public var code: String?

                public var eventType: String?

                public var level: String?

                public var param: String?

                public var relationId: String?

                public override init() {
                    super.init()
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
                    if self.eventType != nil {
                        map["EventType"] = self.eventType!
                    }
                    if self.level != nil {
                        map["Level"] = self.level!
                    }
                    if self.param != nil {
                        map["Param"] = self.param!
                    }
                    if self.relationId != nil {
                        map["RelationId"] = self.relationId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Code"] as? String {
                        self.code = value
                    }
                    if let value = dict["EventType"] as? String {
                        self.eventType = value
                    }
                    if let value = dict["Level"] as? String {
                        self.level = value
                    }
                    if let value = dict["Param"] as? String {
                        self.param = value
                    }
                    if let value = dict["RelationId"] as? String {
                        self.relationId = value
                    }
                }
            }
            public class FailoverStrategy : Tea.TeaModel {
                public var userData: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.userData != nil {
                        map["UserData"] = self.userData!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["UserData"] as? String {
                        self.userData = value
                    }
                }
            }
            public class ReplicationStrategy : Tea.TeaModel {
                public var appConsistencyPolicy: String?

                public var consistentType: String?

                public var crashConsistencyPolicy: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.appConsistencyPolicy != nil {
                        map["AppConsistencyPolicy"] = self.appConsistencyPolicy!
                    }
                    if self.consistentType != nil {
                        map["ConsistentType"] = self.consistentType!
                    }
                    if self.crashConsistencyPolicy != nil {
                        map["CrashConsistencyPolicy"] = self.crashConsistencyPolicy!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AppConsistencyPolicy"] as? String {
                        self.appConsistencyPolicy = value
                    }
                    if let value = dict["ConsistentType"] as? String {
                        self.consistentType = value
                    }
                    if let value = dict["CrashConsistencyPolicy"] as? String {
                        self.crashConsistencyPolicy = value
                    }
                }
            }
            public var actualRpo: Int32?

            public var allowActions: [String]?

            public var cdrExtendDTO: DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.CdrExtendDTO?

            public var deletionProtection: Bool?

            public var direction: String?

            public var diskCount: Int32?

            public var diskSize: Int32?

            public var drChargeType: String?

            public var drInstanceId: String?

            public var drInstanceName: String?

            public var drillInstanceId: String?

            public var drillInstanceName: String?

            public var drillStatus: String?

            public var entityId: String?

            public var errno: String?

            public var events: [DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.Events]?

            public var expectRpo: Int32?

            public var failoverStrategy: DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.FailoverStrategy?

            public var fullSyncCurrentSize: Int64?

            public var fullSyncProgress: Int32?

            public var fullSyncStartTime: Int64?

            public var fullSyncTotalSize: Int64?

            public var groupId: String?

            public var productChargeType: String?

            public var productInstanceId: String?

            public var productInstanceName: String?

            public var protectionInstanceId: String?

            public var recoveredInstanceId: String?

            public var recoveredInstanceName: String?

            public var replicationHealth: String?

            public var replicationInstanceId: String?

            public var replicationInstanceName: String?

            public var replicationStrategy: DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.ReplicationStrategy?

            public var sitePairId: String?

            public var sourceInstanceId: String?

            public var sourceInstanceName: String?

            public var startProtectTimestamp: String?

            public var status: String?

            public var targetInstanceId: String?

            public var targetInstanceName: String?

            public var taskId: String?

            public var testRecoveredInstanceId: String?

            public var testRecoveredInstanceName: String?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.cdrExtendDTO?.validate()
                try self.failoverStrategy?.validate()
                try self.replicationStrategy?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.actualRpo != nil {
                    map["ActualRpo"] = self.actualRpo!
                }
                if self.allowActions != nil {
                    map["AllowActions"] = self.allowActions!
                }
                if self.cdrExtendDTO != nil {
                    map["CdrExtendDTO"] = self.cdrExtendDTO?.toMap()
                }
                if self.deletionProtection != nil {
                    map["DeletionProtection"] = self.deletionProtection!
                }
                if self.direction != nil {
                    map["Direction"] = self.direction!
                }
                if self.diskCount != nil {
                    map["DiskCount"] = self.diskCount!
                }
                if self.diskSize != nil {
                    map["DiskSize"] = self.diskSize!
                }
                if self.drChargeType != nil {
                    map["DrChargeType"] = self.drChargeType!
                }
                if self.drInstanceId != nil {
                    map["DrInstanceId"] = self.drInstanceId!
                }
                if self.drInstanceName != nil {
                    map["DrInstanceName"] = self.drInstanceName!
                }
                if self.drillInstanceId != nil {
                    map["DrillInstanceId"] = self.drillInstanceId!
                }
                if self.drillInstanceName != nil {
                    map["DrillInstanceName"] = self.drillInstanceName!
                }
                if self.drillStatus != nil {
                    map["DrillStatus"] = self.drillStatus!
                }
                if self.entityId != nil {
                    map["EntityId"] = self.entityId!
                }
                if self.errno != nil {
                    map["Errno"] = self.errno!
                }
                if self.events != nil {
                    var tmp : [Any] = []
                    for k in self.events! {
                        tmp.append(k.toMap())
                    }
                    map["Events"] = tmp
                }
                if self.expectRpo != nil {
                    map["ExpectRpo"] = self.expectRpo!
                }
                if self.failoverStrategy != nil {
                    map["FailoverStrategy"] = self.failoverStrategy?.toMap()
                }
                if self.fullSyncCurrentSize != nil {
                    map["FullSyncCurrentSize"] = self.fullSyncCurrentSize!
                }
                if self.fullSyncProgress != nil {
                    map["FullSyncProgress"] = self.fullSyncProgress!
                }
                if self.fullSyncStartTime != nil {
                    map["FullSyncStartTime"] = self.fullSyncStartTime!
                }
                if self.fullSyncTotalSize != nil {
                    map["FullSyncTotalSize"] = self.fullSyncTotalSize!
                }
                if self.groupId != nil {
                    map["GroupId"] = self.groupId!
                }
                if self.productChargeType != nil {
                    map["ProductChargeType"] = self.productChargeType!
                }
                if self.productInstanceId != nil {
                    map["ProductInstanceId"] = self.productInstanceId!
                }
                if self.productInstanceName != nil {
                    map["ProductInstanceName"] = self.productInstanceName!
                }
                if self.protectionInstanceId != nil {
                    map["ProtectionInstanceId"] = self.protectionInstanceId!
                }
                if self.recoveredInstanceId != nil {
                    map["RecoveredInstanceId"] = self.recoveredInstanceId!
                }
                if self.recoveredInstanceName != nil {
                    map["RecoveredInstanceName"] = self.recoveredInstanceName!
                }
                if self.replicationHealth != nil {
                    map["ReplicationHealth"] = self.replicationHealth!
                }
                if self.replicationInstanceId != nil {
                    map["ReplicationInstanceId"] = self.replicationInstanceId!
                }
                if self.replicationInstanceName != nil {
                    map["ReplicationInstanceName"] = self.replicationInstanceName!
                }
                if self.replicationStrategy != nil {
                    map["ReplicationStrategy"] = self.replicationStrategy?.toMap()
                }
                if self.sitePairId != nil {
                    map["SitePairId"] = self.sitePairId!
                }
                if self.sourceInstanceId != nil {
                    map["SourceInstanceId"] = self.sourceInstanceId!
                }
                if self.sourceInstanceName != nil {
                    map["SourceInstanceName"] = self.sourceInstanceName!
                }
                if self.startProtectTimestamp != nil {
                    map["StartProtectTimestamp"] = self.startProtectTimestamp!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.targetInstanceId != nil {
                    map["TargetInstanceId"] = self.targetInstanceId!
                }
                if self.targetInstanceName != nil {
                    map["TargetInstanceName"] = self.targetInstanceName!
                }
                if self.taskId != nil {
                    map["TaskId"] = self.taskId!
                }
                if self.testRecoveredInstanceId != nil {
                    map["TestRecoveredInstanceId"] = self.testRecoveredInstanceId!
                }
                if self.testRecoveredInstanceName != nil {
                    map["TestRecoveredInstanceName"] = self.testRecoveredInstanceName!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ActualRpo"] as? Int32 {
                    self.actualRpo = value
                }
                if let value = dict["AllowActions"] as? [String] {
                    self.allowActions = value
                }
                if let value = dict["CdrExtendDTO"] as? [String: Any?] {
                    var model = DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.CdrExtendDTO()
                    model.fromMap(value)
                    self.cdrExtendDTO = model
                }
                if let value = dict["DeletionProtection"] as? Bool {
                    self.deletionProtection = value
                }
                if let value = dict["Direction"] as? String {
                    self.direction = value
                }
                if let value = dict["DiskCount"] as? Int32 {
                    self.diskCount = value
                }
                if let value = dict["DiskSize"] as? Int32 {
                    self.diskSize = value
                }
                if let value = dict["DrChargeType"] as? String {
                    self.drChargeType = value
                }
                if let value = dict["DrInstanceId"] as? String {
                    self.drInstanceId = value
                }
                if let value = dict["DrInstanceName"] as? String {
                    self.drInstanceName = value
                }
                if let value = dict["DrillInstanceId"] as? String {
                    self.drillInstanceId = value
                }
                if let value = dict["DrillInstanceName"] as? String {
                    self.drillInstanceName = value
                }
                if let value = dict["DrillStatus"] as? String {
                    self.drillStatus = value
                }
                if let value = dict["EntityId"] as? String {
                    self.entityId = value
                }
                if let value = dict["Errno"] as? String {
                    self.errno = value
                }
                if let value = dict["Events"] as? [Any?] {
                    var tmp : [DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.Events] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.Events()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.events = tmp
                }
                if let value = dict["ExpectRpo"] as? Int32 {
                    self.expectRpo = value
                }
                if let value = dict["FailoverStrategy"] as? [String: Any?] {
                    var model = DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.FailoverStrategy()
                    model.fromMap(value)
                    self.failoverStrategy = model
                }
                if let value = dict["FullSyncCurrentSize"] as? Int64 {
                    self.fullSyncCurrentSize = value
                }
                if let value = dict["FullSyncProgress"] as? Int32 {
                    self.fullSyncProgress = value
                }
                if let value = dict["FullSyncStartTime"] as? Int64 {
                    self.fullSyncStartTime = value
                }
                if let value = dict["FullSyncTotalSize"] as? Int64 {
                    self.fullSyncTotalSize = value
                }
                if let value = dict["GroupId"] as? String {
                    self.groupId = value
                }
                if let value = dict["ProductChargeType"] as? String {
                    self.productChargeType = value
                }
                if let value = dict["ProductInstanceId"] as? String {
                    self.productInstanceId = value
                }
                if let value = dict["ProductInstanceName"] as? String {
                    self.productInstanceName = value
                }
                if let value = dict["ProtectionInstanceId"] as? String {
                    self.protectionInstanceId = value
                }
                if let value = dict["RecoveredInstanceId"] as? String {
                    self.recoveredInstanceId = value
                }
                if let value = dict["RecoveredInstanceName"] as? String {
                    self.recoveredInstanceName = value
                }
                if let value = dict["ReplicationHealth"] as? String {
                    self.replicationHealth = value
                }
                if let value = dict["ReplicationInstanceId"] as? String {
                    self.replicationInstanceId = value
                }
                if let value = dict["ReplicationInstanceName"] as? String {
                    self.replicationInstanceName = value
                }
                if let value = dict["ReplicationStrategy"] as? [String: Any?] {
                    var model = DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity.ReplicationStrategy()
                    model.fromMap(value)
                    self.replicationStrategy = model
                }
                if let value = dict["SitePairId"] as? String {
                    self.sitePairId = value
                }
                if let value = dict["SourceInstanceId"] as? String {
                    self.sourceInstanceId = value
                }
                if let value = dict["SourceInstanceName"] as? String {
                    self.sourceInstanceName = value
                }
                if let value = dict["StartProtectTimestamp"] as? String {
                    self.startProtectTimestamp = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["TargetInstanceId"] as? String {
                    self.targetInstanceId = value
                }
                if let value = dict["TargetInstanceName"] as? String {
                    self.targetInstanceName = value
                }
                if let value = dict["TaskId"] as? String {
                    self.taskId = value
                }
                if let value = dict["TestRecoveredInstanceId"] as? String {
                    self.testRecoveredInstanceId = value
                }
                if let value = dict["TestRecoveredInstanceName"] as? String {
                    self.testRecoveredInstanceName = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var protectionEntity: [DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.protectionEntity != nil {
                var tmp : [Any] = []
                for k in self.protectionEntity! {
                    tmp.append(k.toMap())
                }
                map["ProtectionEntity"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ProtectionEntity"] as? [Any?] {
                var tmp : [DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity] = []
                for v in value {
                    if v != nil {
                        var model = DescribeProtectionEntitiesResponseBody.ProtectionEntities.ProtectionEntity()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.protectionEntity = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var protectionEntities: DescribeProtectionEntitiesResponseBody.ProtectionEntities?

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
        try self.protectionEntities?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.protectionEntities != nil {
            map["ProtectionEntities"] = self.protectionEntities?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ProtectionEntities"] as? [String: Any?] {
            var model = DescribeProtectionEntitiesResponseBody.ProtectionEntities()
            model.fromMap(value)
            self.protectionEntities = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeProtectionEntitiesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeProtectionEntitiesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeProtectionEntitiesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeProtectionGroupsRequest : Tea.TeaModel {
    public var directions: String?

    public var groupId: String?

    public var name: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var remoteCloudId: String?

    public var replicationTypes: String?

    public var sitePairId: String?

    public var sitePairTypes: String?

    public var statuses: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.directions != nil {
            map["Directions"] = self.directions!
        }
        if self.groupId != nil {
            map["GroupId"] = self.groupId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.remoteCloudId != nil {
            map["RemoteCloudId"] = self.remoteCloudId!
        }
        if self.replicationTypes != nil {
            map["ReplicationTypes"] = self.replicationTypes!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.sitePairTypes != nil {
            map["SitePairTypes"] = self.sitePairTypes!
        }
        if self.statuses != nil {
            map["Statuses"] = self.statuses!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Directions"] as? String {
            self.directions = value
        }
        if let value = dict["GroupId"] as? String {
            self.groupId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RemoteCloudId"] as? String {
            self.remoteCloudId = value
        }
        if let value = dict["ReplicationTypes"] as? String {
            self.replicationTypes = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SitePairTypes"] as? String {
            self.sitePairTypes = value
        }
        if let value = dict["Statuses"] as? String {
            self.statuses = value
        }
    }
}

public class DescribeProtectionGroupsResponseBody : Tea.TeaModel {
    public class ProtectionGroups : Tea.TeaModel {
        public class ProtectionGroup : Tea.TeaModel {
            public class Events : Tea.TeaModel {
                public var code: String?

                public var eventType: String?

                public var level: String?

                public var param: String?

                public var relationId: String?

                public override init() {
                    super.init()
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
                    if self.eventType != nil {
                        map["EventType"] = self.eventType!
                    }
                    if self.level != nil {
                        map["Level"] = self.level!
                    }
                    if self.param != nil {
                        map["Param"] = self.param!
                    }
                    if self.relationId != nil {
                        map["RelationId"] = self.relationId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Code"] as? String {
                        self.code = value
                    }
                    if let value = dict["EventType"] as? String {
                        self.eventType = value
                    }
                    if let value = dict["Level"] as? String {
                        self.level = value
                    }
                    if let value = dict["Param"] as? String {
                        self.param = value
                    }
                    if let value = dict["RelationId"] as? String {
                        self.relationId = value
                    }
                }
            }
            public var allowActions: [String]?

            public var createTime: String?

            public var direction: String?

            public var drStorageSetId: String?

            public var drStorageSetName: String?

            public var drillGroupId: String?

            public var errorCode: String?

            public var errorParams: String?

            public var events: [DescribeProtectionGroupsResponseBody.ProtectionGroups.ProtectionGroup.Events]?

            public var fullSyncProgress: Int32?

            public var fullSyncRemainingTime: Int64?

            public var fullSyncStartTime: Int64?

            public var groupId: String?

            public var lastRto: Int32?

            public var latestRecoveryPoint: Int64?

            public var name: String?

            public var numberOfEntities: Int32?

            public var primaryZoneId: String?

            public var productStorageSetId: String?

            public var productStorageSetName: String?

            public var realRpo: Int64?

            public var replicaBandwidth: Int64?

            public var replicationEnabled: Bool?

            public var rpo: Int64?

            public var secondaryZoneId: String?

            public var sitePairId: String?

            public var status: String?

            public var taskId: String?

            public var totalTargetInstances: Int32?

            public override init() {
                super.init()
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
                    map["AllowActions"] = self.allowActions!
                }
                if self.createTime != nil {
                    map["CreateTime"] = self.createTime!
                }
                if self.direction != nil {
                    map["Direction"] = self.direction!
                }
                if self.drStorageSetId != nil {
                    map["DrStorageSetId"] = self.drStorageSetId!
                }
                if self.drStorageSetName != nil {
                    map["DrStorageSetName"] = self.drStorageSetName!
                }
                if self.drillGroupId != nil {
                    map["DrillGroupId"] = self.drillGroupId!
                }
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorParams != nil {
                    map["ErrorParams"] = self.errorParams!
                }
                if self.events != nil {
                    var tmp : [Any] = []
                    for k in self.events! {
                        tmp.append(k.toMap())
                    }
                    map["Events"] = tmp
                }
                if self.fullSyncProgress != nil {
                    map["FullSyncProgress"] = self.fullSyncProgress!
                }
                if self.fullSyncRemainingTime != nil {
                    map["FullSyncRemainingTime"] = self.fullSyncRemainingTime!
                }
                if self.fullSyncStartTime != nil {
                    map["FullSyncStartTime"] = self.fullSyncStartTime!
                }
                if self.groupId != nil {
                    map["GroupId"] = self.groupId!
                }
                if self.lastRto != nil {
                    map["LastRto"] = self.lastRto!
                }
                if self.latestRecoveryPoint != nil {
                    map["LatestRecoveryPoint"] = self.latestRecoveryPoint!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.numberOfEntities != nil {
                    map["NumberOfEntities"] = self.numberOfEntities!
                }
                if self.primaryZoneId != nil {
                    map["PrimaryZoneId"] = self.primaryZoneId!
                }
                if self.productStorageSetId != nil {
                    map["ProductStorageSetId"] = self.productStorageSetId!
                }
                if self.productStorageSetName != nil {
                    map["ProductStorageSetName"] = self.productStorageSetName!
                }
                if self.realRpo != nil {
                    map["RealRpo"] = self.realRpo!
                }
                if self.replicaBandwidth != nil {
                    map["ReplicaBandwidth"] = self.replicaBandwidth!
                }
                if self.replicationEnabled != nil {
                    map["ReplicationEnabled"] = self.replicationEnabled!
                }
                if self.rpo != nil {
                    map["Rpo"] = self.rpo!
                }
                if self.secondaryZoneId != nil {
                    map["SecondaryZoneId"] = self.secondaryZoneId!
                }
                if self.sitePairId != nil {
                    map["SitePairId"] = self.sitePairId!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.taskId != nil {
                    map["TaskId"] = self.taskId!
                }
                if self.totalTargetInstances != nil {
                    map["TotalTargetInstances"] = self.totalTargetInstances!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllowActions"] as? [String] {
                    self.allowActions = value
                }
                if let value = dict["CreateTime"] as? String {
                    self.createTime = value
                }
                if let value = dict["Direction"] as? String {
                    self.direction = value
                }
                if let value = dict["DrStorageSetId"] as? String {
                    self.drStorageSetId = value
                }
                if let value = dict["DrStorageSetName"] as? String {
                    self.drStorageSetName = value
                }
                if let value = dict["DrillGroupId"] as? String {
                    self.drillGroupId = value
                }
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorParams"] as? String {
                    self.errorParams = value
                }
                if let value = dict["Events"] as? [Any?] {
                    var tmp : [DescribeProtectionGroupsResponseBody.ProtectionGroups.ProtectionGroup.Events] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeProtectionGroupsResponseBody.ProtectionGroups.ProtectionGroup.Events()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.events = tmp
                }
                if let value = dict["FullSyncProgress"] as? Int32 {
                    self.fullSyncProgress = value
                }
                if let value = dict["FullSyncRemainingTime"] as? Int64 {
                    self.fullSyncRemainingTime = value
                }
                if let value = dict["FullSyncStartTime"] as? Int64 {
                    self.fullSyncStartTime = value
                }
                if let value = dict["GroupId"] as? String {
                    self.groupId = value
                }
                if let value = dict["LastRto"] as? Int32 {
                    self.lastRto = value
                }
                if let value = dict["LatestRecoveryPoint"] as? Int64 {
                    self.latestRecoveryPoint = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["NumberOfEntities"] as? Int32 {
                    self.numberOfEntities = value
                }
                if let value = dict["PrimaryZoneId"] as? String {
                    self.primaryZoneId = value
                }
                if let value = dict["ProductStorageSetId"] as? String {
                    self.productStorageSetId = value
                }
                if let value = dict["ProductStorageSetName"] as? String {
                    self.productStorageSetName = value
                }
                if let value = dict["RealRpo"] as? Int64 {
                    self.realRpo = value
                }
                if let value = dict["ReplicaBandwidth"] as? Int64 {
                    self.replicaBandwidth = value
                }
                if let value = dict["ReplicationEnabled"] as? Bool {
                    self.replicationEnabled = value
                }
                if let value = dict["Rpo"] as? Int64 {
                    self.rpo = value
                }
                if let value = dict["SecondaryZoneId"] as? String {
                    self.secondaryZoneId = value
                }
                if let value = dict["SitePairId"] as? String {
                    self.sitePairId = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["TaskId"] as? String {
                    self.taskId = value
                }
                if let value = dict["TotalTargetInstances"] as? Int32 {
                    self.totalTargetInstances = value
                }
            }
        }
        public var protectionGroup: [DescribeProtectionGroupsResponseBody.ProtectionGroups.ProtectionGroup]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.protectionGroup != nil {
                var tmp : [Any] = []
                for k in self.protectionGroup! {
                    tmp.append(k.toMap())
                }
                map["ProtectionGroup"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ProtectionGroup"] as? [Any?] {
                var tmp : [DescribeProtectionGroupsResponseBody.ProtectionGroups.ProtectionGroup] = []
                for v in value {
                    if v != nil {
                        var model = DescribeProtectionGroupsResponseBody.ProtectionGroups.ProtectionGroup()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.protectionGroup = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var protectionGroups: DescribeProtectionGroupsResponseBody.ProtectionGroups?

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
        try self.protectionGroups?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.protectionGroups != nil {
            map["ProtectionGroups"] = self.protectionGroups?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ProtectionGroups"] as? [String: Any?] {
            var model = DescribeProtectionGroupsResponseBody.ProtectionGroups()
            model.fromMap(value)
            self.protectionGroups = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeProtectionGroupsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeProtectionGroupsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeProtectionGroupsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeRecoveryPlanRequest : Tea.TeaModel {
    public var recoveryPlanId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.recoveryPlanId != nil {
            map["RecoveryPlanId"] = self.recoveryPlanId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RecoveryPlanId"] as? String {
            self.recoveryPlanId = value
        }
    }
}

public class DescribeRecoveryPlanResponseBody : Tea.TeaModel {
    public var code: String?

    public var content: String?

    public var direction: String?

    public var message: String?

    public var name: String?

    public var recoveryPlanId: String?

    public var requestId: String?

    public var status: String?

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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.direction != nil {
            map["Direction"] = self.direction!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.recoveryPlanId != nil {
            map["RecoveryPlanId"] = self.recoveryPlanId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.status != nil {
            map["Status"] = self.status!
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
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Direction"] as? String {
            self.direction = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RecoveryPlanId"] as? String {
            self.recoveryPlanId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeRecoveryPlanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeRecoveryPlanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeRecoveryPlanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeRecoveryPlansRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var sitePairId: String?

    public override init() {
        super.init()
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
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class DescribeRecoveryPlansResponseBody : Tea.TeaModel {
    public class RecoveryPlans : Tea.TeaModel {
        public class RecoveryPlan : Tea.TeaModel {
            public var direction: String?

            public var name: String?

            public var recoveryPlanId: String?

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
                if self.direction != nil {
                    map["Direction"] = self.direction!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.recoveryPlanId != nil {
                    map["RecoveryPlanId"] = self.recoveryPlanId!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Direction"] as? String {
                    self.direction = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["RecoveryPlanId"] as? String {
                    self.recoveryPlanId = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
            }
        }
        public var recoveryPlan: [DescribeRecoveryPlansResponseBody.RecoveryPlans.RecoveryPlan]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.recoveryPlan != nil {
                var tmp : [Any] = []
                for k in self.recoveryPlan! {
                    tmp.append(k.toMap())
                }
                map["recoveryPlan"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["recoveryPlan"] as? [Any?] {
                var tmp : [DescribeRecoveryPlansResponseBody.RecoveryPlans.RecoveryPlan] = []
                for v in value {
                    if v != nil {
                        var model = DescribeRecoveryPlansResponseBody.RecoveryPlans.RecoveryPlan()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.recoveryPlan = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var recoveryPlans: DescribeRecoveryPlansResponseBody.RecoveryPlans?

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
        try self.recoveryPlans?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.recoveryPlans != nil {
            map["RecoveryPlans"] = self.recoveryPlans?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RecoveryPlans"] as? [String: Any?] {
            var model = DescribeRecoveryPlansResponseBody.RecoveryPlans()
            model.fromMap(value)
            self.recoveryPlans = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeRecoveryPlansResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeRecoveryPlansResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeRecoveryPlansResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeRecoveryPointsRequest : Tea.TeaModel {
    public var securityToken: String?

    public var serverId: String?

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
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
        if let value = dict["StartTime"] as? Int64 {
            self.startTime = value
        }
    }
}

public class DescribeRecoveryPointsResponseBody : Tea.TeaModel {
    public class RecoveryPoints : Tea.TeaModel {
        public class RecoveryPoint : Tea.TeaModel {
            public var applicationConsistent: Bool?

            public var disableReason: String?

            public var disabled: Bool?

            public var recoveryPointId: String?

            public var recoveryPointTime: Int64?

            public var used: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.applicationConsistent != nil {
                    map["ApplicationConsistent"] = self.applicationConsistent!
                }
                if self.disableReason != nil {
                    map["DisableReason"] = self.disableReason!
                }
                if self.disabled != nil {
                    map["Disabled"] = self.disabled!
                }
                if self.recoveryPointId != nil {
                    map["RecoveryPointId"] = self.recoveryPointId!
                }
                if self.recoveryPointTime != nil {
                    map["RecoveryPointTime"] = self.recoveryPointTime!
                }
                if self.used != nil {
                    map["Used"] = self.used!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ApplicationConsistent"] as? Bool {
                    self.applicationConsistent = value
                }
                if let value = dict["DisableReason"] as? String {
                    self.disableReason = value
                }
                if let value = dict["Disabled"] as? Bool {
                    self.disabled = value
                }
                if let value = dict["RecoveryPointId"] as? String {
                    self.recoveryPointId = value
                }
                if let value = dict["RecoveryPointTime"] as? Int64 {
                    self.recoveryPointTime = value
                }
                if let value = dict["Used"] as? Bool {
                    self.used = value
                }
            }
        }
        public var recoveryPoint: [DescribeRecoveryPointsResponseBody.RecoveryPoints.RecoveryPoint]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.recoveryPoint != nil {
                var tmp : [Any] = []
                for k in self.recoveryPoint! {
                    tmp.append(k.toMap())
                }
                map["recoveryPoint"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["recoveryPoint"] as? [Any?] {
                var tmp : [DescribeRecoveryPointsResponseBody.RecoveryPoints.RecoveryPoint] = []
                for v in value {
                    if v != nil {
                        var model = DescribeRecoveryPointsResponseBody.RecoveryPoints.RecoveryPoint()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.recoveryPoint = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var recoveryPoints: DescribeRecoveryPointsResponseBody.RecoveryPoints?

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
        try self.recoveryPoints?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.recoveryPoints != nil {
            map["RecoveryPoints"] = self.recoveryPoints?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["RecoveryPoints"] as? [String: Any?] {
            var model = DescribeRecoveryPointsResponseBody.RecoveryPoints()
            model.fromMap(value)
            self.recoveryPoints = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeRecoveryPointsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeRecoveryPointsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeRecoveryPointsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeServerRequest : Tea.TeaModel {
    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class DescribeServerResponseBody : Tea.TeaModel {
    public var agentPort: Int32?

    public var agentVersion: String?

    public var alias: String?

    public var code: String?

    public var connectionStatus: String?

    public var consistent: Bool?

    public var cpu: Int32?

    public var crashConsistentPointPolicy: String?

    public var disks: String?

    public var errno: String?

    public var fullSyncCurrentSize: Int64?

    public var fullSyncProgress: Int32?

    public var fullSyncStartTime: Int64?

    public var fullSyncTotalSize: Int64?

    public var hostname: String?

    public var incrementalSyncStartTime: Int64?

    public var ipAddress: String?

    public var latestRecoveryPointTime: String?

    public var memory: Int64?

    public var message: String?

    public var operations: String?

    public var originalInstanceId: String?

    public var osDetail: String?

    public var osType: String?

    public var primarySiteId: String?

    public var recoveredInstanceId: String?

    public var recoveredIpAddress: String?

    public var recoveryCpu: Int32?

    public var recoveryEssdPerformanceLevel: String?

    public var recoveryInstanceName: String?

    public var recoveryInstanceType: String?

    public var recoveryIpAddress: String?

    public var recoveryMemory: Int64?

    public var recoveryNetwork: String?

    public var recoveryPostScriptContent: String?

    public var recoveryPostScriptType: String?

    public var recoveryReserveIp: Bool?

    public var recoveryUseDhcp: Bool?

    public var recoveryUseEssd: Bool?

    public var recoveryUseSsd: Bool?

    public var replicationInfrastructureId: String?

    public var replicationInfrastructureType: String?

    public var replicationNetwork: String?

    public var replicationUseDhcp: Bool?

    public var replicationUseEssd: Bool?

    public var replicationUseOriginalInstance: Bool?

    public var replicationUseSsd: Bool?

    public var requestId: String?

    public var rpo: Int32?

    public var secondarySiteId: String?

    public var serverId: String?

    public var sourceGatewayVersion: String?

    public var status: String?

    public var success: Bool?

    public var targetGatewayVersion: String?

    public var taskId: String?

    public var testFailoverStatus: String?

    public var testRecoveredInstanceId: String?

    public var testRecoveredInstanceName: String?

    public var testRecoveredIpAddress: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentPort != nil {
            map["AgentPort"] = self.agentPort!
        }
        if self.agentVersion != nil {
            map["AgentVersion"] = self.agentVersion!
        }
        if self.alias != nil {
            map["Alias"] = self.alias!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.connectionStatus != nil {
            map["ConnectionStatus"] = self.connectionStatus!
        }
        if self.consistent != nil {
            map["Consistent"] = self.consistent!
        }
        if self.cpu != nil {
            map["Cpu"] = self.cpu!
        }
        if self.crashConsistentPointPolicy != nil {
            map["CrashConsistentPointPolicy"] = self.crashConsistentPointPolicy!
        }
        if self.disks != nil {
            map["Disks"] = self.disks!
        }
        if self.errno != nil {
            map["Errno"] = self.errno!
        }
        if self.fullSyncCurrentSize != nil {
            map["FullSyncCurrentSize"] = self.fullSyncCurrentSize!
        }
        if self.fullSyncProgress != nil {
            map["FullSyncProgress"] = self.fullSyncProgress!
        }
        if self.fullSyncStartTime != nil {
            map["FullSyncStartTime"] = self.fullSyncStartTime!
        }
        if self.fullSyncTotalSize != nil {
            map["FullSyncTotalSize"] = self.fullSyncTotalSize!
        }
        if self.hostname != nil {
            map["Hostname"] = self.hostname!
        }
        if self.incrementalSyncStartTime != nil {
            map["IncrementalSyncStartTime"] = self.incrementalSyncStartTime!
        }
        if self.ipAddress != nil {
            map["IpAddress"] = self.ipAddress!
        }
        if self.latestRecoveryPointTime != nil {
            map["LatestRecoveryPointTime"] = self.latestRecoveryPointTime!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.operations != nil {
            map["Operations"] = self.operations!
        }
        if self.originalInstanceId != nil {
            map["OriginalInstanceId"] = self.originalInstanceId!
        }
        if self.osDetail != nil {
            map["OsDetail"] = self.osDetail!
        }
        if self.osType != nil {
            map["OsType"] = self.osType!
        }
        if self.primarySiteId != nil {
            map["PrimarySiteId"] = self.primarySiteId!
        }
        if self.recoveredInstanceId != nil {
            map["RecoveredInstanceId"] = self.recoveredInstanceId!
        }
        if self.recoveredIpAddress != nil {
            map["RecoveredIpAddress"] = self.recoveredIpAddress!
        }
        if self.recoveryCpu != nil {
            map["RecoveryCpu"] = self.recoveryCpu!
        }
        if self.recoveryEssdPerformanceLevel != nil {
            map["RecoveryEssdPerformanceLevel"] = self.recoveryEssdPerformanceLevel!
        }
        if self.recoveryInstanceName != nil {
            map["RecoveryInstanceName"] = self.recoveryInstanceName!
        }
        if self.recoveryInstanceType != nil {
            map["RecoveryInstanceType"] = self.recoveryInstanceType!
        }
        if self.recoveryIpAddress != nil {
            map["RecoveryIpAddress"] = self.recoveryIpAddress!
        }
        if self.recoveryMemory != nil {
            map["RecoveryMemory"] = self.recoveryMemory!
        }
        if self.recoveryNetwork != nil {
            map["RecoveryNetwork"] = self.recoveryNetwork!
        }
        if self.recoveryPostScriptContent != nil {
            map["RecoveryPostScriptContent"] = self.recoveryPostScriptContent!
        }
        if self.recoveryPostScriptType != nil {
            map["RecoveryPostScriptType"] = self.recoveryPostScriptType!
        }
        if self.recoveryReserveIp != nil {
            map["RecoveryReserveIp"] = self.recoveryReserveIp!
        }
        if self.recoveryUseDhcp != nil {
            map["RecoveryUseDhcp"] = self.recoveryUseDhcp!
        }
        if self.recoveryUseEssd != nil {
            map["RecoveryUseEssd"] = self.recoveryUseEssd!
        }
        if self.recoveryUseSsd != nil {
            map["RecoveryUseSsd"] = self.recoveryUseSsd!
        }
        if self.replicationInfrastructureId != nil {
            map["ReplicationInfrastructureId"] = self.replicationInfrastructureId!
        }
        if self.replicationInfrastructureType != nil {
            map["ReplicationInfrastructureType"] = self.replicationInfrastructureType!
        }
        if self.replicationNetwork != nil {
            map["ReplicationNetwork"] = self.replicationNetwork!
        }
        if self.replicationUseDhcp != nil {
            map["ReplicationUseDhcp"] = self.replicationUseDhcp!
        }
        if self.replicationUseEssd != nil {
            map["ReplicationUseEssd"] = self.replicationUseEssd!
        }
        if self.replicationUseOriginalInstance != nil {
            map["ReplicationUseOriginalInstance"] = self.replicationUseOriginalInstance!
        }
        if self.replicationUseSsd != nil {
            map["ReplicationUseSsd"] = self.replicationUseSsd!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.rpo != nil {
            map["Rpo"] = self.rpo!
        }
        if self.secondarySiteId != nil {
            map["SecondarySiteId"] = self.secondarySiteId!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        if self.sourceGatewayVersion != nil {
            map["SourceGatewayVersion"] = self.sourceGatewayVersion!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.targetGatewayVersion != nil {
            map["TargetGatewayVersion"] = self.targetGatewayVersion!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.testFailoverStatus != nil {
            map["TestFailoverStatus"] = self.testFailoverStatus!
        }
        if self.testRecoveredInstanceId != nil {
            map["TestRecoveredInstanceId"] = self.testRecoveredInstanceId!
        }
        if self.testRecoveredInstanceName != nil {
            map["TestRecoveredInstanceName"] = self.testRecoveredInstanceName!
        }
        if self.testRecoveredIpAddress != nil {
            map["TestRecoveredIpAddress"] = self.testRecoveredIpAddress!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentPort"] as? Int32 {
            self.agentPort = value
        }
        if let value = dict["AgentVersion"] as? String {
            self.agentVersion = value
        }
        if let value = dict["Alias"] as? String {
            self.alias = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["ConnectionStatus"] as? String {
            self.connectionStatus = value
        }
        if let value = dict["Consistent"] as? Bool {
            self.consistent = value
        }
        if let value = dict["Cpu"] as? Int32 {
            self.cpu = value
        }
        if let value = dict["CrashConsistentPointPolicy"] as? String {
            self.crashConsistentPointPolicy = value
        }
        if let value = dict["Disks"] as? String {
            self.disks = value
        }
        if let value = dict["Errno"] as? String {
            self.errno = value
        }
        if let value = dict["FullSyncCurrentSize"] as? Int64 {
            self.fullSyncCurrentSize = value
        }
        if let value = dict["FullSyncProgress"] as? Int32 {
            self.fullSyncProgress = value
        }
        if let value = dict["FullSyncStartTime"] as? Int64 {
            self.fullSyncStartTime = value
        }
        if let value = dict["FullSyncTotalSize"] as? Int64 {
            self.fullSyncTotalSize = value
        }
        if let value = dict["Hostname"] as? String {
            self.hostname = value
        }
        if let value = dict["IncrementalSyncStartTime"] as? Int64 {
            self.incrementalSyncStartTime = value
        }
        if let value = dict["IpAddress"] as? String {
            self.ipAddress = value
        }
        if let value = dict["LatestRecoveryPointTime"] as? String {
            self.latestRecoveryPointTime = value
        }
        if let value = dict["Memory"] as? Int64 {
            self.memory = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Operations"] as? String {
            self.operations = value
        }
        if let value = dict["OriginalInstanceId"] as? String {
            self.originalInstanceId = value
        }
        if let value = dict["OsDetail"] as? String {
            self.osDetail = value
        }
        if let value = dict["OsType"] as? String {
            self.osType = value
        }
        if let value = dict["PrimarySiteId"] as? String {
            self.primarySiteId = value
        }
        if let value = dict["RecoveredInstanceId"] as? String {
            self.recoveredInstanceId = value
        }
        if let value = dict["RecoveredIpAddress"] as? String {
            self.recoveredIpAddress = value
        }
        if let value = dict["RecoveryCpu"] as? Int32 {
            self.recoveryCpu = value
        }
        if let value = dict["RecoveryEssdPerformanceLevel"] as? String {
            self.recoveryEssdPerformanceLevel = value
        }
        if let value = dict["RecoveryInstanceName"] as? String {
            self.recoveryInstanceName = value
        }
        if let value = dict["RecoveryInstanceType"] as? String {
            self.recoveryInstanceType = value
        }
        if let value = dict["RecoveryIpAddress"] as? String {
            self.recoveryIpAddress = value
        }
        if let value = dict["RecoveryMemory"] as? Int64 {
            self.recoveryMemory = value
        }
        if let value = dict["RecoveryNetwork"] as? String {
            self.recoveryNetwork = value
        }
        if let value = dict["RecoveryPostScriptContent"] as? String {
            self.recoveryPostScriptContent = value
        }
        if let value = dict["RecoveryPostScriptType"] as? String {
            self.recoveryPostScriptType = value
        }
        if let value = dict["RecoveryReserveIp"] as? Bool {
            self.recoveryReserveIp = value
        }
        if let value = dict["RecoveryUseDhcp"] as? Bool {
            self.recoveryUseDhcp = value
        }
        if let value = dict["RecoveryUseEssd"] as? Bool {
            self.recoveryUseEssd = value
        }
        if let value = dict["RecoveryUseSsd"] as? Bool {
            self.recoveryUseSsd = value
        }
        if let value = dict["ReplicationInfrastructureId"] as? String {
            self.replicationInfrastructureId = value
        }
        if let value = dict["ReplicationInfrastructureType"] as? String {
            self.replicationInfrastructureType = value
        }
        if let value = dict["ReplicationNetwork"] as? String {
            self.replicationNetwork = value
        }
        if let value = dict["ReplicationUseDhcp"] as? Bool {
            self.replicationUseDhcp = value
        }
        if let value = dict["ReplicationUseEssd"] as? Bool {
            self.replicationUseEssd = value
        }
        if let value = dict["ReplicationUseOriginalInstance"] as? Bool {
            self.replicationUseOriginalInstance = value
        }
        if let value = dict["ReplicationUseSsd"] as? Bool {
            self.replicationUseSsd = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Rpo"] as? Int32 {
            self.rpo = value
        }
        if let value = dict["SecondarySiteId"] as? String {
            self.secondarySiteId = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
        if let value = dict["SourceGatewayVersion"] as? String {
            self.sourceGatewayVersion = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TargetGatewayVersion"] as? String {
            self.targetGatewayVersion = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["TestFailoverStatus"] as? String {
            self.testFailoverStatus = value
        }
        if let value = dict["TestRecoveredInstanceId"] as? String {
            self.testRecoveredInstanceId = value
        }
        if let value = dict["TestRecoveredInstanceName"] as? String {
            self.testRecoveredInstanceName = value
        }
        if let value = dict["TestRecoveredIpAddress"] as? String {
            self.testRecoveredIpAddress = value
        }
    }
}

public class DescribeServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeServerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeServersRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public var serverIds: String?

    public var sitePairId: String?

    public override init() {
        super.init()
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
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverIds != nil {
            map["ServerIds"] = self.serverIds!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerIds"] as? String {
            self.serverIds = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class DescribeServersResponseBody : Tea.TeaModel {
    public class Servers : Tea.TeaModel {
        public class Server : Tea.TeaModel {
            public var agentPort: Int32?

            public var agentVersion: String?

            public var alias: String?

            public var connectionStatus: String?

            public var consistent: Bool?

            public var cpu: Int32?

            public var crashConsistentPointPolicy: String?

            public var disks: String?

            public var errno: String?

            public var fullSyncCurrentSize: Int64?

            public var fullSyncProgress: Int32?

            public var fullSyncStartTime: Int64?

            public var fullSyncTotalSize: Int64?

            public var hostname: String?

            public var incrementalSyncStartTime: Int64?

            public var instanceId: String?

            public var ipAddress: String?

            public var latestRecoveryPointTime: Int64?

            public var memory: Int64?

            public var operations: String?

            public var originalInstanceId: String?

            public var osDetail: String?

            public var osType: String?

            public var primarySiteId: String?

            public var recoveredInstanceId: String?

            public var recoveredInstanceName: String?

            public var recoveredIpAddress: String?

            public var recoveryCpu: Int32?

            public var recoveryEssdPerformanceLevel: String?

            public var recoveryInstanceName: String?

            public var recoveryInstanceType: String?

            public var recoveryIpAddress: String?

            public var recoveryMemory: Int64?

            public var recoveryNetwork: String?

            public var recoveryPostScriptContent: String?

            public var recoveryPostScriptType: String?

            public var recoveryReserveIp: Bool?

            public var recoveryUseDhcp: Bool?

            public var recoveryUseEssd: Bool?

            public var recoveryUseSsd: Bool?

            public var replicationInfrastructureId: String?

            public var replicationInfrastructureType: String?

            public var replicationNetwork: String?

            public var replicationUseDhcp: Bool?

            public var replicationUseEssd: Bool?

            public var replicationUseOriginalInstance: Bool?

            public var replicationUseSsd: Bool?

            public var rpo: Int32?

            public var secondarySiteId: String?

            public var serverId: String?

            public var sourceGatewayVersion: String?

            public var status: String?

            public var targetGatewayVersion: String?

            public var taskId: String?

            public var testFailoverStatus: String?

            public var testRecoveredInstanceId: String?

            public var testRecoveredInstanceName: String?

            public var testRecoveredIpAddress: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentPort != nil {
                    map["AgentPort"] = self.agentPort!
                }
                if self.agentVersion != nil {
                    map["AgentVersion"] = self.agentVersion!
                }
                if self.alias != nil {
                    map["Alias"] = self.alias!
                }
                if self.connectionStatus != nil {
                    map["ConnectionStatus"] = self.connectionStatus!
                }
                if self.consistent != nil {
                    map["Consistent"] = self.consistent!
                }
                if self.cpu != nil {
                    map["Cpu"] = self.cpu!
                }
                if self.crashConsistentPointPolicy != nil {
                    map["CrashConsistentPointPolicy"] = self.crashConsistentPointPolicy!
                }
                if self.disks != nil {
                    map["Disks"] = self.disks!
                }
                if self.errno != nil {
                    map["Errno"] = self.errno!
                }
                if self.fullSyncCurrentSize != nil {
                    map["FullSyncCurrentSize"] = self.fullSyncCurrentSize!
                }
                if self.fullSyncProgress != nil {
                    map["FullSyncProgress"] = self.fullSyncProgress!
                }
                if self.fullSyncStartTime != nil {
                    map["FullSyncStartTime"] = self.fullSyncStartTime!
                }
                if self.fullSyncTotalSize != nil {
                    map["FullSyncTotalSize"] = self.fullSyncTotalSize!
                }
                if self.hostname != nil {
                    map["Hostname"] = self.hostname!
                }
                if self.incrementalSyncStartTime != nil {
                    map["IncrementalSyncStartTime"] = self.incrementalSyncStartTime!
                }
                if self.instanceId != nil {
                    map["InstanceId"] = self.instanceId!
                }
                if self.ipAddress != nil {
                    map["IpAddress"] = self.ipAddress!
                }
                if self.latestRecoveryPointTime != nil {
                    map["LatestRecoveryPointTime"] = self.latestRecoveryPointTime!
                }
                if self.memory != nil {
                    map["Memory"] = self.memory!
                }
                if self.operations != nil {
                    map["Operations"] = self.operations!
                }
                if self.originalInstanceId != nil {
                    map["OriginalInstanceId"] = self.originalInstanceId!
                }
                if self.osDetail != nil {
                    map["OsDetail"] = self.osDetail!
                }
                if self.osType != nil {
                    map["OsType"] = self.osType!
                }
                if self.primarySiteId != nil {
                    map["PrimarySiteId"] = self.primarySiteId!
                }
                if self.recoveredInstanceId != nil {
                    map["RecoveredInstanceId"] = self.recoveredInstanceId!
                }
                if self.recoveredInstanceName != nil {
                    map["RecoveredInstanceName"] = self.recoveredInstanceName!
                }
                if self.recoveredIpAddress != nil {
                    map["RecoveredIpAddress"] = self.recoveredIpAddress!
                }
                if self.recoveryCpu != nil {
                    map["RecoveryCpu"] = self.recoveryCpu!
                }
                if self.recoveryEssdPerformanceLevel != nil {
                    map["RecoveryEssdPerformanceLevel"] = self.recoveryEssdPerformanceLevel!
                }
                if self.recoveryInstanceName != nil {
                    map["RecoveryInstanceName"] = self.recoveryInstanceName!
                }
                if self.recoveryInstanceType != nil {
                    map["RecoveryInstanceType"] = self.recoveryInstanceType!
                }
                if self.recoveryIpAddress != nil {
                    map["RecoveryIpAddress"] = self.recoveryIpAddress!
                }
                if self.recoveryMemory != nil {
                    map["RecoveryMemory"] = self.recoveryMemory!
                }
                if self.recoveryNetwork != nil {
                    map["RecoveryNetwork"] = self.recoveryNetwork!
                }
                if self.recoveryPostScriptContent != nil {
                    map["RecoveryPostScriptContent"] = self.recoveryPostScriptContent!
                }
                if self.recoveryPostScriptType != nil {
                    map["RecoveryPostScriptType"] = self.recoveryPostScriptType!
                }
                if self.recoveryReserveIp != nil {
                    map["RecoveryReserveIp"] = self.recoveryReserveIp!
                }
                if self.recoveryUseDhcp != nil {
                    map["RecoveryUseDhcp"] = self.recoveryUseDhcp!
                }
                if self.recoveryUseEssd != nil {
                    map["RecoveryUseEssd"] = self.recoveryUseEssd!
                }
                if self.recoveryUseSsd != nil {
                    map["RecoveryUseSsd"] = self.recoveryUseSsd!
                }
                if self.replicationInfrastructureId != nil {
                    map["ReplicationInfrastructureId"] = self.replicationInfrastructureId!
                }
                if self.replicationInfrastructureType != nil {
                    map["ReplicationInfrastructureType"] = self.replicationInfrastructureType!
                }
                if self.replicationNetwork != nil {
                    map["ReplicationNetwork"] = self.replicationNetwork!
                }
                if self.replicationUseDhcp != nil {
                    map["ReplicationUseDhcp"] = self.replicationUseDhcp!
                }
                if self.replicationUseEssd != nil {
                    map["ReplicationUseEssd"] = self.replicationUseEssd!
                }
                if self.replicationUseOriginalInstance != nil {
                    map["ReplicationUseOriginalInstance"] = self.replicationUseOriginalInstance!
                }
                if self.replicationUseSsd != nil {
                    map["ReplicationUseSsd"] = self.replicationUseSsd!
                }
                if self.rpo != nil {
                    map["Rpo"] = self.rpo!
                }
                if self.secondarySiteId != nil {
                    map["SecondarySiteId"] = self.secondarySiteId!
                }
                if self.serverId != nil {
                    map["ServerId"] = self.serverId!
                }
                if self.sourceGatewayVersion != nil {
                    map["SourceGatewayVersion"] = self.sourceGatewayVersion!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.targetGatewayVersion != nil {
                    map["TargetGatewayVersion"] = self.targetGatewayVersion!
                }
                if self.taskId != nil {
                    map["TaskId"] = self.taskId!
                }
                if self.testFailoverStatus != nil {
                    map["TestFailoverStatus"] = self.testFailoverStatus!
                }
                if self.testRecoveredInstanceId != nil {
                    map["TestRecoveredInstanceId"] = self.testRecoveredInstanceId!
                }
                if self.testRecoveredInstanceName != nil {
                    map["TestRecoveredInstanceName"] = self.testRecoveredInstanceName!
                }
                if self.testRecoveredIpAddress != nil {
                    map["TestRecoveredIpAddress"] = self.testRecoveredIpAddress!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AgentPort"] as? Int32 {
                    self.agentPort = value
                }
                if let value = dict["AgentVersion"] as? String {
                    self.agentVersion = value
                }
                if let value = dict["Alias"] as? String {
                    self.alias = value
                }
                if let value = dict["ConnectionStatus"] as? String {
                    self.connectionStatus = value
                }
                if let value = dict["Consistent"] as? Bool {
                    self.consistent = value
                }
                if let value = dict["Cpu"] as? Int32 {
                    self.cpu = value
                }
                if let value = dict["CrashConsistentPointPolicy"] as? String {
                    self.crashConsistentPointPolicy = value
                }
                if let value = dict["Disks"] as? String {
                    self.disks = value
                }
                if let value = dict["Errno"] as? String {
                    self.errno = value
                }
                if let value = dict["FullSyncCurrentSize"] as? Int64 {
                    self.fullSyncCurrentSize = value
                }
                if let value = dict["FullSyncProgress"] as? Int32 {
                    self.fullSyncProgress = value
                }
                if let value = dict["FullSyncStartTime"] as? Int64 {
                    self.fullSyncStartTime = value
                }
                if let value = dict["FullSyncTotalSize"] as? Int64 {
                    self.fullSyncTotalSize = value
                }
                if let value = dict["Hostname"] as? String {
                    self.hostname = value
                }
                if let value = dict["IncrementalSyncStartTime"] as? Int64 {
                    self.incrementalSyncStartTime = value
                }
                if let value = dict["InstanceId"] as? String {
                    self.instanceId = value
                }
                if let value = dict["IpAddress"] as? String {
                    self.ipAddress = value
                }
                if let value = dict["LatestRecoveryPointTime"] as? Int64 {
                    self.latestRecoveryPointTime = value
                }
                if let value = dict["Memory"] as? Int64 {
                    self.memory = value
                }
                if let value = dict["Operations"] as? String {
                    self.operations = value
                }
                if let value = dict["OriginalInstanceId"] as? String {
                    self.originalInstanceId = value
                }
                if let value = dict["OsDetail"] as? String {
                    self.osDetail = value
                }
                if let value = dict["OsType"] as? String {
                    self.osType = value
                }
                if let value = dict["PrimarySiteId"] as? String {
                    self.primarySiteId = value
                }
                if let value = dict["RecoveredInstanceId"] as? String {
                    self.recoveredInstanceId = value
                }
                if let value = dict["RecoveredInstanceName"] as? String {
                    self.recoveredInstanceName = value
                }
                if let value = dict["RecoveredIpAddress"] as? String {
                    self.recoveredIpAddress = value
                }
                if let value = dict["RecoveryCpu"] as? Int32 {
                    self.recoveryCpu = value
                }
                if let value = dict["RecoveryEssdPerformanceLevel"] as? String {
                    self.recoveryEssdPerformanceLevel = value
                }
                if let value = dict["RecoveryInstanceName"] as? String {
                    self.recoveryInstanceName = value
                }
                if let value = dict["RecoveryInstanceType"] as? String {
                    self.recoveryInstanceType = value
                }
                if let value = dict["RecoveryIpAddress"] as? String {
                    self.recoveryIpAddress = value
                }
                if let value = dict["RecoveryMemory"] as? Int64 {
                    self.recoveryMemory = value
                }
                if let value = dict["RecoveryNetwork"] as? String {
                    self.recoveryNetwork = value
                }
                if let value = dict["RecoveryPostScriptContent"] as? String {
                    self.recoveryPostScriptContent = value
                }
                if let value = dict["RecoveryPostScriptType"] as? String {
                    self.recoveryPostScriptType = value
                }
                if let value = dict["RecoveryReserveIp"] as? Bool {
                    self.recoveryReserveIp = value
                }
                if let value = dict["RecoveryUseDhcp"] as? Bool {
                    self.recoveryUseDhcp = value
                }
                if let value = dict["RecoveryUseEssd"] as? Bool {
                    self.recoveryUseEssd = value
                }
                if let value = dict["RecoveryUseSsd"] as? Bool {
                    self.recoveryUseSsd = value
                }
                if let value = dict["ReplicationInfrastructureId"] as? String {
                    self.replicationInfrastructureId = value
                }
                if let value = dict["ReplicationInfrastructureType"] as? String {
                    self.replicationInfrastructureType = value
                }
                if let value = dict["ReplicationNetwork"] as? String {
                    self.replicationNetwork = value
                }
                if let value = dict["ReplicationUseDhcp"] as? Bool {
                    self.replicationUseDhcp = value
                }
                if let value = dict["ReplicationUseEssd"] as? Bool {
                    self.replicationUseEssd = value
                }
                if let value = dict["ReplicationUseOriginalInstance"] as? Bool {
                    self.replicationUseOriginalInstance = value
                }
                if let value = dict["ReplicationUseSsd"] as? Bool {
                    self.replicationUseSsd = value
                }
                if let value = dict["Rpo"] as? Int32 {
                    self.rpo = value
                }
                if let value = dict["SecondarySiteId"] as? String {
                    self.secondarySiteId = value
                }
                if let value = dict["ServerId"] as? String {
                    self.serverId = value
                }
                if let value = dict["SourceGatewayVersion"] as? String {
                    self.sourceGatewayVersion = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["TargetGatewayVersion"] as? String {
                    self.targetGatewayVersion = value
                }
                if let value = dict["TaskId"] as? String {
                    self.taskId = value
                }
                if let value = dict["TestFailoverStatus"] as? String {
                    self.testFailoverStatus = value
                }
                if let value = dict["TestRecoveredInstanceId"] as? String {
                    self.testRecoveredInstanceId = value
                }
                if let value = dict["TestRecoveredInstanceName"] as? String {
                    self.testRecoveredInstanceName = value
                }
                if let value = dict["TestRecoveredIpAddress"] as? String {
                    self.testRecoveredIpAddress = value
                }
            }
        }
        public var server: [DescribeServersResponseBody.Servers.Server]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.server != nil {
                var tmp : [Any] = []
                for k in self.server! {
                    tmp.append(k.toMap())
                }
                map["server"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["server"] as? [Any?] {
                var tmp : [DescribeServersResponseBody.Servers.Server] = []
                for v in value {
                    if v != nil {
                        var model = DescribeServersResponseBody.Servers.Server()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.server = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var servers: DescribeServersResponseBody.Servers?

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
        try self.servers?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.servers != nil {
            map["Servers"] = self.servers?.toMap()
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Servers"] as? [String: Any?] {
            var model = DescribeServersResponseBody.Servers()
            model.fromMap(value)
            self.servers = model
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeServersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeServersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeServersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSiteRequest : Tea.TeaModel {
    public var siteId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.siteId != nil {
            map["SiteId"] = self.siteId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SiteId"] as? String {
            self.siteId = value
        }
    }
}

public class DescribeSiteResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var name: String?

    public var regionId: String?

    public var requestId: String?

    public var siteId: String?

    public var success: Bool?

    public var type: String?

    public var userSecurityGroupId: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.siteId != nil {
            map["SiteId"] = self.siteId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.userSecurityGroupId != nil {
            map["UserSecurityGroupId"] = self.userSecurityGroupId!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SiteId"] as? String {
            self.siteId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["UserSecurityGroupId"] as? String {
            self.userSecurityGroupId = value
        }
        if let value = dict["VpcId"] as? String {
            self.vpcId = value
        }
        if let value = dict["ZoneId"] as? String {
            self.zoneId = value
        }
    }
}

public class DescribeSiteResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSiteResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSiteResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSitePairRequest : Tea.TeaModel {
    public var securityToken: String?

    public var sitePairId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class DescribeSitePairResponseBody : Tea.TeaModel {
    public var code: String?

    public var createdTime: Int64?

    public var message: String?

    public var primarySiteId: String?

    public var primarySiteName: String?

    public var requestId: String?

    public var secondarySiteId: String?

    public var secondarySiteName: String?

    public var sitePairId: String?

    public var sitePairType: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.createdTime != nil {
            map["CreatedTime"] = self.createdTime!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.primarySiteId != nil {
            map["PrimarySiteId"] = self.primarySiteId!
        }
        if self.primarySiteName != nil {
            map["PrimarySiteName"] = self.primarySiteName!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.secondarySiteId != nil {
            map["SecondarySiteId"] = self.secondarySiteId!
        }
        if self.secondarySiteName != nil {
            map["SecondarySiteName"] = self.secondarySiteName!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.sitePairType != nil {
            map["SitePairType"] = self.sitePairType!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.version != nil {
            map["Version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["CreatedTime"] as? Int64 {
            self.createdTime = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PrimarySiteId"] as? String {
            self.primarySiteId = value
        }
        if let value = dict["PrimarySiteName"] as? String {
            self.primarySiteName = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SecondarySiteId"] as? String {
            self.secondarySiteId = value
        }
        if let value = dict["SecondarySiteName"] as? String {
            self.secondarySiteName = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SitePairType"] as? String {
            self.sitePairType = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["Version"] as? String {
            self.version = value
        }
    }
}

public class DescribeSitePairResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSitePairResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSitePairResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSitePairSecurityGroupMappingsRequest : Tea.TeaModel {
    public var securityGroupMappingId: String?

    public var sitePairId: String?

    public var siteScopeType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityGroupMappingId != nil {
            map["SecurityGroupMappingId"] = self.securityGroupMappingId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityGroupMappingId"] as? String {
            self.securityGroupMappingId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
    }
}

public class DescribeSitePairSecurityGroupMappingsResponseBody : Tea.TeaModel {
    public class SecurityGroupMappings : Tea.TeaModel {
        public class SecurityGroupMapping : Tea.TeaModel {
            public var autoSyncRule: Bool?

            public var createTime: String?

            public var errorCode: String?

            public var errorParams: String?

            public var primaryInfrastructureId: String?

            public var primarySecurityGroupDetail: String?

            public var primarySecurityGroupId: String?

            public var primarySecurityGroupName: String?

            public var secondaryInfrastructureId: String?

            public var secondarySecurityGroupDetail: String?

            public var secondarySecurityGroupId: String?

            public var secondarySecurityGroupName: String?

            public var securityGroupMappingId: String?

            public var sitePairId: String?

            public var siteScopeType: String?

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
                if self.autoSyncRule != nil {
                    map["AutoSyncRule"] = self.autoSyncRule!
                }
                if self.createTime != nil {
                    map["CreateTime"] = self.createTime!
                }
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorParams != nil {
                    map["ErrorParams"] = self.errorParams!
                }
                if self.primaryInfrastructureId != nil {
                    map["PrimaryInfrastructureId"] = self.primaryInfrastructureId!
                }
                if self.primarySecurityGroupDetail != nil {
                    map["PrimarySecurityGroupDetail"] = self.primarySecurityGroupDetail!
                }
                if self.primarySecurityGroupId != nil {
                    map["PrimarySecurityGroupId"] = self.primarySecurityGroupId!
                }
                if self.primarySecurityGroupName != nil {
                    map["PrimarySecurityGroupName"] = self.primarySecurityGroupName!
                }
                if self.secondaryInfrastructureId != nil {
                    map["SecondaryInfrastructureId"] = self.secondaryInfrastructureId!
                }
                if self.secondarySecurityGroupDetail != nil {
                    map["SecondarySecurityGroupDetail"] = self.secondarySecurityGroupDetail!
                }
                if self.secondarySecurityGroupId != nil {
                    map["SecondarySecurityGroupId"] = self.secondarySecurityGroupId!
                }
                if self.secondarySecurityGroupName != nil {
                    map["SecondarySecurityGroupName"] = self.secondarySecurityGroupName!
                }
                if self.securityGroupMappingId != nil {
                    map["SecurityGroupMappingId"] = self.securityGroupMappingId!
                }
                if self.sitePairId != nil {
                    map["SitePairId"] = self.sitePairId!
                }
                if self.siteScopeType != nil {
                    map["SiteScopeType"] = self.siteScopeType!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AutoSyncRule"] as? Bool {
                    self.autoSyncRule = value
                }
                if let value = dict["CreateTime"] as? String {
                    self.createTime = value
                }
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorParams"] as? String {
                    self.errorParams = value
                }
                if let value = dict["PrimaryInfrastructureId"] as? String {
                    self.primaryInfrastructureId = value
                }
                if let value = dict["PrimarySecurityGroupDetail"] as? String {
                    self.primarySecurityGroupDetail = value
                }
                if let value = dict["PrimarySecurityGroupId"] as? String {
                    self.primarySecurityGroupId = value
                }
                if let value = dict["PrimarySecurityGroupName"] as? String {
                    self.primarySecurityGroupName = value
                }
                if let value = dict["SecondaryInfrastructureId"] as? String {
                    self.secondaryInfrastructureId = value
                }
                if let value = dict["SecondarySecurityGroupDetail"] as? String {
                    self.secondarySecurityGroupDetail = value
                }
                if let value = dict["SecondarySecurityGroupId"] as? String {
                    self.secondarySecurityGroupId = value
                }
                if let value = dict["SecondarySecurityGroupName"] as? String {
                    self.secondarySecurityGroupName = value
                }
                if let value = dict["SecurityGroupMappingId"] as? String {
                    self.securityGroupMappingId = value
                }
                if let value = dict["SitePairId"] as? String {
                    self.sitePairId = value
                }
                if let value = dict["SiteScopeType"] as? String {
                    self.siteScopeType = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
            }
        }
        public var securityGroupMapping: [DescribeSitePairSecurityGroupMappingsResponseBody.SecurityGroupMappings.SecurityGroupMapping]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.securityGroupMapping != nil {
                var tmp : [Any] = []
                for k in self.securityGroupMapping! {
                    tmp.append(k.toMap())
                }
                map["SecurityGroupMapping"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["SecurityGroupMapping"] as? [Any?] {
                var tmp : [DescribeSitePairSecurityGroupMappingsResponseBody.SecurityGroupMappings.SecurityGroupMapping] = []
                for v in value {
                    if v != nil {
                        var model = DescribeSitePairSecurityGroupMappingsResponseBody.SecurityGroupMappings.SecurityGroupMapping()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.securityGroupMapping = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var securityGroupMappings: DescribeSitePairSecurityGroupMappingsResponseBody.SecurityGroupMappings?

    public var success: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.securityGroupMappings?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.securityGroupMappings != nil {
            map["SecurityGroupMappings"] = self.securityGroupMappings?.toMap()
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SecurityGroupMappings"] as? [String: Any?] {
            var model = DescribeSitePairSecurityGroupMappingsResponseBody.SecurityGroupMappings()
            model.fromMap(value)
            self.securityGroupMappings = model
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeSitePairSecurityGroupMappingsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSitePairSecurityGroupMappingsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSitePairSecurityGroupMappingsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSitePairStatisticsRequest : Tea.TeaModel {
    public var securityToken: String?

    public var sitePairId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class DescribeSitePairStatisticsResponseBody : Tea.TeaModel {
    public class PrimarySiteGatewayInfo : Tea.TeaModel {
        public var gatewayId: String?

        public var heartbeatedTime: Int64?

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
            if self.gatewayId != nil {
                map["GatewayId"] = self.gatewayId!
            }
            if self.heartbeatedTime != nil {
                map["HeartbeatedTime"] = self.heartbeatedTime!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.version != nil {
                map["Version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["GatewayId"] as? String {
                self.gatewayId = value
            }
            if let value = dict["HeartbeatedTime"] as? Int64 {
                self.heartbeatedTime = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Version"] as? String {
                self.version = value
            }
        }
    }
    public class PrimarySiteServers : Tea.TeaModel {
        public class Server : Tea.TeaModel {
            public var agentVersion: String?

            public var connectionStatus: String?

            public var ipAddress: String?

            public var serverId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentVersion != nil {
                    map["AgentVersion"] = self.agentVersion!
                }
                if self.connectionStatus != nil {
                    map["ConnectionStatus"] = self.connectionStatus!
                }
                if self.ipAddress != nil {
                    map["IpAddress"] = self.ipAddress!
                }
                if self.serverId != nil {
                    map["ServerId"] = self.serverId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AgentVersion"] as? String {
                    self.agentVersion = value
                }
                if let value = dict["ConnectionStatus"] as? String {
                    self.connectionStatus = value
                }
                if let value = dict["IpAddress"] as? String {
                    self.ipAddress = value
                }
                if let value = dict["ServerId"] as? String {
                    self.serverId = value
                }
            }
        }
        public var server: [DescribeSitePairStatisticsResponseBody.PrimarySiteServers.Server]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.server != nil {
                var tmp : [Any] = []
                for k in self.server! {
                    tmp.append(k.toMap())
                }
                map["server"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["server"] as? [Any?] {
                var tmp : [DescribeSitePairStatisticsResponseBody.PrimarySiteServers.Server] = []
                for v in value {
                    if v != nil {
                        var model = DescribeSitePairStatisticsResponseBody.PrimarySiteServers.Server()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.server = tmp
            }
        }
    }
    public class SecondarySiteGatewayInfo : Tea.TeaModel {
        public var gatewayId: String?

        public var heartbeatedTime: Int64?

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
            if self.gatewayId != nil {
                map["GatewayId"] = self.gatewayId!
            }
            if self.heartbeatedTime != nil {
                map["HeartbeatedTime"] = self.heartbeatedTime!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.version != nil {
                map["Version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["GatewayId"] as? String {
                self.gatewayId = value
            }
            if let value = dict["HeartbeatedTime"] as? Int64 {
                self.heartbeatedTime = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Version"] as? String {
                self.version = value
            }
        }
    }
    public class SecondarySiteServers : Tea.TeaModel {
        public class Server : Tea.TeaModel {
            public var agentVersion: String?

            public var connectionStatus: String?

            public var ipAddress: String?

            public var serverId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentVersion != nil {
                    map["AgentVersion"] = self.agentVersion!
                }
                if self.connectionStatus != nil {
                    map["ConnectionStatus"] = self.connectionStatus!
                }
                if self.ipAddress != nil {
                    map["IpAddress"] = self.ipAddress!
                }
                if self.serverId != nil {
                    map["ServerId"] = self.serverId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AgentVersion"] as? String {
                    self.agentVersion = value
                }
                if let value = dict["ConnectionStatus"] as? String {
                    self.connectionStatus = value
                }
                if let value = dict["IpAddress"] as? String {
                    self.ipAddress = value
                }
                if let value = dict["ServerId"] as? String {
                    self.serverId = value
                }
            }
        }
        public var server: [DescribeSitePairStatisticsResponseBody.SecondarySiteServers.Server]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.server != nil {
                var tmp : [Any] = []
                for k in self.server! {
                    tmp.append(k.toMap())
                }
                map["server"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["server"] as? [Any?] {
                var tmp : [DescribeSitePairStatisticsResponseBody.SecondarySiteServers.Server] = []
                for v in value {
                    if v != nil {
                        var model = DescribeSitePairStatisticsResponseBody.SecondarySiteServers.Server()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.server = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var primarySiteGatewayInfo: DescribeSitePairStatisticsResponseBody.PrimarySiteGatewayInfo?

    public var primarySiteServers: DescribeSitePairStatisticsResponseBody.PrimarySiteServers?

    public var requestId: String?

    public var secondarySiteGatewayInfo: DescribeSitePairStatisticsResponseBody.SecondarySiteGatewayInfo?

    public var secondarySiteServers: DescribeSitePairStatisticsResponseBody.SecondarySiteServers?

    public var success: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.primarySiteGatewayInfo?.validate()
        try self.primarySiteServers?.validate()
        try self.secondarySiteGatewayInfo?.validate()
        try self.secondarySiteServers?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.primarySiteGatewayInfo != nil {
            map["PrimarySiteGatewayInfo"] = self.primarySiteGatewayInfo?.toMap()
        }
        if self.primarySiteServers != nil {
            map["PrimarySiteServers"] = self.primarySiteServers?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.secondarySiteGatewayInfo != nil {
            map["SecondarySiteGatewayInfo"] = self.secondarySiteGatewayInfo?.toMap()
        }
        if self.secondarySiteServers != nil {
            map["SecondarySiteServers"] = self.secondarySiteServers?.toMap()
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
        if let value = dict["PrimarySiteGatewayInfo"] as? [String: Any?] {
            var model = DescribeSitePairStatisticsResponseBody.PrimarySiteGatewayInfo()
            model.fromMap(value)
            self.primarySiteGatewayInfo = model
        }
        if let value = dict["PrimarySiteServers"] as? [String: Any?] {
            var model = DescribeSitePairStatisticsResponseBody.PrimarySiteServers()
            model.fromMap(value)
            self.primarySiteServers = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SecondarySiteGatewayInfo"] as? [String: Any?] {
            var model = DescribeSitePairStatisticsResponseBody.SecondarySiteGatewayInfo()
            model.fromMap(value)
            self.secondarySiteGatewayInfo = model
        }
        if let value = dict["SecondarySiteServers"] as? [String: Any?] {
            var model = DescribeSitePairStatisticsResponseBody.SecondarySiteServers()
            model.fromMap(value)
            self.secondarySiteServers = model
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeSitePairStatisticsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSitePairStatisticsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSitePairStatisticsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSitePairsRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var sitePairType: String?

    public override init() {
        super.init()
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
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.sitePairType != nil {
            map["SitePairType"] = self.sitePairType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SitePairType"] as? String {
            self.sitePairType = value
        }
    }
}

public class DescribeSitePairsResponseBody : Tea.TeaModel {
    public class SitePairs : Tea.TeaModel {
        public class SitePair : Tea.TeaModel {
            public class ReplicationStatistics : Tea.TeaModel {
                public var critical: Int64?

                public var healthy: Int64?

                public var notApplicable: Int64?

                public var warning: Int64?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.critical != nil {
                        map["Critical"] = self.critical!
                    }
                    if self.healthy != nil {
                        map["Healthy"] = self.healthy!
                    }
                    if self.notApplicable != nil {
                        map["NotApplicable"] = self.notApplicable!
                    }
                    if self.warning != nil {
                        map["Warning"] = self.warning!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Critical"] as? Int64 {
                        self.critical = value
                    }
                    if let value = dict["Healthy"] as? Int64 {
                        self.healthy = value
                    }
                    if let value = dict["NotApplicable"] as? Int64 {
                        self.notApplicable = value
                    }
                    if let value = dict["Warning"] as? Int64 {
                        self.warning = value
                    }
                }
            }
            public var cloudSiteName: String?

            public var createdTime: Int64?

            public var localSiteName: String?

            public var primarySiteId: String?

            public var primarySiteName: String?

            public var replicationStatistics: DescribeSitePairsResponseBody.SitePairs.SitePair.ReplicationStatistics?

            public var secondarySiteId: String?

            public var secondarySiteName: String?

            public var serverCount: Int32?

            public var sitePairId: String?

            public var sitePairType: String?

            public var version: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.replicationStatistics?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.cloudSiteName != nil {
                    map["CloudSiteName"] = self.cloudSiteName!
                }
                if self.createdTime != nil {
                    map["CreatedTime"] = self.createdTime!
                }
                if self.localSiteName != nil {
                    map["LocalSiteName"] = self.localSiteName!
                }
                if self.primarySiteId != nil {
                    map["PrimarySiteId"] = self.primarySiteId!
                }
                if self.primarySiteName != nil {
                    map["PrimarySiteName"] = self.primarySiteName!
                }
                if self.replicationStatistics != nil {
                    map["ReplicationStatistics"] = self.replicationStatistics?.toMap()
                }
                if self.secondarySiteId != nil {
                    map["SecondarySiteId"] = self.secondarySiteId!
                }
                if self.secondarySiteName != nil {
                    map["SecondarySiteName"] = self.secondarySiteName!
                }
                if self.serverCount != nil {
                    map["ServerCount"] = self.serverCount!
                }
                if self.sitePairId != nil {
                    map["SitePairId"] = self.sitePairId!
                }
                if self.sitePairType != nil {
                    map["SitePairType"] = self.sitePairType!
                }
                if self.version != nil {
                    map["Version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CloudSiteName"] as? String {
                    self.cloudSiteName = value
                }
                if let value = dict["CreatedTime"] as? Int64 {
                    self.createdTime = value
                }
                if let value = dict["LocalSiteName"] as? String {
                    self.localSiteName = value
                }
                if let value = dict["PrimarySiteId"] as? String {
                    self.primarySiteId = value
                }
                if let value = dict["PrimarySiteName"] as? String {
                    self.primarySiteName = value
                }
                if let value = dict["ReplicationStatistics"] as? [String: Any?] {
                    var model = DescribeSitePairsResponseBody.SitePairs.SitePair.ReplicationStatistics()
                    model.fromMap(value)
                    self.replicationStatistics = model
                }
                if let value = dict["SecondarySiteId"] as? String {
                    self.secondarySiteId = value
                }
                if let value = dict["SecondarySiteName"] as? String {
                    self.secondarySiteName = value
                }
                if let value = dict["ServerCount"] as? Int32 {
                    self.serverCount = value
                }
                if let value = dict["SitePairId"] as? String {
                    self.sitePairId = value
                }
                if let value = dict["SitePairType"] as? String {
                    self.sitePairType = value
                }
                if let value = dict["Version"] as? String {
                    self.version = value
                }
            }
        }
        public var sitePair: [DescribeSitePairsResponseBody.SitePairs.SitePair]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.sitePair != nil {
                var tmp : [Any] = []
                for k in self.sitePair! {
                    tmp.append(k.toMap())
                }
                map["sitePair"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["sitePair"] as? [Any?] {
                var tmp : [DescribeSitePairsResponseBody.SitePairs.SitePair] = []
                for v in value {
                    if v != nil {
                        var model = DescribeSitePairsResponseBody.SitePairs.SitePair()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.sitePair = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var sitePairs: DescribeSitePairsResponseBody.SitePairs?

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
        try self.sitePairs?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.sitePairs != nil {
            map["SitePairs"] = self.sitePairs?.toMap()
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SitePairs"] as? [String: Any?] {
            var model = DescribeSitePairsResponseBody.SitePairs()
            model.fromMap(value)
            self.sitePairs = model
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeSitePairsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSitePairsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSitePairsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSummaryRequest : Tea.TeaModel {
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
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeSummaryResponseBody : Tea.TeaModel {
    public class ReplicationDetails : Tea.TeaModel {
        public class CriticalServers : Tea.TeaModel {
            public class CriticalServer : Tea.TeaModel {
                public var connectionStatus: String?

                public var instanceId: String?

                public var rpo: Int64?

                public var serverId: String?

                public var sitePairId: String?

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
                    if self.connectionStatus != nil {
                        map["ConnectionStatus"] = self.connectionStatus!
                    }
                    if self.instanceId != nil {
                        map["InstanceId"] = self.instanceId!
                    }
                    if self.rpo != nil {
                        map["Rpo"] = self.rpo!
                    }
                    if self.serverId != nil {
                        map["ServerId"] = self.serverId!
                    }
                    if self.sitePairId != nil {
                        map["SitePairId"] = self.sitePairId!
                    }
                    if self.status != nil {
                        map["Status"] = self.status!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ConnectionStatus"] as? String {
                        self.connectionStatus = value
                    }
                    if let value = dict["InstanceId"] as? String {
                        self.instanceId = value
                    }
                    if let value = dict["Rpo"] as? Int64 {
                        self.rpo = value
                    }
                    if let value = dict["ServerId"] as? String {
                        self.serverId = value
                    }
                    if let value = dict["SitePairId"] as? String {
                        self.sitePairId = value
                    }
                    if let value = dict["Status"] as? String {
                        self.status = value
                    }
                }
            }
            public var criticalServer: [DescribeSummaryResponseBody.ReplicationDetails.CriticalServers.CriticalServer]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.criticalServer != nil {
                    var tmp : [Any] = []
                    for k in self.criticalServer! {
                        tmp.append(k.toMap())
                    }
                    map["criticalServer"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["criticalServer"] as? [Any?] {
                    var tmp : [DescribeSummaryResponseBody.ReplicationDetails.CriticalServers.CriticalServer] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeSummaryResponseBody.ReplicationDetails.CriticalServers.CriticalServer()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.criticalServer = tmp
                }
            }
        }
        public class NotApplicableServers : Tea.TeaModel {
            public class NotApplicableServer : Tea.TeaModel {
                public var connectionStatus: String?

                public var instanceId: String?

                public var rpo: Int64?

                public var serverId: String?

                public var sitePairId: String?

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
                    if self.connectionStatus != nil {
                        map["ConnectionStatus"] = self.connectionStatus!
                    }
                    if self.instanceId != nil {
                        map["InstanceId"] = self.instanceId!
                    }
                    if self.rpo != nil {
                        map["Rpo"] = self.rpo!
                    }
                    if self.serverId != nil {
                        map["ServerId"] = self.serverId!
                    }
                    if self.sitePairId != nil {
                        map["SitePairId"] = self.sitePairId!
                    }
                    if self.status != nil {
                        map["Status"] = self.status!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ConnectionStatus"] as? String {
                        self.connectionStatus = value
                    }
                    if let value = dict["InstanceId"] as? String {
                        self.instanceId = value
                    }
                    if let value = dict["Rpo"] as? Int64 {
                        self.rpo = value
                    }
                    if let value = dict["ServerId"] as? String {
                        self.serverId = value
                    }
                    if let value = dict["SitePairId"] as? String {
                        self.sitePairId = value
                    }
                    if let value = dict["Status"] as? String {
                        self.status = value
                    }
                }
            }
            public var notApplicableServer: [DescribeSummaryResponseBody.ReplicationDetails.NotApplicableServers.NotApplicableServer]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.notApplicableServer != nil {
                    var tmp : [Any] = []
                    for k in self.notApplicableServer! {
                        tmp.append(k.toMap())
                    }
                    map["notApplicableServer"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["notApplicableServer"] as? [Any?] {
                    var tmp : [DescribeSummaryResponseBody.ReplicationDetails.NotApplicableServers.NotApplicableServer] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeSummaryResponseBody.ReplicationDetails.NotApplicableServers.NotApplicableServer()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.notApplicableServer = tmp
                }
            }
        }
        public class WarningServers : Tea.TeaModel {
            public class WarningServer : Tea.TeaModel {
                public var connectionStatus: String?

                public var instanceId: String?

                public var rpo: Int64?

                public var serverId: String?

                public var sitePairId: String?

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
                    if self.connectionStatus != nil {
                        map["ConnectionStatus"] = self.connectionStatus!
                    }
                    if self.instanceId != nil {
                        map["InstanceId"] = self.instanceId!
                    }
                    if self.rpo != nil {
                        map["Rpo"] = self.rpo!
                    }
                    if self.serverId != nil {
                        map["ServerId"] = self.serverId!
                    }
                    if self.sitePairId != nil {
                        map["SitePairId"] = self.sitePairId!
                    }
                    if self.status != nil {
                        map["Status"] = self.status!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ConnectionStatus"] as? String {
                        self.connectionStatus = value
                    }
                    if let value = dict["InstanceId"] as? String {
                        self.instanceId = value
                    }
                    if let value = dict["Rpo"] as? Int64 {
                        self.rpo = value
                    }
                    if let value = dict["ServerId"] as? String {
                        self.serverId = value
                    }
                    if let value = dict["SitePairId"] as? String {
                        self.sitePairId = value
                    }
                    if let value = dict["Status"] as? String {
                        self.status = value
                    }
                }
            }
            public var warningServer: [DescribeSummaryResponseBody.ReplicationDetails.WarningServers.WarningServer]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.warningServer != nil {
                    var tmp : [Any] = []
                    for k in self.warningServer! {
                        tmp.append(k.toMap())
                    }
                    map["warningServer"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["warningServer"] as? [Any?] {
                    var tmp : [DescribeSummaryResponseBody.ReplicationDetails.WarningServers.WarningServer] = []
                    for v in value {
                        if v != nil {
                            var model = DescribeSummaryResponseBody.ReplicationDetails.WarningServers.WarningServer()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.warningServer = tmp
                }
            }
        }
        public var criticalServers: DescribeSummaryResponseBody.ReplicationDetails.CriticalServers?

        public var notApplicableServers: DescribeSummaryResponseBody.ReplicationDetails.NotApplicableServers?

        public var warningServers: DescribeSummaryResponseBody.ReplicationDetails.WarningServers?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.criticalServers?.validate()
            try self.notApplicableServers?.validate()
            try self.warningServers?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.criticalServers != nil {
                map["CriticalServers"] = self.criticalServers?.toMap()
            }
            if self.notApplicableServers != nil {
                map["NotApplicableServers"] = self.notApplicableServers?.toMap()
            }
            if self.warningServers != nil {
                map["WarningServers"] = self.warningServers?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CriticalServers"] as? [String: Any?] {
                var model = DescribeSummaryResponseBody.ReplicationDetails.CriticalServers()
                model.fromMap(value)
                self.criticalServers = model
            }
            if let value = dict["NotApplicableServers"] as? [String: Any?] {
                var model = DescribeSummaryResponseBody.ReplicationDetails.NotApplicableServers()
                model.fromMap(value)
                self.notApplicableServers = model
            }
            if let value = dict["WarningServers"] as? [String: Any?] {
                var model = DescribeSummaryResponseBody.ReplicationDetails.WarningServers()
                model.fromMap(value)
                self.warningServers = model
            }
        }
    }
    public var code: String?

    public var dbServerCount: Int64?

    public var message: String?

    public var replicationDetails: DescribeSummaryResponseBody.ReplicationDetails?

    public var requestId: String?

    public var serverCount: Int64?

    public var siteCount: Int64?

    public var success: Bool?

    public var totalSize: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.replicationDetails?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.dbServerCount != nil {
            map["DbServerCount"] = self.dbServerCount!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.replicationDetails != nil {
            map["ReplicationDetails"] = self.replicationDetails?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.serverCount != nil {
            map["ServerCount"] = self.serverCount!
        }
        if self.siteCount != nil {
            map["SiteCount"] = self.siteCount!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalSize != nil {
            map["TotalSize"] = self.totalSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["DbServerCount"] as? Int64 {
            self.dbServerCount = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["ReplicationDetails"] as? [String: Any?] {
            var model = DescribeSummaryResponseBody.ReplicationDetails()
            model.fromMap(value)
            self.replicationDetails = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ServerCount"] as? Int64 {
            self.serverCount = value
        }
        if let value = dict["SiteCount"] as? Int64 {
            self.siteCount = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalSize"] as? Int64 {
            self.totalSize = value
        }
    }
}

public class DescribeSummaryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSummaryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSummaryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeTaskRequest : Tea.TeaModel {
    public var taskId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DescribeTaskResponseBody : Tea.TeaModel {
    public var code: String?

    public var content: String?

    public var createdTime: Int64?

    public var message: String?

    public var name: String?

    public var progress: Int32?

    public var requestId: String?

    public var statusCode: String?

    public var success: Bool?

    public var taskId: String?

    public var updatedTime: Int64?

    public override init() {
        super.init()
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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.createdTime != nil {
            map["CreatedTime"] = self.createdTime!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.progress != nil {
            map["Progress"] = self.progress!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.statusCode != nil {
            map["StatusCode"] = self.statusCode!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.updatedTime != nil {
            map["UpdatedTime"] = self.updatedTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["CreatedTime"] as? Int64 {
            self.createdTime = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Progress"] as? Int32 {
            self.progress = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["StatusCode"] as? String {
            self.statusCode = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["UpdatedTime"] as? Int64 {
            self.updatedTime = value
        }
    }
}

public class DescribeTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeTasksRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public var sitePairId: String?

    public var sortBy: String?

    public override init() {
        super.init()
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
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
    }
}

public class DescribeTasksResponseBody : Tea.TeaModel {
    public class Tasks : Tea.TeaModel {
        public class Task : Tea.TeaModel {
            public var createdTime: Int64?

            public var name: String?

            public var progress: Int32?

            public var statusCode: String?

            public var targetName: String?

            public var taskId: String?

            public var updatedTime: Int64?

            public override init() {
                super.init()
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
                    map["CreatedTime"] = self.createdTime!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.progress != nil {
                    map["Progress"] = self.progress!
                }
                if self.statusCode != nil {
                    map["StatusCode"] = self.statusCode!
                }
                if self.targetName != nil {
                    map["TargetName"] = self.targetName!
                }
                if self.taskId != nil {
                    map["TaskId"] = self.taskId!
                }
                if self.updatedTime != nil {
                    map["UpdatedTime"] = self.updatedTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CreatedTime"] as? Int64 {
                    self.createdTime = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Progress"] as? Int32 {
                    self.progress = value
                }
                if let value = dict["StatusCode"] as? String {
                    self.statusCode = value
                }
                if let value = dict["TargetName"] as? String {
                    self.targetName = value
                }
                if let value = dict["TaskId"] as? String {
                    self.taskId = value
                }
                if let value = dict["UpdatedTime"] as? Int64 {
                    self.updatedTime = value
                }
            }
        }
        public var task: [DescribeTasksResponseBody.Tasks.Task]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.task != nil {
                var tmp : [Any] = []
                for k in self.task! {
                    tmp.append(k.toMap())
                }
                map["task"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["task"] as? [Any?] {
                var tmp : [DescribeTasksResponseBody.Tasks.Task] = []
                for v in value {
                    if v != nil {
                        var model = DescribeTasksResponseBody.Tasks.Task()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.task = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

    public var tasks: DescribeTasksResponseBody.Tasks?

    public var totalCount: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.tasks?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.tasks != nil {
            map["Tasks"] = self.tasks?.toMap()
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["Tasks"] as? [String: Any?] {
            var model = DescribeTasksResponseBody.Tasks()
            model.fromMap(value)
            self.tasks = model
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeTasksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeTasksResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeTasksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeZoneMappingsRequest : Tea.TeaModel {
    public var sitePairId: String?

    public var siteScopeType: String?

    public var zoneMappingId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        if self.zoneMappingId != nil {
            map["ZoneMappingId"] = self.zoneMappingId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
        if let value = dict["ZoneMappingId"] as? String {
            self.zoneMappingId = value
        }
    }
}

public class DescribeZoneMappingsResponseBody : Tea.TeaModel {
    public class ZoneMappings : Tea.TeaModel {
        public class ZoneMapping : Tea.TeaModel {
            public var createTime: String?

            public var primaryInfrastructureId: String?

            public var primaryRegionId: String?

            public var primaryZoneId: String?

            public var primaryZoneName: String?

            public var secondaryInfrastructureId: String?

            public var secondaryRegionId: String?

            public var secondaryZoneId: String?

            public var secondaryZoneName: String?

            public var sitePairId: String?

            public var willCreate: Bool?

            public var zoneMappingId: String?

            public override init() {
                super.init()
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
                    map["CreateTime"] = self.createTime!
                }
                if self.primaryInfrastructureId != nil {
                    map["PrimaryInfrastructureId"] = self.primaryInfrastructureId!
                }
                if self.primaryRegionId != nil {
                    map["PrimaryRegionId"] = self.primaryRegionId!
                }
                if self.primaryZoneId != nil {
                    map["PrimaryZoneId"] = self.primaryZoneId!
                }
                if self.primaryZoneName != nil {
                    map["PrimaryZoneName"] = self.primaryZoneName!
                }
                if self.secondaryInfrastructureId != nil {
                    map["SecondaryInfrastructureId"] = self.secondaryInfrastructureId!
                }
                if self.secondaryRegionId != nil {
                    map["SecondaryRegionId"] = self.secondaryRegionId!
                }
                if self.secondaryZoneId != nil {
                    map["SecondaryZoneId"] = self.secondaryZoneId!
                }
                if self.secondaryZoneName != nil {
                    map["SecondaryZoneName"] = self.secondaryZoneName!
                }
                if self.sitePairId != nil {
                    map["SitePairId"] = self.sitePairId!
                }
                if self.willCreate != nil {
                    map["WillCreate"] = self.willCreate!
                }
                if self.zoneMappingId != nil {
                    map["ZoneMappingId"] = self.zoneMappingId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CreateTime"] as? String {
                    self.createTime = value
                }
                if let value = dict["PrimaryInfrastructureId"] as? String {
                    self.primaryInfrastructureId = value
                }
                if let value = dict["PrimaryRegionId"] as? String {
                    self.primaryRegionId = value
                }
                if let value = dict["PrimaryZoneId"] as? String {
                    self.primaryZoneId = value
                }
                if let value = dict["PrimaryZoneName"] as? String {
                    self.primaryZoneName = value
                }
                if let value = dict["SecondaryInfrastructureId"] as? String {
                    self.secondaryInfrastructureId = value
                }
                if let value = dict["SecondaryRegionId"] as? String {
                    self.secondaryRegionId = value
                }
                if let value = dict["SecondaryZoneId"] as? String {
                    self.secondaryZoneId = value
                }
                if let value = dict["SecondaryZoneName"] as? String {
                    self.secondaryZoneName = value
                }
                if let value = dict["SitePairId"] as? String {
                    self.sitePairId = value
                }
                if let value = dict["WillCreate"] as? Bool {
                    self.willCreate = value
                }
                if let value = dict["ZoneMappingId"] as? String {
                    self.zoneMappingId = value
                }
            }
        }
        public var zoneMapping: [DescribeZoneMappingsResponseBody.ZoneMappings.ZoneMapping]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.zoneMapping != nil {
                var tmp : [Any] = []
                for k in self.zoneMapping! {
                    tmp.append(k.toMap())
                }
                map["ZoneMapping"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ZoneMapping"] as? [Any?] {
                var tmp : [DescribeZoneMappingsResponseBody.ZoneMappings.ZoneMapping] = []
                for v in value {
                    if v != nil {
                        var model = DescribeZoneMappingsResponseBody.ZoneMappings.ZoneMapping()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.zoneMapping = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var zoneMappings: DescribeZoneMappingsResponseBody.ZoneMappings?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.zoneMappings?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.zoneMappings != nil {
            map["ZoneMappings"] = self.zoneMappings?.toMap()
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["ZoneMappings"] as? [String: Any?] {
            var model = DescribeZoneMappingsResponseBody.ZoneMappings()
            model.fromMap(value)
            self.zoneMappings = model
        }
    }
}

public class DescribeZoneMappingsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeZoneMappingsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeZoneMappingsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DisableReplicationRequest : Tea.TeaModel {
    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class DisableReplicationResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DisableReplicationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DisableReplicationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DisableReplicationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class EnableReplicationRequest : Tea.TeaModel {
    public var crashConsistentPointPolicy: String?

    public var recoveryNetwork: String?

    public var replicationNetwork: String?

    public var replicationUseEssd: Bool?

    public var replicationUseSsd: Bool?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.crashConsistentPointPolicy != nil {
            map["CrashConsistentPointPolicy"] = self.crashConsistentPointPolicy!
        }
        if self.recoveryNetwork != nil {
            map["RecoveryNetwork"] = self.recoveryNetwork!
        }
        if self.replicationNetwork != nil {
            map["ReplicationNetwork"] = self.replicationNetwork!
        }
        if self.replicationUseEssd != nil {
            map["ReplicationUseEssd"] = self.replicationUseEssd!
        }
        if self.replicationUseSsd != nil {
            map["ReplicationUseSsd"] = self.replicationUseSsd!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CrashConsistentPointPolicy"] as? String {
            self.crashConsistentPointPolicy = value
        }
        if let value = dict["RecoveryNetwork"] as? String {
            self.recoveryNetwork = value
        }
        if let value = dict["ReplicationNetwork"] as? String {
            self.replicationNetwork = value
        }
        if let value = dict["ReplicationUseEssd"] as? Bool {
            self.replicationUseEssd = value
        }
        if let value = dict["ReplicationUseSsd"] as? Bool {
            self.replicationUseSsd = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class EnableReplicationResponseBody : Tea.TeaModel {
    public var code: String?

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

public class EnableReplicationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: EnableReplicationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = EnableReplicationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class FailbackRequest : Tea.TeaModel {
    public var recoveryCpu: Int32?

    public var recoveryInfrastructureId: String?

    public var recoveryInstanceName: String?

    public var recoveryInstanceType: String?

    public var recoveryIpAddress: String?

    public var recoveryMemory: Int64?

    public var recoveryNetwork: String?

    public var recoveryPointId: String?

    public var recoveryPostScriptContent: String?

    public var recoveryPostScriptType: String?

    public var recoveryReserveIp: Bool?

    public var recoveryUseDhcp: Bool?

    public var securityToken: String?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.recoveryCpu != nil {
            map["RecoveryCpu"] = self.recoveryCpu!
        }
        if self.recoveryInfrastructureId != nil {
            map["RecoveryInfrastructureId"] = self.recoveryInfrastructureId!
        }
        if self.recoveryInstanceName != nil {
            map["RecoveryInstanceName"] = self.recoveryInstanceName!
        }
        if self.recoveryInstanceType != nil {
            map["RecoveryInstanceType"] = self.recoveryInstanceType!
        }
        if self.recoveryIpAddress != nil {
            map["RecoveryIpAddress"] = self.recoveryIpAddress!
        }
        if self.recoveryMemory != nil {
            map["RecoveryMemory"] = self.recoveryMemory!
        }
        if self.recoveryNetwork != nil {
            map["RecoveryNetwork"] = self.recoveryNetwork!
        }
        if self.recoveryPointId != nil {
            map["RecoveryPointId"] = self.recoveryPointId!
        }
        if self.recoveryPostScriptContent != nil {
            map["RecoveryPostScriptContent"] = self.recoveryPostScriptContent!
        }
        if self.recoveryPostScriptType != nil {
            map["RecoveryPostScriptType"] = self.recoveryPostScriptType!
        }
        if self.recoveryReserveIp != nil {
            map["RecoveryReserveIp"] = self.recoveryReserveIp!
        }
        if self.recoveryUseDhcp != nil {
            map["RecoveryUseDhcp"] = self.recoveryUseDhcp!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RecoveryCpu"] as? Int32 {
            self.recoveryCpu = value
        }
        if let value = dict["RecoveryInfrastructureId"] as? String {
            self.recoveryInfrastructureId = value
        }
        if let value = dict["RecoveryInstanceName"] as? String {
            self.recoveryInstanceName = value
        }
        if let value = dict["RecoveryInstanceType"] as? String {
            self.recoveryInstanceType = value
        }
        if let value = dict["RecoveryIpAddress"] as? String {
            self.recoveryIpAddress = value
        }
        if let value = dict["RecoveryMemory"] as? Int64 {
            self.recoveryMemory = value
        }
        if let value = dict["RecoveryNetwork"] as? String {
            self.recoveryNetwork = value
        }
        if let value = dict["RecoveryPointId"] as? String {
            self.recoveryPointId = value
        }
        if let value = dict["RecoveryPostScriptContent"] as? String {
            self.recoveryPostScriptContent = value
        }
        if let value = dict["RecoveryPostScriptType"] as? String {
            self.recoveryPostScriptType = value
        }
        if let value = dict["RecoveryReserveIp"] as? Bool {
            self.recoveryReserveIp = value
        }
        if let value = dict["RecoveryUseDhcp"] as? Bool {
            self.recoveryUseDhcp = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class FailbackResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class FailbackResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: FailbackResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = FailbackResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ForcedFailoverRequest : Tea.TeaModel {
    public var eipAddressId: String?

    public var recoveryCpu: Int32?

    public var recoveryEssdPerformanceLevel: String?

    public var recoveryInstanceName: String?

    public var recoveryInstanceType: String?

    public var recoveryIpAddress: String?

    public var recoveryMemory: Int64?

    public var recoveryNetwork: String?

    public var recoveryPointId: String?

    public var recoveryPointTime: Int64?

    public var recoveryPostScriptContent: String?

    public var recoveryPostScriptType: String?

    public var recoveryReserveIp: Bool?

    public var recoveryUseDhcp: Bool?

    public var recoveryUseEssd: Bool?

    public var recoveryUseSsd: Bool?

    public var securityToken: String?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.eipAddressId != nil {
            map["EipAddressId"] = self.eipAddressId!
        }
        if self.recoveryCpu != nil {
            map["RecoveryCpu"] = self.recoveryCpu!
        }
        if self.recoveryEssdPerformanceLevel != nil {
            map["RecoveryEssdPerformanceLevel"] = self.recoveryEssdPerformanceLevel!
        }
        if self.recoveryInstanceName != nil {
            map["RecoveryInstanceName"] = self.recoveryInstanceName!
        }
        if self.recoveryInstanceType != nil {
            map["RecoveryInstanceType"] = self.recoveryInstanceType!
        }
        if self.recoveryIpAddress != nil {
            map["RecoveryIpAddress"] = self.recoveryIpAddress!
        }
        if self.recoveryMemory != nil {
            map["RecoveryMemory"] = self.recoveryMemory!
        }
        if self.recoveryNetwork != nil {
            map["RecoveryNetwork"] = self.recoveryNetwork!
        }
        if self.recoveryPointId != nil {
            map["RecoveryPointId"] = self.recoveryPointId!
        }
        if self.recoveryPointTime != nil {
            map["RecoveryPointTime"] = self.recoveryPointTime!
        }
        if self.recoveryPostScriptContent != nil {
            map["RecoveryPostScriptContent"] = self.recoveryPostScriptContent!
        }
        if self.recoveryPostScriptType != nil {
            map["RecoveryPostScriptType"] = self.recoveryPostScriptType!
        }
        if self.recoveryReserveIp != nil {
            map["RecoveryReserveIp"] = self.recoveryReserveIp!
        }
        if self.recoveryUseDhcp != nil {
            map["RecoveryUseDhcp"] = self.recoveryUseDhcp!
        }
        if self.recoveryUseEssd != nil {
            map["RecoveryUseEssd"] = self.recoveryUseEssd!
        }
        if self.recoveryUseSsd != nil {
            map["RecoveryUseSsd"] = self.recoveryUseSsd!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EipAddressId"] as? String {
            self.eipAddressId = value
        }
        if let value = dict["RecoveryCpu"] as? Int32 {
            self.recoveryCpu = value
        }
        if let value = dict["RecoveryEssdPerformanceLevel"] as? String {
            self.recoveryEssdPerformanceLevel = value
        }
        if let value = dict["RecoveryInstanceName"] as? String {
            self.recoveryInstanceName = value
        }
        if let value = dict["RecoveryInstanceType"] as? String {
            self.recoveryInstanceType = value
        }
        if let value = dict["RecoveryIpAddress"] as? String {
            self.recoveryIpAddress = value
        }
        if let value = dict["RecoveryMemory"] as? Int64 {
            self.recoveryMemory = value
        }
        if let value = dict["RecoveryNetwork"] as? String {
            self.recoveryNetwork = value
        }
        if let value = dict["RecoveryPointId"] as? String {
            self.recoveryPointId = value
        }
        if let value = dict["RecoveryPointTime"] as? Int64 {
            self.recoveryPointTime = value
        }
        if let value = dict["RecoveryPostScriptContent"] as? String {
            self.recoveryPostScriptContent = value
        }
        if let value = dict["RecoveryPostScriptType"] as? String {
            self.recoveryPostScriptType = value
        }
        if let value = dict["RecoveryReserveIp"] as? Bool {
            self.recoveryReserveIp = value
        }
        if let value = dict["RecoveryUseDhcp"] as? Bool {
            self.recoveryUseDhcp = value
        }
        if let value = dict["RecoveryUseEssd"] as? Bool {
            self.recoveryUseEssd = value
        }
        if let value = dict["RecoveryUseSsd"] as? Bool {
            self.recoveryUseSsd = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class ForcedFailoverResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class ForcedFailoverResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ForcedFailoverResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ForcedFailoverResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RegisterServersRequest : Tea.TeaModel {
    public var agentPort: Int32?

    public var serverInstancesInfo: String?

    public var sitePairId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentPort != nil {
            map["AgentPort"] = self.agentPort!
        }
        if self.serverInstancesInfo != nil {
            map["ServerInstancesInfo"] = self.serverInstancesInfo!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentPort"] as? Int32 {
            self.agentPort = value
        }
        if let value = dict["ServerInstancesInfo"] as? String {
            self.serverInstancesInfo = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class RegisterServersResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class RegisterServersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RegisterServersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RegisterServersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RemoveProtectionEntitiesFromGroupRequest : Tea.TeaModel {
    public var deletionProtection: Bool?

    public var entityIds: String?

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
        if self.deletionProtection != nil {
            map["DeletionProtection"] = self.deletionProtection!
        }
        if self.entityIds != nil {
            map["EntityIds"] = self.entityIds!
        }
        if self.groupId != nil {
            map["GroupId"] = self.groupId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DeletionProtection"] as? Bool {
            self.deletionProtection = value
        }
        if let value = dict["EntityIds"] as? String {
            self.entityIds = value
        }
        if let value = dict["GroupId"] as? String {
            self.groupId = value
        }
    }
}

public class RemoveProtectionEntitiesFromGroupResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public var taskType: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.taskType != nil {
            map["TaskType"] = self.taskType!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["TaskType"] as? String {
            self.taskType = value
        }
    }
}

public class RemoveProtectionEntitiesFromGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RemoveProtectionEntitiesFromGroupResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RemoveProtectionEntitiesFromGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ReversedDisableReplicationRequest : Tea.TeaModel {
    public var securityToken: String?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class ReversedDisableReplicationResponseBody : Tea.TeaModel {
    public var code: String?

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

public class ReversedDisableReplicationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ReversedDisableReplicationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ReversedDisableReplicationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ReversedEnableReplicationRequest : Tea.TeaModel {
    public var appConsistentPointPolicy: String?

    public var crashConsistentPointPolicy: String?

    public var recoveryNetwork: String?

    public var replicationComputeResource: String?

    public var replicationDatastore: String?

    public var replicationDns: String?

    public var replicationGateway: String?

    public var replicationInfrastructureId: String?

    public var replicationIpAddress: String?

    public var replicationLocation: String?

    public var replicationNetMask: String?

    public var replicationNetwork: String?

    public var replicationUseDhcp: Bool?

    public var replicationUseOriginalInstance: Bool?

    public var securityToken: String?

    public var serverId: String?

    public var shadowInstanceType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appConsistentPointPolicy != nil {
            map["AppConsistentPointPolicy"] = self.appConsistentPointPolicy!
        }
        if self.crashConsistentPointPolicy != nil {
            map["CrashConsistentPointPolicy"] = self.crashConsistentPointPolicy!
        }
        if self.recoveryNetwork != nil {
            map["RecoveryNetwork"] = self.recoveryNetwork!
        }
        if self.replicationComputeResource != nil {
            map["ReplicationComputeResource"] = self.replicationComputeResource!
        }
        if self.replicationDatastore != nil {
            map["ReplicationDatastore"] = self.replicationDatastore!
        }
        if self.replicationDns != nil {
            map["ReplicationDns"] = self.replicationDns!
        }
        if self.replicationGateway != nil {
            map["ReplicationGateway"] = self.replicationGateway!
        }
        if self.replicationInfrastructureId != nil {
            map["ReplicationInfrastructureId"] = self.replicationInfrastructureId!
        }
        if self.replicationIpAddress != nil {
            map["ReplicationIpAddress"] = self.replicationIpAddress!
        }
        if self.replicationLocation != nil {
            map["ReplicationLocation"] = self.replicationLocation!
        }
        if self.replicationNetMask != nil {
            map["ReplicationNetMask"] = self.replicationNetMask!
        }
        if self.replicationNetwork != nil {
            map["ReplicationNetwork"] = self.replicationNetwork!
        }
        if self.replicationUseDhcp != nil {
            map["ReplicationUseDhcp"] = self.replicationUseDhcp!
        }
        if self.replicationUseOriginalInstance != nil {
            map["ReplicationUseOriginalInstance"] = self.replicationUseOriginalInstance!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        if self.shadowInstanceType != nil {
            map["ShadowInstanceType"] = self.shadowInstanceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppConsistentPointPolicy"] as? String {
            self.appConsistentPointPolicy = value
        }
        if let value = dict["CrashConsistentPointPolicy"] as? String {
            self.crashConsistentPointPolicy = value
        }
        if let value = dict["RecoveryNetwork"] as? String {
            self.recoveryNetwork = value
        }
        if let value = dict["ReplicationComputeResource"] as? String {
            self.replicationComputeResource = value
        }
        if let value = dict["ReplicationDatastore"] as? String {
            self.replicationDatastore = value
        }
        if let value = dict["ReplicationDns"] as? String {
            self.replicationDns = value
        }
        if let value = dict["ReplicationGateway"] as? String {
            self.replicationGateway = value
        }
        if let value = dict["ReplicationInfrastructureId"] as? String {
            self.replicationInfrastructureId = value
        }
        if let value = dict["ReplicationIpAddress"] as? String {
            self.replicationIpAddress = value
        }
        if let value = dict["ReplicationLocation"] as? String {
            self.replicationLocation = value
        }
        if let value = dict["ReplicationNetMask"] as? String {
            self.replicationNetMask = value
        }
        if let value = dict["ReplicationNetwork"] as? String {
            self.replicationNetwork = value
        }
        if let value = dict["ReplicationUseDhcp"] as? Bool {
            self.replicationUseDhcp = value
        }
        if let value = dict["ReplicationUseOriginalInstance"] as? Bool {
            self.replicationUseOriginalInstance = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
        if let value = dict["ShadowInstanceType"] as? String {
            self.shadowInstanceType = value
        }
    }
}

public class ReversedEnableReplicationResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class ReversedEnableReplicationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ReversedEnableReplicationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ReversedEnableReplicationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ReversedRegisterServerRequest : Tea.TeaModel {
    public var agentVersion: String?

    public var bootMode: String?

    public var cpu: Int32?

    public var disks: String?

    public var gatewayId: String?

    public var hostname: String?

    public var ipAddress: String?

    public var memory: Int64?

    public var osDetail: String?

    public var osType: String?

    public var securityToken: String?

    public var serverId: String?

    public var userUid: Int64?

    public var volumes: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentVersion != nil {
            map["AgentVersion"] = self.agentVersion!
        }
        if self.bootMode != nil {
            map["BootMode"] = self.bootMode!
        }
        if self.cpu != nil {
            map["Cpu"] = self.cpu!
        }
        if self.disks != nil {
            map["Disks"] = self.disks!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.hostname != nil {
            map["Hostname"] = self.hostname!
        }
        if self.ipAddress != nil {
            map["IpAddress"] = self.ipAddress!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        if self.osDetail != nil {
            map["OsDetail"] = self.osDetail!
        }
        if self.osType != nil {
            map["OsType"] = self.osType!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        if self.userUid != nil {
            map["UserUid"] = self.userUid!
        }
        if self.volumes != nil {
            map["Volumes"] = self.volumes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentVersion"] as? String {
            self.agentVersion = value
        }
        if let value = dict["BootMode"] as? String {
            self.bootMode = value
        }
        if let value = dict["Cpu"] as? Int32 {
            self.cpu = value
        }
        if let value = dict["Disks"] as? String {
            self.disks = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["Hostname"] as? String {
            self.hostname = value
        }
        if let value = dict["IpAddress"] as? String {
            self.ipAddress = value
        }
        if let value = dict["Memory"] as? Int64 {
            self.memory = value
        }
        if let value = dict["OsDetail"] as? String {
            self.osDetail = value
        }
        if let value = dict["OsType"] as? String {
            self.osType = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
        if let value = dict["UserUid"] as? Int64 {
            self.userUid = value
        }
        if let value = dict["Volumes"] as? String {
            self.volumes = value
        }
    }
}

public class ReversedRegisterServerResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var serverId: String?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class ReversedRegisterServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ReversedRegisterServerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ReversedRegisterServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TestCleanupRequest : Tea.TeaModel {
    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class TestCleanupResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class TestCleanupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TestCleanupResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TestCleanupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TestFailoverRequest : Tea.TeaModel {
    public var eipAddressId: String?

    public var recoveryCpu: Int32?

    public var recoveryEssdPerformanceLevel: String?

    public var recoveryInstanceName: String?

    public var recoveryInstanceType: String?

    public var recoveryIpAddress: String?

    public var recoveryMemory: Int64?

    public var recoveryNetwork: String?

    public var recoveryPointId: String?

    public var recoveryPointTime: Int64?

    public var recoveryPostScriptContent: String?

    public var recoveryPostScriptType: String?

    public var recoveryReserveIp: Bool?

    public var recoveryUseDhcp: Bool?

    public var recoveryUseEssd: Bool?

    public var recoveryUseSsd: Bool?

    public var securityToken: String?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.eipAddressId != nil {
            map["EipAddressId"] = self.eipAddressId!
        }
        if self.recoveryCpu != nil {
            map["RecoveryCpu"] = self.recoveryCpu!
        }
        if self.recoveryEssdPerformanceLevel != nil {
            map["RecoveryEssdPerformanceLevel"] = self.recoveryEssdPerformanceLevel!
        }
        if self.recoveryInstanceName != nil {
            map["RecoveryInstanceName"] = self.recoveryInstanceName!
        }
        if self.recoveryInstanceType != nil {
            map["RecoveryInstanceType"] = self.recoveryInstanceType!
        }
        if self.recoveryIpAddress != nil {
            map["RecoveryIpAddress"] = self.recoveryIpAddress!
        }
        if self.recoveryMemory != nil {
            map["RecoveryMemory"] = self.recoveryMemory!
        }
        if self.recoveryNetwork != nil {
            map["RecoveryNetwork"] = self.recoveryNetwork!
        }
        if self.recoveryPointId != nil {
            map["RecoveryPointId"] = self.recoveryPointId!
        }
        if self.recoveryPointTime != nil {
            map["RecoveryPointTime"] = self.recoveryPointTime!
        }
        if self.recoveryPostScriptContent != nil {
            map["RecoveryPostScriptContent"] = self.recoveryPostScriptContent!
        }
        if self.recoveryPostScriptType != nil {
            map["RecoveryPostScriptType"] = self.recoveryPostScriptType!
        }
        if self.recoveryReserveIp != nil {
            map["RecoveryReserveIp"] = self.recoveryReserveIp!
        }
        if self.recoveryUseDhcp != nil {
            map["RecoveryUseDhcp"] = self.recoveryUseDhcp!
        }
        if self.recoveryUseEssd != nil {
            map["RecoveryUseEssd"] = self.recoveryUseEssd!
        }
        if self.recoveryUseSsd != nil {
            map["RecoveryUseSsd"] = self.recoveryUseSsd!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EipAddressId"] as? String {
            self.eipAddressId = value
        }
        if let value = dict["RecoveryCpu"] as? Int32 {
            self.recoveryCpu = value
        }
        if let value = dict["RecoveryEssdPerformanceLevel"] as? String {
            self.recoveryEssdPerformanceLevel = value
        }
        if let value = dict["RecoveryInstanceName"] as? String {
            self.recoveryInstanceName = value
        }
        if let value = dict["RecoveryInstanceType"] as? String {
            self.recoveryInstanceType = value
        }
        if let value = dict["RecoveryIpAddress"] as? String {
            self.recoveryIpAddress = value
        }
        if let value = dict["RecoveryMemory"] as? Int64 {
            self.recoveryMemory = value
        }
        if let value = dict["RecoveryNetwork"] as? String {
            self.recoveryNetwork = value
        }
        if let value = dict["RecoveryPointId"] as? String {
            self.recoveryPointId = value
        }
        if let value = dict["RecoveryPointTime"] as? Int64 {
            self.recoveryPointTime = value
        }
        if let value = dict["RecoveryPostScriptContent"] as? String {
            self.recoveryPostScriptContent = value
        }
        if let value = dict["RecoveryPostScriptType"] as? String {
            self.recoveryPostScriptType = value
        }
        if let value = dict["RecoveryReserveIp"] as? Bool {
            self.recoveryReserveIp = value
        }
        if let value = dict["RecoveryUseDhcp"] as? Bool {
            self.recoveryUseDhcp = value
        }
        if let value = dict["RecoveryUseEssd"] as? Bool {
            self.recoveryUseEssd = value
        }
        if let value = dict["RecoveryUseSsd"] as? Bool {
            self.recoveryUseSsd = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class TestFailoverResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class TestFailoverResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TestFailoverResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TestFailoverResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TriggerReversedRegisterRequest : Tea.TeaModel {
    public var securityToken: String?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class TriggerReversedRegisterResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class TriggerReversedRegisterResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TriggerReversedRegisterResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TriggerReversedRegisterResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UnregisterServerRequest : Tea.TeaModel {
    public var securityToken: String?

    public var serverId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverId != nil {
            map["ServerId"] = self.serverId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerId"] as? String {
            self.serverId = value
        }
    }
}

public class UnregisterServerResponseBody : Tea.TeaModel {
    public var code: String?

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

public class UnregisterServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UnregisterServerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UnregisterServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDrSitePairRequest : Tea.TeaModel {
    public var primarySiteName: String?

    public var secondarySiteName: String?

    public var sitePairId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.primarySiteName != nil {
            map["PrimarySiteName"] = self.primarySiteName!
        }
        if self.secondarySiteName != nil {
            map["SecondarySiteName"] = self.secondarySiteName!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PrimarySiteName"] as? String {
            self.primarySiteName = value
        }
        if let value = dict["SecondarySiteName"] as? String {
            self.secondarySiteName = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
    }
}

public class UpdateDrSitePairResponseBody : Tea.TeaModel {
    public var code: String?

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

public class UpdateDrSitePairResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDrSitePairResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateDrSitePairResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateNetworkMappingRequest : Tea.TeaModel {
    public var drInfrastructureId: String?

    public var networkMappingId: String?

    public var primaryNetworkId: String?

    public var productInfrastructureId: String?

    public var secondaryNetworkId: String?

    public var sitePairId: String?

    public var siteScopeType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.drInfrastructureId != nil {
            map["DrInfrastructureId"] = self.drInfrastructureId!
        }
        if self.networkMappingId != nil {
            map["NetworkMappingId"] = self.networkMappingId!
        }
        if self.primaryNetworkId != nil {
            map["PrimaryNetworkId"] = self.primaryNetworkId!
        }
        if self.productInfrastructureId != nil {
            map["ProductInfrastructureId"] = self.productInfrastructureId!
        }
        if self.secondaryNetworkId != nil {
            map["SecondaryNetworkId"] = self.secondaryNetworkId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DrInfrastructureId"] as? String {
            self.drInfrastructureId = value
        }
        if let value = dict["NetworkMappingId"] as? String {
            self.networkMappingId = value
        }
        if let value = dict["PrimaryNetworkId"] as? String {
            self.primaryNetworkId = value
        }
        if let value = dict["ProductInfrastructureId"] as? String {
            self.productInfrastructureId = value
        }
        if let value = dict["SecondaryNetworkId"] as? String {
            self.secondaryNetworkId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
    }
}

public class UpdateNetworkMappingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class UpdateNetworkMappingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateNetworkMappingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateNetworkMappingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateProtectionGroupRequest : Tea.TeaModel {
    public var drStorageSetId: String?

    public var groupId: String?

    public var name: String?

    public var productStorageSetId: String?

    public var replicaBandwidth: Int64?

    public var rpo: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.drStorageSetId != nil {
            map["DrStorageSetId"] = self.drStorageSetId!
        }
        if self.groupId != nil {
            map["GroupId"] = self.groupId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.productStorageSetId != nil {
            map["ProductStorageSetId"] = self.productStorageSetId!
        }
        if self.replicaBandwidth != nil {
            map["ReplicaBandwidth"] = self.replicaBandwidth!
        }
        if self.rpo != nil {
            map["Rpo"] = self.rpo!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DrStorageSetId"] as? String {
            self.drStorageSetId = value
        }
        if let value = dict["GroupId"] as? String {
            self.groupId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["ProductStorageSetId"] as? String {
            self.productStorageSetId = value
        }
        if let value = dict["ReplicaBandwidth"] as? Int64 {
            self.replicaBandwidth = value
        }
        if let value = dict["Rpo"] as? Int64 {
            self.rpo = value
        }
    }
}

public class UpdateProtectionGroupResponseBody : Tea.TeaModel {
    public var code: String?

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

public class UpdateProtectionGroupResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateProtectionGroupResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateProtectionGroupResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateRecoveryPlanRequest : Tea.TeaModel {
    public var content: String?

    public var name: String?

    public var recoveryPlanId: String?

    public override init() {
        super.init()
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
            map["Content"] = self.content!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.recoveryPlanId != nil {
            map["RecoveryPlanId"] = self.recoveryPlanId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RecoveryPlanId"] as? String {
            self.recoveryPlanId = value
        }
    }
}

public class UpdateRecoveryPlanResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var taskId: String?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class UpdateRecoveryPlanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateRecoveryPlanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateRecoveryPlanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateSecurityGroupMappingRequest : Tea.TeaModel {
    public var autoCreateSecurityGroup: Bool?

    public var autoSyncRule: Bool?

    public var createSecurityGroupName: String?

    public var drInfrastructureId: String?

    public var primarySecurityGroupId: String?

    public var productInfrastructureId: String?

    public var secondarySecurityGroupId: String?

    public var securityGroupMappingId: String?

    public var sitePairId: String?

    public var siteScopeType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoCreateSecurityGroup != nil {
            map["AutoCreateSecurityGroup"] = self.autoCreateSecurityGroup!
        }
        if self.autoSyncRule != nil {
            map["AutoSyncRule"] = self.autoSyncRule!
        }
        if self.createSecurityGroupName != nil {
            map["CreateSecurityGroupName"] = self.createSecurityGroupName!
        }
        if self.drInfrastructureId != nil {
            map["DrInfrastructureId"] = self.drInfrastructureId!
        }
        if self.primarySecurityGroupId != nil {
            map["PrimarySecurityGroupId"] = self.primarySecurityGroupId!
        }
        if self.productInfrastructureId != nil {
            map["ProductInfrastructureId"] = self.productInfrastructureId!
        }
        if self.secondarySecurityGroupId != nil {
            map["SecondarySecurityGroupId"] = self.secondarySecurityGroupId!
        }
        if self.securityGroupMappingId != nil {
            map["SecurityGroupMappingId"] = self.securityGroupMappingId!
        }
        if self.sitePairId != nil {
            map["SitePairId"] = self.sitePairId!
        }
        if self.siteScopeType != nil {
            map["SiteScopeType"] = self.siteScopeType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoCreateSecurityGroup"] as? Bool {
            self.autoCreateSecurityGroup = value
        }
        if let value = dict["AutoSyncRule"] as? Bool {
            self.autoSyncRule = value
        }
        if let value = dict["CreateSecurityGroupName"] as? String {
            self.createSecurityGroupName = value
        }
        if let value = dict["DrInfrastructureId"] as? String {
            self.drInfrastructureId = value
        }
        if let value = dict["PrimarySecurityGroupId"] as? String {
            self.primarySecurityGroupId = value
        }
        if let value = dict["ProductInfrastructureId"] as? String {
            self.productInfrastructureId = value
        }
        if let value = dict["SecondarySecurityGroupId"] as? String {
            self.secondarySecurityGroupId = value
        }
        if let value = dict["SecurityGroupMappingId"] as? String {
            self.securityGroupMappingId = value
        }
        if let value = dict["SitePairId"] as? String {
            self.sitePairId = value
        }
        if let value = dict["SiteScopeType"] as? String {
            self.siteScopeType = value
        }
    }
}

public class UpdateSecurityGroupMappingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class UpdateSecurityGroupMappingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateSecurityGroupMappingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateSecurityGroupMappingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
