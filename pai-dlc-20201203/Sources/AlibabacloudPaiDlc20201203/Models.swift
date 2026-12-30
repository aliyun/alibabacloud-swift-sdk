import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AIMasterMessage : Tea.TeaModel {
    public var extended: String?

    public var jobRestartCount: Int32?

    public var messageContent: String?

    public var messageEvent: String?

    public var messageVersion: Int32?

    public var restartType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.extended != nil {
            map["Extended"] = self.extended!
        }
        if self.jobRestartCount != nil {
            map["JobRestartCount"] = self.jobRestartCount!
        }
        if self.messageContent != nil {
            map["MessageContent"] = self.messageContent!
        }
        if self.messageEvent != nil {
            map["MessageEvent"] = self.messageEvent!
        }
        if self.messageVersion != nil {
            map["MessageVersion"] = self.messageVersion!
        }
        if self.restartType != nil {
            map["RestartType"] = self.restartType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Extended"] as? String {
            self.extended = value
        }
        if let value = dict["JobRestartCount"] as? Int32 {
            self.jobRestartCount = value
        }
        if let value = dict["MessageContent"] as? String {
            self.messageContent = value
        }
        if let value = dict["MessageEvent"] as? String {
            self.messageEvent = value
        }
        if let value = dict["MessageVersion"] as? Int32 {
            self.messageVersion = value
        }
        if let value = dict["RestartType"] as? String {
            self.restartType = value
        }
    }
}

public class AccessDeniedDetail : Tea.TeaModel {
    public var authAction: String?

    public var authPrincipalDisplayName: String?

    public var authPrincipalOwnerId: String?

    public var authPrincipalType: String?

    public var encodedDiagnosticMessage: String?

    public var noPermissionType: String?

    public var policyType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.authAction != nil {
            map["AuthAction"] = self.authAction!
        }
        if self.authPrincipalDisplayName != nil {
            map["AuthPrincipalDisplayName"] = self.authPrincipalDisplayName!
        }
        if self.authPrincipalOwnerId != nil {
            map["AuthPrincipalOwnerId"] = self.authPrincipalOwnerId!
        }
        if self.authPrincipalType != nil {
            map["AuthPrincipalType"] = self.authPrincipalType!
        }
        if self.encodedDiagnosticMessage != nil {
            map["EncodedDiagnosticMessage"] = self.encodedDiagnosticMessage!
        }
        if self.noPermissionType != nil {
            map["NoPermissionType"] = self.noPermissionType!
        }
        if self.policyType != nil {
            map["PolicyType"] = self.policyType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AuthAction"] as? String {
            self.authAction = value
        }
        if let value = dict["AuthPrincipalDisplayName"] as? String {
            self.authPrincipalDisplayName = value
        }
        if let value = dict["AuthPrincipalOwnerId"] as? String {
            self.authPrincipalOwnerId = value
        }
        if let value = dict["AuthPrincipalType"] as? String {
            self.authPrincipalType = value
        }
        if let value = dict["EncodedDiagnosticMessage"] as? String {
            self.encodedDiagnosticMessage = value
        }
        if let value = dict["NoPermissionType"] as? String {
            self.noPermissionType = value
        }
        if let value = dict["PolicyType"] as? String {
            self.policyType = value
        }
    }
}

public class AgentPlatformJob : Tea.TeaModel {
    public var agentJobId: String?

    public var attempt: Int64?

    public var createdAt: String?

    public var durationMs: Int64?

    public var finishedAt: String?

    public var instanceId: String?

    public var jobId: String?

    public var sandboxId: String?

    public var sandboxInfo: AgentSandboxInfo?

    public var status: String?

    public var tags: [String]?

    public var template: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.sandboxInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentJobId != nil {
            map["AgentJobId"] = self.agentJobId!
        }
        if self.attempt != nil {
            map["Attempt"] = self.attempt!
        }
        if self.createdAt != nil {
            map["CreatedAt"] = self.createdAt!
        }
        if self.durationMs != nil {
            map["DurationMs"] = self.durationMs!
        }
        if self.finishedAt != nil {
            map["FinishedAt"] = self.finishedAt!
        }
        if self.instanceId != nil {
            map["InstanceId"] = self.instanceId!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.sandboxId != nil {
            map["SandboxId"] = self.sandboxId!
        }
        if self.sandboxInfo != nil {
            map["SandboxInfo"] = self.sandboxInfo?.toMap()
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.tags != nil {
            map["Tags"] = self.tags!
        }
        if self.template != nil {
            map["Template"] = self.template!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentJobId"] as? String {
            self.agentJobId = value
        }
        if let value = dict["Attempt"] as? Int64 {
            self.attempt = value
        }
        if let value = dict["CreatedAt"] as? String {
            self.createdAt = value
        }
        if let value = dict["DurationMs"] as? Int64 {
            self.durationMs = value
        }
        if let value = dict["FinishedAt"] as? String {
            self.finishedAt = value
        }
        if let value = dict["InstanceId"] as? String {
            self.instanceId = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["SandboxId"] as? String {
            self.sandboxId = value
        }
        if let value = dict["SandboxInfo"] as? [String: Any?] {
            var model = AgentSandboxInfo()
            model.fromMap(value)
            self.sandboxInfo = model
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Tags"] as? [String] {
            self.tags = value
        }
        if let value = dict["Template"] as? String {
            self.template = value
        }
    }
}

public class AgentSandboxInfo : Tea.TeaModel {
    public var CPUCount: Int64?

    public var collectedAt: String?

    public var diskTotal: Int64?

    public var memoryMB: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.CPUCount != nil {
            map["CPUCount"] = self.CPUCount!
        }
        if self.collectedAt != nil {
            map["CollectedAt"] = self.collectedAt!
        }
        if self.diskTotal != nil {
            map["DiskTotal"] = self.diskTotal!
        }
        if self.memoryMB != nil {
            map["MemoryMB"] = self.memoryMB!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CPUCount"] as? Int64 {
            self.CPUCount = value
        }
        if let value = dict["CollectedAt"] as? String {
            self.collectedAt = value
        }
        if let value = dict["DiskTotal"] as? Int64 {
            self.diskTotal = value
        }
        if let value = dict["MemoryMB"] as? Int64 {
            self.memoryMB = value
        }
    }
}

public class AliyunAccounts : Tea.TeaModel {
    public var aliyunUid: String?

    public var employeeId: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aliyunUid != nil {
            map["AliyunUid"] = self.aliyunUid!
        }
        if self.employeeId != nil {
            map["EmployeeId"] = self.employeeId!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AliyunUid"] as? String {
            self.aliyunUid = value
        }
        if let value = dict["EmployeeId"] as? String {
            self.employeeId = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
    }
}

public class AssignNodeSpec : Tea.TeaModel {
    public var antiAffinityHyperNodes: [HyperNodeSpec]?

    public var antiAffinityNodeNames: String?

    public var enableAssignNode: Bool?

    public var hyperNodes: [HyperNodeSpec]?

    public var nodeNames: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.antiAffinityHyperNodes != nil {
            var tmp : [Any] = []
            for k in self.antiAffinityHyperNodes! {
                tmp.append(k.toMap())
            }
            map["AntiAffinityHyperNodes"] = tmp
        }
        if self.antiAffinityNodeNames != nil {
            map["AntiAffinityNodeNames"] = self.antiAffinityNodeNames!
        }
        if self.enableAssignNode != nil {
            map["EnableAssignNode"] = self.enableAssignNode!
        }
        if self.hyperNodes != nil {
            var tmp : [Any] = []
            for k in self.hyperNodes! {
                tmp.append(k.toMap())
            }
            map["HyperNodes"] = tmp
        }
        if self.nodeNames != nil {
            map["NodeNames"] = self.nodeNames!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AntiAffinityHyperNodes"] as? [Any?] {
            var tmp : [HyperNodeSpec] = []
            for v in value {
                if v != nil {
                    var model = HyperNodeSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.antiAffinityHyperNodes = tmp
        }
        if let value = dict["AntiAffinityNodeNames"] as? String {
            self.antiAffinityNodeNames = value
        }
        if let value = dict["EnableAssignNode"] as? Bool {
            self.enableAssignNode = value
        }
        if let value = dict["HyperNodes"] as? [Any?] {
            var tmp : [HyperNodeSpec] = []
            for v in value {
                if v != nil {
                    var model = HyperNodeSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.hyperNodes = tmp
        }
        if let value = dict["NodeNames"] as? String {
            self.nodeNames = value
        }
    }
}

public class AssumeUserInfo : Tea.TeaModel {
    public var accessKeyId: String?

    public var id: String?

    public var securityToken: String?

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
        if self.accessKeyId != nil {
            map["AccessKeyId"] = self.accessKeyId!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessKeyId"] as? String {
            self.accessKeyId = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class AutoScalingSpec : Tea.TeaModel {
    public var autoscalingMetricSpec: AutoscalingMetricSpec?

    public var maxReplicas: Int32?

    public var minReplicas: Int32?

    public var podsToDelete: [String]?

    public var scalingStrategy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.autoscalingMetricSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoscalingMetricSpec != nil {
            map["AutoscalingMetricSpec"] = self.autoscalingMetricSpec?.toMap()
        }
        if self.maxReplicas != nil {
            map["MaxReplicas"] = self.maxReplicas!
        }
        if self.minReplicas != nil {
            map["MinReplicas"] = self.minReplicas!
        }
        if self.podsToDelete != nil {
            map["PodsToDelete"] = self.podsToDelete!
        }
        if self.scalingStrategy != nil {
            map["ScalingStrategy"] = self.scalingStrategy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoscalingMetricSpec"] as? [String: Any?] {
            var model = AutoscalingMetricSpec()
            model.fromMap(value)
            self.autoscalingMetricSpec = model
        }
        if let value = dict["MaxReplicas"] as? Int32 {
            self.maxReplicas = value
        }
        if let value = dict["MinReplicas"] as? Int32 {
            self.minReplicas = value
        }
        if let value = dict["PodsToDelete"] as? [String] {
            self.podsToDelete = value
        }
        if let value = dict["ScalingStrategy"] as? String {
            self.scalingStrategy = value
        }
    }
}

public class AutoscalingMetricSpec : Tea.TeaModel {
    public var metricName: String?

    public var stabilizationWindowSeconds: Int32?

    public var targetValue: Int32?

    public var tolerance: String?

    public override init() {
        super.init()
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
            map["MetricName"] = self.metricName!
        }
        if self.stabilizationWindowSeconds != nil {
            map["StabilizationWindowSeconds"] = self.stabilizationWindowSeconds!
        }
        if self.targetValue != nil {
            map["TargetValue"] = self.targetValue!
        }
        if self.tolerance != nil {
            map["Tolerance"] = self.tolerance!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MetricName"] as? String {
            self.metricName = value
        }
        if let value = dict["StabilizationWindowSeconds"] as? Int32 {
            self.stabilizationWindowSeconds = value
        }
        if let value = dict["TargetValue"] as? Int32 {
            self.targetValue = value
        }
        if let value = dict["Tolerance"] as? String {
            self.tolerance = value
        }
    }
}

public class CodeSourceItem : Tea.TeaModel {
    public var codeBranch: String?

    public var codeCommit: String?

    public var codeRepo: String?

    public var codeRepoAccessToken: String?

    public var codeRepoUserName: String?

    public var codeSourceId: String?

    public var description_: String?

    public var displayName: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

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
        if self.codeBranch != nil {
            map["CodeBranch"] = self.codeBranch!
        }
        if self.codeCommit != nil {
            map["CodeCommit"] = self.codeCommit!
        }
        if self.codeRepo != nil {
            map["CodeRepo"] = self.codeRepo!
        }
        if self.codeRepoAccessToken != nil {
            map["CodeRepoAccessToken"] = self.codeRepoAccessToken!
        }
        if self.codeRepoUserName != nil {
            map["CodeRepoUserName"] = self.codeRepoUserName!
        }
        if self.codeSourceId != nil {
            map["CodeSourceId"] = self.codeSourceId!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CodeBranch"] as? String {
            self.codeBranch = value
        }
        if let value = dict["CodeCommit"] as? String {
            self.codeCommit = value
        }
        if let value = dict["CodeRepo"] as? String {
            self.codeRepo = value
        }
        if let value = dict["CodeRepoAccessToken"] as? String {
            self.codeRepoAccessToken = value
        }
        if let value = dict["CodeRepoUserName"] as? String {
            self.codeRepoUserName = value
        }
        if let value = dict["CodeSourceId"] as? String {
            self.codeSourceId = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
    }
}

public class ContainerInfo : Tea.TeaModel {
    public var mainContainer: String?

    public var sidecarContainers: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.mainContainer != nil {
            map["MainContainer"] = self.mainContainer!
        }
        if self.sidecarContainers != nil {
            map["SidecarContainers"] = self.sidecarContainers!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MainContainer"] as? String {
            self.mainContainer = value
        }
        if let value = dict["SidecarContainers"] as? [String] {
            self.sidecarContainers = value
        }
    }
}

public class ContainerSpec : Tea.TeaModel {
    public var args: [String]?

    public var command: [String]?

    public var env: [EnvVar]?

    public var image: String?

    public var name: String?

    public var resources: ResourceRequirements?

    public var securityContext: SecurityContext?

    public var workingDir: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resources?.validate()
        try self.securityContext?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.args != nil {
            map["Args"] = self.args!
        }
        if self.command != nil {
            map["Command"] = self.command!
        }
        if self.env != nil {
            var tmp : [Any] = []
            for k in self.env! {
                tmp.append(k.toMap())
            }
            map["Env"] = tmp
        }
        if self.image != nil {
            map["Image"] = self.image!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.resources != nil {
            map["Resources"] = self.resources?.toMap()
        }
        if self.securityContext != nil {
            map["SecurityContext"] = self.securityContext?.toMap()
        }
        if self.workingDir != nil {
            map["WorkingDir"] = self.workingDir!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Args"] as? [String] {
            self.args = value
        }
        if let value = dict["Command"] as? [String] {
            self.command = value
        }
        if let value = dict["Env"] as? [Any?] {
            var tmp : [EnvVar] = []
            for v in value {
                if v != nil {
                    var model = EnvVar()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.env = tmp
        }
        if let value = dict["Image"] as? String {
            self.image = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Resources"] as? [String: Any?] {
            var model = ResourceRequirements()
            model.fromMap(value)
            self.resources = model
        }
        if let value = dict["SecurityContext"] as? [String: Any?] {
            var model = SecurityContext()
            model.fromMap(value)
            self.securityContext = model
        }
        if let value = dict["WorkingDir"] as? String {
            self.workingDir = value
        }
    }
}

public class CredentialConfig : Tea.TeaModel {
    public var aliyunEnvRoleKey: String?

    public var credentialConfigItems: [CredentialConfigItem]?

    public var enableCredentialInject: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aliyunEnvRoleKey != nil {
            map["AliyunEnvRoleKey"] = self.aliyunEnvRoleKey!
        }
        if self.credentialConfigItems != nil {
            var tmp : [Any] = []
            for k in self.credentialConfigItems! {
                tmp.append(k.toMap())
            }
            map["CredentialConfigItems"] = tmp
        }
        if self.enableCredentialInject != nil {
            map["EnableCredentialInject"] = self.enableCredentialInject!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AliyunEnvRoleKey"] as? String {
            self.aliyunEnvRoleKey = value
        }
        if let value = dict["CredentialConfigItems"] as? [Any?] {
            var tmp : [CredentialConfigItem] = []
            for v in value {
                if v != nil {
                    var model = CredentialConfigItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.credentialConfigItems = tmp
        }
        if let value = dict["EnableCredentialInject"] as? Bool {
            self.enableCredentialInject = value
        }
    }
}

public class CredentialConfigItem : Tea.TeaModel {
    public var key: String?

    public var roles: [CredentialRole]?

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
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.roles != nil {
            var tmp : [Any] = []
            for k in self.roles! {
                tmp.append(k.toMap())
            }
            map["Roles"] = tmp
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Roles"] as? [Any?] {
            var tmp : [CredentialRole] = []
            for v in value {
                if v != nil {
                    var model = CredentialRole()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.roles = tmp
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class CredentialRole : Tea.TeaModel {
    public var assumeRoleFor: String?

    public var assumeUserInfo: AssumeUserInfo?

    public var policy: String?

    public var roleArn: String?

    public var roleType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.assumeUserInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.assumeRoleFor != nil {
            map["AssumeRoleFor"] = self.assumeRoleFor!
        }
        if self.assumeUserInfo != nil {
            map["AssumeUserInfo"] = self.assumeUserInfo?.toMap()
        }
        if self.policy != nil {
            map["Policy"] = self.policy!
        }
        if self.roleArn != nil {
            map["RoleArn"] = self.roleArn!
        }
        if self.roleType != nil {
            map["RoleType"] = self.roleType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AssumeRoleFor"] as? String {
            self.assumeRoleFor = value
        }
        if let value = dict["AssumeUserInfo"] as? [String: Any?] {
            var model = AssumeUserInfo()
            model.fromMap(value)
            self.assumeUserInfo = model
        }
        if let value = dict["Policy"] as? String {
            self.policy = value
        }
        if let value = dict["RoleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["RoleType"] as? String {
            self.roleType = value
        }
    }
}

public class DataJuicerConfig : Tea.TeaModel {
    public var commandType: String?

    public var enableResourceEstimation: Bool?

    public var executionMode: String?

    public var resourceLimit: ResourceLimit?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resourceLimit?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.commandType != nil {
            map["CommandType"] = self.commandType!
        }
        if self.enableResourceEstimation != nil {
            map["EnableResourceEstimation"] = self.enableResourceEstimation!
        }
        if self.executionMode != nil {
            map["ExecutionMode"] = self.executionMode!
        }
        if self.resourceLimit != nil {
            map["ResourceLimit"] = self.resourceLimit?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CommandType"] as? String {
            self.commandType = value
        }
        if let value = dict["EnableResourceEstimation"] as? Bool {
            self.enableResourceEstimation = value
        }
        if let value = dict["ExecutionMode"] as? String {
            self.executionMode = value
        }
        if let value = dict["ResourceLimit"] as? [String: Any?] {
            var model = ResourceLimit()
            model.fromMap(value)
            self.resourceLimit = model
        }
    }
}

public class DataSourceItem : Tea.TeaModel {
    public var dataSourceId: String?

    public var dataSourceType: String?

    public var description_: String?

    public var displayName: String?

    public var endpoint: String?

    public var fileSystemId: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public var mountPath: String?

    public var options: String?

    public var path: String?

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
        if self.dataSourceId != nil {
            map["DataSourceId"] = self.dataSourceId!
        }
        if self.dataSourceType != nil {
            map["DataSourceType"] = self.dataSourceType!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.endpoint != nil {
            map["Endpoint"] = self.endpoint!
        }
        if self.fileSystemId != nil {
            map["FileSystemId"] = self.fileSystemId!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.mountPath != nil {
            map["MountPath"] = self.mountPath!
        }
        if self.options != nil {
            map["Options"] = self.options!
        }
        if self.path != nil {
            map["Path"] = self.path!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DataSourceId"] as? String {
            self.dataSourceId = value
        }
        if let value = dict["DataSourceType"] as? String {
            self.dataSourceType = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["Endpoint"] as? String {
            self.endpoint = value
        }
        if let value = dict["FileSystemId"] as? String {
            self.fileSystemId = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["MountPath"] as? String {
            self.mountPath = value
        }
        if let value = dict["Options"] as? String {
            self.options = value
        }
        if let value = dict["Path"] as? String {
            self.path = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
    }
}

public class DebuggerConfig : Tea.TeaModel {
    public var content: String?

    public var debuggerConfigId: String?

    public var description_: String?

    public var displayName: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public override init() {
        super.init()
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
        if self.debuggerConfigId != nil {
            map["DebuggerConfigId"] = self.debuggerConfigId!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["DebuggerConfigId"] as? String {
            self.debuggerConfigId = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
    }
}

public class DebuggerJob : Tea.TeaModel {
    public var debuggerJobId: String?

    public var displayName: String?

    public var duration: String?

    public var gmtCreateTime: String?

    public var gmtFailedTime: String?

    public var gmtFinishTime: String?

    public var gmtRunningTime: String?

    public var gmtStoppedTime: String?

    public var gmtSubmittedTime: String?

    public var gmtSucceedTime: String?

    public var status: String?

    public var userId: String?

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
        if self.debuggerJobId != nil {
            map["DebuggerJobId"] = self.debuggerJobId!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.duration != nil {
            map["Duration"] = self.duration!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtFailedTime != nil {
            map["GmtFailedTime"] = self.gmtFailedTime!
        }
        if self.gmtFinishTime != nil {
            map["GmtFinishTime"] = self.gmtFinishTime!
        }
        if self.gmtRunningTime != nil {
            map["GmtRunningTime"] = self.gmtRunningTime!
        }
        if self.gmtStoppedTime != nil {
            map["GmtStoppedTime"] = self.gmtStoppedTime!
        }
        if self.gmtSubmittedTime != nil {
            map["GmtSubmittedTime"] = self.gmtSubmittedTime!
        }
        if self.gmtSucceedTime != nil {
            map["GmtSucceedTime"] = self.gmtSucceedTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        if self.workspaceName != nil {
            map["WorkspaceName"] = self.workspaceName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DebuggerJobId"] as? String {
            self.debuggerJobId = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["Duration"] as? String {
            self.duration = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtFailedTime"] as? String {
            self.gmtFailedTime = value
        }
        if let value = dict["GmtFinishTime"] as? String {
            self.gmtFinishTime = value
        }
        if let value = dict["GmtRunningTime"] as? String {
            self.gmtRunningTime = value
        }
        if let value = dict["GmtStoppedTime"] as? String {
            self.gmtStoppedTime = value
        }
        if let value = dict["GmtSubmittedTime"] as? String {
            self.gmtSubmittedTime = value
        }
        if let value = dict["GmtSucceedTime"] as? String {
            self.gmtSucceedTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["WorkspaceName"] as? String {
            self.workspaceName = value
        }
    }
}

public class DebuggerJobIssue : Tea.TeaModel {
    public var debuggerJobIssue: String?

    public var gmtCreateTime: String?

    public var jobDebuggerIssueId: String?

    public var jobId: String?

    public var reasonCode: String?

    public var reasonMessage: String?

    public var ruleName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.debuggerJobIssue != nil {
            map["DebuggerJobIssue"] = self.debuggerJobIssue!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.jobDebuggerIssueId != nil {
            map["JobDebuggerIssueId"] = self.jobDebuggerIssueId!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.reasonCode != nil {
            map["ReasonCode"] = self.reasonCode!
        }
        if self.reasonMessage != nil {
            map["ReasonMessage"] = self.reasonMessage!
        }
        if self.ruleName != nil {
            map["RuleName"] = self.ruleName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DebuggerJobIssue"] as? String {
            self.debuggerJobIssue = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["JobDebuggerIssueId"] as? String {
            self.jobDebuggerIssueId = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["ReasonCode"] as? String {
            self.reasonCode = value
        }
        if let value = dict["ReasonMessage"] as? String {
            self.reasonMessage = value
        }
        if let value = dict["RuleName"] as? String {
            self.ruleName = value
        }
    }
}

public class DebuggerResult : Tea.TeaModel {
    public var debuggerConfigContent: String?

    public var debuggerJobIssues: String?

    public var debuggerJobStatus: String?

    public var debuggerReportURL: String?

    public var jobDisplayName: String?

    public var jobId: String?

    public var jobUserId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.debuggerConfigContent != nil {
            map["DebuggerConfigContent"] = self.debuggerConfigContent!
        }
        if self.debuggerJobIssues != nil {
            map["DebuggerJobIssues"] = self.debuggerJobIssues!
        }
        if self.debuggerJobStatus != nil {
            map["DebuggerJobStatus"] = self.debuggerJobStatus!
        }
        if self.debuggerReportURL != nil {
            map["DebuggerReportURL"] = self.debuggerReportURL!
        }
        if self.jobDisplayName != nil {
            map["JobDisplayName"] = self.jobDisplayName!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.jobUserId != nil {
            map["JobUserId"] = self.jobUserId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DebuggerConfigContent"] as? String {
            self.debuggerConfigContent = value
        }
        if let value = dict["DebuggerJobIssues"] as? String {
            self.debuggerJobIssues = value
        }
        if let value = dict["DebuggerJobStatus"] as? String {
            self.debuggerJobStatus = value
        }
        if let value = dict["DebuggerReportURL"] as? String {
            self.debuggerReportURL = value
        }
        if let value = dict["JobDisplayName"] as? String {
            self.jobDisplayName = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["JobUserId"] as? String {
            self.jobUserId = value
        }
    }
}

public class DownloadJobResult : Tea.TeaModel {
    public var displayName: String?

    public var downloadJobId: String?

    public var downloadUrl: String?

    public var endTime: String?

    public var fileType: String?

    public var gmtCreated: String?

    public var gmtModified: String?

    public var logCount: Int32?

    public var podIds: [String]?

    public var podUids: [String]?

    public var sourceJobId: String?

    public var startTime: String?

    public var status: String?

    public var tenantId: String?

    public var type: String?

    public var urlExpireTime: String?

    public var userId: String?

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
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.downloadJobId != nil {
            map["DownloadJobId"] = self.downloadJobId!
        }
        if self.downloadUrl != nil {
            map["DownloadUrl"] = self.downloadUrl!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.fileType != nil {
            map["FileType"] = self.fileType!
        }
        if self.gmtCreated != nil {
            map["GmtCreated"] = self.gmtCreated!
        }
        if self.gmtModified != nil {
            map["GmtModified"] = self.gmtModified!
        }
        if self.logCount != nil {
            map["LogCount"] = self.logCount!
        }
        if self.podIds != nil {
            map["PodIds"] = self.podIds!
        }
        if self.podUids != nil {
            map["PodUids"] = self.podUids!
        }
        if self.sourceJobId != nil {
            map["SourceJobId"] = self.sourceJobId!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.tenantId != nil {
            map["TenantId"] = self.tenantId!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.urlExpireTime != nil {
            map["UrlExpireTime"] = self.urlExpireTime!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["DownloadJobId"] as? String {
            self.downloadJobId = value
        }
        if let value = dict["DownloadUrl"] as? String {
            self.downloadUrl = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["FileType"] as? String {
            self.fileType = value
        }
        if let value = dict["GmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["GmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["LogCount"] as? Int32 {
            self.logCount = value
        }
        if let value = dict["PodIds"] as? [String] {
            self.podIds = value
        }
        if let value = dict["PodUids"] as? [String] {
            self.podUids = value
        }
        if let value = dict["SourceJobId"] as? String {
            self.sourceJobId = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["TenantId"] as? String {
            self.tenantId = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["UrlExpireTime"] as? String {
            self.urlExpireTime = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class EcsSpec : Tea.TeaModel {
    public var acceleratorType: String?

    public var cpu: Int32?

    public var defaultGPUDriver: String?

    public var gpu: Int32?

    public var gpuMemory: Int32?

    public var gpuType: String?

    public var instanceType: String?

    public var isAvailable: Bool?

    public var memory: Int32?

    public var nonProtectSpotDiscount: Double?

    public var paymentTypes: [String]?

    public var resourceType: String?

    public var spotStockStatus: String?

    public var supportedGPUDrivers: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acceleratorType != nil {
            map["AcceleratorType"] = self.acceleratorType!
        }
        if self.cpu != nil {
            map["Cpu"] = self.cpu!
        }
        if self.defaultGPUDriver != nil {
            map["DefaultGPUDriver"] = self.defaultGPUDriver!
        }
        if self.gpu != nil {
            map["Gpu"] = self.gpu!
        }
        if self.gpuMemory != nil {
            map["GpuMemory"] = self.gpuMemory!
        }
        if self.gpuType != nil {
            map["GpuType"] = self.gpuType!
        }
        if self.instanceType != nil {
            map["InstanceType"] = self.instanceType!
        }
        if self.isAvailable != nil {
            map["IsAvailable"] = self.isAvailable!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        if self.nonProtectSpotDiscount != nil {
            map["NonProtectSpotDiscount"] = self.nonProtectSpotDiscount!
        }
        if self.paymentTypes != nil {
            map["PaymentTypes"] = self.paymentTypes!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.spotStockStatus != nil {
            map["SpotStockStatus"] = self.spotStockStatus!
        }
        if self.supportedGPUDrivers != nil {
            map["SupportedGPUDrivers"] = self.supportedGPUDrivers!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AcceleratorType"] as? String {
            self.acceleratorType = value
        }
        if let value = dict["Cpu"] as? Int32 {
            self.cpu = value
        }
        if let value = dict["DefaultGPUDriver"] as? String {
            self.defaultGPUDriver = value
        }
        if let value = dict["Gpu"] as? Int32 {
            self.gpu = value
        }
        if let value = dict["GpuMemory"] as? Int32 {
            self.gpuMemory = value
        }
        if let value = dict["GpuType"] as? String {
            self.gpuType = value
        }
        if let value = dict["InstanceType"] as? String {
            self.instanceType = value
        }
        if let value = dict["IsAvailable"] as? Bool {
            self.isAvailable = value
        }
        if let value = dict["Memory"] as? Int32 {
            self.memory = value
        }
        if let value = dict["NonProtectSpotDiscount"] as? Double {
            self.nonProtectSpotDiscount = value
        }
        if let value = dict["PaymentTypes"] as? [String] {
            self.paymentTypes = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["SpotStockStatus"] as? String {
            self.spotStockStatus = value
        }
        if let value = dict["SupportedGPUDrivers"] as? [String] {
            self.supportedGPUDrivers = value
        }
    }
}

public class ElasticSpotSpec : Tea.TeaModel {
    public var instanceType: String?

    public var spotDiscountLimit: Double?

    public var spotPriceLimit: Double?

    public var spotStrategy: String?

    public override init() {
        super.init()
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
            map["InstanceType"] = self.instanceType!
        }
        if self.spotDiscountLimit != nil {
            map["SpotDiscountLimit"] = self.spotDiscountLimit!
        }
        if self.spotPriceLimit != nil {
            map["SpotPriceLimit"] = self.spotPriceLimit!
        }
        if self.spotStrategy != nil {
            map["SpotStrategy"] = self.spotStrategy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InstanceType"] as? String {
            self.instanceType = value
        }
        if let value = dict["SpotDiscountLimit"] as? Double {
            self.spotDiscountLimit = value
        }
        if let value = dict["SpotPriceLimit"] as? Double {
            self.spotPriceLimit = value
        }
        if let value = dict["SpotStrategy"] as? String {
            self.spotStrategy = value
        }
    }
}

public class EnvVar : Tea.TeaModel {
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
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.value != nil {
            map["Value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Value"] as? String {
            self.value = value
        }
    }
}

public class EventInfo : Tea.TeaModel {
    public var content: String?

    public var id: String?

    public var podId: String?

    public var podUid: String?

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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.podUid != nil {
            map["PodUid"] = self.podUid!
        }
        if self.time != nil {
            map["Time"] = self.time!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["PodUid"] as? String {
            self.podUid = value
        }
        if let value = dict["Time"] as? String {
            self.time = value
        }
    }
}

public class ExtraPodSpec : Tea.TeaModel {
    public var initContainers: [ContainerSpec]?

    public var lifecycle: Lifecycle?

    public var mainContainerSecurityContext: SecurityContext?

    public var podAnnotations: [String: String]?

    public var podLabels: [String: String]?

    public var sharedVolumeMountPaths: [String]?

    public var sideCarContainers: [ContainerSpec]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.lifecycle?.validate()
        try self.mainContainerSecurityContext?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.initContainers != nil {
            var tmp : [Any] = []
            for k in self.initContainers! {
                tmp.append(k.toMap())
            }
            map["InitContainers"] = tmp
        }
        if self.lifecycle != nil {
            map["Lifecycle"] = self.lifecycle?.toMap()
        }
        if self.mainContainerSecurityContext != nil {
            map["MainContainerSecurityContext"] = self.mainContainerSecurityContext?.toMap()
        }
        if self.podAnnotations != nil {
            map["PodAnnotations"] = self.podAnnotations!
        }
        if self.podLabels != nil {
            map["PodLabels"] = self.podLabels!
        }
        if self.sharedVolumeMountPaths != nil {
            map["SharedVolumeMountPaths"] = self.sharedVolumeMountPaths!
        }
        if self.sideCarContainers != nil {
            var tmp : [Any] = []
            for k in self.sideCarContainers! {
                tmp.append(k.toMap())
            }
            map["SideCarContainers"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InitContainers"] as? [Any?] {
            var tmp : [ContainerSpec] = []
            for v in value {
                if v != nil {
                    var model = ContainerSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.initContainers = tmp
        }
        if let value = dict["Lifecycle"] as? [String: Any?] {
            var model = Lifecycle()
            model.fromMap(value)
            self.lifecycle = model
        }
        if let value = dict["MainContainerSecurityContext"] as? [String: Any?] {
            var model = SecurityContext()
            model.fromMap(value)
            self.mainContainerSecurityContext = model
        }
        if let value = dict["PodAnnotations"] as? [String: String] {
            self.podAnnotations = value
        }
        if let value = dict["PodLabels"] as? [String: String] {
            self.podLabels = value
        }
        if let value = dict["SharedVolumeMountPaths"] as? [String] {
            self.sharedVolumeMountPaths = value
        }
        if let value = dict["SideCarContainers"] as? [Any?] {
            var tmp : [ContainerSpec] = []
            for v in value {
                if v != nil {
                    var model = ContainerSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.sideCarContainers = tmp
        }
    }
}

public class FreeResourceClusterControlItem : Tea.TeaModel {
    public var clusterID: String?

    public var clusterName: String?

    public var crossClusters: Bool?

    public var enableFreeResource: Bool?

    public var freeResourceClusterControlId: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public var regionID: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clusterID != nil {
            map["ClusterID"] = self.clusterID!
        }
        if self.clusterName != nil {
            map["ClusterName"] = self.clusterName!
        }
        if self.crossClusters != nil {
            map["CrossClusters"] = self.crossClusters!
        }
        if self.enableFreeResource != nil {
            map["EnableFreeResource"] = self.enableFreeResource!
        }
        if self.freeResourceClusterControlId != nil {
            map["FreeResourceClusterControlId"] = self.freeResourceClusterControlId!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.regionID != nil {
            map["RegionID"] = self.regionID!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClusterID"] as? String {
            self.clusterID = value
        }
        if let value = dict["ClusterName"] as? String {
            self.clusterName = value
        }
        if let value = dict["CrossClusters"] as? Bool {
            self.crossClusters = value
        }
        if let value = dict["EnableFreeResource"] as? Bool {
            self.enableFreeResource = value
        }
        if let value = dict["FreeResourceClusterControlId"] as? String {
            self.freeResourceClusterControlId = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["RegionID"] as? String {
            self.regionID = value
        }
    }
}

public class FreeResourceDetail : Tea.TeaModel {
    public var amount: Int32?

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
        if self.amount != nil {
            map["Amount"] = self.amount!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Amount"] as? Int32 {
            self.amount = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
    }
}

public class FreeResourceItem : Tea.TeaModel {
    public var availableNumber: Int64?

    public var clusterID: String?

    public var clusterName: String?

    public var freeResourceId: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public var regionID: String?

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
        if self.availableNumber != nil {
            map["AvailableNumber"] = self.availableNumber!
        }
        if self.clusterID != nil {
            map["ClusterID"] = self.clusterID!
        }
        if self.clusterName != nil {
            map["ClusterName"] = self.clusterName!
        }
        if self.freeResourceId != nil {
            map["FreeResourceId"] = self.freeResourceId!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.regionID != nil {
            map["RegionID"] = self.regionID!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AvailableNumber"] as? Int64 {
            self.availableNumber = value
        }
        if let value = dict["ClusterID"] as? String {
            self.clusterID = value
        }
        if let value = dict["ClusterName"] as? String {
            self.clusterName = value
        }
        if let value = dict["FreeResourceId"] as? String {
            self.freeResourceId = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["RegionID"] as? String {
            self.regionID = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
    }
}

public class GPUDetail : Tea.TeaModel {
    public var GPU: String?

    public var GPUType: String?

    public var GPUTypeFullName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.GPU != nil {
            map["GPU"] = self.GPU!
        }
        if self.GPUType != nil {
            map["GPUType"] = self.GPUType!
        }
        if self.GPUTypeFullName != nil {
            map["GPUTypeFullName"] = self.GPUTypeFullName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GPU"] as? String {
            self.GPU = value
        }
        if let value = dict["GPUType"] as? String {
            self.GPUType = value
        }
        if let value = dict["GPUTypeFullName"] as? String {
            self.GPUTypeFullName = value
        }
    }
}

public class HotReplaceSpec : Tea.TeaModel {
    public var podNames: [String]?

    public var preparationTimeoutSeconds: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.podNames != nil {
            map["PodNames"] = self.podNames!
        }
        if self.preparationTimeoutSeconds != nil {
            map["PreparationTimeoutSeconds"] = self.preparationTimeoutSeconds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PodNames"] as? [String] {
            self.podNames = value
        }
        if let value = dict["PreparationTimeoutSeconds"] as? Int32 {
            self.preparationTimeoutSeconds = value
        }
    }
}

public class HyperNodeSchedulingConfig : Tea.TeaModel {
    public var minAvailable: Int32?

    public var qualityPolicy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.minAvailable != nil {
            map["MinAvailable"] = self.minAvailable!
        }
        if self.qualityPolicy != nil {
            map["QualityPolicy"] = self.qualityPolicy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MinAvailable"] as? Int32 {
            self.minAvailable = value
        }
        if let value = dict["QualityPolicy"] as? String {
            self.qualityPolicy = value
        }
    }
}

public class HyperNodeSpec : Tea.TeaModel {
    public var hyperNodeName: String?

    public var nodeNames: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.hyperNodeName != nil {
            map["HyperNodeName"] = self.hyperNodeName!
        }
        if self.nodeNames != nil {
            map["NodeNames"] = self.nodeNames!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["HyperNodeName"] as? String {
            self.hyperNodeName = value
        }
        if let value = dict["NodeNames"] as? String {
            self.nodeNames = value
        }
    }
}

public class ImageConfig : Tea.TeaModel {
    public var auth: String?

    public var dockerRegistry: String?

    public var imagePullPolicy: String?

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
        if self.auth != nil {
            map["Auth"] = self.auth!
        }
        if self.dockerRegistry != nil {
            map["DockerRegistry"] = self.dockerRegistry!
        }
        if self.imagePullPolicy != nil {
            map["ImagePullPolicy"] = self.imagePullPolicy!
        }
        if self.password != nil {
            map["Password"] = self.password!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Auth"] as? String {
            self.auth = value
        }
        if let value = dict["DockerRegistry"] as? String {
            self.dockerRegistry = value
        }
        if let value = dict["ImagePullPolicy"] as? String {
            self.imagePullPolicy = value
        }
        if let value = dict["Password"] as? String {
            self.password = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
    }
}

public class ImageItem : Tea.TeaModel {
    public var acceleratorType: String?

    public var authorId: String?

    public var framework: String?

    public var imageProviderType: String?

    public var imageTag: String?

    public var imageUrl: String?

    public var imageUrlVpc: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.acceleratorType != nil {
            map["AcceleratorType"] = self.acceleratorType!
        }
        if self.authorId != nil {
            map["AuthorId"] = self.authorId!
        }
        if self.framework != nil {
            map["Framework"] = self.framework!
        }
        if self.imageProviderType != nil {
            map["ImageProviderType"] = self.imageProviderType!
        }
        if self.imageTag != nil {
            map["ImageTag"] = self.imageTag!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.imageUrlVpc != nil {
            map["ImageUrlVpc"] = self.imageUrlVpc!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AcceleratorType"] as? String {
            self.acceleratorType = value
        }
        if let value = dict["AuthorId"] as? String {
            self.authorId = value
        }
        if let value = dict["Framework"] as? String {
            self.framework = value
        }
        if let value = dict["ImageProviderType"] as? String {
            self.imageProviderType = value
        }
        if let value = dict["ImageTag"] as? String {
            self.imageTag = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["ImageUrlVpc"] as? String {
            self.imageUrlVpc = value
        }
    }
}

public class JobDebuggerConfig : Tea.TeaModel {
    public var debuggerConfigContent: String?

    public var debuggerConfigId: String?

    public var gmtCreateTime: String?

    public var jobId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.debuggerConfigContent != nil {
            map["DebuggerConfigContent"] = self.debuggerConfigContent!
        }
        if self.debuggerConfigId != nil {
            map["DebuggerConfigId"] = self.debuggerConfigId!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DebuggerConfigContent"] as? String {
            self.debuggerConfigContent = value
        }
        if let value = dict["DebuggerConfigId"] as? String {
            self.debuggerConfigId = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
    }
}

public class JobElasticSpec : Tea.TeaModel {
    public var AIMasterDockerImage: String?

    public var AIMasterType: String?

    public var EDPMaxParallelism: Int32?

    public var EDPMinParallelism: Int32?

    public var elasticStrategy: String?

    public var enableAIMaster: Bool?

    public var enableEDP: Bool?

    public var enableElasticTraining: Bool?

    public var enablePsJobElasticPS: Bool?

    public var enablePsJobElasticWorker: Bool?

    public var enablePsResourceEstimate: Bool?

    public var maxParallelism: Int32?

    public var minParallelism: Int32?

    public var PSMaxParallelism: Int32?

    public var PSMinParallelism: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.AIMasterDockerImage != nil {
            map["AIMasterDockerImage"] = self.AIMasterDockerImage!
        }
        if self.AIMasterType != nil {
            map["AIMasterType"] = self.AIMasterType!
        }
        if self.EDPMaxParallelism != nil {
            map["EDPMaxParallelism"] = self.EDPMaxParallelism!
        }
        if self.EDPMinParallelism != nil {
            map["EDPMinParallelism"] = self.EDPMinParallelism!
        }
        if self.elasticStrategy != nil {
            map["ElasticStrategy"] = self.elasticStrategy!
        }
        if self.enableAIMaster != nil {
            map["EnableAIMaster"] = self.enableAIMaster!
        }
        if self.enableEDP != nil {
            map["EnableEDP"] = self.enableEDP!
        }
        if self.enableElasticTraining != nil {
            map["EnableElasticTraining"] = self.enableElasticTraining!
        }
        if self.enablePsJobElasticPS != nil {
            map["EnablePsJobElasticPS"] = self.enablePsJobElasticPS!
        }
        if self.enablePsJobElasticWorker != nil {
            map["EnablePsJobElasticWorker"] = self.enablePsJobElasticWorker!
        }
        if self.enablePsResourceEstimate != nil {
            map["EnablePsResourceEstimate"] = self.enablePsResourceEstimate!
        }
        if self.maxParallelism != nil {
            map["MaxParallelism"] = self.maxParallelism!
        }
        if self.minParallelism != nil {
            map["MinParallelism"] = self.minParallelism!
        }
        if self.PSMaxParallelism != nil {
            map["PSMaxParallelism"] = self.PSMaxParallelism!
        }
        if self.PSMinParallelism != nil {
            map["PSMinParallelism"] = self.PSMinParallelism!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AIMasterDockerImage"] as? String {
            self.AIMasterDockerImage = value
        }
        if let value = dict["AIMasterType"] as? String {
            self.AIMasterType = value
        }
        if let value = dict["EDPMaxParallelism"] as? Int32 {
            self.EDPMaxParallelism = value
        }
        if let value = dict["EDPMinParallelism"] as? Int32 {
            self.EDPMinParallelism = value
        }
        if let value = dict["ElasticStrategy"] as? String {
            self.elasticStrategy = value
        }
        if let value = dict["EnableAIMaster"] as? Bool {
            self.enableAIMaster = value
        }
        if let value = dict["EnableEDP"] as? Bool {
            self.enableEDP = value
        }
        if let value = dict["EnableElasticTraining"] as? Bool {
            self.enableElasticTraining = value
        }
        if let value = dict["EnablePsJobElasticPS"] as? Bool {
            self.enablePsJobElasticPS = value
        }
        if let value = dict["EnablePsJobElasticWorker"] as? Bool {
            self.enablePsJobElasticWorker = value
        }
        if let value = dict["EnablePsResourceEstimate"] as? Bool {
            self.enablePsResourceEstimate = value
        }
        if let value = dict["MaxParallelism"] as? Int32 {
            self.maxParallelism = value
        }
        if let value = dict["MinParallelism"] as? Int32 {
            self.minParallelism = value
        }
        if let value = dict["PSMaxParallelism"] as? Int32 {
            self.PSMaxParallelism = value
        }
        if let value = dict["PSMinParallelism"] as? Int32 {
            self.PSMinParallelism = value
        }
    }
}

public class JobItem : Tea.TeaModel {
    public class CodeSource : Tea.TeaModel {
        public var branch: String?

        public var codeSourceId: String?

        public var commit: String?

        public var mountPath: String?

        public override init() {
            super.init()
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
                map["Branch"] = self.branch!
            }
            if self.codeSourceId != nil {
                map["CodeSourceId"] = self.codeSourceId!
            }
            if self.commit != nil {
                map["Commit"] = self.commit!
            }
            if self.mountPath != nil {
                map["MountPath"] = self.mountPath!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Branch"] as? String {
                self.branch = value
            }
            if let value = dict["CodeSourceId"] as? String {
                self.codeSourceId = value
            }
            if let value = dict["Commit"] as? String {
                self.commit = value
            }
            if let value = dict["MountPath"] as? String {
                self.mountPath = value
            }
        }
    }
    public class DataSources : Tea.TeaModel {
        public var dataSourceId: String?

        public var mountPath: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.dataSourceId != nil {
                map["DataSourceId"] = self.dataSourceId!
            }
            if self.mountPath != nil {
                map["MountPath"] = self.mountPath!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DataSourceId"] as? String {
                self.dataSourceId = value
            }
            if let value = dict["MountPath"] as? String {
                self.mountPath = value
            }
        }
    }
    public class UserVpc : Tea.TeaModel {
        public var defaultRoute: String?

        public var extendedCidrs: [String]?

        public var securityGroupId: String?

        public var switchId: String?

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
            if self.defaultRoute != nil {
                map["DefaultRoute"] = self.defaultRoute!
            }
            if self.extendedCidrs != nil {
                map["ExtendedCidrs"] = self.extendedCidrs!
            }
            if self.securityGroupId != nil {
                map["SecurityGroupId"] = self.securityGroupId!
            }
            if self.switchId != nil {
                map["SwitchId"] = self.switchId!
            }
            if self.vpcId != nil {
                map["VpcId"] = self.vpcId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DefaultRoute"] as? String {
                self.defaultRoute = value
            }
            if let value = dict["ExtendedCidrs"] as? [String] {
                self.extendedCidrs = value
            }
            if let value = dict["SecurityGroupId"] as? String {
                self.securityGroupId = value
            }
            if let value = dict["SwitchId"] as? String {
                self.switchId = value
            }
            if let value = dict["VpcId"] as? String {
                self.vpcId = value
            }
        }
    }
    public var accessibility: String?

    public var clusterId: String?

    public var codeSource: JobItem.CodeSource?

    public var credentialConfig: CredentialConfig?

    public var dataSources: [JobItem.DataSources]?

    public var displayName: String?

    public var duration: Int64?

    public var elasticSpec: JobElasticSpec?

    public var enablePreemptibleJob: Bool?

    public var enabledDebugger: Bool?

    public var envs: [String: String]?

    public var gmtCreateTime: String?

    public var gmtFailedTime: String?

    public var gmtFinishTime: String?

    public var gmtModifiedTime: String?

    public var gmtRunningTime: String?

    public var gmtStoppedTime: String?

    public var gmtSubmittedTime: String?

    public var gmtSuccessedTime: String?

    public var isDeleted: Bool?

    public var jobId: String?

    public var jobMaxRunningTimeMinutes: Int64?

    public var jobReplicaStatuses: [JobReplicaStatus]?

    public var jobSpecs: [JobSpec]?

    public var jobType: String?

    public var nodeCount: String?

    public var nodeNames: [String]?

    public var pods: [PodItem]?

    public var priority: Int32?

    public var reasonCode: String?

    public var reasonMessage: String?

    public var requestCPU: Int64?

    public var requestGPU: String?

    public var requestMemory: String?

    public var resourceId: String?

    public var resourceLevel: String?

    public var resourceName: String?

    public var resourceQuotaName: String?

    public var resourceType: String?

    public var restartTimes: String?

    public var retryCount: Int32?

    public var runningDuration: Double?

    public var schedulingStrategy: String?

    public var settings: JobSettings?

    public var status: String?

    public var statusHistory: [StatusTransitionItem]?

    public var subStatus: String?

    public var successPolicy: String?

    public var systemEnvs: [String: String]?

    public var templateId: String?

    public var templateName: String?

    public var tenantId: String?

    public var thirdpartyLibDir: String?

    public var thirdpartyLibs: [String]?

    public var useOversoldResource: Bool?

    public var userCommand: String?

    public var userId: String?

    public var userScript: String?

    public var userVpc: JobItem.UserVpc?

    public var username: String?

    public var workingDir: String?

    public var workspaceId: String?

    public var workspaceName: String?

    public var supportedProfilingTypes: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.codeSource?.validate()
        try self.credentialConfig?.validate()
        try self.elasticSpec?.validate()
        try self.settings?.validate()
        try self.userVpc?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.clusterId != nil {
            map["ClusterId"] = self.clusterId!
        }
        if self.codeSource != nil {
            map["CodeSource"] = self.codeSource?.toMap()
        }
        if self.credentialConfig != nil {
            map["CredentialConfig"] = self.credentialConfig?.toMap()
        }
        if self.dataSources != nil {
            var tmp : [Any] = []
            for k in self.dataSources! {
                tmp.append(k.toMap())
            }
            map["DataSources"] = tmp
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.duration != nil {
            map["Duration"] = self.duration!
        }
        if self.elasticSpec != nil {
            map["ElasticSpec"] = self.elasticSpec?.toMap()
        }
        if self.enablePreemptibleJob != nil {
            map["EnablePreemptibleJob"] = self.enablePreemptibleJob!
        }
        if self.enabledDebugger != nil {
            map["EnabledDebugger"] = self.enabledDebugger!
        }
        if self.envs != nil {
            map["Envs"] = self.envs!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtFailedTime != nil {
            map["GmtFailedTime"] = self.gmtFailedTime!
        }
        if self.gmtFinishTime != nil {
            map["GmtFinishTime"] = self.gmtFinishTime!
        }
        if self.gmtModifiedTime != nil {
            map["GmtModifiedTime"] = self.gmtModifiedTime!
        }
        if self.gmtRunningTime != nil {
            map["GmtRunningTime"] = self.gmtRunningTime!
        }
        if self.gmtStoppedTime != nil {
            map["GmtStoppedTime"] = self.gmtStoppedTime!
        }
        if self.gmtSubmittedTime != nil {
            map["GmtSubmittedTime"] = self.gmtSubmittedTime!
        }
        if self.gmtSuccessedTime != nil {
            map["GmtSuccessedTime"] = self.gmtSuccessedTime!
        }
        if self.isDeleted != nil {
            map["IsDeleted"] = self.isDeleted!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.jobMaxRunningTimeMinutes != nil {
            map["JobMaxRunningTimeMinutes"] = self.jobMaxRunningTimeMinutes!
        }
        if self.jobReplicaStatuses != nil {
            var tmp : [Any] = []
            for k in self.jobReplicaStatuses! {
                tmp.append(k.toMap())
            }
            map["JobReplicaStatuses"] = tmp
        }
        if self.jobSpecs != nil {
            var tmp : [Any] = []
            for k in self.jobSpecs! {
                tmp.append(k.toMap())
            }
            map["JobSpecs"] = tmp
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.nodeCount != nil {
            map["NodeCount"] = self.nodeCount!
        }
        if self.nodeNames != nil {
            map["NodeNames"] = self.nodeNames!
        }
        if self.pods != nil {
            var tmp : [Any] = []
            for k in self.pods! {
                tmp.append(k.toMap())
            }
            map["Pods"] = tmp
        }
        if self.priority != nil {
            map["Priority"] = self.priority!
        }
        if self.reasonCode != nil {
            map["ReasonCode"] = self.reasonCode!
        }
        if self.reasonMessage != nil {
            map["ReasonMessage"] = self.reasonMessage!
        }
        if self.requestCPU != nil {
            map["RequestCPU"] = self.requestCPU!
        }
        if self.requestGPU != nil {
            map["RequestGPU"] = self.requestGPU!
        }
        if self.requestMemory != nil {
            map["RequestMemory"] = self.requestMemory!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceLevel != nil {
            map["ResourceLevel"] = self.resourceLevel!
        }
        if self.resourceName != nil {
            map["ResourceName"] = self.resourceName!
        }
        if self.resourceQuotaName != nil {
            map["ResourceQuotaName"] = self.resourceQuotaName!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.restartTimes != nil {
            map["RestartTimes"] = self.restartTimes!
        }
        if self.retryCount != nil {
            map["RetryCount"] = self.retryCount!
        }
        if self.runningDuration != nil {
            map["RunningDuration"] = self.runningDuration!
        }
        if self.schedulingStrategy != nil {
            map["SchedulingStrategy"] = self.schedulingStrategy!
        }
        if self.settings != nil {
            map["Settings"] = self.settings?.toMap()
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.statusHistory != nil {
            var tmp : [Any] = []
            for k in self.statusHistory! {
                tmp.append(k.toMap())
            }
            map["StatusHistory"] = tmp
        }
        if self.subStatus != nil {
            map["SubStatus"] = self.subStatus!
        }
        if self.successPolicy != nil {
            map["SuccessPolicy"] = self.successPolicy!
        }
        if self.systemEnvs != nil {
            map["SystemEnvs"] = self.systemEnvs!
        }
        if self.templateId != nil {
            map["TemplateId"] = self.templateId!
        }
        if self.templateName != nil {
            map["TemplateName"] = self.templateName!
        }
        if self.tenantId != nil {
            map["TenantId"] = self.tenantId!
        }
        if self.thirdpartyLibDir != nil {
            map["ThirdpartyLibDir"] = self.thirdpartyLibDir!
        }
        if self.thirdpartyLibs != nil {
            map["ThirdpartyLibs"] = self.thirdpartyLibs!
        }
        if self.useOversoldResource != nil {
            map["UseOversoldResource"] = self.useOversoldResource!
        }
        if self.userCommand != nil {
            map["UserCommand"] = self.userCommand!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.userScript != nil {
            map["UserScript"] = self.userScript!
        }
        if self.userVpc != nil {
            map["UserVpc"] = self.userVpc?.toMap()
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.workingDir != nil {
            map["WorkingDir"] = self.workingDir!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        if self.workspaceName != nil {
            map["WorkspaceName"] = self.workspaceName!
        }
        if self.supportedProfilingTypes != nil {
            map["supportedProfilingTypes"] = self.supportedProfilingTypes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["ClusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["CodeSource"] as? [String: Any?] {
            var model = JobItem.CodeSource()
            model.fromMap(value)
            self.codeSource = model
        }
        if let value = dict["CredentialConfig"] as? [String: Any?] {
            var model = CredentialConfig()
            model.fromMap(value)
            self.credentialConfig = model
        }
        if let value = dict["DataSources"] as? [Any?] {
            var tmp : [JobItem.DataSources] = []
            for v in value {
                if v != nil {
                    var model = JobItem.DataSources()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.dataSources = tmp
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["Duration"] as? Int64 {
            self.duration = value
        }
        if let value = dict["ElasticSpec"] as? [String: Any?] {
            var model = JobElasticSpec()
            model.fromMap(value)
            self.elasticSpec = model
        }
        if let value = dict["EnablePreemptibleJob"] as? Bool {
            self.enablePreemptibleJob = value
        }
        if let value = dict["EnabledDebugger"] as? Bool {
            self.enabledDebugger = value
        }
        if let value = dict["Envs"] as? [String: String] {
            self.envs = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtFailedTime"] as? String {
            self.gmtFailedTime = value
        }
        if let value = dict["GmtFinishTime"] as? String {
            self.gmtFinishTime = value
        }
        if let value = dict["GmtModifiedTime"] as? String {
            self.gmtModifiedTime = value
        }
        if let value = dict["GmtRunningTime"] as? String {
            self.gmtRunningTime = value
        }
        if let value = dict["GmtStoppedTime"] as? String {
            self.gmtStoppedTime = value
        }
        if let value = dict["GmtSubmittedTime"] as? String {
            self.gmtSubmittedTime = value
        }
        if let value = dict["GmtSuccessedTime"] as? String {
            self.gmtSuccessedTime = value
        }
        if let value = dict["IsDeleted"] as? Bool {
            self.isDeleted = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["JobMaxRunningTimeMinutes"] as? Int64 {
            self.jobMaxRunningTimeMinutes = value
        }
        if let value = dict["JobReplicaStatuses"] as? [Any?] {
            var tmp : [JobReplicaStatus] = []
            for v in value {
                if v != nil {
                    var model = JobReplicaStatus()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobReplicaStatuses = tmp
        }
        if let value = dict["JobSpecs"] as? [Any?] {
            var tmp : [JobSpec] = []
            for v in value {
                if v != nil {
                    var model = JobSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobSpecs = tmp
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["NodeCount"] as? String {
            self.nodeCount = value
        }
        if let value = dict["NodeNames"] as? [String] {
            self.nodeNames = value
        }
        if let value = dict["Pods"] as? [Any?] {
            var tmp : [PodItem] = []
            for v in value {
                if v != nil {
                    var model = PodItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.pods = tmp
        }
        if let value = dict["Priority"] as? Int32 {
            self.priority = value
        }
        if let value = dict["ReasonCode"] as? String {
            self.reasonCode = value
        }
        if let value = dict["ReasonMessage"] as? String {
            self.reasonMessage = value
        }
        if let value = dict["RequestCPU"] as? Int64 {
            self.requestCPU = value
        }
        if let value = dict["RequestGPU"] as? String {
            self.requestGPU = value
        }
        if let value = dict["RequestMemory"] as? String {
            self.requestMemory = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["ResourceLevel"] as? String {
            self.resourceLevel = value
        }
        if let value = dict["ResourceName"] as? String {
            self.resourceName = value
        }
        if let value = dict["ResourceQuotaName"] as? String {
            self.resourceQuotaName = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["RestartTimes"] as? String {
            self.restartTimes = value
        }
        if let value = dict["RetryCount"] as? Int32 {
            self.retryCount = value
        }
        if let value = dict["RunningDuration"] as? Double {
            self.runningDuration = value
        }
        if let value = dict["SchedulingStrategy"] as? String {
            self.schedulingStrategy = value
        }
        if let value = dict["Settings"] as? [String: Any?] {
            var model = JobSettings()
            model.fromMap(value)
            self.settings = model
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["StatusHistory"] as? [Any?] {
            var tmp : [StatusTransitionItem] = []
            for v in value {
                if v != nil {
                    var model = StatusTransitionItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.statusHistory = tmp
        }
        if let value = dict["SubStatus"] as? String {
            self.subStatus = value
        }
        if let value = dict["SuccessPolicy"] as? String {
            self.successPolicy = value
        }
        if let value = dict["SystemEnvs"] as? [String: String] {
            self.systemEnvs = value
        }
        if let value = dict["TemplateId"] as? String {
            self.templateId = value
        }
        if let value = dict["TemplateName"] as? String {
            self.templateName = value
        }
        if let value = dict["TenantId"] as? String {
            self.tenantId = value
        }
        if let value = dict["ThirdpartyLibDir"] as? String {
            self.thirdpartyLibDir = value
        }
        if let value = dict["ThirdpartyLibs"] as? [String] {
            self.thirdpartyLibs = value
        }
        if let value = dict["UseOversoldResource"] as? Bool {
            self.useOversoldResource = value
        }
        if let value = dict["UserCommand"] as? String {
            self.userCommand = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["UserScript"] as? String {
            self.userScript = value
        }
        if let value = dict["UserVpc"] as? [String: Any?] {
            var model = JobItem.UserVpc()
            model.fromMap(value)
            self.userVpc = model
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["WorkingDir"] as? String {
            self.workingDir = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["WorkspaceName"] as? String {
            self.workspaceName = value
        }
        if let value = dict["supportedProfilingTypes"] as? String {
            self.supportedProfilingTypes = value
        }
    }
}

public class JobReplicaStatus : Tea.TeaModel {
    public var active: Int32?

    public var currentSpotInstanceType: String?

    public var dequeued: Int32?

    public var estimatedAutoScalingSpec: AutoScalingSpec?

    public var estimatedPodCount: Int64?

    public var estimatedResourceConfig: ResourceConfig?

    public var queuing: Int32?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.estimatedAutoScalingSpec?.validate()
        try self.estimatedResourceConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.active != nil {
            map["Active"] = self.active!
        }
        if self.currentSpotInstanceType != nil {
            map["CurrentSpotInstanceType"] = self.currentSpotInstanceType!
        }
        if self.dequeued != nil {
            map["Dequeued"] = self.dequeued!
        }
        if self.estimatedAutoScalingSpec != nil {
            map["EstimatedAutoScalingSpec"] = self.estimatedAutoScalingSpec?.toMap()
        }
        if self.estimatedPodCount != nil {
            map["EstimatedPodCount"] = self.estimatedPodCount!
        }
        if self.estimatedResourceConfig != nil {
            map["EstimatedResourceConfig"] = self.estimatedResourceConfig?.toMap()
        }
        if self.queuing != nil {
            map["Queuing"] = self.queuing!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Active"] as? Int32 {
            self.active = value
        }
        if let value = dict["CurrentSpotInstanceType"] as? String {
            self.currentSpotInstanceType = value
        }
        if let value = dict["Dequeued"] as? Int32 {
            self.dequeued = value
        }
        if let value = dict["EstimatedAutoScalingSpec"] as? [String: Any?] {
            var model = AutoScalingSpec()
            model.fromMap(value)
            self.estimatedAutoScalingSpec = model
        }
        if let value = dict["EstimatedPodCount"] as? Int64 {
            self.estimatedPodCount = value
        }
        if let value = dict["EstimatedResourceConfig"] as? [String: Any?] {
            var model = ResourceConfig()
            model.fromMap(value)
            self.estimatedResourceConfig = model
        }
        if let value = dict["Queuing"] as? Int32 {
            self.queuing = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class JobSettings : Tea.TeaModel {
    public class PerfTracker : Tea.TeaModel {
        public var enabled: Bool?

        public var endStep: Int64?

        public var params: String?

        public var startStep: Int64?

        public override init() {
            super.init()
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
                map["Enabled"] = self.enabled!
            }
            if self.endStep != nil {
                map["EndStep"] = self.endStep!
            }
            if self.params != nil {
                map["Params"] = self.params!
            }
            if self.startStep != nil {
                map["StartStep"] = self.startStep!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Enabled"] as? Bool {
                self.enabled = value
            }
            if let value = dict["EndStep"] as? Int64 {
                self.endStep = value
            }
            if let value = dict["Params"] as? String {
                self.params = value
            }
            if let value = dict["StartStep"] as? Int64 {
                self.startStep = value
            }
        }
    }
    public var advancedSettings: [String: Any]?

    public var allocateAllRDMADevices: Bool?

    public var allowUnschedulableNodes: Bool?

    public var businessUserId: String?

    public var caller: String?

    public var crossAccountVpcs: [UserVpc]?

    public var dataJuicerConfig: DataJuicerConfig?

    public var disableEcsStockCheck: Bool?

    public var driver: String?

    public var elasticSpotJobMaxRestartTimes: Int32?

    public var enableCPUAffinity: Bool?

    public var enableDSWDev: Bool?

    public var enableErrorMonitoringInAIMaster: Bool?

    public var enableIntraJobSSH: Bool?

    public var enableOssAppend: Bool?

    public var enableRDMA: Bool?

    public var enableSanityCheck: Bool?

    public var enableTideResource: Bool?

    public var errorMonitoringArgs: String?

    public var jobReservedMinutes: Int32?

    public var jobReservedPolicy: String?

    public var modelConfig: ModelConfig?

    public var oversoldType: String?

    public var perfTracker: JobSettings.PerfTracker?

    public var pipelineId: String?

    public var sanityCheckArgs: String?

    public var shell: String?

    public var tags: [String: String]?

    public var terminationGracePeriodSeconds: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.dataJuicerConfig?.validate()
        try self.modelConfig?.validate()
        try self.perfTracker?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.advancedSettings != nil {
            map["AdvancedSettings"] = self.advancedSettings!
        }
        if self.allocateAllRDMADevices != nil {
            map["AllocateAllRDMADevices"] = self.allocateAllRDMADevices!
        }
        if self.allowUnschedulableNodes != nil {
            map["AllowUnschedulableNodes"] = self.allowUnschedulableNodes!
        }
        if self.businessUserId != nil {
            map["BusinessUserId"] = self.businessUserId!
        }
        if self.caller != nil {
            map["Caller"] = self.caller!
        }
        if self.crossAccountVpcs != nil {
            var tmp : [Any] = []
            for k in self.crossAccountVpcs! {
                tmp.append(k.toMap())
            }
            map["CrossAccountVpcs"] = tmp
        }
        if self.dataJuicerConfig != nil {
            map["DataJuicerConfig"] = self.dataJuicerConfig?.toMap()
        }
        if self.disableEcsStockCheck != nil {
            map["DisableEcsStockCheck"] = self.disableEcsStockCheck!
        }
        if self.driver != nil {
            map["Driver"] = self.driver!
        }
        if self.elasticSpotJobMaxRestartTimes != nil {
            map["ElasticSpotJobMaxRestartTimes"] = self.elasticSpotJobMaxRestartTimes!
        }
        if self.enableCPUAffinity != nil {
            map["EnableCPUAffinity"] = self.enableCPUAffinity!
        }
        if self.enableDSWDev != nil {
            map["EnableDSWDev"] = self.enableDSWDev!
        }
        if self.enableErrorMonitoringInAIMaster != nil {
            map["EnableErrorMonitoringInAIMaster"] = self.enableErrorMonitoringInAIMaster!
        }
        if self.enableIntraJobSSH != nil {
            map["EnableIntraJobSSH"] = self.enableIntraJobSSH!
        }
        if self.enableOssAppend != nil {
            map["EnableOssAppend"] = self.enableOssAppend!
        }
        if self.enableRDMA != nil {
            map["EnableRDMA"] = self.enableRDMA!
        }
        if self.enableSanityCheck != nil {
            map["EnableSanityCheck"] = self.enableSanityCheck!
        }
        if self.enableTideResource != nil {
            map["EnableTideResource"] = self.enableTideResource!
        }
        if self.errorMonitoringArgs != nil {
            map["ErrorMonitoringArgs"] = self.errorMonitoringArgs!
        }
        if self.jobReservedMinutes != nil {
            map["JobReservedMinutes"] = self.jobReservedMinutes!
        }
        if self.jobReservedPolicy != nil {
            map["JobReservedPolicy"] = self.jobReservedPolicy!
        }
        if self.modelConfig != nil {
            map["ModelConfig"] = self.modelConfig?.toMap()
        }
        if self.oversoldType != nil {
            map["OversoldType"] = self.oversoldType!
        }
        if self.perfTracker != nil {
            map["PerfTracker"] = self.perfTracker?.toMap()
        }
        if self.pipelineId != nil {
            map["PipelineId"] = self.pipelineId!
        }
        if self.sanityCheckArgs != nil {
            map["SanityCheckArgs"] = self.sanityCheckArgs!
        }
        if self.shell != nil {
            map["Shell"] = self.shell!
        }
        if self.tags != nil {
            map["Tags"] = self.tags!
        }
        if self.terminationGracePeriodSeconds != nil {
            map["TerminationGracePeriodSeconds"] = self.terminationGracePeriodSeconds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AdvancedSettings"] as? [String: Any] {
            self.advancedSettings = value
        }
        if let value = dict["AllocateAllRDMADevices"] as? Bool {
            self.allocateAllRDMADevices = value
        }
        if let value = dict["AllowUnschedulableNodes"] as? Bool {
            self.allowUnschedulableNodes = value
        }
        if let value = dict["BusinessUserId"] as? String {
            self.businessUserId = value
        }
        if let value = dict["Caller"] as? String {
            self.caller = value
        }
        if let value = dict["CrossAccountVpcs"] as? [Any?] {
            var tmp : [UserVpc] = []
            for v in value {
                if v != nil {
                    var model = UserVpc()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.crossAccountVpcs = tmp
        }
        if let value = dict["DataJuicerConfig"] as? [String: Any?] {
            var model = DataJuicerConfig()
            model.fromMap(value)
            self.dataJuicerConfig = model
        }
        if let value = dict["DisableEcsStockCheck"] as? Bool {
            self.disableEcsStockCheck = value
        }
        if let value = dict["Driver"] as? String {
            self.driver = value
        }
        if let value = dict["ElasticSpotJobMaxRestartTimes"] as? Int32 {
            self.elasticSpotJobMaxRestartTimes = value
        }
        if let value = dict["EnableCPUAffinity"] as? Bool {
            self.enableCPUAffinity = value
        }
        if let value = dict["EnableDSWDev"] as? Bool {
            self.enableDSWDev = value
        }
        if let value = dict["EnableErrorMonitoringInAIMaster"] as? Bool {
            self.enableErrorMonitoringInAIMaster = value
        }
        if let value = dict["EnableIntraJobSSH"] as? Bool {
            self.enableIntraJobSSH = value
        }
        if let value = dict["EnableOssAppend"] as? Bool {
            self.enableOssAppend = value
        }
        if let value = dict["EnableRDMA"] as? Bool {
            self.enableRDMA = value
        }
        if let value = dict["EnableSanityCheck"] as? Bool {
            self.enableSanityCheck = value
        }
        if let value = dict["EnableTideResource"] as? Bool {
            self.enableTideResource = value
        }
        if let value = dict["ErrorMonitoringArgs"] as? String {
            self.errorMonitoringArgs = value
        }
        if let value = dict["JobReservedMinutes"] as? Int32 {
            self.jobReservedMinutes = value
        }
        if let value = dict["JobReservedPolicy"] as? String {
            self.jobReservedPolicy = value
        }
        if let value = dict["ModelConfig"] as? [String: Any?] {
            var model = ModelConfig()
            model.fromMap(value)
            self.modelConfig = model
        }
        if let value = dict["OversoldType"] as? String {
            self.oversoldType = value
        }
        if let value = dict["PerfTracker"] as? [String: Any?] {
            var model = JobSettings.PerfTracker()
            model.fromMap(value)
            self.perfTracker = model
        }
        if let value = dict["PipelineId"] as? String {
            self.pipelineId = value
        }
        if let value = dict["SanityCheckArgs"] as? String {
            self.sanityCheckArgs = value
        }
        if let value = dict["Shell"] as? String {
            self.shell = value
        }
        if let value = dict["Tags"] as? [String: String] {
            self.tags = value
        }
        if let value = dict["TerminationGracePeriodSeconds"] as? Int64 {
            self.terminationGracePeriodSeconds = value
        }
    }
}

public class JobSpec : Tea.TeaModel {
    public var assignNodeSpec: AssignNodeSpec?

    public var autoScalingSpec: AutoScalingSpec?

    public var considerInSuccessPolicy: Bool?

    public var driver: String?

    public var ecsSpec: String?

    public var elasticSpotSpecs: [ElasticSpotSpec]?

    public var extraPodSpec: ExtraPodSpec?

    public var hyperNodeSchedulingConfig: HyperNodeSchedulingConfig?

    public var image: String?

    public var imageConfig: ImageConfig?

    public var isCheif: Bool?

    public var isChief: Bool?

    public var localMountSpecs: [LocalMountSpec]?

    public var oversoldType: String?

    public var podCount: Int64?

    public var quotaId: String?

    public var resourceConfig: ResourceConfig?

    public var restartPolicy: String?

    public var restartScope: String?

    public var serviceSpec: ServiceSpec?

    public var spotSpec: SpotSpec?

    public var startupDependencies: [StartupDependency]?

    public var systemDisk: SystemDisk?

    public var type: String?

    public var useSpotInstance: Bool?

    public var userCommand: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.assignNodeSpec?.validate()
        try self.autoScalingSpec?.validate()
        try self.extraPodSpec?.validate()
        try self.hyperNodeSchedulingConfig?.validate()
        try self.imageConfig?.validate()
        try self.resourceConfig?.validate()
        try self.serviceSpec?.validate()
        try self.spotSpec?.validate()
        try self.systemDisk?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.assignNodeSpec != nil {
            map["AssignNodeSpec"] = self.assignNodeSpec?.toMap()
        }
        if self.autoScalingSpec != nil {
            map["AutoScalingSpec"] = self.autoScalingSpec?.toMap()
        }
        if self.considerInSuccessPolicy != nil {
            map["ConsiderInSuccessPolicy"] = self.considerInSuccessPolicy!
        }
        if self.driver != nil {
            map["Driver"] = self.driver!
        }
        if self.ecsSpec != nil {
            map["EcsSpec"] = self.ecsSpec!
        }
        if self.elasticSpotSpecs != nil {
            var tmp : [Any] = []
            for k in self.elasticSpotSpecs! {
                tmp.append(k.toMap())
            }
            map["ElasticSpotSpecs"] = tmp
        }
        if self.extraPodSpec != nil {
            map["ExtraPodSpec"] = self.extraPodSpec?.toMap()
        }
        if self.hyperNodeSchedulingConfig != nil {
            map["HyperNodeSchedulingConfig"] = self.hyperNodeSchedulingConfig?.toMap()
        }
        if self.image != nil {
            map["Image"] = self.image!
        }
        if self.imageConfig != nil {
            map["ImageConfig"] = self.imageConfig?.toMap()
        }
        if self.isCheif != nil {
            map["IsCheif"] = self.isCheif!
        }
        if self.isChief != nil {
            map["IsChief"] = self.isChief!
        }
        if self.localMountSpecs != nil {
            var tmp : [Any] = []
            for k in self.localMountSpecs! {
                tmp.append(k.toMap())
            }
            map["LocalMountSpecs"] = tmp
        }
        if self.oversoldType != nil {
            map["OversoldType"] = self.oversoldType!
        }
        if self.podCount != nil {
            map["PodCount"] = self.podCount!
        }
        if self.quotaId != nil {
            map["QuotaId"] = self.quotaId!
        }
        if self.resourceConfig != nil {
            map["ResourceConfig"] = self.resourceConfig?.toMap()
        }
        if self.restartPolicy != nil {
            map["RestartPolicy"] = self.restartPolicy!
        }
        if self.restartScope != nil {
            map["RestartScope"] = self.restartScope!
        }
        if self.serviceSpec != nil {
            map["ServiceSpec"] = self.serviceSpec?.toMap()
        }
        if self.spotSpec != nil {
            map["SpotSpec"] = self.spotSpec?.toMap()
        }
        if self.startupDependencies != nil {
            var tmp : [Any] = []
            for k in self.startupDependencies! {
                tmp.append(k.toMap())
            }
            map["StartupDependencies"] = tmp
        }
        if self.systemDisk != nil {
            map["SystemDisk"] = self.systemDisk?.toMap()
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.useSpotInstance != nil {
            map["UseSpotInstance"] = self.useSpotInstance!
        }
        if self.userCommand != nil {
            map["UserCommand"] = self.userCommand!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AssignNodeSpec"] as? [String: Any?] {
            var model = AssignNodeSpec()
            model.fromMap(value)
            self.assignNodeSpec = model
        }
        if let value = dict["AutoScalingSpec"] as? [String: Any?] {
            var model = AutoScalingSpec()
            model.fromMap(value)
            self.autoScalingSpec = model
        }
        if let value = dict["ConsiderInSuccessPolicy"] as? Bool {
            self.considerInSuccessPolicy = value
        }
        if let value = dict["Driver"] as? String {
            self.driver = value
        }
        if let value = dict["EcsSpec"] as? String {
            self.ecsSpec = value
        }
        if let value = dict["ElasticSpotSpecs"] as? [Any?] {
            var tmp : [ElasticSpotSpec] = []
            for v in value {
                if v != nil {
                    var model = ElasticSpotSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.elasticSpotSpecs = tmp
        }
        if let value = dict["ExtraPodSpec"] as? [String: Any?] {
            var model = ExtraPodSpec()
            model.fromMap(value)
            self.extraPodSpec = model
        }
        if let value = dict["HyperNodeSchedulingConfig"] as? [String: Any?] {
            var model = HyperNodeSchedulingConfig()
            model.fromMap(value)
            self.hyperNodeSchedulingConfig = model
        }
        if let value = dict["Image"] as? String {
            self.image = value
        }
        if let value = dict["ImageConfig"] as? [String: Any?] {
            var model = ImageConfig()
            model.fromMap(value)
            self.imageConfig = model
        }
        if let value = dict["IsCheif"] as? Bool {
            self.isCheif = value
        }
        if let value = dict["IsChief"] as? Bool {
            self.isChief = value
        }
        if let value = dict["LocalMountSpecs"] as? [Any?] {
            var tmp : [LocalMountSpec] = []
            for v in value {
                if v != nil {
                    var model = LocalMountSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.localMountSpecs = tmp
        }
        if let value = dict["OversoldType"] as? String {
            self.oversoldType = value
        }
        if let value = dict["PodCount"] as? Int64 {
            self.podCount = value
        }
        if let value = dict["QuotaId"] as? String {
            self.quotaId = value
        }
        if let value = dict["ResourceConfig"] as? [String: Any?] {
            var model = ResourceConfig()
            model.fromMap(value)
            self.resourceConfig = model
        }
        if let value = dict["RestartPolicy"] as? String {
            self.restartPolicy = value
        }
        if let value = dict["RestartScope"] as? String {
            self.restartScope = value
        }
        if let value = dict["ServiceSpec"] as? [String: Any?] {
            var model = ServiceSpec()
            model.fromMap(value)
            self.serviceSpec = model
        }
        if let value = dict["SpotSpec"] as? [String: Any?] {
            var model = SpotSpec()
            model.fromMap(value)
            self.spotSpec = model
        }
        if let value = dict["StartupDependencies"] as? [Any?] {
            var tmp : [StartupDependency] = []
            for v in value {
                if v != nil {
                    var model = StartupDependency()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.startupDependencies = tmp
        }
        if let value = dict["SystemDisk"] as? [String: Any?] {
            var model = SystemDisk()
            model.fromMap(value)
            self.systemDisk = model
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["UseSpotInstance"] as? Bool {
            self.useSpotInstance = value
        }
        if let value = dict["UserCommand"] as? String {
            self.userCommand = value
        }
    }
}

public class JobTemplateVersionDetail : Tea.TeaModel {
    public var constraints: [String: String]?

    public var content: String?

    public var createdBy: String?

    public var gmtCreated: String?

    public var version: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.constraints != nil {
            map["Constraints"] = self.constraints!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.createdBy != nil {
            map["CreatedBy"] = self.createdBy!
        }
        if self.gmtCreated != nil {
            map["GmtCreated"] = self.gmtCreated!
        }
        if self.version != nil {
            map["Version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Constraints"] as? [String: String] {
            self.constraints = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["CreatedBy"] as? String {
            self.createdBy = value
        }
        if let value = dict["GmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["Version"] as? Int32 {
            self.version = value
        }
    }
}

public class Lifecycle : Tea.TeaModel {
    public class PostStart : Tea.TeaModel {
        public class Exec : Tea.TeaModel {
            public var command: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.command != nil {
                    map["Command"] = self.command!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Command"] as? [String] {
                    self.command = value
                }
            }
        }
        public var exec: Lifecycle.PostStart.Exec?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.exec?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.exec != nil {
                map["Exec"] = self.exec?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Exec"] as? [String: Any?] {
                var model = Lifecycle.PostStart.Exec()
                model.fromMap(value)
                self.exec = model
            }
        }
    }
    public class PreStop : Tea.TeaModel {
        public class Exec : Tea.TeaModel {
            public var command: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.command != nil {
                    map["Command"] = self.command!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Command"] as? [String] {
                    self.command = value
                }
            }
        }
        public var exec: Lifecycle.PreStop.Exec?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.exec?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.exec != nil {
                map["Exec"] = self.exec?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Exec"] as? [String: Any?] {
                var model = Lifecycle.PreStop.Exec()
                model.fromMap(value)
                self.exec = model
            }
        }
    }
    public var postStart: Lifecycle.PostStart?

    public var preStop: Lifecycle.PreStop?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.postStart?.validate()
        try self.preStop?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.postStart != nil {
            map["PostStart"] = self.postStart?.toMap()
        }
        if self.preStop != nil {
            map["PreStop"] = self.preStop?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PostStart"] as? [String: Any?] {
            var model = Lifecycle.PostStart()
            model.fromMap(value)
            self.postStart = model
        }
        if let value = dict["PreStop"] as? [String: Any?] {
            var model = Lifecycle.PreStop()
            model.fromMap(value)
            self.preStop = model
        }
    }
}

public class LocalMountSpec : Tea.TeaModel {
    public var localPath: String?

    public var mountMode: String?

    public var mountPath: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.localPath != nil {
            map["LocalPath"] = self.localPath!
        }
        if self.mountMode != nil {
            map["MountMode"] = self.mountMode!
        }
        if self.mountPath != nil {
            map["MountPath"] = self.mountPath!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["LocalPath"] as? String {
            self.localPath = value
        }
        if let value = dict["MountMode"] as? String {
            self.mountMode = value
        }
        if let value = dict["MountPath"] as? String {
            self.mountPath = value
        }
    }
}

public class LogInfo : Tea.TeaModel {
    public var content: String?

    public var id: String?

    public var isTruncated: Bool?

    public var podId: String?

    public var podUid: String?

    public var source: String?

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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.isTruncated != nil {
            map["IsTruncated"] = self.isTruncated!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.podUid != nil {
            map["PodUid"] = self.podUid!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.time != nil {
            map["Time"] = self.time!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["IsTruncated"] as? Bool {
            self.isTruncated = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["PodUid"] as? String {
            self.podUid = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["Time"] as? String {
            self.time = value
        }
    }
}

public class Member : Tea.TeaModel {
    public var memberId: String?

    public var memberType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.memberId != nil {
            map["MemberId"] = self.memberId!
        }
        if self.memberType != nil {
            map["MemberType"] = self.memberType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MemberId"] as? String {
            self.memberId = value
        }
        if let value = dict["MemberType"] as? String {
            self.memberType = value
        }
    }
}

public class Metric : Tea.TeaModel {
    public var time: Int64?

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
        if self.time != nil {
            map["Time"] = self.time!
        }
        if self.value != nil {
            map["Value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Time"] as? Int64 {
            self.time = value
        }
        if let value = dict["Value"] as? Double {
            self.value = value
        }
    }
}

public class ModelConfig : Tea.TeaModel {
    public var modelName: String?

    public var modelTemplate: ModelTemplate?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.modelTemplate?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.modelName != nil {
            map["ModelName"] = self.modelName!
        }
        if self.modelTemplate != nil {
            map["ModelTemplate"] = self.modelTemplate?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ModelName"] as? String {
            self.modelName = value
        }
        if let value = dict["ModelTemplate"] as? [String: Any?] {
            var model = ModelTemplate()
            model.fromMap(value)
            self.modelTemplate = model
        }
    }
}

public class ModelTemplate : Tea.TeaModel {
    public var collections: String?

    public var modelName: String?

    public var provider: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.collections != nil {
            map["Collections"] = self.collections!
        }
        if self.modelName != nil {
            map["ModelName"] = self.modelName!
        }
        if self.provider != nil {
            map["Provider"] = self.provider!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Collections"] as? String {
            self.collections = value
        }
        if let value = dict["ModelName"] as? String {
            self.modelName = value
        }
        if let value = dict["Provider"] as? String {
            self.provider = value
        }
    }
}

public class NodeMetric : Tea.TeaModel {
    public var metrics: [Metric]?

    public var nodeName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.metrics != nil {
            var tmp : [Any] = []
            for k in self.metrics! {
                tmp.append(k.toMap())
            }
            map["Metrics"] = tmp
        }
        if self.nodeName != nil {
            map["NodeName"] = self.nodeName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Metrics"] as? [Any?] {
            var tmp : [Metric] = []
            for v in value {
                if v != nil {
                    var model = Metric()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.metrics = tmp
        }
        if let value = dict["NodeName"] as? String {
            self.nodeName = value
        }
    }
}

public class PaiDashboard : Tea.TeaModel {
    public var creationTime: String?

    public var creatorId: String?

    public var dashboardId: String?

    public var displayName: String?

    public var enablePublicIngest: Bool?

    public var failureReason: String?

    public var importAllowlist: [String]?

    public var importFailureReason: String?

    public var importMountSummary: PaiDashboardImportMountSummary?

    public var importMounts: [PaiDashboardImportMount]?

    public var importStatus: String?

    public var modifiedTime: String?

    public var nasDataSourceId: String?

    public var nasPath: String?

    public var nasUri: String?

    public var podResources: PaiDashboardPodResources?

    public var priority: Int32?

    public var privateIp: String?

    public var publicEipId: String?

    public var publicGatewayId: String?

    public var publicGatewayType: String?

    public var publicIngestEndpoint: String?

    public var publicIngestPort: Int32?

    public var publicIngestReason: String?

    public var publicIngestStatus: String?

    public var publicIngestUrl: String?

    public var publicPort: Int32?

    public var quotaId: String?

    public var revision: Int64?

    public var sdkPort: Int32?

    public var sdkServiceName: String?

    public var securityGroupId: String?

    public var status: String?

    public var vSwitchId: String?

    public var vpcDomainIngestUrl: String?

    public var vpcId: String?

    public var vpcIngestUrl: String?

    public var webPort: Int32?

    public var webUrl: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.importMountSummary?.validate()
        try self.podResources?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.creationTime != nil {
            map["CreationTime"] = self.creationTime!
        }
        if self.creatorId != nil {
            map["CreatorId"] = self.creatorId!
        }
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.enablePublicIngest != nil {
            map["EnablePublicIngest"] = self.enablePublicIngest!
        }
        if self.failureReason != nil {
            map["FailureReason"] = self.failureReason!
        }
        if self.importAllowlist != nil {
            map["ImportAllowlist"] = self.importAllowlist!
        }
        if self.importFailureReason != nil {
            map["ImportFailureReason"] = self.importFailureReason!
        }
        if self.importMountSummary != nil {
            map["ImportMountSummary"] = self.importMountSummary?.toMap()
        }
        if self.importMounts != nil {
            var tmp : [Any] = []
            for k in self.importMounts! {
                tmp.append(k.toMap())
            }
            map["ImportMounts"] = tmp
        }
        if self.importStatus != nil {
            map["ImportStatus"] = self.importStatus!
        }
        if self.modifiedTime != nil {
            map["ModifiedTime"] = self.modifiedTime!
        }
        if self.nasDataSourceId != nil {
            map["NasDataSourceId"] = self.nasDataSourceId!
        }
        if self.nasPath != nil {
            map["NasPath"] = self.nasPath!
        }
        if self.nasUri != nil {
            map["NasUri"] = self.nasUri!
        }
        if self.podResources != nil {
            map["PodResources"] = self.podResources?.toMap()
        }
        if self.priority != nil {
            map["Priority"] = self.priority!
        }
        if self.privateIp != nil {
            map["PrivateIp"] = self.privateIp!
        }
        if self.publicEipId != nil {
            map["PublicEipId"] = self.publicEipId!
        }
        if self.publicGatewayId != nil {
            map["PublicGatewayId"] = self.publicGatewayId!
        }
        if self.publicGatewayType != nil {
            map["PublicGatewayType"] = self.publicGatewayType!
        }
        if self.publicIngestEndpoint != nil {
            map["PublicIngestEndpoint"] = self.publicIngestEndpoint!
        }
        if self.publicIngestPort != nil {
            map["PublicIngestPort"] = self.publicIngestPort!
        }
        if self.publicIngestReason != nil {
            map["PublicIngestReason"] = self.publicIngestReason!
        }
        if self.publicIngestStatus != nil {
            map["PublicIngestStatus"] = self.publicIngestStatus!
        }
        if self.publicIngestUrl != nil {
            map["PublicIngestUrl"] = self.publicIngestUrl!
        }
        if self.publicPort != nil {
            map["PublicPort"] = self.publicPort!
        }
        if self.quotaId != nil {
            map["QuotaId"] = self.quotaId!
        }
        if self.revision != nil {
            map["Revision"] = self.revision!
        }
        if self.sdkPort != nil {
            map["SdkPort"] = self.sdkPort!
        }
        if self.sdkServiceName != nil {
            map["SdkServiceName"] = self.sdkServiceName!
        }
        if self.securityGroupId != nil {
            map["SecurityGroupId"] = self.securityGroupId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.vSwitchId != nil {
            map["VSwitchId"] = self.vSwitchId!
        }
        if self.vpcDomainIngestUrl != nil {
            map["VpcDomainIngestUrl"] = self.vpcDomainIngestUrl!
        }
        if self.vpcId != nil {
            map["VpcId"] = self.vpcId!
        }
        if self.vpcIngestUrl != nil {
            map["VpcIngestUrl"] = self.vpcIngestUrl!
        }
        if self.webPort != nil {
            map["WebPort"] = self.webPort!
        }
        if self.webUrl != nil {
            map["WebUrl"] = self.webUrl!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CreationTime"] as? String {
            self.creationTime = value
        }
        if let value = dict["CreatorId"] as? String {
            self.creatorId = value
        }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["EnablePublicIngest"] as? Bool {
            self.enablePublicIngest = value
        }
        if let value = dict["FailureReason"] as? String {
            self.failureReason = value
        }
        if let value = dict["ImportAllowlist"] as? [String] {
            self.importAllowlist = value
        }
        if let value = dict["ImportFailureReason"] as? String {
            self.importFailureReason = value
        }
        if let value = dict["ImportMountSummary"] as? [String: Any?] {
            var model = PaiDashboardImportMountSummary()
            model.fromMap(value)
            self.importMountSummary = model
        }
        if let value = dict["ImportMounts"] as? [Any?] {
            var tmp : [PaiDashboardImportMount] = []
            for v in value {
                if v != nil {
                    var model = PaiDashboardImportMount()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.importMounts = tmp
        }
        if let value = dict["ImportStatus"] as? String {
            self.importStatus = value
        }
        if let value = dict["ModifiedTime"] as? String {
            self.modifiedTime = value
        }
        if let value = dict["NasDataSourceId"] as? String {
            self.nasDataSourceId = value
        }
        if let value = dict["NasPath"] as? String {
            self.nasPath = value
        }
        if let value = dict["NasUri"] as? String {
            self.nasUri = value
        }
        if let value = dict["PodResources"] as? [String: Any?] {
            var model = PaiDashboardPodResources()
            model.fromMap(value)
            self.podResources = model
        }
        if let value = dict["Priority"] as? Int32 {
            self.priority = value
        }
        if let value = dict["PrivateIp"] as? String {
            self.privateIp = value
        }
        if let value = dict["PublicEipId"] as? String {
            self.publicEipId = value
        }
        if let value = dict["PublicGatewayId"] as? String {
            self.publicGatewayId = value
        }
        if let value = dict["PublicGatewayType"] as? String {
            self.publicGatewayType = value
        }
        if let value = dict["PublicIngestEndpoint"] as? String {
            self.publicIngestEndpoint = value
        }
        if let value = dict["PublicIngestPort"] as? Int32 {
            self.publicIngestPort = value
        }
        if let value = dict["PublicIngestReason"] as? String {
            self.publicIngestReason = value
        }
        if let value = dict["PublicIngestStatus"] as? String {
            self.publicIngestStatus = value
        }
        if let value = dict["PublicIngestUrl"] as? String {
            self.publicIngestUrl = value
        }
        if let value = dict["PublicPort"] as? Int32 {
            self.publicPort = value
        }
        if let value = dict["QuotaId"] as? String {
            self.quotaId = value
        }
        if let value = dict["Revision"] as? Int64 {
            self.revision = value
        }
        if let value = dict["SdkPort"] as? Int32 {
            self.sdkPort = value
        }
        if let value = dict["SdkServiceName"] as? String {
            self.sdkServiceName = value
        }
        if let value = dict["SecurityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["VSwitchId"] as? String {
            self.vSwitchId = value
        }
        if let value = dict["VpcDomainIngestUrl"] as? String {
            self.vpcDomainIngestUrl = value
        }
        if let value = dict["VpcId"] as? String {
            self.vpcId = value
        }
        if let value = dict["VpcIngestUrl"] as? String {
            self.vpcIngestUrl = value
        }
        if let value = dict["WebPort"] as? Int32 {
            self.webPort = value
        }
        if let value = dict["WebUrl"] as? String {
            self.webUrl = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class PaiDashboardImportMount : Tea.TeaModel {
    public var dataSourceId: String?

    public var dataSourceType: String?

    public var dataSourceVersion: String?

    public var id: String?

    public var mountPath: String?

    public var roleArn: String?

    public var sourceSubPath: String?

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
        if self.dataSourceId != nil {
            map["DataSourceId"] = self.dataSourceId!
        }
        if self.dataSourceType != nil {
            map["DataSourceType"] = self.dataSourceType!
        }
        if self.dataSourceVersion != nil {
            map["DataSourceVersion"] = self.dataSourceVersion!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.mountPath != nil {
            map["MountPath"] = self.mountPath!
        }
        if self.roleArn != nil {
            map["RoleArn"] = self.roleArn!
        }
        if self.sourceSubPath != nil {
            map["SourceSubPath"] = self.sourceSubPath!
        }
        if self.uri != nil {
            map["Uri"] = self.uri!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DataSourceId"] as? String {
            self.dataSourceId = value
        }
        if let value = dict["DataSourceType"] as? String {
            self.dataSourceType = value
        }
        if let value = dict["DataSourceVersion"] as? String {
            self.dataSourceVersion = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["MountPath"] as? String {
            self.mountPath = value
        }
        if let value = dict["RoleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["SourceSubPath"] as? String {
            self.sourceSubPath = value
        }
        if let value = dict["Uri"] as? String {
            self.uri = value
        }
    }
}

public class PaiDashboardImportMountInput : Tea.TeaModel {
    public var dataSourceId: String?

    public var dataSourceVersion: String?

    public var id: String?

    public var roleArn: String?

    public var sourceSubPath: String?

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
        if self.dataSourceId != nil {
            map["DataSourceId"] = self.dataSourceId!
        }
        if self.dataSourceVersion != nil {
            map["DataSourceVersion"] = self.dataSourceVersion!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.roleArn != nil {
            map["RoleArn"] = self.roleArn!
        }
        if self.sourceSubPath != nil {
            map["SourceSubPath"] = self.sourceSubPath!
        }
        if self.uri != nil {
            map["Uri"] = self.uri!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DataSourceId"] as? String {
            self.dataSourceId = value
        }
        if let value = dict["DataSourceVersion"] as? String {
            self.dataSourceVersion = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["RoleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["SourceSubPath"] as? String {
            self.sourceSubPath = value
        }
        if let value = dict["Uri"] as? String {
            self.uri = value
        }
    }
}

public class PaiDashboardImportMountSummary : Tea.TeaModel {
    public var count: Int32?

    public var status: String?

    public var types: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.count != nil {
            map["Count"] = self.count!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.types != nil {
            map["Types"] = self.types!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Count"] as? Int32 {
            self.count = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Types"] as? [String] {
            self.types = value
        }
    }
}

public class PaiDashboardPodResources : Tea.TeaModel {
    public var cpu: Int32?

    public var gpu: Int32?

    public var memoryGiB: Int32?

    public override init() {
        super.init()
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
            map["Cpu"] = self.cpu!
        }
        if self.gpu != nil {
            map["Gpu"] = self.gpu!
        }
        if self.memoryGiB != nil {
            map["MemoryGiB"] = self.memoryGiB!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Cpu"] as? Int32 {
            self.cpu = value
        }
        if let value = dict["Gpu"] as? Int32 {
            self.gpu = value
        }
        if let value = dict["MemoryGiB"] as? Int32 {
            self.memoryGiB = value
        }
    }
}

public class PodItem : Tea.TeaModel {
    public var gmtCreateTime: String?

    public var gmtFinishTime: String?

    public var gmtStartTime: String?

    public var historyPods: [PodItem]?

    public var ip: String?

    public var nodeName: String?

    public var podId: String?

    public var podIp: String?

    public var podIps: [PodNetworkInterface]?

    public var podUid: String?

    public var status: String?

    public var subStatus: String?

    public var type: String?

    public var supportedProfilingTypes: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtFinishTime != nil {
            map["GmtFinishTime"] = self.gmtFinishTime!
        }
        if self.gmtStartTime != nil {
            map["GmtStartTime"] = self.gmtStartTime!
        }
        if self.historyPods != nil {
            var tmp : [Any] = []
            for k in self.historyPods! {
                tmp.append(k.toMap())
            }
            map["HistoryPods"] = tmp
        }
        if self.ip != nil {
            map["Ip"] = self.ip!
        }
        if self.nodeName != nil {
            map["NodeName"] = self.nodeName!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.podIp != nil {
            map["PodIp"] = self.podIp!
        }
        if self.podIps != nil {
            var tmp : [Any] = []
            for k in self.podIps! {
                tmp.append(k.toMap())
            }
            map["PodIps"] = tmp
        }
        if self.podUid != nil {
            map["PodUid"] = self.podUid!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.subStatus != nil {
            map["SubStatus"] = self.subStatus!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.supportedProfilingTypes != nil {
            map["supportedProfilingTypes"] = self.supportedProfilingTypes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtFinishTime"] as? String {
            self.gmtFinishTime = value
        }
        if let value = dict["GmtStartTime"] as? String {
            self.gmtStartTime = value
        }
        if let value = dict["HistoryPods"] as? [Any?] {
            var tmp : [PodItem] = []
            for v in value {
                if v != nil {
                    var model = PodItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.historyPods = tmp
        }
        if let value = dict["Ip"] as? String {
            self.ip = value
        }
        if let value = dict["NodeName"] as? String {
            self.nodeName = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["PodIp"] as? String {
            self.podIp = value
        }
        if let value = dict["PodIps"] as? [Any?] {
            var tmp : [PodNetworkInterface] = []
            for v in value {
                if v != nil {
                    var model = PodNetworkInterface()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.podIps = tmp
        }
        if let value = dict["PodUid"] as? String {
            self.podUid = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["SubStatus"] as? String {
            self.subStatus = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["supportedProfilingTypes"] as? String {
            self.supportedProfilingTypes = value
        }
    }
}

public class PodMetric : Tea.TeaModel {
    public var metrics: [Metric]?

    public var podId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.metrics != nil {
            var tmp : [Any] = []
            for k in self.metrics! {
                tmp.append(k.toMap())
            }
            map["Metrics"] = tmp
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Metrics"] as? [Any?] {
            var tmp : [Metric] = []
            for v in value {
                if v != nil {
                    var model = Metric()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.metrics = tmp
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
    }
}

public class PodNetworkInterface : Tea.TeaModel {
    public var interfaceName: String?

    public var ip: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.interfaceName != nil {
            map["InterfaceName"] = self.interfaceName!
        }
        if self.ip != nil {
            map["Ip"] = self.ip!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InterfaceName"] as? String {
            self.interfaceName = value
        }
        if let value = dict["Ip"] as? String {
            self.ip = value
        }
    }
}

public class ProfileSpec : Tea.TeaModel {
    public class Modules : Tea.TeaModel {
        public class Params : Tea.TeaModel {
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
        public var name: String?

        public var params: [ProfileSpec.Modules.Params]?

        public override init() {
            super.init()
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
                map["Name"] = self.name!
            }
            if self.params != nil {
                var tmp : [Any] = []
                for k in self.params! {
                    tmp.append(k.toMap())
                }
                map["Params"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Params"] as? [Any?] {
                var tmp : [ProfileSpec.Modules.Params] = []
                for v in value {
                    if v != nil {
                        var model = ProfileSpec.Modules.Params()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.params = tmp
            }
        }
    }
    public var modules: [ProfileSpec.Modules]?

    public var windowSeconds: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.modules != nil {
            var tmp : [Any] = []
            for k in self.modules! {
                tmp.append(k.toMap())
            }
            map["Modules"] = tmp
        }
        if self.windowSeconds != nil {
            map["WindowSeconds"] = self.windowSeconds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Modules"] as? [Any?] {
            var tmp : [ProfileSpec.Modules] = []
            for v in value {
                if v != nil {
                    var model = ProfileSpec.Modules()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.modules = tmp
        }
        if let value = dict["WindowSeconds"] as? Int32 {
            self.windowSeconds = value
        }
    }
}

public class Quota : Tea.TeaModel {
    public var clusterId: String?

    public var clusterName: String?

    public var quotaConfig: QuotaConfig?

    public var quotaId: String?

    public var quotaName: String?

    public var quotaType: String?

    public var totalQuota: QuotaDetail?

    public var totalTideQuota: QuotaDetail?

    public var usedQuota: QuotaDetail?

    public var usedTideQuota: QuotaDetail?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.quotaConfig?.validate()
        try self.totalQuota?.validate()
        try self.totalTideQuota?.validate()
        try self.usedQuota?.validate()
        try self.usedTideQuota?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clusterId != nil {
            map["ClusterId"] = self.clusterId!
        }
        if self.clusterName != nil {
            map["ClusterName"] = self.clusterName!
        }
        if self.quotaConfig != nil {
            map["QuotaConfig"] = self.quotaConfig?.toMap()
        }
        if self.quotaId != nil {
            map["QuotaId"] = self.quotaId!
        }
        if self.quotaName != nil {
            map["QuotaName"] = self.quotaName!
        }
        if self.quotaType != nil {
            map["QuotaType"] = self.quotaType!
        }
        if self.totalQuota != nil {
            map["TotalQuota"] = self.totalQuota?.toMap()
        }
        if self.totalTideQuota != nil {
            map["TotalTideQuota"] = self.totalTideQuota?.toMap()
        }
        if self.usedQuota != nil {
            map["UsedQuota"] = self.usedQuota?.toMap()
        }
        if self.usedTideQuota != nil {
            map["UsedTideQuota"] = self.usedTideQuota?.toMap()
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
        if let value = dict["QuotaConfig"] as? [String: Any?] {
            var model = QuotaConfig()
            model.fromMap(value)
            self.quotaConfig = model
        }
        if let value = dict["QuotaId"] as? String {
            self.quotaId = value
        }
        if let value = dict["QuotaName"] as? String {
            self.quotaName = value
        }
        if let value = dict["QuotaType"] as? String {
            self.quotaType = value
        }
        if let value = dict["TotalQuota"] as? [String: Any?] {
            var model = QuotaDetail()
            model.fromMap(value)
            self.totalQuota = model
        }
        if let value = dict["TotalTideQuota"] as? [String: Any?] {
            var model = QuotaDetail()
            model.fromMap(value)
            self.totalTideQuota = model
        }
        if let value = dict["UsedQuota"] as? [String: Any?] {
            var model = QuotaDetail()
            model.fromMap(value)
            self.usedQuota = model
        }
        if let value = dict["UsedTideQuota"] as? [String: Any?] {
            var model = QuotaDetail()
            model.fromMap(value)
            self.usedTideQuota = model
        }
    }
}

public class QuotaConfig : Tea.TeaModel {
    public var allowedMaxPriority: Int32?

    public var enableDLC: Bool?

    public var enableDSW: Bool?

    public var enableTideResource: Bool?

    public var resourceLevel: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.allowedMaxPriority != nil {
            map["AllowedMaxPriority"] = self.allowedMaxPriority!
        }
        if self.enableDLC != nil {
            map["EnableDLC"] = self.enableDLC!
        }
        if self.enableDSW != nil {
            map["EnableDSW"] = self.enableDSW!
        }
        if self.enableTideResource != nil {
            map["EnableTideResource"] = self.enableTideResource!
        }
        if self.resourceLevel != nil {
            map["ResourceLevel"] = self.resourceLevel!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AllowedMaxPriority"] as? Int32 {
            self.allowedMaxPriority = value
        }
        if let value = dict["EnableDLC"] as? Bool {
            self.enableDLC = value
        }
        if let value = dict["EnableDSW"] as? Bool {
            self.enableDSW = value
        }
        if let value = dict["EnableTideResource"] as? Bool {
            self.enableTideResource = value
        }
        if let value = dict["ResourceLevel"] as? String {
            self.resourceLevel = value
        }
    }
}

public class QuotaDetail : Tea.TeaModel {
    public var CPU: String?

    public var GPU: String?

    public var GPUDetails: [GPUDetail]?

    public var GPUType: String?

    public var GPUTypeFullName: String?

    public var memory: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.CPU != nil {
            map["CPU"] = self.CPU!
        }
        if self.GPU != nil {
            map["GPU"] = self.GPU!
        }
        if self.GPUDetails != nil {
            var tmp : [Any] = []
            for k in self.GPUDetails! {
                tmp.append(k.toMap())
            }
            map["GPUDetails"] = tmp
        }
        if self.GPUType != nil {
            map["GPUType"] = self.GPUType!
        }
        if self.GPUTypeFullName != nil {
            map["GPUTypeFullName"] = self.GPUTypeFullName!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CPU"] as? String {
            self.CPU = value
        }
        if let value = dict["GPU"] as? String {
            self.GPU = value
        }
        if let value = dict["GPUDetails"] as? [Any?] {
            var tmp : [GPUDetail] = []
            for v in value {
                if v != nil {
                    var model = GPUDetail()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.GPUDetails = tmp
        }
        if let value = dict["GPUType"] as? String {
            self.GPUType = value
        }
        if let value = dict["GPUTypeFullName"] as? String {
            self.GPUTypeFullName = value
        }
        if let value = dict["Memory"] as? String {
            self.memory = value
        }
    }
}

public class RLFlowFunnelStage : Tea.TeaModel {
    public var count: Int32?

    public var key: String?

    public var label: String?

    public var pct: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.count != nil {
            map["Count"] = self.count!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.label != nil {
            map["Label"] = self.label!
        }
        if self.pct != nil {
            map["Pct"] = self.pct!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Count"] as? Int32 {
            self.count = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Label"] as? String {
            self.label = value
        }
        if let value = dict["Pct"] as? Double {
            self.pct = value
        }
    }
}

public class RLFlowMilestoneCount : Tea.TeaModel {
    public var count: Int32?

    public var milestone: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.count != nil {
            map["Count"] = self.count!
        }
        if self.milestone != nil {
            map["Milestone"] = self.milestone!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Count"] as? Int32 {
            self.count = value
        }
        if let value = dict["Milestone"] as? String {
            self.milestone = value
        }
    }
}

public class RLFlowSankey : Tea.TeaModel {
    public var columns: [RLFlowSankeyColumn]?

    public var exits: [RLFlowSankeyExit]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.columns != nil {
            var tmp : [Any] = []
            for k in self.columns! {
                tmp.append(k.toMap())
            }
            map["Columns"] = tmp
        }
        if self.exits != nil {
            var tmp : [Any] = []
            for k in self.exits! {
                tmp.append(k.toMap())
            }
            map["Exits"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Columns"] as? [Any?] {
            var tmp : [RLFlowSankeyColumn] = []
            for v in value {
                if v != nil {
                    var model = RLFlowSankeyColumn()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.columns = tmp
        }
        if let value = dict["Exits"] as? [Any?] {
            var tmp : [RLFlowSankeyExit] = []
            for v in value {
                if v != nil {
                    var model = RLFlowSankeyExit()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.exits = tmp
        }
    }
}

public class RLFlowSankeyColumn : Tea.TeaModel {
    public var count: Int32?

    public var key: String?

    public var label: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.count != nil {
            map["Count"] = self.count!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.label != nil {
            map["Label"] = self.label!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Count"] as? Int32 {
            self.count = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Label"] as? String {
            self.label = value
        }
    }
}

public class RLFlowSankeyExit : Tea.TeaModel {
    public var count: Int32?

    public var from: String?

    public var fromIdx: Int32?

    public var label: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.count != nil {
            map["Count"] = self.count!
        }
        if self.from != nil {
            map["From"] = self.from!
        }
        if self.fromIdx != nil {
            map["FromIdx"] = self.fromIdx!
        }
        if self.label != nil {
            map["Label"] = self.label!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Count"] as? Int32 {
            self.count = value
        }
        if let value = dict["From"] as? String {
            self.from = value
        }
        if let value = dict["FromIdx"] as? Int32 {
            self.fromIdx = value
        }
        if let value = dict["Label"] as? String {
            self.label = value
        }
    }
}

public class RLFlowSlowestItem : Tea.TeaModel {
    public var promptUid: String?

    public var sampleIndex: String?

    public var sec: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.sampleIndex != nil {
            map["SampleIndex"] = self.sampleIndex!
        }
        if self.sec != nil {
            map["Sec"] = self.sec!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["SampleIndex"] as? String {
            self.sampleIndex = value
        }
        if let value = dict["Sec"] as? Double {
            self.sec = value
        }
    }
}

public class RLFlowStep : Tea.TeaModel {
    public var bufferWaitP50: Double?

    public var gapSec: Double?

    public var idleSec: Double?

    public var NSamples: Int32?

    public var NTrajs: Int32?

    public var prodEndMs: Int64?

    public var prodStartMs: Int64?

    public var rolloutP50: Double?

    public var rolloutSec: Double?

    public var step: Int64?

    public var TFwdStartMs: Int64?

    public var TOptEndMs: Int64?

    public var TRolloutEndMs: Int64?

    public var TRolloutStartMs: Int64?

    public var TTrainEndMs: Int64?

    public var TTrainStartMs: Int64?

    public var TUpdateMs: Int64?

    public var trainSec: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bufferWaitP50 != nil {
            map["BufferWaitP50"] = self.bufferWaitP50!
        }
        if self.gapSec != nil {
            map["GapSec"] = self.gapSec!
        }
        if self.idleSec != nil {
            map["IdleSec"] = self.idleSec!
        }
        if self.NSamples != nil {
            map["NSamples"] = self.NSamples!
        }
        if self.NTrajs != nil {
            map["NTrajs"] = self.NTrajs!
        }
        if self.prodEndMs != nil {
            map["ProdEndMs"] = self.prodEndMs!
        }
        if self.prodStartMs != nil {
            map["ProdStartMs"] = self.prodStartMs!
        }
        if self.rolloutP50 != nil {
            map["RolloutP50"] = self.rolloutP50!
        }
        if self.rolloutSec != nil {
            map["RolloutSec"] = self.rolloutSec!
        }
        if self.step != nil {
            map["Step"] = self.step!
        }
        if self.TFwdStartMs != nil {
            map["TFwdStartMs"] = self.TFwdStartMs!
        }
        if self.TOptEndMs != nil {
            map["TOptEndMs"] = self.TOptEndMs!
        }
        if self.TRolloutEndMs != nil {
            map["TRolloutEndMs"] = self.TRolloutEndMs!
        }
        if self.TRolloutStartMs != nil {
            map["TRolloutStartMs"] = self.TRolloutStartMs!
        }
        if self.TTrainEndMs != nil {
            map["TTrainEndMs"] = self.TTrainEndMs!
        }
        if self.TTrainStartMs != nil {
            map["TTrainStartMs"] = self.TTrainStartMs!
        }
        if self.TUpdateMs != nil {
            map["TUpdateMs"] = self.TUpdateMs!
        }
        if self.trainSec != nil {
            map["TrainSec"] = self.trainSec!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BufferWaitP50"] as? Double {
            self.bufferWaitP50 = value
        }
        if let value = dict["GapSec"] as? Double {
            self.gapSec = value
        }
        if let value = dict["IdleSec"] as? Double {
            self.idleSec = value
        }
        if let value = dict["NSamples"] as? Int32 {
            self.NSamples = value
        }
        if let value = dict["NTrajs"] as? Int32 {
            self.NTrajs = value
        }
        if let value = dict["ProdEndMs"] as? Int64 {
            self.prodEndMs = value
        }
        if let value = dict["ProdStartMs"] as? Int64 {
            self.prodStartMs = value
        }
        if let value = dict["RolloutP50"] as? Double {
            self.rolloutP50 = value
        }
        if let value = dict["RolloutSec"] as? Double {
            self.rolloutSec = value
        }
        if let value = dict["Step"] as? Int64 {
            self.step = value
        }
        if let value = dict["TFwdStartMs"] as? Int64 {
            self.TFwdStartMs = value
        }
        if let value = dict["TOptEndMs"] as? Int64 {
            self.TOptEndMs = value
        }
        if let value = dict["TRolloutEndMs"] as? Int64 {
            self.TRolloutEndMs = value
        }
        if let value = dict["TRolloutStartMs"] as? Int64 {
            self.TRolloutStartMs = value
        }
        if let value = dict["TTrainEndMs"] as? Int64 {
            self.TTrainEndMs = value
        }
        if let value = dict["TTrainStartMs"] as? Int64 {
            self.TTrainStartMs = value
        }
        if let value = dict["TUpdateMs"] as? Int64 {
            self.TUpdateMs = value
        }
        if let value = dict["TrainSec"] as? Double {
            self.trainSec = value
        }
    }
}

public class RLFlowStuckItem : Tea.TeaModel {
    public var idleSec: Int64?

    public var lastTsMs: Int64?

    public var milestone: String?

    public var NTurns: Int32?

    public var promptUid: String?

    public var sampleIndex: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.idleSec != nil {
            map["IdleSec"] = self.idleSec!
        }
        if self.lastTsMs != nil {
            map["LastTsMs"] = self.lastTsMs!
        }
        if self.milestone != nil {
            map["Milestone"] = self.milestone!
        }
        if self.NTurns != nil {
            map["NTurns"] = self.NTurns!
        }
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.sampleIndex != nil {
            map["SampleIndex"] = self.sampleIndex!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IdleSec"] as? Int64 {
            self.idleSec = value
        }
        if let value = dict["LastTsMs"] as? Int64 {
            self.lastTsMs = value
        }
        if let value = dict["Milestone"] as? String {
            self.milestone = value
        }
        if let value = dict["NTurns"] as? Int32 {
            self.NTurns = value
        }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["SampleIndex"] as? String {
            self.sampleIndex = value
        }
    }
}

public class RLFlowTotals : Tea.TeaModel {
    public var inflight: Int32?

    public var rewarded: Int32?

    public var sampled: Int32?

    public var trained: Int32?

    public var trajs: Int32?

    public var uids: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.inflight != nil {
            map["Inflight"] = self.inflight!
        }
        if self.rewarded != nil {
            map["Rewarded"] = self.rewarded!
        }
        if self.sampled != nil {
            map["Sampled"] = self.sampled!
        }
        if self.trained != nil {
            map["Trained"] = self.trained!
        }
        if self.trajs != nil {
            map["Trajs"] = self.trajs!
        }
        if self.uids != nil {
            map["Uids"] = self.uids!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Inflight"] as? Int32 {
            self.inflight = value
        }
        if let value = dict["Rewarded"] as? Int32 {
            self.rewarded = value
        }
        if let value = dict["Sampled"] as? Int32 {
            self.sampled = value
        }
        if let value = dict["Trained"] as? Int32 {
            self.trained = value
        }
        if let value = dict["Trajs"] as? Int32 {
            self.trajs = value
        }
        if let value = dict["Uids"] as? Int32 {
            self.uids = value
        }
    }
}

public class RLFlowTransition : Tea.TeaModel {
    public var avg: Double?

    public var count: Int32?

    public var key: String?

    public var label: String?

    public var max: Double?

    public var p50: Double?

    public var p90: Double?

    public var p99: Double?

    public var slowest: [RLFlowSlowestItem]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.avg != nil {
            map["Avg"] = self.avg!
        }
        if self.count != nil {
            map["Count"] = self.count!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.label != nil {
            map["Label"] = self.label!
        }
        if self.max != nil {
            map["Max"] = self.max!
        }
        if self.p50 != nil {
            map["P50"] = self.p50!
        }
        if self.p90 != nil {
            map["P90"] = self.p90!
        }
        if self.p99 != nil {
            map["P99"] = self.p99!
        }
        if self.slowest != nil {
            var tmp : [Any] = []
            for k in self.slowest! {
                tmp.append(k.toMap())
            }
            map["Slowest"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Avg"] as? Double {
            self.avg = value
        }
        if let value = dict["Count"] as? Int32 {
            self.count = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Label"] as? String {
            self.label = value
        }
        if let value = dict["Max"] as? Double {
            self.max = value
        }
        if let value = dict["P50"] as? Double {
            self.p50 = value
        }
        if let value = dict["P90"] as? Double {
            self.p90 = value
        }
        if let value = dict["P99"] as? Double {
            self.p99 = value
        }
        if let value = dict["Slowest"] as? [Any?] {
            var tmp : [RLFlowSlowestItem] = []
            for v in value {
                if v != nil {
                    var model = RLFlowSlowestItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.slowest = tmp
        }
    }
}

public class RLFlowTurns : Tea.TeaModel {
    public var avg: Double?

    public var count: Int32?

    public var max: Int32?

    public var p50: Int32?

    public var p90: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.avg != nil {
            map["Avg"] = self.avg!
        }
        if self.count != nil {
            map["Count"] = self.count!
        }
        if self.max != nil {
            map["Max"] = self.max!
        }
        if self.p50 != nil {
            map["P50"] = self.p50!
        }
        if self.p90 != nil {
            map["P90"] = self.p90!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Avg"] as? Double {
            self.avg = value
        }
        if let value = dict["Count"] as? Int32 {
            self.count = value
        }
        if let value = dict["Max"] as? Int32 {
            self.max = value
        }
        if let value = dict["P50"] as? Int32 {
            self.p50 = value
        }
        if let value = dict["P90"] as? Int32 {
            self.p90 = value
        }
    }
}

public class RLFlowWaste : Tea.TeaModel {
    public var usefulSec: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.usefulSec != nil {
            map["UsefulSec"] = self.usefulSec!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["UsefulSec"] as? Int64 {
            self.usefulSec = value
        }
    }
}

public class RLJobAgentServiceConfig : Tea.TeaModel {
    public var enable: Bool?

    public var env: [RLJobAgentServiceEnvVar]?

    public override init() {
        super.init()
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
            map["Enable"] = self.enable!
        }
        if self.env != nil {
            var tmp : [Any] = []
            for k in self.env! {
                tmp.append(k.toMap())
            }
            map["Env"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Enable"] as? Bool {
            self.enable = value
        }
        if let value = dict["Env"] as? [Any?] {
            var tmp : [RLJobAgentServiceEnvVar] = []
            for v in value {
                if v != nil {
                    var model = RLJobAgentServiceEnvVar()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.env = tmp
        }
    }
}

public class RLJobAgentServiceEnvVar : Tea.TeaModel {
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
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.value != nil {
            map["Value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Value"] as? String {
            self.value = value
        }
    }
}

public class RLJobCheckpointConfig : Tea.TeaModel {
    public var path: String?

    public var saveIntervalSteps: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.path != nil {
            map["Path"] = self.path!
        }
        if self.saveIntervalSteps != nil {
            map["SaveIntervalSteps"] = self.saveIntervalSteps!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Path"] as? String {
            self.path = value
        }
        if let value = dict["SaveIntervalSteps"] as? Int32 {
            self.saveIntervalSteps = value
        }
    }
}

public class RLJobDataSourceConfig : Tea.TeaModel {
    public var accessPointId: String?

    public var dataSourceId: String?

    public var dataSourceVersion: String?

    public var enableCache: Bool?

    public var modelId: String?

    public var mountAccess: String?

    public var mountPath: String?

    public var options: String?

    public var roleArn: String?

    public var roleChain: String?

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
        if self.accessPointId != nil {
            map["AccessPointId"] = self.accessPointId!
        }
        if self.dataSourceId != nil {
            map["DataSourceId"] = self.dataSourceId!
        }
        if self.dataSourceVersion != nil {
            map["DataSourceVersion"] = self.dataSourceVersion!
        }
        if self.enableCache != nil {
            map["EnableCache"] = self.enableCache!
        }
        if self.modelId != nil {
            map["ModelId"] = self.modelId!
        }
        if self.mountAccess != nil {
            map["MountAccess"] = self.mountAccess!
        }
        if self.mountPath != nil {
            map["MountPath"] = self.mountPath!
        }
        if self.options != nil {
            map["Options"] = self.options!
        }
        if self.roleArn != nil {
            map["RoleArn"] = self.roleArn!
        }
        if self.roleChain != nil {
            map["RoleChain"] = self.roleChain!
        }
        if self.uri != nil {
            map["Uri"] = self.uri!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessPointId"] as? String {
            self.accessPointId = value
        }
        if let value = dict["DataSourceId"] as? String {
            self.dataSourceId = value
        }
        if let value = dict["DataSourceVersion"] as? String {
            self.dataSourceVersion = value
        }
        if let value = dict["EnableCache"] as? Bool {
            self.enableCache = value
        }
        if let value = dict["ModelId"] as? String {
            self.modelId = value
        }
        if let value = dict["MountAccess"] as? String {
            self.mountAccess = value
        }
        if let value = dict["MountPath"] as? String {
            self.mountPath = value
        }
        if let value = dict["Options"] as? String {
            self.options = value
        }
        if let value = dict["RoleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["RoleChain"] as? String {
            self.roleChain = value
        }
        if let value = dict["Uri"] as? String {
            self.uri = value
        }
    }
}

public class RLJobDatasetConfig : Tea.TeaModel {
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
            map["Name"] = self.name!
        }
        if self.path != nil {
            map["Path"] = self.path!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Path"] as? String {
            self.path = value
        }
    }
}

public class RLJobItem : Tea.TeaModel {
    public var algorithm: String?

    public var displayName: String?

    public var gmtCreateTime: String?

    public var gmtFinishTime: String?

    public var gmtRunningTime: String?

    public var jobId: String?

    public var jobType: String?

    public var models: [RLJobModelConfig]?

    public var reasonCode: String?

    public var reasonMessage: String?

    public var resourceId: String?

    public var settings: RLJobSettings?

    public var status: String?

    public var subStatus: String?

    public var trainerMode: String?

    public var userId: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.settings?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.algorithm != nil {
            map["Algorithm"] = self.algorithm!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtFinishTime != nil {
            map["GmtFinishTime"] = self.gmtFinishTime!
        }
        if self.gmtRunningTime != nil {
            map["GmtRunningTime"] = self.gmtRunningTime!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.models != nil {
            var tmp : [Any] = []
            for k in self.models! {
                tmp.append(k.toMap())
            }
            map["Models"] = tmp
        }
        if self.reasonCode != nil {
            map["ReasonCode"] = self.reasonCode!
        }
        if self.reasonMessage != nil {
            map["ReasonMessage"] = self.reasonMessage!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.settings != nil {
            map["Settings"] = self.settings?.toMap()
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.subStatus != nil {
            map["SubStatus"] = self.subStatus!
        }
        if self.trainerMode != nil {
            map["TrainerMode"] = self.trainerMode!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Algorithm"] as? String {
            self.algorithm = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtFinishTime"] as? String {
            self.gmtFinishTime = value
        }
        if let value = dict["GmtRunningTime"] as? String {
            self.gmtRunningTime = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Models"] as? [Any?] {
            var tmp : [RLJobModelConfig] = []
            for v in value {
                if v != nil {
                    var model = RLJobModelConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.models = tmp
        }
        if let value = dict["ReasonCode"] as? String {
            self.reasonCode = value
        }
        if let value = dict["ReasonMessage"] as? String {
            self.reasonMessage = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["Settings"] as? [String: Any?] {
            var model = RLJobSettings()
            model.fromMap(value)
            self.settings = model
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["SubStatus"] as? String {
            self.subStatus = value
        }
        if let value = dict["TrainerMode"] as? String {
            self.trainerMode = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class RLJobModelConfig : Tea.TeaModel {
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
            map["Name"] = self.name!
        }
        if self.path != nil {
            map["Path"] = self.path!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Path"] as? String {
            self.path = value
        }
    }
}

public class RLJobObservabilityConfig : Tea.TeaModel {
    public var rayDashboardEnabled: Bool?

    public var xfuseEnabled: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.rayDashboardEnabled != nil {
            map["RayDashboardEnabled"] = self.rayDashboardEnabled!
        }
        if self.xfuseEnabled != nil {
            map["XfuseEnabled"] = self.xfuseEnabled!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RayDashboardEnabled"] as? Bool {
            self.rayDashboardEnabled = value
        }
        if let value = dict["XfuseEnabled"] as? Bool {
            self.xfuseEnabled = value
        }
    }
}

public class RLJobSettings : Tea.TeaModel {
    public var advancedSettings: [String: Any]?

    public var businessUserId: String?

    public var caller: String?

    public var enableRDMA: Bool?

    public var pipelineId: String?

    public var tags: [String: String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.advancedSettings != nil {
            map["AdvancedSettings"] = self.advancedSettings!
        }
        if self.businessUserId != nil {
            map["BusinessUserId"] = self.businessUserId!
        }
        if self.caller != nil {
            map["Caller"] = self.caller!
        }
        if self.enableRDMA != nil {
            map["EnableRDMA"] = self.enableRDMA!
        }
        if self.pipelineId != nil {
            map["PipelineId"] = self.pipelineId!
        }
        if self.tags != nil {
            map["Tags"] = self.tags!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AdvancedSettings"] as? [String: Any] {
            self.advancedSettings = value
        }
        if let value = dict["BusinessUserId"] as? String {
            self.businessUserId = value
        }
        if let value = dict["Caller"] as? String {
            self.caller = value
        }
        if let value = dict["EnableRDMA"] as? Bool {
            self.enableRDMA = value
        }
        if let value = dict["PipelineId"] as? String {
            self.pipelineId = value
        }
        if let value = dict["Tags"] as? [String: String] {
            self.tags = value
        }
    }
}

public class RLJobSpec : Tea.TeaModel {
    public var image: String?

    public var podCount: Int32?

    public var quotaId: String?

    public var resourceConfig: ResourceConfig?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.resourceConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.image != nil {
            map["Image"] = self.image!
        }
        if self.podCount != nil {
            map["PodCount"] = self.podCount!
        }
        if self.quotaId != nil {
            map["QuotaId"] = self.quotaId!
        }
        if self.resourceConfig != nil {
            map["ResourceConfig"] = self.resourceConfig?.toMap()
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Image"] as? String {
            self.image = value
        }
        if let value = dict["PodCount"] as? Int32 {
            self.podCount = value
        }
        if let value = dict["QuotaId"] as? String {
            self.quotaId = value
        }
        if let value = dict["ResourceConfig"] as? [String: Any?] {
            var model = ResourceConfig()
            model.fromMap(value)
            self.resourceConfig = model
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class RLLogContextLine : Tea.TeaModel {
    public var message: String?

    public var timestampMs: Int64?

    public override init() {
        super.init()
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
            map["Message"] = self.message!
        }
        if self.timestampMs != nil {
            map["TimestampMs"] = self.timestampMs!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["TimestampMs"] as? Int64 {
            self.timestampMs = value
        }
    }
}

public class RLMetricPoint : Tea.TeaModel {
    public var gmtTime: String?

    public var sampleCount: Int64?

    public var startStep: Int64?

    public var step: Int64?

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
        if self.gmtTime != nil {
            map["GmtTime"] = self.gmtTime!
        }
        if self.sampleCount != nil {
            map["SampleCount"] = self.sampleCount!
        }
        if self.startStep != nil {
            map["StartStep"] = self.startStep!
        }
        if self.step != nil {
            map["Step"] = self.step!
        }
        if self.value != nil {
            map["Value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GmtTime"] as? String {
            self.gmtTime = value
        }
        if let value = dict["SampleCount"] as? Int64 {
            self.sampleCount = value
        }
        if let value = dict["StartStep"] as? Int64 {
            self.startStep = value
        }
        if let value = dict["Step"] as? Int64 {
            self.step = value
        }
        if let value = dict["Value"] as? Double {
            self.value = value
        }
    }
}

public class RLMetricScalar : Tea.TeaModel {
    public var gmtTime: String?

    public var metricName: String?

    public var step: Int64?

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
        if self.gmtTime != nil {
            map["GmtTime"] = self.gmtTime!
        }
        if self.metricName != nil {
            map["MetricName"] = self.metricName!
        }
        if self.step != nil {
            map["Step"] = self.step!
        }
        if self.value != nil {
            map["Value"] = self.value!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GmtTime"] as? String {
            self.gmtTime = value
        }
        if let value = dict["MetricName"] as? String {
            self.metricName = value
        }
        if let value = dict["Step"] as? Int64 {
            self.step = value
        }
        if let value = dict["Value"] as? Double {
            self.value = value
        }
    }
}

public class RLMetricSeries : Tea.TeaModel {
    public var aggregation: String?

    public var downsampled: Bool?

    public var metricName: String?

    public var points: [RLMetricPoint]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aggregation != nil {
            map["Aggregation"] = self.aggregation!
        }
        if self.downsampled != nil {
            map["Downsampled"] = self.downsampled!
        }
        if self.metricName != nil {
            map["MetricName"] = self.metricName!
        }
        if self.points != nil {
            var tmp : [Any] = []
            for k in self.points! {
                tmp.append(k.toMap())
            }
            map["Points"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Aggregation"] as? String {
            self.aggregation = value
        }
        if let value = dict["Downsampled"] as? Bool {
            self.downsampled = value
        }
        if let value = dict["MetricName"] as? String {
            self.metricName = value
        }
        if let value = dict["Points"] as? [Any?] {
            var tmp : [RLMetricPoint] = []
            for v in value {
                if v != nil {
                    var model = RLMetricPoint()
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

public class RLProgressBuffer : Tea.TeaModel {
    public var consumed: Int32?

    public var detail: [RLProgressBufferDetail]?

    public var etaSec: Int64?

    public var fillRatePerMin: Double?

    public var finished: Int32?

    public var pct: Double?

    public var ready: Int32?

    public var target: Int32?

    public var trainBatchSize: Int32?

    public var training: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.consumed != nil {
            map["Consumed"] = self.consumed!
        }
        if self.detail != nil {
            var tmp : [Any] = []
            for k in self.detail! {
                tmp.append(k.toMap())
            }
            map["Detail"] = tmp
        }
        if self.etaSec != nil {
            map["EtaSec"] = self.etaSec!
        }
        if self.fillRatePerMin != nil {
            map["FillRatePerMin"] = self.fillRatePerMin!
        }
        if self.finished != nil {
            map["Finished"] = self.finished!
        }
        if self.pct != nil {
            map["Pct"] = self.pct!
        }
        if self.ready != nil {
            map["Ready"] = self.ready!
        }
        if self.target != nil {
            map["Target"] = self.target!
        }
        if self.trainBatchSize != nil {
            map["TrainBatchSize"] = self.trainBatchSize!
        }
        if self.training != nil {
            map["Training"] = self.training!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Consumed"] as? Int32 {
            self.consumed = value
        }
        if let value = dict["Detail"] as? [Any?] {
            var tmp : [RLProgressBufferDetail] = []
            for v in value {
                if v != nil {
                    var model = RLProgressBufferDetail()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.detail = tmp
        }
        if let value = dict["EtaSec"] as? Int64 {
            self.etaSec = value
        }
        if let value = dict["FillRatePerMin"] as? Double {
            self.fillRatePerMin = value
        }
        if let value = dict["Finished"] as? Int32 {
            self.finished = value
        }
        if let value = dict["Pct"] as? Double {
            self.pct = value
        }
        if let value = dict["Ready"] as? Int32 {
            self.ready = value
        }
        if let value = dict["Target"] as? Int32 {
            self.target = value
        }
        if let value = dict["TrainBatchSize"] as? Int32 {
            self.trainBatchSize = value
        }
        if let value = dict["Training"] as? Bool {
            self.training = value
        }
    }
}

public class RLProgressBufferDetail : Tea.TeaModel {
    public var consumed: Int32?

    public var finished: Int32?

    public var ready: Int32?

    public var tag: Int32?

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
        if self.consumed != nil {
            map["Consumed"] = self.consumed!
        }
        if self.finished != nil {
            map["Finished"] = self.finished!
        }
        if self.ready != nil {
            map["Ready"] = self.ready!
        }
        if self.tag != nil {
            map["Tag"] = self.tag!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Consumed"] as? Int32 {
            self.consumed = value
        }
        if let value = dict["Finished"] as? Int32 {
            self.finished = value
        }
        if let value = dict["Ready"] as? Int32 {
            self.ready = value
        }
        if let value = dict["Tag"] as? Int32 {
            self.tag = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class RLProgressConfig : Tea.TeaModel {
    public var numMinibatches: Int32?

    public var ppoMiniBatchSize: Int32?

    public var rolloutN: Int32?

    public var totalSteps: Int32?

    public var trainBatchSize: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.numMinibatches != nil {
            map["NumMinibatches"] = self.numMinibatches!
        }
        if self.ppoMiniBatchSize != nil {
            map["PpoMiniBatchSize"] = self.ppoMiniBatchSize!
        }
        if self.rolloutN != nil {
            map["RolloutN"] = self.rolloutN!
        }
        if self.totalSteps != nil {
            map["TotalSteps"] = self.totalSteps!
        }
        if self.trainBatchSize != nil {
            map["TrainBatchSize"] = self.trainBatchSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["NumMinibatches"] as? Int32 {
            self.numMinibatches = value
        }
        if let value = dict["PpoMiniBatchSize"] as? Int32 {
            self.ppoMiniBatchSize = value
        }
        if let value = dict["RolloutN"] as? Int32 {
            self.rolloutN = value
        }
        if let value = dict["TotalSteps"] as? Int32 {
            self.totalSteps = value
        }
        if let value = dict["TrainBatchSize"] as? Int32 {
            self.trainBatchSize = value
        }
    }
}

public class RLProgressEval : Tea.TeaModel {
    public var done: Bool?

    public var finished: Int32?

    public var pct: Double?

    public var progress: Int32?

    public var ready: Int32?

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
        if self.done != nil {
            map["Done"] = self.done!
        }
        if self.finished != nil {
            map["Finished"] = self.finished!
        }
        if self.pct != nil {
            map["Pct"] = self.pct!
        }
        if self.progress != nil {
            map["Progress"] = self.progress!
        }
        if self.ready != nil {
            map["Ready"] = self.ready!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Done"] as? Bool {
            self.done = value
        }
        if let value = dict["Finished"] as? Int32 {
            self.finished = value
        }
        if let value = dict["Pct"] as? Double {
            self.pct = value
        }
        if let value = dict["Progress"] as? Int32 {
            self.progress = value
        }
        if let value = dict["Ready"] as? Int32 {
            self.ready = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class RLProgressFatal : Tea.TeaModel {
    public var collectNs: String?

    public var message: String?

    public var rawMessage: String?

    public var subsecNs: Int64?

    public var time: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.collectNs != nil {
            map["CollectNs"] = self.collectNs!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.rawMessage != nil {
            map["RawMessage"] = self.rawMessage!
        }
        if self.subsecNs != nil {
            map["SubsecNs"] = self.subsecNs!
        }
        if self.time != nil {
            map["Time"] = self.time!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CollectNs"] as? String {
            self.collectNs = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RawMessage"] as? String {
            self.rawMessage = value
        }
        if let value = dict["SubsecNs"] as? Int64 {
            self.subsecNs = value
        }
        if let value = dict["Time"] as? Int64 {
            self.time = value
        }
    }
}

public class RLProgressMicro : Tea.TeaModel {
    public var current: Int32?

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
        if self.current != nil {
            map["Current"] = self.current!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Current"] as? Int32 {
            self.current = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class RLProgressProcessed : Tea.TeaModel {
    public var done: Int32?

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
        if self.done != nil {
            map["Done"] = self.done!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Done"] as? Int32 {
            self.done = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class RLProgressRollout : Tea.TeaModel {
    public var finished: Int32?

    public var processed: RLProgressProcessed?

    public var ratePerMin: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.processed?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.finished != nil {
            map["Finished"] = self.finished!
        }
        if self.processed != nil {
            map["Processed"] = self.processed?.toMap()
        }
        if self.ratePerMin != nil {
            map["RatePerMin"] = self.ratePerMin!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Finished"] as? Int32 {
            self.finished = value
        }
        if let value = dict["Processed"] as? [String: Any?] {
            var model = RLProgressProcessed()
            model.fromMap(value)
            self.processed = model
        }
        if let value = dict["RatePerMin"] as? Double {
            self.ratePerMin = value
        }
    }
}

public class RLProgressSlow : Tea.TeaModel {
    public var details: [RLProgressSlowDetail]?

    public var elapsed: Double?

    public var time: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.details != nil {
            var tmp : [Any] = []
            for k in self.details! {
                tmp.append(k.toMap())
            }
            map["Details"] = tmp
        }
        if self.elapsed != nil {
            map["Elapsed"] = self.elapsed!
        }
        if self.time != nil {
            map["Time"] = self.time!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Details"] as? [Any?] {
            var tmp : [RLProgressSlowDetail] = []
            for v in value {
                if v != nil {
                    var model = RLProgressSlowDetail()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.details = tmp
        }
        if let value = dict["Elapsed"] as? Double {
            self.elapsed = value
        }
        if let value = dict["Time"] as? Int64 {
            self.time = value
        }
    }
}

public class RLProgressSlowDetail : Tea.TeaModel {
    public var elapsed: Double?

    public var ip: String?

    public var ipc: String?

    public var isPause: String?

    public var message: String?

    public var outQueue: String?

    public var pod: String?

    public var rank: Int32?

    public var rid: String?

    public var statePresent: String?

    public var time: Int64?

    public var tokenizerPid: String?

    public var workerPid: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.elapsed != nil {
            map["Elapsed"] = self.elapsed!
        }
        if self.ip != nil {
            map["Ip"] = self.ip!
        }
        if self.ipc != nil {
            map["Ipc"] = self.ipc!
        }
        if self.isPause != nil {
            map["IsPause"] = self.isPause!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.outQueue != nil {
            map["OutQueue"] = self.outQueue!
        }
        if self.pod != nil {
            map["Pod"] = self.pod!
        }
        if self.rank != nil {
            map["Rank"] = self.rank!
        }
        if self.rid != nil {
            map["Rid"] = self.rid!
        }
        if self.statePresent != nil {
            map["StatePresent"] = self.statePresent!
        }
        if self.time != nil {
            map["Time"] = self.time!
        }
        if self.tokenizerPid != nil {
            map["TokenizerPid"] = self.tokenizerPid!
        }
        if self.workerPid != nil {
            map["WorkerPid"] = self.workerPid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Elapsed"] as? Double {
            self.elapsed = value
        }
        if let value = dict["Ip"] as? String {
            self.ip = value
        }
        if let value = dict["Ipc"] as? String {
            self.ipc = value
        }
        if let value = dict["IsPause"] as? String {
            self.isPause = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["OutQueue"] as? String {
            self.outQueue = value
        }
        if let value = dict["Pod"] as? String {
            self.pod = value
        }
        if let value = dict["Rank"] as? Int32 {
            self.rank = value
        }
        if let value = dict["Rid"] as? String {
            self.rid = value
        }
        if let value = dict["StatePresent"] as? String {
            self.statePresent = value
        }
        if let value = dict["Time"] as? Int64 {
            self.time = value
        }
        if let value = dict["TokenizerPid"] as? String {
            self.tokenizerPid = value
        }
        if let value = dict["WorkerPid"] as? Int32 {
            self.workerPid = value
        }
    }
}

public class RLProgressStage : Tea.TeaModel {
    public var duration: Double?

    public var endTime: Int64?

    public var key: String?

    public var label: String?

    public var marker: String?

    public var optional_: Bool?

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
        if self.duration != nil {
            map["Duration"] = self.duration!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.key != nil {
            map["Key"] = self.key!
        }
        if self.label != nil {
            map["Label"] = self.label!
        }
        if self.marker != nil {
            map["Marker"] = self.marker!
        }
        if self.optional_ != nil {
            map["Optional"] = self.optional_!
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
        if let value = dict["Duration"] as? Double {
            self.duration = value
        }
        if let value = dict["EndTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["Key"] as? String {
            self.key = value
        }
        if let value = dict["Label"] as? String {
            self.label = value
        }
        if let value = dict["Marker"] as? String {
            self.marker = value
        }
        if let value = dict["Optional"] as? Bool {
            self.optional_ = value
        }
        if let value = dict["StartTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class RLProgressStages : Tea.TeaModel {
    public var currentIndex: Int32?

    public var mode: String?

    public var stages: [RLProgressStage]?

    public var stepDone: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.currentIndex != nil {
            map["CurrentIndex"] = self.currentIndex!
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.stages != nil {
            var tmp : [Any] = []
            for k in self.stages! {
                tmp.append(k.toMap())
            }
            map["Stages"] = tmp
        }
        if self.stepDone != nil {
            map["StepDone"] = self.stepDone!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentIndex"] as? Int32 {
            self.currentIndex = value
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["Stages"] as? [Any?] {
            var tmp : [RLProgressStage] = []
            for v in value {
                if v != nil {
                    var model = RLProgressStage()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.stages = tmp
        }
        if let value = dict["StepDone"] as? Bool {
            self.stepDone = value
        }
    }
}

public class RLProgressStep : Tea.TeaModel {
    public var current: Int32?

    public var etaSec: Int64?

    public var paceSec: Double?

    public var pct: Double?

    public var time: Int64?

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
        if self.current != nil {
            map["Current"] = self.current!
        }
        if self.etaSec != nil {
            map["EtaSec"] = self.etaSec!
        }
        if self.paceSec != nil {
            map["PaceSec"] = self.paceSec!
        }
        if self.pct != nil {
            map["Pct"] = self.pct!
        }
        if self.time != nil {
            map["Time"] = self.time!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Current"] as? Int32 {
            self.current = value
        }
        if let value = dict["EtaSec"] as? Int64 {
            self.etaSec = value
        }
        if let value = dict["PaceSec"] as? Double {
            self.paceSec = value
        }
        if let value = dict["Pct"] as? Double {
            self.pct = value
        }
        if let value = dict["Time"] as? Int64 {
            self.time = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class RLProgressSync : Tea.TeaModel {
    public var cost: Double?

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
        if self.cost != nil {
            map["Cost"] = self.cost!
        }
        if self.state != nil {
            map["State"] = self.state!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Cost"] as? Double {
            self.cost = value
        }
        if let value = dict["State"] as? String {
            self.state = value
        }
    }
}

public class RLProgressTrainer : Tea.TeaModel {
    public var micro: RLProgressMicro?

    public var miniIdx: Int32?

    public var numMinibatches: Int32?

    public var sync: RLProgressSync?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.micro?.validate()
        try self.sync?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.micro != nil {
            map["Micro"] = self.micro?.toMap()
        }
        if self.miniIdx != nil {
            map["MiniIdx"] = self.miniIdx!
        }
        if self.numMinibatches != nil {
            map["NumMinibatches"] = self.numMinibatches!
        }
        if self.sync != nil {
            map["Sync"] = self.sync?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Micro"] as? [String: Any?] {
            var model = RLProgressMicro()
            model.fromMap(value)
            self.micro = model
        }
        if let value = dict["MiniIdx"] as? Int32 {
            self.miniIdx = value
        }
        if let value = dict["NumMinibatches"] as? Int32 {
            self.numMinibatches = value
        }
        if let value = dict["Sync"] as? [String: Any?] {
            var model = RLProgressSync()
            model.fromMap(value)
            self.sync = model
        }
    }
}

public class RLSample : Tea.TeaModel {
    public var globalStep: String?

    public var latestDetail: String?

    public var latestStage: String?

    public var latestStatus: String?

    public var latestTimestampMs: Int64?

    public var promptUid: String?

    public var sampleIndex: String?

    public var terminalState: String?

    public var traceCount: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.globalStep != nil {
            map["GlobalStep"] = self.globalStep!
        }
        if self.latestDetail != nil {
            map["LatestDetail"] = self.latestDetail!
        }
        if self.latestStage != nil {
            map["LatestStage"] = self.latestStage!
        }
        if self.latestStatus != nil {
            map["LatestStatus"] = self.latestStatus!
        }
        if self.latestTimestampMs != nil {
            map["LatestTimestampMs"] = self.latestTimestampMs!
        }
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.sampleIndex != nil {
            map["SampleIndex"] = self.sampleIndex!
        }
        if self.terminalState != nil {
            map["TerminalState"] = self.terminalState!
        }
        if self.traceCount != nil {
            map["TraceCount"] = self.traceCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GlobalStep"] as? String {
            self.globalStep = value
        }
        if let value = dict["LatestDetail"] as? String {
            self.latestDetail = value
        }
        if let value = dict["LatestStage"] as? String {
            self.latestStage = value
        }
        if let value = dict["LatestStatus"] as? String {
            self.latestStatus = value
        }
        if let value = dict["LatestTimestampMs"] as? Int64 {
            self.latestTimestampMs = value
        }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["SampleIndex"] as? String {
            self.sampleIndex = value
        }
        if let value = dict["TerminalState"] as? String {
            self.terminalState = value
        }
        if let value = dict["TraceCount"] as? Int64 {
            self.traceCount = value
        }
    }
}

public class RLSampleEvent : Tea.TeaModel {
    public var detail: String?

    public var from: String?

    public var globalStep: String?

    public var stage: String?

    public var timestampMs: Int64?

    public var to: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.detail != nil {
            map["Detail"] = self.detail!
        }
        if self.from != nil {
            map["From"] = self.from!
        }
        if self.globalStep != nil {
            map["GlobalStep"] = self.globalStep!
        }
        if self.stage != nil {
            map["Stage"] = self.stage!
        }
        if self.timestampMs != nil {
            map["TimestampMs"] = self.timestampMs!
        }
        if self.to != nil {
            map["To"] = self.to!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Detail"] as? String {
            self.detail = value
        }
        if let value = dict["From"] as? String {
            self.from = value
        }
        if let value = dict["GlobalStep"] as? String {
            self.globalStep = value
        }
        if let value = dict["Stage"] as? String {
            self.stage = value
        }
        if let value = dict["TimestampMs"] as? Int64 {
            self.timestampMs = value
        }
        if let value = dict["To"] as? String {
            self.to = value
        }
    }
}

public class RLTrajectory : Tea.TeaModel {
    public var latestTimestampMs: Int64?

    public var sampleIndex: String?

    public var terminalState: String?

    public var traceCount: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.latestTimestampMs != nil {
            map["LatestTimestampMs"] = self.latestTimestampMs!
        }
        if self.sampleIndex != nil {
            map["SampleIndex"] = self.sampleIndex!
        }
        if self.terminalState != nil {
            map["TerminalState"] = self.terminalState!
        }
        if self.traceCount != nil {
            map["TraceCount"] = self.traceCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["LatestTimestampMs"] as? Int64 {
            self.latestTimestampMs = value
        }
        if let value = dict["SampleIndex"] as? String {
            self.sampleIndex = value
        }
        if let value = dict["TerminalState"] as? String {
            self.terminalState = value
        }
        if let value = dict["TraceCount"] as? Int64 {
            self.traceCount = value
        }
    }
}

public class RecipeEvalDetail : Tea.TeaModel {
    public var command: String?

    public var envs: [String: String]?

    public var image: String?

    public var isDefaultDetail: Bool?

    public var model: String?

    public var paramsJson: [String: Any]?

    public var renderer: String?

    public var resource: RecipeResource?

    public var resourceId: Int64?

    public var runtimeMinutes: Int32?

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
        if self.command != nil {
            map["Command"] = self.command!
        }
        if self.envs != nil {
            map["Envs"] = self.envs!
        }
        if self.image != nil {
            map["Image"] = self.image!
        }
        if self.isDefaultDetail != nil {
            map["IsDefaultDetail"] = self.isDefaultDetail!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.paramsJson != nil {
            map["ParamsJson"] = self.paramsJson!
        }
        if self.renderer != nil {
            map["Renderer"] = self.renderer!
        }
        if self.resource != nil {
            map["Resource"] = self.resource?.toMap()
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.runtimeMinutes != nil {
            map["RuntimeMinutes"] = self.runtimeMinutes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Command"] as? String {
            self.command = value
        }
        if let value = dict["Envs"] as? [String: String] {
            self.envs = value
        }
        if let value = dict["Image"] as? String {
            self.image = value
        }
        if let value = dict["IsDefaultDetail"] as? Bool {
            self.isDefaultDetail = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["ParamsJson"] as? [String: Any] {
            self.paramsJson = value
        }
        if let value = dict["Renderer"] as? String {
            self.renderer = value
        }
        if let value = dict["Resource"] as? [String: Any?] {
            var model = RecipeResource()
            model.fromMap(value)
            self.resource = model
        }
        if let value = dict["ResourceId"] as? Int64 {
            self.resourceId = value
        }
        if let value = dict["RuntimeMinutes"] as? Int32 {
            self.runtimeMinutes = value
        }
    }
}

public class RecipeEvalDetailView : Tea.TeaModel {
    public var command: String?

    public var detailId: Int64?

    public var envs: [String: String]?

    public var image: String?

    public var isDefaultDetail: Bool?

    public var model: String?

    public var paramsJson: [String: Any]?

    public var renderer: String?

    public var resource: RecipeResourceView?

    public var runtimeMinutes: Int32?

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
        if self.command != nil {
            map["Command"] = self.command!
        }
        if self.detailId != nil {
            map["DetailId"] = self.detailId!
        }
        if self.envs != nil {
            map["Envs"] = self.envs!
        }
        if self.image != nil {
            map["Image"] = self.image!
        }
        if self.isDefaultDetail != nil {
            map["IsDefaultDetail"] = self.isDefaultDetail!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.paramsJson != nil {
            map["ParamsJson"] = self.paramsJson!
        }
        if self.renderer != nil {
            map["Renderer"] = self.renderer!
        }
        if self.resource != nil {
            map["Resource"] = self.resource?.toMap()
        }
        if self.runtimeMinutes != nil {
            map["RuntimeMinutes"] = self.runtimeMinutes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Command"] as? String {
            self.command = value
        }
        if let value = dict["DetailId"] as? Int64 {
            self.detailId = value
        }
        if let value = dict["Envs"] as? [String: String] {
            self.envs = value
        }
        if let value = dict["Image"] as? String {
            self.image = value
        }
        if let value = dict["IsDefaultDetail"] as? Bool {
            self.isDefaultDetail = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["ParamsJson"] as? [String: Any] {
            self.paramsJson = value
        }
        if let value = dict["Renderer"] as? String {
            self.renderer = value
        }
        if let value = dict["Resource"] as? [String: Any?] {
            var model = RecipeResourceView()
            model.fromMap(value)
            self.resource = model
        }
        if let value = dict["RuntimeMinutes"] as? Int32 {
            self.runtimeMinutes = value
        }
    }
}

public class RecipeResource : Tea.TeaModel {
    public var resourceType: String?

    public var specs: [RecipeSpec]?

    public override init() {
        super.init()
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
            map["ResourceType"] = self.resourceType!
        }
        if self.specs != nil {
            var tmp : [Any] = []
            for k in self.specs! {
                tmp.append(k.toMap())
            }
            map["Specs"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["Specs"] as? [Any?] {
            var tmp : [RecipeSpec] = []
            for v in value {
                if v != nil {
                    var model = RecipeSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.specs = tmp
        }
    }
}

public class RecipeResourceView : Tea.TeaModel {
    public var resourceId: Int64?

    public var resourceType: String?

    public var specs: [RecipeSpec]?

    public override init() {
        super.init()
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
        if self.specs != nil {
            var tmp : [Any] = []
            for k in self.specs! {
                tmp.append(k.toMap())
            }
            map["Specs"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ResourceId"] as? Int64 {
            self.resourceId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["Specs"] as? [Any?] {
            var tmp : [RecipeSpec] = []
            for v in value {
                if v != nil {
                    var model = RecipeSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.specs = tmp
        }
    }
}

public class RecipeSpec : Tea.TeaModel {
    public var CPU: String?

    public var ecsSpec: String?

    public var GPU: String?

    public var GPUType: String?

    public var memory: String?

    public var podCount: Int32?

    public var quotaId: String?

    public var sharedMemory: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.CPU != nil {
            map["CPU"] = self.CPU!
        }
        if self.ecsSpec != nil {
            map["EcsSpec"] = self.ecsSpec!
        }
        if self.GPU != nil {
            map["GPU"] = self.GPU!
        }
        if self.GPUType != nil {
            map["GPUType"] = self.GPUType!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        if self.podCount != nil {
            map["PodCount"] = self.podCount!
        }
        if self.quotaId != nil {
            map["QuotaId"] = self.quotaId!
        }
        if self.sharedMemory != nil {
            map["SharedMemory"] = self.sharedMemory!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CPU"] as? String {
            self.CPU = value
        }
        if let value = dict["EcsSpec"] as? String {
            self.ecsSpec = value
        }
        if let value = dict["GPU"] as? String {
            self.GPU = value
        }
        if let value = dict["GPUType"] as? String {
            self.GPUType = value
        }
        if let value = dict["Memory"] as? String {
            self.memory = value
        }
        if let value = dict["PodCount"] as? Int32 {
            self.podCount = value
        }
        if let value = dict["QuotaId"] as? String {
            self.quotaId = value
        }
        if let value = dict["SharedMemory"] as? String {
            self.sharedMemory = value
        }
    }
}

public class RecipeSummary : Tea.TeaModel {
    public var algorithmLabel: [String]?

    public var creator: String?

    public var description_: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public var isDefaultRecipe: Bool?

    public var model: String?

    public var name: String?

    public var ownerType: String?

    public var recipeId: String?

    public var recipeType: [String]?

    public var source: String?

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
        if self.algorithmLabel != nil {
            map["AlgorithmLabel"] = self.algorithmLabel!
        }
        if self.creator != nil {
            map["Creator"] = self.creator!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.isDefaultRecipe != nil {
            map["IsDefaultRecipe"] = self.isDefaultRecipe!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.ownerType != nil {
            map["OwnerType"] = self.ownerType!
        }
        if self.recipeId != nil {
            map["RecipeId"] = self.recipeId!
        }
        if self.recipeType != nil {
            map["RecipeType"] = self.recipeType!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AlgorithmLabel"] as? [String] {
            self.algorithmLabel = value
        }
        if let value = dict["Creator"] as? String {
            self.creator = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["IsDefaultRecipe"] as? Bool {
            self.isDefaultRecipe = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["OwnerType"] as? String {
            self.ownerType = value
        }
        if let value = dict["RecipeId"] as? String {
            self.recipeId = value
        }
        if let value = dict["RecipeType"] as? [String] {
            self.recipeType = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class RecipeTrainDetail : Tea.TeaModel {
    public var command: String?

    public var envs: [String: String]?

    public var image: String?

    public var inferenceImage: String?

    public var inferenceParamsJson: [String: Any]?

    public var inferenceResource: RecipeResource?

    public var inferenceResourceId: Int64?

    public var isDefaultDetail: Bool?

    public var model: String?

    public var renderer: String?

    public var runtimeMinutes: Int32?

    public var saveIntervalStepsDefault: Int32?

    public var trainResource: RecipeResource?

    public var trainResourceId: Int64?

    public var trainerMode: String?

    public var trainingParamsJson: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.inferenceResource?.validate()
        try self.trainResource?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.command != nil {
            map["Command"] = self.command!
        }
        if self.envs != nil {
            map["Envs"] = self.envs!
        }
        if self.image != nil {
            map["Image"] = self.image!
        }
        if self.inferenceImage != nil {
            map["InferenceImage"] = self.inferenceImage!
        }
        if self.inferenceParamsJson != nil {
            map["InferenceParamsJson"] = self.inferenceParamsJson!
        }
        if self.inferenceResource != nil {
            map["InferenceResource"] = self.inferenceResource?.toMap()
        }
        if self.inferenceResourceId != nil {
            map["InferenceResourceId"] = self.inferenceResourceId!
        }
        if self.isDefaultDetail != nil {
            map["IsDefaultDetail"] = self.isDefaultDetail!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.renderer != nil {
            map["Renderer"] = self.renderer!
        }
        if self.runtimeMinutes != nil {
            map["RuntimeMinutes"] = self.runtimeMinutes!
        }
        if self.saveIntervalStepsDefault != nil {
            map["SaveIntervalStepsDefault"] = self.saveIntervalStepsDefault!
        }
        if self.trainResource != nil {
            map["TrainResource"] = self.trainResource?.toMap()
        }
        if self.trainResourceId != nil {
            map["TrainResourceId"] = self.trainResourceId!
        }
        if self.trainerMode != nil {
            map["TrainerMode"] = self.trainerMode!
        }
        if self.trainingParamsJson != nil {
            map["TrainingParamsJson"] = self.trainingParamsJson!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Command"] as? String {
            self.command = value
        }
        if let value = dict["Envs"] as? [String: String] {
            self.envs = value
        }
        if let value = dict["Image"] as? String {
            self.image = value
        }
        if let value = dict["InferenceImage"] as? String {
            self.inferenceImage = value
        }
        if let value = dict["InferenceParamsJson"] as? [String: Any] {
            self.inferenceParamsJson = value
        }
        if let value = dict["InferenceResource"] as? [String: Any?] {
            var model = RecipeResource()
            model.fromMap(value)
            self.inferenceResource = model
        }
        if let value = dict["InferenceResourceId"] as? Int64 {
            self.inferenceResourceId = value
        }
        if let value = dict["IsDefaultDetail"] as? Bool {
            self.isDefaultDetail = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["Renderer"] as? String {
            self.renderer = value
        }
        if let value = dict["RuntimeMinutes"] as? Int32 {
            self.runtimeMinutes = value
        }
        if let value = dict["SaveIntervalStepsDefault"] as? Int32 {
            self.saveIntervalStepsDefault = value
        }
        if let value = dict["TrainResource"] as? [String: Any?] {
            var model = RecipeResource()
            model.fromMap(value)
            self.trainResource = model
        }
        if let value = dict["TrainResourceId"] as? Int64 {
            self.trainResourceId = value
        }
        if let value = dict["TrainerMode"] as? String {
            self.trainerMode = value
        }
        if let value = dict["TrainingParamsJson"] as? [String: Any] {
            self.trainingParamsJson = value
        }
    }
}

public class RecipeTrainDetailView : Tea.TeaModel {
    public var command: String?

    public var detailId: Int64?

    public var envs: [String: String]?

    public var image: String?

    public var inferenceImage: String?

    public var inferenceParamsJson: [String: Any]?

    public var inferenceResource: RecipeResourceView?

    public var isDefaultDetail: Bool?

    public var model: String?

    public var renderer: String?

    public var runtimeMinutes: Int32?

    public var saveIntervalStepsDefault: Int32?

    public var trainResource: RecipeResourceView?

    public var trainerMode: String?

    public var trainingParamsJson: [String: Any]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.inferenceResource?.validate()
        try self.trainResource?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.command != nil {
            map["Command"] = self.command!
        }
        if self.detailId != nil {
            map["DetailId"] = self.detailId!
        }
        if self.envs != nil {
            map["Envs"] = self.envs!
        }
        if self.image != nil {
            map["Image"] = self.image!
        }
        if self.inferenceImage != nil {
            map["InferenceImage"] = self.inferenceImage!
        }
        if self.inferenceParamsJson != nil {
            map["InferenceParamsJson"] = self.inferenceParamsJson!
        }
        if self.inferenceResource != nil {
            map["InferenceResource"] = self.inferenceResource?.toMap()
        }
        if self.isDefaultDetail != nil {
            map["IsDefaultDetail"] = self.isDefaultDetail!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.renderer != nil {
            map["Renderer"] = self.renderer!
        }
        if self.runtimeMinutes != nil {
            map["RuntimeMinutes"] = self.runtimeMinutes!
        }
        if self.saveIntervalStepsDefault != nil {
            map["SaveIntervalStepsDefault"] = self.saveIntervalStepsDefault!
        }
        if self.trainResource != nil {
            map["TrainResource"] = self.trainResource?.toMap()
        }
        if self.trainerMode != nil {
            map["TrainerMode"] = self.trainerMode!
        }
        if self.trainingParamsJson != nil {
            map["TrainingParamsJson"] = self.trainingParamsJson!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Command"] as? String {
            self.command = value
        }
        if let value = dict["DetailId"] as? Int64 {
            self.detailId = value
        }
        if let value = dict["Envs"] as? [String: String] {
            self.envs = value
        }
        if let value = dict["Image"] as? String {
            self.image = value
        }
        if let value = dict["InferenceImage"] as? String {
            self.inferenceImage = value
        }
        if let value = dict["InferenceParamsJson"] as? [String: Any] {
            self.inferenceParamsJson = value
        }
        if let value = dict["InferenceResource"] as? [String: Any?] {
            var model = RecipeResourceView()
            model.fromMap(value)
            self.inferenceResource = model
        }
        if let value = dict["IsDefaultDetail"] as? Bool {
            self.isDefaultDetail = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["Renderer"] as? String {
            self.renderer = value
        }
        if let value = dict["RuntimeMinutes"] as? Int32 {
            self.runtimeMinutes = value
        }
        if let value = dict["SaveIntervalStepsDefault"] as? Int32 {
            self.saveIntervalStepsDefault = value
        }
        if let value = dict["TrainResource"] as? [String: Any?] {
            var model = RecipeResourceView()
            model.fromMap(value)
            self.trainResource = model
        }
        if let value = dict["TrainerMode"] as? String {
            self.trainerMode = value
        }
        if let value = dict["TrainingParamsJson"] as? [String: Any] {
            self.trainingParamsJson = value
        }
    }
}

public class ResourceConfig : Tea.TeaModel {
    public var CPU: String?

    public var GPU: String?

    public var GPUType: String?

    public var memory: String?

    public var sharedMemory: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.CPU != nil {
            map["CPU"] = self.CPU!
        }
        if self.GPU != nil {
            map["GPU"] = self.GPU!
        }
        if self.GPUType != nil {
            map["GPUType"] = self.GPUType!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        if self.sharedMemory != nil {
            map["SharedMemory"] = self.sharedMemory!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CPU"] as? String {
            self.CPU = value
        }
        if let value = dict["GPU"] as? String {
            self.GPU = value
        }
        if let value = dict["GPUType"] as? String {
            self.GPUType = value
        }
        if let value = dict["Memory"] as? String {
            self.memory = value
        }
        if let value = dict["SharedMemory"] as? String {
            self.sharedMemory = value
        }
    }
}

public class ResourceLimit : Tea.TeaModel {
    public var CPU: String?

    public var GPU: String?

    public var memory: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.CPU != nil {
            map["CPU"] = self.CPU!
        }
        if self.GPU != nil {
            map["GPU"] = self.GPU!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CPU"] as? String {
            self.CPU = value
        }
        if let value = dict["GPU"] as? String {
            self.GPU = value
        }
        if let value = dict["Memory"] as? String {
            self.memory = value
        }
    }
}

public class ResourceRequirements : Tea.TeaModel {
    public var limits: [String: String]?

    public var requests: [String: String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.limits != nil {
            map["Limits"] = self.limits!
        }
        if self.requests != nil {
            map["Requests"] = self.requests!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Limits"] as? [String: String] {
            self.limits = value
        }
        if let value = dict["Requests"] as? [String: String] {
            self.requests = value
        }
    }
}

public class Resources : Tea.TeaModel {
    public var CPU: String?

    public var GPU: String?

    public var memory: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.CPU != nil {
            map["CPU"] = self.CPU!
        }
        if self.GPU != nil {
            map["GPU"] = self.GPU!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CPU"] as? String {
            self.CPU = value
        }
        if let value = dict["GPU"] as? String {
            self.GPU = value
        }
        if let value = dict["Memory"] as? String {
            self.memory = value
        }
    }
}

public class SanityCheckResultItem : Tea.TeaModel {
    public var checkNumber: Int32?

    public var finishedAt: String?

    public var message: String?

    public var phase: String?

    public var startedAt: String?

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
        if self.checkNumber != nil {
            map["CheckNumber"] = self.checkNumber!
        }
        if self.finishedAt != nil {
            map["FinishedAt"] = self.finishedAt!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.phase != nil {
            map["Phase"] = self.phase!
        }
        if self.startedAt != nil {
            map["StartedAt"] = self.startedAt!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CheckNumber"] as? Int32 {
            self.checkNumber = value
        }
        if let value = dict["FinishedAt"] as? String {
            self.finishedAt = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Phase"] as? String {
            self.phase = value
        }
        if let value = dict["StartedAt"] as? String {
            self.startedAt = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class SeccompProfile : Tea.TeaModel {
    public var localhostProfile: String?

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
        if self.localhostProfile != nil {
            map["LocalhostProfile"] = self.localhostProfile!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["LocalhostProfile"] as? String {
            self.localhostProfile = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class SecurityContext : Tea.TeaModel {
    public var capabilities: SecurityContextCapabilities?

    public var privileged: Bool?

    public var runAsGroup: Int64?

    public var runAsUser: Int64?

    public var seccompProfile: SeccompProfile?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.capabilities?.validate()
        try self.seccompProfile?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.capabilities != nil {
            map["Capabilities"] = self.capabilities?.toMap()
        }
        if self.privileged != nil {
            map["Privileged"] = self.privileged!
        }
        if self.runAsGroup != nil {
            map["RunAsGroup"] = self.runAsGroup!
        }
        if self.runAsUser != nil {
            map["RunAsUser"] = self.runAsUser!
        }
        if self.seccompProfile != nil {
            map["SeccompProfile"] = self.seccompProfile?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Capabilities"] as? [String: Any?] {
            var model = SecurityContextCapabilities()
            model.fromMap(value)
            self.capabilities = model
        }
        if let value = dict["Privileged"] as? Bool {
            self.privileged = value
        }
        if let value = dict["RunAsGroup"] as? Int64 {
            self.runAsGroup = value
        }
        if let value = dict["RunAsUser"] as? Int64 {
            self.runAsUser = value
        }
        if let value = dict["SeccompProfile"] as? [String: Any?] {
            var model = SeccompProfile()
            model.fromMap(value)
            self.seccompProfile = model
        }
    }
}

public class SecurityContextCapabilities : Tea.TeaModel {
    public var add: [String]?

    public var drop: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.add != nil {
            map["Add"] = self.add!
        }
        if self.drop != nil {
            map["Drop"] = self.drop!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Add"] as? [String] {
            self.add = value
        }
        if let value = dict["Drop"] as? [String] {
            self.drop = value
        }
    }
}

public class ServiceExposure : Tea.TeaModel {
    public var displayName: String?

    public var jobId: String?

    public var message: String?

    public var podId: String?

    public var port: Int32?

    public var serviceId: String?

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
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.port != nil {
            map["Port"] = self.port!
        }
        if self.serviceId != nil {
            map["ServiceId"] = self.serviceId!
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
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["Port"] as? Int32 {
            self.port = value
        }
        if let value = dict["ServiceId"] as? String {
            self.serviceId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class ServiceSpec : Tea.TeaModel {
    public var defaultPort: Int32?

    public var extraPorts: [Int32]?

    public var serviceMode: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.defaultPort != nil {
            map["DefaultPort"] = self.defaultPort!
        }
        if self.extraPorts != nil {
            map["ExtraPorts"] = self.extraPorts!
        }
        if self.serviceMode != nil {
            map["ServiceMode"] = self.serviceMode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DefaultPort"] as? Int32 {
            self.defaultPort = value
        }
        if let value = dict["ExtraPorts"] as? [Int32] {
            self.extraPorts = value
        }
        if let value = dict["ServiceMode"] as? String {
            self.serviceMode = value
        }
    }
}

public class SignalTarget : Tea.TeaModel {
    public var podNames: [String]?

    public var roles: [String]?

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
        if self.podNames != nil {
            map["PodNames"] = self.podNames!
        }
        if self.roles != nil {
            map["Roles"] = self.roles!
        }
        if self.scope != nil {
            map["Scope"] = self.scope!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PodNames"] as? [String] {
            self.podNames = value
        }
        if let value = dict["Roles"] as? [String] {
            self.roles = value
        }
        if let value = dict["Scope"] as? String {
            self.scope = value
        }
    }
}

public class SmartCache : Tea.TeaModel {
    public var cacheWorkerNum: Int64?

    public var cacheWorkerSize: Int64?

    public var description_: String?

    public var displayName: String?

    public var duration: String?

    public var endpoint: String?

    public var fileSystemId: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public var mountPath: String?

    public var options: String?

    public var path: String?

    public var smartCacheId: String?

    public var status: String?

    public var type: String?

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
        if self.cacheWorkerNum != nil {
            map["CacheWorkerNum"] = self.cacheWorkerNum!
        }
        if self.cacheWorkerSize != nil {
            map["CacheWorkerSize"] = self.cacheWorkerSize!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.duration != nil {
            map["Duration"] = self.duration!
        }
        if self.endpoint != nil {
            map["Endpoint"] = self.endpoint!
        }
        if self.fileSystemId != nil {
            map["FileSystemId"] = self.fileSystemId!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.mountPath != nil {
            map["MountPath"] = self.mountPath!
        }
        if self.options != nil {
            map["Options"] = self.options!
        }
        if self.path != nil {
            map["Path"] = self.path!
        }
        if self.smartCacheId != nil {
            map["SmartCacheId"] = self.smartCacheId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CacheWorkerNum"] as? Int64 {
            self.cacheWorkerNum = value
        }
        if let value = dict["CacheWorkerSize"] as? Int64 {
            self.cacheWorkerSize = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["Duration"] as? String {
            self.duration = value
        }
        if let value = dict["Endpoint"] as? String {
            self.endpoint = value
        }
        if let value = dict["FileSystemId"] as? String {
            self.fileSystemId = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["MountPath"] as? String {
            self.mountPath = value
        }
        if let value = dict["Options"] as? String {
            self.options = value
        }
        if let value = dict["Path"] as? String {
            self.path = value
        }
        if let value = dict["SmartCacheId"] as? String {
            self.smartCacheId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
    }
}

public class SpotSpec : Tea.TeaModel {
    public var spotDiscountLimit: Double?

    public var spotPriceLimit: Double?

    public var spotStrategy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.spotDiscountLimit != nil {
            map["SpotDiscountLimit"] = self.spotDiscountLimit!
        }
        if self.spotPriceLimit != nil {
            map["SpotPriceLimit"] = self.spotPriceLimit!
        }
        if self.spotStrategy != nil {
            map["SpotStrategy"] = self.spotStrategy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SpotDiscountLimit"] as? Double {
            self.spotDiscountLimit = value
        }
        if let value = dict["SpotPriceLimit"] as? Double {
            self.spotPriceLimit = value
        }
        if let value = dict["SpotStrategy"] as? String {
            self.spotStrategy = value
        }
    }
}

public class StartupDependency : Tea.TeaModel {
    public var minReplicas: String?

    public var onPhase: String?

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
        if self.minReplicas != nil {
            map["MinReplicas"] = self.minReplicas!
        }
        if self.onPhase != nil {
            map["OnPhase"] = self.onPhase!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MinReplicas"] as? String {
            self.minReplicas = value
        }
        if let value = dict["OnPhase"] as? String {
            self.onPhase = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class StatusTransitionItem : Tea.TeaModel {
    public var endTime: String?

    public var reasonCode: String?

    public var reasonMessage: String?

    public var startTime: String?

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
        if self.reasonCode != nil {
            map["ReasonCode"] = self.reasonCode!
        }
        if self.reasonMessage != nil {
            map["ReasonMessage"] = self.reasonMessage!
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
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["ReasonCode"] as? String {
            self.reasonCode = value
        }
        if let value = dict["ReasonMessage"] as? String {
            self.reasonMessage = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class SystemDisk : Tea.TeaModel {
    public var category: String?

    public var performanceLevel: String?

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
        if self.category != nil {
            map["Category"] = self.category!
        }
        if self.performanceLevel != nil {
            map["PerformanceLevel"] = self.performanceLevel!
        }
        if self.size != nil {
            map["Size"] = self.size!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Category"] as? String {
            self.category = value
        }
        if let value = dict["PerformanceLevel"] as? String {
            self.performanceLevel = value
        }
        if let value = dict["Size"] as? Int64 {
            self.size = value
        }
    }
}

public class Tensorboard : Tea.TeaModel {
    public var accessibility: String?

    public var cpu: Int64?

    public var dataSourceId: String?

    public var dataSourceType: String?

    public var displayName: String?

    public var duration: String?

    public var gmtCreateTime: String?

    public var gmtFinishTime: String?

    public var gmtModifyTime: String?

    public var jobId: String?

    public var maxRunningTimeMinutes: Int64?

    public var memory: Int64?

    public var options: String?

    public var priority: String?

    public var quotaId: String?

    public var quotaName: String?

    public var reasonCode: String?

    public var reasonMessage: String?

    public var requestId: String?

    public var status: String?

    public var summaryPath: String?

    public var summaryRelativePath: String?

    public var tensorboardDataSources: [TensorboardDataSourceSpec]?

    public var tensorboardId: String?

    public var tensorboardSpec: TensorboardSpec?

    public var tensorboardUrl: String?

    public var token: String?

    public var userId: String?

    public var username: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.tensorboardSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.cpu != nil {
            map["Cpu"] = self.cpu!
        }
        if self.dataSourceId != nil {
            map["DataSourceId"] = self.dataSourceId!
        }
        if self.dataSourceType != nil {
            map["DataSourceType"] = self.dataSourceType!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.duration != nil {
            map["Duration"] = self.duration!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtFinishTime != nil {
            map["GmtFinishTime"] = self.gmtFinishTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.maxRunningTimeMinutes != nil {
            map["MaxRunningTimeMinutes"] = self.maxRunningTimeMinutes!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        if self.options != nil {
            map["Options"] = self.options!
        }
        if self.priority != nil {
            map["Priority"] = self.priority!
        }
        if self.quotaId != nil {
            map["QuotaId"] = self.quotaId!
        }
        if self.quotaName != nil {
            map["QuotaName"] = self.quotaName!
        }
        if self.reasonCode != nil {
            map["ReasonCode"] = self.reasonCode!
        }
        if self.reasonMessage != nil {
            map["ReasonMessage"] = self.reasonMessage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.summaryPath != nil {
            map["SummaryPath"] = self.summaryPath!
        }
        if self.summaryRelativePath != nil {
            map["SummaryRelativePath"] = self.summaryRelativePath!
        }
        if self.tensorboardDataSources != nil {
            var tmp : [Any] = []
            for k in self.tensorboardDataSources! {
                tmp.append(k.toMap())
            }
            map["TensorboardDataSources"] = tmp
        }
        if self.tensorboardId != nil {
            map["TensorboardId"] = self.tensorboardId!
        }
        if self.tensorboardSpec != nil {
            map["TensorboardSpec"] = self.tensorboardSpec?.toMap()
        }
        if self.tensorboardUrl != nil {
            map["TensorboardUrl"] = self.tensorboardUrl!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["Cpu"] as? Int64 {
            self.cpu = value
        }
        if let value = dict["DataSourceId"] as? String {
            self.dataSourceId = value
        }
        if let value = dict["DataSourceType"] as? String {
            self.dataSourceType = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["Duration"] as? String {
            self.duration = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtFinishTime"] as? String {
            self.gmtFinishTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["MaxRunningTimeMinutes"] as? Int64 {
            self.maxRunningTimeMinutes = value
        }
        if let value = dict["Memory"] as? Int64 {
            self.memory = value
        }
        if let value = dict["Options"] as? String {
            self.options = value
        }
        if let value = dict["Priority"] as? String {
            self.priority = value
        }
        if let value = dict["QuotaId"] as? String {
            self.quotaId = value
        }
        if let value = dict["QuotaName"] as? String {
            self.quotaName = value
        }
        if let value = dict["ReasonCode"] as? String {
            self.reasonCode = value
        }
        if let value = dict["ReasonMessage"] as? String {
            self.reasonMessage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["SummaryPath"] as? String {
            self.summaryPath = value
        }
        if let value = dict["SummaryRelativePath"] as? String {
            self.summaryRelativePath = value
        }
        if let value = dict["TensorboardDataSources"] as? [Any?] {
            var tmp : [TensorboardDataSourceSpec] = []
            for v in value {
                if v != nil {
                    var model = TensorboardDataSourceSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tensorboardDataSources = tmp
        }
        if let value = dict["TensorboardId"] as? String {
            self.tensorboardId = value
        }
        if let value = dict["TensorboardSpec"] as? [String: Any?] {
            var model = TensorboardSpec()
            model.fromMap(value)
            self.tensorboardSpec = model
        }
        if let value = dict["TensorboardUrl"] as? String {
            self.tensorboardUrl = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class TensorboardDataSourceSpec : Tea.TeaModel {
    public var dataSourceType: String?

    public var directoryName: String?

    public var fullSummaryPath: String?

    public var id: String?

    public var name: String?

    public var sourceType: String?

    public var summaryPath: String?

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
        if self.dataSourceType != nil {
            map["DataSourceType"] = self.dataSourceType!
        }
        if self.directoryName != nil {
            map["DirectoryName"] = self.directoryName!
        }
        if self.fullSummaryPath != nil {
            map["FullSummaryPath"] = self.fullSummaryPath!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.sourceType != nil {
            map["SourceType"] = self.sourceType!
        }
        if self.summaryPath != nil {
            map["SummaryPath"] = self.summaryPath!
        }
        if self.uri != nil {
            map["Uri"] = self.uri!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DataSourceType"] as? String {
            self.dataSourceType = value
        }
        if let value = dict["DirectoryName"] as? String {
            self.directoryName = value
        }
        if let value = dict["FullSummaryPath"] as? String {
            self.fullSummaryPath = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["SourceType"] as? String {
            self.sourceType = value
        }
        if let value = dict["SummaryPath"] as? String {
            self.summaryPath = value
        }
        if let value = dict["Uri"] as? String {
            self.uri = value
        }
    }
}

public class TensorboardSpec : Tea.TeaModel {
    public var ecsType: String?

    public var securityGroupId: String?

    public var switchId: String?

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
        if self.ecsType != nil {
            map["EcsType"] = self.ecsType!
        }
        if self.securityGroupId != nil {
            map["SecurityGroupId"] = self.securityGroupId!
        }
        if self.switchId != nil {
            map["SwitchId"] = self.switchId!
        }
        if self.vpcId != nil {
            map["VpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EcsType"] as? String {
            self.ecsType = value
        }
        if let value = dict["SecurityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["SwitchId"] as? String {
            self.switchId = value
        }
        if let value = dict["VpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class TokenSettings : Tea.TeaModel {
    public var enableCrossAccountAccess: Bool?

    public var enableLogDownloadJob: Bool?

    public var shareType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.enableCrossAccountAccess != nil {
            map["EnableCrossAccountAccess"] = self.enableCrossAccountAccess!
        }
        if self.enableLogDownloadJob != nil {
            map["EnableLogDownloadJob"] = self.enableLogDownloadJob!
        }
        if self.shareType != nil {
            map["ShareType"] = self.shareType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EnableCrossAccountAccess"] as? Bool {
            self.enableCrossAccountAccess = value
        }
        if let value = dict["EnableLogDownloadJob"] as? Bool {
            self.enableLogDownloadJob = value
        }
        if let value = dict["ShareType"] as? String {
            self.shareType = value
        }
    }
}

public class UpdateJobContext : Tea.TeaModel {
    public var updateJobFields: [UpdateJobField]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.updateJobFields != nil {
            var tmp : [Any] = []
            for k in self.updateJobFields! {
                tmp.append(k.toMap())
            }
            map["UpdateJobFields"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["UpdateJobFields"] as? [Any?] {
            var tmp : [UpdateJobField] = []
            for v in value {
                if v != nil {
                    var model = UpdateJobField()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.updateJobFields = tmp
        }
    }
}

public class UpdateJobField : Tea.TeaModel {
    public var expectedValue: String?

    public var field: String?

    public var operationID: String?

    public var reasonCode: String?

    public var reasonMessage: String?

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
        if self.expectedValue != nil {
            map["ExpectedValue"] = self.expectedValue!
        }
        if self.field != nil {
            map["Field"] = self.field!
        }
        if self.operationID != nil {
            map["OperationID"] = self.operationID!
        }
        if self.reasonCode != nil {
            map["ReasonCode"] = self.reasonCode!
        }
        if self.reasonMessage != nil {
            map["ReasonMessage"] = self.reasonMessage!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpectedValue"] as? String {
            self.expectedValue = value
        }
        if let value = dict["Field"] as? String {
            self.field = value
        }
        if let value = dict["OperationID"] as? String {
            self.operationID = value
        }
        if let value = dict["ReasonCode"] as? String {
            self.reasonCode = value
        }
        if let value = dict["ReasonMessage"] as? String {
            self.reasonMessage = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class UserVpc : Tea.TeaModel {
    public var defaultRoute: String?

    public var extendedCIDRs: [String]?

    public var roleChain: String?

    public var securityGroupId: String?

    public var switchId: String?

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
        if self.defaultRoute != nil {
            map["DefaultRoute"] = self.defaultRoute!
        }
        if self.extendedCIDRs != nil {
            map["ExtendedCIDRs"] = self.extendedCIDRs!
        }
        if self.roleChain != nil {
            map["RoleChain"] = self.roleChain!
        }
        if self.securityGroupId != nil {
            map["SecurityGroupId"] = self.securityGroupId!
        }
        if self.switchId != nil {
            map["SwitchId"] = self.switchId!
        }
        if self.vpcId != nil {
            map["VpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DefaultRoute"] as? String {
            self.defaultRoute = value
        }
        if let value = dict["ExtendedCIDRs"] as? [String] {
            self.extendedCIDRs = value
        }
        if let value = dict["RoleChain"] as? String {
            self.roleChain = value
        }
        if let value = dict["SecurityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["SwitchId"] as? String {
            self.switchId = value
        }
        if let value = dict["VpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class Workspace : Tea.TeaModel {
    public var creator: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public var members: [Member]?

    public var quotas: [Quota]?

    public var totalResources: Resources?

    public var workspaceAdmins: [Member]?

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
        try self.totalResources?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.creator != nil {
            map["Creator"] = self.creator!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.members != nil {
            var tmp : [Any] = []
            for k in self.members! {
                tmp.append(k.toMap())
            }
            map["Members"] = tmp
        }
        if self.quotas != nil {
            var tmp : [Any] = []
            for k in self.quotas! {
                tmp.append(k.toMap())
            }
            map["Quotas"] = tmp
        }
        if self.totalResources != nil {
            map["TotalResources"] = self.totalResources?.toMap()
        }
        if self.workspaceAdmins != nil {
            var tmp : [Any] = []
            for k in self.workspaceAdmins! {
                tmp.append(k.toMap())
            }
            map["WorkspaceAdmins"] = tmp
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        if self.workspaceName != nil {
            map["WorkspaceName"] = self.workspaceName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Creator"] as? String {
            self.creator = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["Members"] as? [Any?] {
            var tmp : [Member] = []
            for v in value {
                if v != nil {
                    var model = Member()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.members = tmp
        }
        if let value = dict["Quotas"] as? [Any?] {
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
        if let value = dict["TotalResources"] as? [String: Any?] {
            var model = Resources()
            model.fromMap(value)
            self.totalResources = model
        }
        if let value = dict["WorkspaceAdmins"] as? [Any?] {
            var tmp : [Member] = []
            for v in value {
                if v != nil {
                    var model = Member()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.workspaceAdmins = tmp
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["WorkspaceName"] as? String {
            self.workspaceName = value
        }
    }
}

public class CreateJobRequest : Tea.TeaModel {
    public class CodeSource : Tea.TeaModel {
        public var branch: String?

        public var codeSourceId: String?

        public var commit: String?

        public var isSharedMountPath: Bool?

        public var mountPath: String?

        public override init() {
            super.init()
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
                map["Branch"] = self.branch!
            }
            if self.codeSourceId != nil {
                map["CodeSourceId"] = self.codeSourceId!
            }
            if self.commit != nil {
                map["Commit"] = self.commit!
            }
            if self.isSharedMountPath != nil {
                map["IsSharedMountPath"] = self.isSharedMountPath!
            }
            if self.mountPath != nil {
                map["MountPath"] = self.mountPath!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Branch"] as? String {
                self.branch = value
            }
            if let value = dict["CodeSourceId"] as? String {
                self.codeSourceId = value
            }
            if let value = dict["Commit"] as? String {
                self.commit = value
            }
            if let value = dict["IsSharedMountPath"] as? Bool {
                self.isSharedMountPath = value
            }
            if let value = dict["MountPath"] as? String {
                self.mountPath = value
            }
        }
    }
    public class CustomEnvs : Tea.TeaModel {
        public var key: String?

        public var value: String?

        public var visible: String?

        public override init() {
            super.init()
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
            if self.visible != nil {
                map["Visible"] = self.visible!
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
            if let value = dict["Visible"] as? String {
                self.visible = value
            }
        }
    }
    public class DataSources : Tea.TeaModel {
        public var accessPointId: String?

        public var dataSourceId: String?

        public var dataSourceVersion: String?

        public var enableCache: Bool?

        public var mountAccess: String?

        public var mountPath: String?

        public var options: String?

        public var roleArn: String?

        public var roleChain: String?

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
            if self.accessPointId != nil {
                map["AccessPointId"] = self.accessPointId!
            }
            if self.dataSourceId != nil {
                map["DataSourceId"] = self.dataSourceId!
            }
            if self.dataSourceVersion != nil {
                map["DataSourceVersion"] = self.dataSourceVersion!
            }
            if self.enableCache != nil {
                map["EnableCache"] = self.enableCache!
            }
            if self.mountAccess != nil {
                map["MountAccess"] = self.mountAccess!
            }
            if self.mountPath != nil {
                map["MountPath"] = self.mountPath!
            }
            if self.options != nil {
                map["Options"] = self.options!
            }
            if self.roleArn != nil {
                map["RoleArn"] = self.roleArn!
            }
            if self.roleChain != nil {
                map["RoleChain"] = self.roleChain!
            }
            if self.uri != nil {
                map["Uri"] = self.uri!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccessPointId"] as? String {
                self.accessPointId = value
            }
            if let value = dict["DataSourceId"] as? String {
                self.dataSourceId = value
            }
            if let value = dict["DataSourceVersion"] as? String {
                self.dataSourceVersion = value
            }
            if let value = dict["EnableCache"] as? Bool {
                self.enableCache = value
            }
            if let value = dict["MountAccess"] as? String {
                self.mountAccess = value
            }
            if let value = dict["MountPath"] as? String {
                self.mountPath = value
            }
            if let value = dict["Options"] as? String {
                self.options = value
            }
            if let value = dict["RoleArn"] as? String {
                self.roleArn = value
            }
            if let value = dict["RoleChain"] as? String {
                self.roleChain = value
            }
            if let value = dict["Uri"] as? String {
                self.uri = value
            }
        }
    }
    public class ProfileSpec : Tea.TeaModel {
        public class Modules : Tea.TeaModel {
            public class Params : Tea.TeaModel {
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
            public var name: String?

            public var params: [CreateJobRequest.ProfileSpec.Modules.Params]?

            public override init() {
                super.init()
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
                    map["Name"] = self.name!
                }
                if self.params != nil {
                    var tmp : [Any] = []
                    for k in self.params! {
                        tmp.append(k.toMap())
                    }
                    map["Params"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Params"] as? [Any?] {
                    var tmp : [CreateJobRequest.ProfileSpec.Modules.Params] = []
                    for v in value {
                        if v != nil {
                            var model = CreateJobRequest.ProfileSpec.Modules.Params()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.params = tmp
                }
            }
        }
        public var modules: [CreateJobRequest.ProfileSpec.Modules]?

        public var windowSeconds: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.modules != nil {
                var tmp : [Any] = []
                for k in self.modules! {
                    tmp.append(k.toMap())
                }
                map["Modules"] = tmp
            }
            if self.windowSeconds != nil {
                map["WindowSeconds"] = self.windowSeconds!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Modules"] as? [Any?] {
                var tmp : [CreateJobRequest.ProfileSpec.Modules] = []
                for v in value {
                    if v != nil {
                        var model = CreateJobRequest.ProfileSpec.Modules()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.modules = tmp
            }
            if let value = dict["WindowSeconds"] as? Int32 {
                self.windowSeconds = value
            }
        }
    }
    public class UserVpc : Tea.TeaModel {
        public var defaultRoute: String?

        public var extendedCIDRs: [String]?

        public var securityGroupId: String?

        public var switchId: String?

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
            if self.defaultRoute != nil {
                map["DefaultRoute"] = self.defaultRoute!
            }
            if self.extendedCIDRs != nil {
                map["ExtendedCIDRs"] = self.extendedCIDRs!
            }
            if self.securityGroupId != nil {
                map["SecurityGroupId"] = self.securityGroupId!
            }
            if self.switchId != nil {
                map["SwitchId"] = self.switchId!
            }
            if self.vpcId != nil {
                map["VpcId"] = self.vpcId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DefaultRoute"] as? String {
                self.defaultRoute = value
            }
            if let value = dict["ExtendedCIDRs"] as? [String] {
                self.extendedCIDRs = value
            }
            if let value = dict["SecurityGroupId"] as? String {
                self.securityGroupId = value
            }
            if let value = dict["SwitchId"] as? String {
                self.switchId = value
            }
            if let value = dict["VpcId"] as? String {
                self.vpcId = value
            }
        }
    }
    public var accessibility: String?

    public var codeSource: CreateJobRequest.CodeSource?

    public var credentialConfig: CredentialConfig?

    public var customEnvs: [CreateJobRequest.CustomEnvs]?

    public var dataSources: [CreateJobRequest.DataSources]?

    public var debuggerConfigContent: String?

    public var description_: String?

    public var displayName: String?

    public var dryRun: Bool?

    public var elasticSpec: JobElasticSpec?

    public var envs: [String: String]?

    public var jobMaxRunningTimeMinutes: Int64?

    public var jobSpecs: [JobSpec]?

    public var jobType: String?

    public var options: String?

    public var priority: Int32?

    public var profileSpec: CreateJobRequest.ProfileSpec?

    public var resourceId: String?

    public var schedulingStrategy: String?

    public var settings: JobSettings?

    public var successPolicy: String?

    public var templateId: String?

    public var templateVersion: Int32?

    public var thirdpartyLibDir: String?

    public var thirdpartyLibs: [String]?

    public var userCommand: String?

    public var userVpc: CreateJobRequest.UserVpc?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.codeSource?.validate()
        try self.credentialConfig?.validate()
        try self.elasticSpec?.validate()
        try self.profileSpec?.validate()
        try self.settings?.validate()
        try self.userVpc?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.codeSource != nil {
            map["CodeSource"] = self.codeSource?.toMap()
        }
        if self.credentialConfig != nil {
            map["CredentialConfig"] = self.credentialConfig?.toMap()
        }
        if self.customEnvs != nil {
            var tmp : [Any] = []
            for k in self.customEnvs! {
                tmp.append(k.toMap())
            }
            map["CustomEnvs"] = tmp
        }
        if self.dataSources != nil {
            var tmp : [Any] = []
            for k in self.dataSources! {
                tmp.append(k.toMap())
            }
            map["DataSources"] = tmp
        }
        if self.debuggerConfigContent != nil {
            map["DebuggerConfigContent"] = self.debuggerConfigContent!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.dryRun != nil {
            map["DryRun"] = self.dryRun!
        }
        if self.elasticSpec != nil {
            map["ElasticSpec"] = self.elasticSpec?.toMap()
        }
        if self.envs != nil {
            map["Envs"] = self.envs!
        }
        if self.jobMaxRunningTimeMinutes != nil {
            map["JobMaxRunningTimeMinutes"] = self.jobMaxRunningTimeMinutes!
        }
        if self.jobSpecs != nil {
            var tmp : [Any] = []
            for k in self.jobSpecs! {
                tmp.append(k.toMap())
            }
            map["JobSpecs"] = tmp
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.options != nil {
            map["Options"] = self.options!
        }
        if self.priority != nil {
            map["Priority"] = self.priority!
        }
        if self.profileSpec != nil {
            map["ProfileSpec"] = self.profileSpec?.toMap()
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.schedulingStrategy != nil {
            map["SchedulingStrategy"] = self.schedulingStrategy!
        }
        if self.settings != nil {
            map["Settings"] = self.settings?.toMap()
        }
        if self.successPolicy != nil {
            map["SuccessPolicy"] = self.successPolicy!
        }
        if self.templateId != nil {
            map["TemplateId"] = self.templateId!
        }
        if self.templateVersion != nil {
            map["TemplateVersion"] = self.templateVersion!
        }
        if self.thirdpartyLibDir != nil {
            map["ThirdpartyLibDir"] = self.thirdpartyLibDir!
        }
        if self.thirdpartyLibs != nil {
            map["ThirdpartyLibs"] = self.thirdpartyLibs!
        }
        if self.userCommand != nil {
            map["UserCommand"] = self.userCommand!
        }
        if self.userVpc != nil {
            map["UserVpc"] = self.userVpc?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["CodeSource"] as? [String: Any?] {
            var model = CreateJobRequest.CodeSource()
            model.fromMap(value)
            self.codeSource = model
        }
        if let value = dict["CredentialConfig"] as? [String: Any?] {
            var model = CredentialConfig()
            model.fromMap(value)
            self.credentialConfig = model
        }
        if let value = dict["CustomEnvs"] as? [Any?] {
            var tmp : [CreateJobRequest.CustomEnvs] = []
            for v in value {
                if v != nil {
                    var model = CreateJobRequest.CustomEnvs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.customEnvs = tmp
        }
        if let value = dict["DataSources"] as? [Any?] {
            var tmp : [CreateJobRequest.DataSources] = []
            for v in value {
                if v != nil {
                    var model = CreateJobRequest.DataSources()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.dataSources = tmp
        }
        if let value = dict["DebuggerConfigContent"] as? String {
            self.debuggerConfigContent = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["DryRun"] as? Bool {
            self.dryRun = value
        }
        if let value = dict["ElasticSpec"] as? [String: Any?] {
            var model = JobElasticSpec()
            model.fromMap(value)
            self.elasticSpec = model
        }
        if let value = dict["Envs"] as? [String: String] {
            self.envs = value
        }
        if let value = dict["JobMaxRunningTimeMinutes"] as? Int64 {
            self.jobMaxRunningTimeMinutes = value
        }
        if let value = dict["JobSpecs"] as? [Any?] {
            var tmp : [JobSpec] = []
            for v in value {
                if v != nil {
                    var model = JobSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobSpecs = tmp
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Options"] as? String {
            self.options = value
        }
        if let value = dict["Priority"] as? Int32 {
            self.priority = value
        }
        if let value = dict["ProfileSpec"] as? [String: Any?] {
            var model = CreateJobRequest.ProfileSpec()
            model.fromMap(value)
            self.profileSpec = model
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["SchedulingStrategy"] as? String {
            self.schedulingStrategy = value
        }
        if let value = dict["Settings"] as? [String: Any?] {
            var model = JobSettings()
            model.fromMap(value)
            self.settings = model
        }
        if let value = dict["SuccessPolicy"] as? String {
            self.successPolicy = value
        }
        if let value = dict["TemplateId"] as? String {
            self.templateId = value
        }
        if let value = dict["TemplateVersion"] as? Int32 {
            self.templateVersion = value
        }
        if let value = dict["ThirdpartyLibDir"] as? String {
            self.thirdpartyLibDir = value
        }
        if let value = dict["ThirdpartyLibs"] as? [String] {
            self.thirdpartyLibs = value
        }
        if let value = dict["UserCommand"] as? String {
            self.userCommand = value
        }
        if let value = dict["UserVpc"] as? [String: Any?] {
            var model = CreateJobRequest.UserVpc()
            model.fromMap(value)
            self.userVpc = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateJobResponseBody : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateJobTemplateRequest : Tea.TeaModel {
    public var constraints: [String: Any]?

    public var content: String?

    public var description_: String?

    public var metadata: [String: Any]?

    public var templateName: String?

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
        if self.constraints != nil {
            map["Constraints"] = self.constraints!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.metadata != nil {
            map["Metadata"] = self.metadata!
        }
        if self.templateName != nil {
            map["TemplateName"] = self.templateName!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Constraints"] as? [String: Any] {
            self.constraints = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Metadata"] as? [String: Any] {
            self.metadata = value
        }
        if let value = dict["TemplateName"] as? String {
            self.templateName = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateJobTemplateResponseBody : Tea.TeaModel {
    public var defaultVersion: Int32?

    public var description_: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public var lastUsedTime: String?

    public var metadata: [String: Any]?

    public var requestId: String?

    public var templateId: String?

    public var templateName: String?

    public var tenantId: String?

    public var userId: String?

    public var version: Int32?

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
        if self.defaultVersion != nil {
            map["DefaultVersion"] = self.defaultVersion!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.lastUsedTime != nil {
            map["LastUsedTime"] = self.lastUsedTime!
        }
        if self.metadata != nil {
            map["Metadata"] = self.metadata!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.templateId != nil {
            map["TemplateId"] = self.templateId!
        }
        if self.templateName != nil {
            map["TemplateName"] = self.templateName!
        }
        if self.tenantId != nil {
            map["TenantId"] = self.tenantId!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.version != nil {
            map["Version"] = self.version!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DefaultVersion"] as? Int32 {
            self.defaultVersion = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["LastUsedTime"] as? String {
            self.lastUsedTime = value
        }
        if let value = dict["Metadata"] as? [String: Any] {
            self.metadata = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TemplateId"] as? String {
            self.templateId = value
        }
        if let value = dict["TemplateName"] as? String {
            self.templateName = value
        }
        if let value = dict["TenantId"] as? String {
            self.tenantId = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["Version"] as? Int32 {
            self.version = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateJobTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateJobTemplateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateJobTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateRayHistoryServerRequest : Tea.TeaModel {
    public var accessibility: String?

    public var displayName: String?

    public var ecsSpec: String?

    public var maxRuntimeMinutes: Int32?

    public var resourceId: String?

    public var storagePath: String?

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
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.ecsSpec != nil {
            map["EcsSpec"] = self.ecsSpec!
        }
        if self.maxRuntimeMinutes != nil {
            map["MaxRuntimeMinutes"] = self.maxRuntimeMinutes!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.storagePath != nil {
            map["StoragePath"] = self.storagePath!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["EcsSpec"] as? String {
            self.ecsSpec = value
        }
        if let value = dict["MaxRuntimeMinutes"] as? Int32 {
            self.maxRuntimeMinutes = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["StoragePath"] as? String {
            self.storagePath = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateRayHistoryServerResponseBody : Tea.TeaModel {
    public var rayHistoryServerId: String?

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
        if self.rayHistoryServerId != nil {
            map["RayHistoryServerId"] = self.rayHistoryServerId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RayHistoryServerId"] as? String {
            self.rayHistoryServerId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateRayHistoryServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateRayHistoryServerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateRayHistoryServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSignalRequest : Tea.TeaModel {
    public var signal: String?

    public var target: SignalTarget?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.target?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.signal != nil {
            map["Signal"] = self.signal!
        }
        if self.target != nil {
            map["Target"] = self.target?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Signal"] as? String {
            self.signal = value
        }
        if let value = dict["Target"] as? [String: Any?] {
            var model = SignalTarget()
            model.fromMap(value)
            self.target = model
        }
    }
}

public class CreateSignalResponseBody : Tea.TeaModel {
    public var jobId: String?

    public var requestId: String?

    public var signal: String?

    public var signalId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.signal != nil {
            map["Signal"] = self.signal!
        }
        if self.signalId != nil {
            map["SignalId"] = self.signalId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Signal"] as? String {
            self.signal = value
        }
        if let value = dict["SignalId"] as? String {
            self.signalId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class CreateSignalResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSignalResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSignalResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTensorboardRequest : Tea.TeaModel {
    public var accessibility: String?

    public var cpu: Int64?

    public var dataSourceId: String?

    public var dataSourceType: String?

    public var dataSources: [DataSourceItem]?

    public var displayName: String?

    public var jobId: String?

    public var maxRunningTimeMinutes: Int64?

    public var memory: Int64?

    public var options: String?

    public var priority: String?

    public var quotaId: String?

    public var sourceId: String?

    public var sourceType: String?

    public var summaryPath: String?

    public var summaryRelativePath: String?

    public var tensorboardDataSources: [TensorboardDataSourceSpec]?

    public var tensorboardSpec: TensorboardSpec?

    public var uri: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.tensorboardSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.cpu != nil {
            map["Cpu"] = self.cpu!
        }
        if self.dataSourceId != nil {
            map["DataSourceId"] = self.dataSourceId!
        }
        if self.dataSourceType != nil {
            map["DataSourceType"] = self.dataSourceType!
        }
        if self.dataSources != nil {
            var tmp : [Any] = []
            for k in self.dataSources! {
                tmp.append(k.toMap())
            }
            map["DataSources"] = tmp
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.maxRunningTimeMinutes != nil {
            map["MaxRunningTimeMinutes"] = self.maxRunningTimeMinutes!
        }
        if self.memory != nil {
            map["Memory"] = self.memory!
        }
        if self.options != nil {
            map["Options"] = self.options!
        }
        if self.priority != nil {
            map["Priority"] = self.priority!
        }
        if self.quotaId != nil {
            map["QuotaId"] = self.quotaId!
        }
        if self.sourceId != nil {
            map["SourceId"] = self.sourceId!
        }
        if self.sourceType != nil {
            map["SourceType"] = self.sourceType!
        }
        if self.summaryPath != nil {
            map["SummaryPath"] = self.summaryPath!
        }
        if self.summaryRelativePath != nil {
            map["SummaryRelativePath"] = self.summaryRelativePath!
        }
        if self.tensorboardDataSources != nil {
            var tmp : [Any] = []
            for k in self.tensorboardDataSources! {
                tmp.append(k.toMap())
            }
            map["TensorboardDataSources"] = tmp
        }
        if self.tensorboardSpec != nil {
            map["TensorboardSpec"] = self.tensorboardSpec?.toMap()
        }
        if self.uri != nil {
            map["Uri"] = self.uri!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["Cpu"] as? Int64 {
            self.cpu = value
        }
        if let value = dict["DataSourceId"] as? String {
            self.dataSourceId = value
        }
        if let value = dict["DataSourceType"] as? String {
            self.dataSourceType = value
        }
        if let value = dict["DataSources"] as? [Any?] {
            var tmp : [DataSourceItem] = []
            for v in value {
                if v != nil {
                    var model = DataSourceItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.dataSources = tmp
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["MaxRunningTimeMinutes"] as? Int64 {
            self.maxRunningTimeMinutes = value
        }
        if let value = dict["Memory"] as? Int64 {
            self.memory = value
        }
        if let value = dict["Options"] as? String {
            self.options = value
        }
        if let value = dict["Priority"] as? String {
            self.priority = value
        }
        if let value = dict["QuotaId"] as? String {
            self.quotaId = value
        }
        if let value = dict["SourceId"] as? String {
            self.sourceId = value
        }
        if let value = dict["SourceType"] as? String {
            self.sourceType = value
        }
        if let value = dict["SummaryPath"] as? String {
            self.summaryPath = value
        }
        if let value = dict["SummaryRelativePath"] as? String {
            self.summaryRelativePath = value
        }
        if let value = dict["TensorboardDataSources"] as? [Any?] {
            var tmp : [TensorboardDataSourceSpec] = []
            for v in value {
                if v != nil {
                    var model = TensorboardDataSourceSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tensorboardDataSources = tmp
        }
        if let value = dict["TensorboardSpec"] as? [String: Any?] {
            var model = TensorboardSpec()
            model.fromMap(value)
            self.tensorboardSpec = model
        }
        if let value = dict["Uri"] as? String {
            self.uri = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateTensorboardResponseBody : Tea.TeaModel {
    public var dataSourceId: String?

    public var jobId: String?

    public var requestId: String?

    public var tensorboardId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dataSourceId != nil {
            map["DataSourceId"] = self.dataSourceId!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.tensorboardId != nil {
            map["TensorboardId"] = self.tensorboardId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DataSourceId"] as? String {
            self.dataSourceId = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TensorboardId"] as? String {
            self.tensorboardId = value
        }
    }
}

public class CreateTensorboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateTensorboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateTensorboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteJobResponseBody : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteJobTemplateRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteJobTemplateResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var templateId: String?

    public override init() {
        super.init()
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
        if self.templateId != nil {
            map["TemplateId"] = self.templateId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TemplateId"] as? String {
            self.templateId = value
        }
    }
}

public class DeleteJobTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteJobTemplateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteJobTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteRayHistoryServerRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteRayHistoryServerResponseBody : Tea.TeaModel {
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

public class DeleteRayHistoryServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteRayHistoryServerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteRayHistoryServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteTensorboardRequest : Tea.TeaModel {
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
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DeleteTensorboardResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var tensorboardId: String?

    public override init() {
        super.init()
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
        if self.tensorboardId != nil {
            map["TensorboardId"] = self.tensorboardId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TensorboardId"] as? String {
            self.tensorboardId = value
        }
    }
}

public class DeleteTensorboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteTensorboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteTensorboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDashboardRequest : Tea.TeaModel {
    public var isShared: Bool?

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
        if self.isShared != nil {
            map["isShared"] = self.isShared!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["isShared"] as? Bool {
            self.isShared = value
        }
        if let value = dict["token"] as? String {
            self.token = value
        }
    }
}

public class GetDashboardResponseBody : Tea.TeaModel {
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
        if self.url != nil {
            map["url"] = self.url!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["url"] as? String {
            self.url = value
        }
    }
}

public class GetDashboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDashboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetDashboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetJobRequest : Tea.TeaModel {
    public var needDetail: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.needDetail != nil {
            map["NeedDetail"] = self.needDetail!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["NeedDetail"] as? Bool {
            self.needDetail = value
        }
    }
}

public class GetJobResponseBody : Tea.TeaModel {
    public class CodeSource : Tea.TeaModel {
        public var branch: String?

        public var codeSourceId: String?

        public var commit: String?

        public var mountPath: String?

        public override init() {
            super.init()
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
                map["Branch"] = self.branch!
            }
            if self.codeSourceId != nil {
                map["CodeSourceId"] = self.codeSourceId!
            }
            if self.commit != nil {
                map["Commit"] = self.commit!
            }
            if self.mountPath != nil {
                map["MountPath"] = self.mountPath!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Branch"] as? String {
                self.branch = value
            }
            if let value = dict["CodeSourceId"] as? String {
                self.codeSourceId = value
            }
            if let value = dict["Commit"] as? String {
                self.commit = value
            }
            if let value = dict["MountPath"] as? String {
                self.mountPath = value
            }
        }
    }
    public class CustomEnvs : Tea.TeaModel {
        public var key: String?

        public var value: String?

        public var visible: String?

        public override init() {
            super.init()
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
            if self.visible != nil {
                map["Visible"] = self.visible!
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
            if let value = dict["Visible"] as? String {
                self.visible = value
            }
        }
    }
    public class DataSources : Tea.TeaModel {
        public var dataSourceId: String?

        public var mountPath: String?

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
            if self.dataSourceId != nil {
                map["DataSourceId"] = self.dataSourceId!
            }
            if self.mountPath != nil {
                map["MountPath"] = self.mountPath!
            }
            if self.uri != nil {
                map["Uri"] = self.uri!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DataSourceId"] as? String {
                self.dataSourceId = value
            }
            if let value = dict["MountPath"] as? String {
                self.mountPath = value
            }
            if let value = dict["Uri"] as? String {
                self.uri = value
            }
        }
    }
    public class Pods : Tea.TeaModel {
        public class HistoryPods : Tea.TeaModel {
            public var duration: Double?

            public var gmtCreateTime: String?

            public var gmtFinishTime: String?

            public var gmtStartTime: String?

            public var ip: String?

            public var nodeName: String?

            public var podId: String?

            public var podIps: [PodNetworkInterface]?

            public var podUid: String?

            public var resourceType: String?

            public var status: String?

            public var subStatus: String?

            public var type: String?

            public var supportedProfilingTypes: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.duration != nil {
                    map["Duration"] = self.duration!
                }
                if self.gmtCreateTime != nil {
                    map["GmtCreateTime"] = self.gmtCreateTime!
                }
                if self.gmtFinishTime != nil {
                    map["GmtFinishTime"] = self.gmtFinishTime!
                }
                if self.gmtStartTime != nil {
                    map["GmtStartTime"] = self.gmtStartTime!
                }
                if self.ip != nil {
                    map["Ip"] = self.ip!
                }
                if self.nodeName != nil {
                    map["NodeName"] = self.nodeName!
                }
                if self.podId != nil {
                    map["PodId"] = self.podId!
                }
                if self.podIps != nil {
                    var tmp : [Any] = []
                    for k in self.podIps! {
                        tmp.append(k.toMap())
                    }
                    map["PodIps"] = tmp
                }
                if self.podUid != nil {
                    map["PodUid"] = self.podUid!
                }
                if self.resourceType != nil {
                    map["ResourceType"] = self.resourceType!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.subStatus != nil {
                    map["SubStatus"] = self.subStatus!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                if self.supportedProfilingTypes != nil {
                    map["supportedProfilingTypes"] = self.supportedProfilingTypes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Duration"] as? Double {
                    self.duration = value
                }
                if let value = dict["GmtCreateTime"] as? String {
                    self.gmtCreateTime = value
                }
                if let value = dict["GmtFinishTime"] as? String {
                    self.gmtFinishTime = value
                }
                if let value = dict["GmtStartTime"] as? String {
                    self.gmtStartTime = value
                }
                if let value = dict["Ip"] as? String {
                    self.ip = value
                }
                if let value = dict["NodeName"] as? String {
                    self.nodeName = value
                }
                if let value = dict["PodId"] as? String {
                    self.podId = value
                }
                if let value = dict["PodIps"] as? [Any?] {
                    var tmp : [PodNetworkInterface] = []
                    for v in value {
                        if v != nil {
                            var model = PodNetworkInterface()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.podIps = tmp
                }
                if let value = dict["PodUid"] as? String {
                    self.podUid = value
                }
                if let value = dict["ResourceType"] as? String {
                    self.resourceType = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["SubStatus"] as? String {
                    self.subStatus = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
                if let value = dict["supportedProfilingTypes"] as? String {
                    self.supportedProfilingTypes = value
                }
            }
        }
        public var duration: Double?

        public var gmtCreateTime: String?

        public var gmtFinishTime: String?

        public var gmtStartTime: String?

        public var historyPods: [GetJobResponseBody.Pods.HistoryPods]?

        public var ip: String?

        public var nodeName: String?

        public var podId: String?

        public var podIps: [PodNetworkInterface]?

        public var podUid: String?

        public var resourceType: String?

        public var status: String?

        public var subStatus: String?

        public var type: String?

        public var supportedProfilingTypes: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.duration != nil {
                map["Duration"] = self.duration!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.gmtFinishTime != nil {
                map["GmtFinishTime"] = self.gmtFinishTime!
            }
            if self.gmtStartTime != nil {
                map["GmtStartTime"] = self.gmtStartTime!
            }
            if self.historyPods != nil {
                var tmp : [Any] = []
                for k in self.historyPods! {
                    tmp.append(k.toMap())
                }
                map["HistoryPods"] = tmp
            }
            if self.ip != nil {
                map["Ip"] = self.ip!
            }
            if self.nodeName != nil {
                map["NodeName"] = self.nodeName!
            }
            if self.podId != nil {
                map["PodId"] = self.podId!
            }
            if self.podIps != nil {
                var tmp : [Any] = []
                for k in self.podIps! {
                    tmp.append(k.toMap())
                }
                map["PodIps"] = tmp
            }
            if self.podUid != nil {
                map["PodUid"] = self.podUid!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.subStatus != nil {
                map["SubStatus"] = self.subStatus!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            if self.supportedProfilingTypes != nil {
                map["supportedProfilingTypes"] = self.supportedProfilingTypes!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Duration"] as? Double {
                self.duration = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["GmtFinishTime"] as? String {
                self.gmtFinishTime = value
            }
            if let value = dict["GmtStartTime"] as? String {
                self.gmtStartTime = value
            }
            if let value = dict["HistoryPods"] as? [Any?] {
                var tmp : [GetJobResponseBody.Pods.HistoryPods] = []
                for v in value {
                    if v != nil {
                        var model = GetJobResponseBody.Pods.HistoryPods()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.historyPods = tmp
            }
            if let value = dict["Ip"] as? String {
                self.ip = value
            }
            if let value = dict["NodeName"] as? String {
                self.nodeName = value
            }
            if let value = dict["PodId"] as? String {
                self.podId = value
            }
            if let value = dict["PodIps"] as? [Any?] {
                var tmp : [PodNetworkInterface] = []
                for v in value {
                    if v != nil {
                        var model = PodNetworkInterface()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.podIps = tmp
            }
            if let value = dict["PodUid"] as? String {
                self.podUid = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["SubStatus"] as? String {
                self.subStatus = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
            if let value = dict["supportedProfilingTypes"] as? String {
                self.supportedProfilingTypes = value
            }
        }
    }
    public class ProfileSpec : Tea.TeaModel {
        public class Modules : Tea.TeaModel {
            public class Params : Tea.TeaModel {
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
            public var name: String?

            public var params: [GetJobResponseBody.ProfileSpec.Modules.Params]?

            public override init() {
                super.init()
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
                    map["Name"] = self.name!
                }
                if self.params != nil {
                    var tmp : [Any] = []
                    for k in self.params! {
                        tmp.append(k.toMap())
                    }
                    map["Params"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Params"] as? [Any?] {
                    var tmp : [GetJobResponseBody.ProfileSpec.Modules.Params] = []
                    for v in value {
                        if v != nil {
                            var model = GetJobResponseBody.ProfileSpec.Modules.Params()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.params = tmp
                }
            }
        }
        public var modules: [GetJobResponseBody.ProfileSpec.Modules]?

        public var windowSeconds: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.modules != nil {
                var tmp : [Any] = []
                for k in self.modules! {
                    tmp.append(k.toMap())
                }
                map["Modules"] = tmp
            }
            if self.windowSeconds != nil {
                map["WindowSeconds"] = self.windowSeconds!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Modules"] as? [Any?] {
                var tmp : [GetJobResponseBody.ProfileSpec.Modules] = []
                for v in value {
                    if v != nil {
                        var model = GetJobResponseBody.ProfileSpec.Modules()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.modules = tmp
            }
            if let value = dict["WindowSeconds"] as? Int32 {
                self.windowSeconds = value
            }
        }
    }
    public class RestartRecord : Tea.TeaModel {
        public class DetailErrorInfoList : Tea.TeaModel {
            public var addJobLevelBlacklist: Bool?

            public var addNodeToBlacklist: Bool?

            public var detailErrorMsg: String?

            public var errorCode: String?

            public var errorMsg: String?

            public var errorSource: String?

            public var node: String?

            public var pod: String?

            public var triggerRestart: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.addJobLevelBlacklist != nil {
                    map["AddJobLevelBlacklist"] = self.addJobLevelBlacklist!
                }
                if self.addNodeToBlacklist != nil {
                    map["AddNodeToBlacklist"] = self.addNodeToBlacklist!
                }
                if self.detailErrorMsg != nil {
                    map["DetailErrorMsg"] = self.detailErrorMsg!
                }
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorMsg != nil {
                    map["ErrorMsg"] = self.errorMsg!
                }
                if self.errorSource != nil {
                    map["ErrorSource"] = self.errorSource!
                }
                if self.node != nil {
                    map["Node"] = self.node!
                }
                if self.pod != nil {
                    map["Pod"] = self.pod!
                }
                if self.triggerRestart != nil {
                    map["TriggerRestart"] = self.triggerRestart!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AddJobLevelBlacklist"] as? Bool {
                    self.addJobLevelBlacklist = value
                }
                if let value = dict["AddNodeToBlacklist"] as? Bool {
                    self.addNodeToBlacklist = value
                }
                if let value = dict["DetailErrorMsg"] as? String {
                    self.detailErrorMsg = value
                }
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorMsg"] as? String {
                    self.errorMsg = value
                }
                if let value = dict["ErrorSource"] as? String {
                    self.errorSource = value
                }
                if let value = dict["Node"] as? String {
                    self.node = value
                }
                if let value = dict["Pod"] as? String {
                    self.pod = value
                }
                if let value = dict["TriggerRestart"] as? Bool {
                    self.triggerRestart = value
                }
            }
        }
        public var detailErrorInfoList: [GetJobResponseBody.RestartRecord.DetailErrorInfoList]?

        public var jobRestartCount: Int64?

        public var occurPhase: String?

        public var occurTime: String?

        public var reason: String?

        public var restartDurationInSec: Int64?

        public var restartFailReason: String?

        public var restartLevelType: String?

        public var restartPods: [String]?

        public var restartRoles: [String]?

        public var restartStatus: String?

        public var triggerID: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.detailErrorInfoList != nil {
                var tmp : [Any] = []
                for k in self.detailErrorInfoList! {
                    tmp.append(k.toMap())
                }
                map["DetailErrorInfoList"] = tmp
            }
            if self.jobRestartCount != nil {
                map["JobRestartCount"] = self.jobRestartCount!
            }
            if self.occurPhase != nil {
                map["OccurPhase"] = self.occurPhase!
            }
            if self.occurTime != nil {
                map["OccurTime"] = self.occurTime!
            }
            if self.reason != nil {
                map["Reason"] = self.reason!
            }
            if self.restartDurationInSec != nil {
                map["RestartDurationInSec"] = self.restartDurationInSec!
            }
            if self.restartFailReason != nil {
                map["RestartFailReason"] = self.restartFailReason!
            }
            if self.restartLevelType != nil {
                map["RestartLevelType"] = self.restartLevelType!
            }
            if self.restartPods != nil {
                map["RestartPods"] = self.restartPods!
            }
            if self.restartRoles != nil {
                map["RestartRoles"] = self.restartRoles!
            }
            if self.restartStatus != nil {
                map["RestartStatus"] = self.restartStatus!
            }
            if self.triggerID != nil {
                map["TriggerID"] = self.triggerID!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DetailErrorInfoList"] as? [Any?] {
                var tmp : [GetJobResponseBody.RestartRecord.DetailErrorInfoList] = []
                for v in value {
                    if v != nil {
                        var model = GetJobResponseBody.RestartRecord.DetailErrorInfoList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.detailErrorInfoList = tmp
            }
            if let value = dict["JobRestartCount"] as? Int64 {
                self.jobRestartCount = value
            }
            if let value = dict["OccurPhase"] as? String {
                self.occurPhase = value
            }
            if let value = dict["OccurTime"] as? String {
                self.occurTime = value
            }
            if let value = dict["Reason"] as? String {
                self.reason = value
            }
            if let value = dict["RestartDurationInSec"] as? Int64 {
                self.restartDurationInSec = value
            }
            if let value = dict["RestartFailReason"] as? String {
                self.restartFailReason = value
            }
            if let value = dict["RestartLevelType"] as? String {
                self.restartLevelType = value
            }
            if let value = dict["RestartPods"] as? [String] {
                self.restartPods = value
            }
            if let value = dict["RestartRoles"] as? [String] {
                self.restartRoles = value
            }
            if let value = dict["RestartStatus"] as? String {
                self.restartStatus = value
            }
            if let value = dict["TriggerID"] as? String {
                self.triggerID = value
            }
        }
    }
    public class UserVpc : Tea.TeaModel {
        public var defaultRoute: String?

        public var extendedCidrs: [String]?

        public var securityGroupId: String?

        public var switchId: String?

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
            if self.defaultRoute != nil {
                map["DefaultRoute"] = self.defaultRoute!
            }
            if self.extendedCidrs != nil {
                map["ExtendedCidrs"] = self.extendedCidrs!
            }
            if self.securityGroupId != nil {
                map["SecurityGroupId"] = self.securityGroupId!
            }
            if self.switchId != nil {
                map["SwitchId"] = self.switchId!
            }
            if self.vpcId != nil {
                map["VpcId"] = self.vpcId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DefaultRoute"] as? String {
                self.defaultRoute = value
            }
            if let value = dict["ExtendedCidrs"] as? [String] {
                self.extendedCidrs = value
            }
            if let value = dict["SecurityGroupId"] as? String {
                self.securityGroupId = value
            }
            if let value = dict["SwitchId"] as? String {
                self.switchId = value
            }
            if let value = dict["VpcId"] as? String {
                self.vpcId = value
            }
        }
    }
    public var accessibility: String?

    public var clusterId: String?

    public var codeSource: GetJobResponseBody.CodeSource?

    public var credentialConfig: CredentialConfig?

    public var customEnvs: [GetJobResponseBody.CustomEnvs]?

    public var dataSources: [GetJobResponseBody.DataSources]?

    public var description_: String?

    public var displayName: String?

    public var duration: Int64?

    public var elasticSpec: JobElasticSpec?

    public var enabledDebugger: Bool?

    public var envs: [String: String]?

    public var GPUProfilingInjected: Bool?

    public var gmtCreateTime: String?

    public var gmtFailedTime: String?

    public var gmtFinishTime: String?

    public var gmtRunningTime: String?

    public var gmtStoppedTime: String?

    public var gmtSubmittedTime: String?

    public var gmtSuccessedTime: String?

    public var jobId: String?

    public var jobReplicaStatuses: [JobReplicaStatus]?

    public var jobSpecs: [JobSpec]?

    public var jobType: String?

    public var pods: [GetJobResponseBody.Pods]?

    public var priority: Int32?

    public var profileSpec: GetJobResponseBody.ProfileSpec?

    public var reasonCode: String?

    public var reasonMessage: String?

    public var requestCPU: Int32?

    public var requestGPU: Double?

    public var requestId: String?

    public var requestMemory: Double?

    public var resourceId: String?

    public var resourceLevel: String?

    public var resourceType: String?

    public var restartRecord: [GetJobResponseBody.RestartRecord]?

    public var restartTimes: String?

    public var roleSystemEnvs: [String: [String: Any]]?

    public var runningDuration: Double?

    public var schedulingStrategy: String?

    public var settings: JobSettings?

    public var status: String?

    public var statusHistory: [StatusTransitionItem]?

    public var subStatus: String?

    public var successPolicy: String?

    public var tenantId: String?

    public var thirdpartyLibDir: String?

    public var thirdpartyLibs: [String]?

    public var updateJobContext: UpdateJobContext?

    public var userCommand: String?

    public var userId: String?

    public var userVpc: GetJobResponseBody.UserVpc?

    public var workspaceId: String?

    public var workspaceName: String?

    public var supportedProfilingTypes: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.codeSource?.validate()
        try self.credentialConfig?.validate()
        try self.elasticSpec?.validate()
        try self.profileSpec?.validate()
        try self.settings?.validate()
        try self.updateJobContext?.validate()
        try self.userVpc?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.clusterId != nil {
            map["ClusterId"] = self.clusterId!
        }
        if self.codeSource != nil {
            map["CodeSource"] = self.codeSource?.toMap()
        }
        if self.credentialConfig != nil {
            map["CredentialConfig"] = self.credentialConfig?.toMap()
        }
        if self.customEnvs != nil {
            var tmp : [Any] = []
            for k in self.customEnvs! {
                tmp.append(k.toMap())
            }
            map["CustomEnvs"] = tmp
        }
        if self.dataSources != nil {
            var tmp : [Any] = []
            for k in self.dataSources! {
                tmp.append(k.toMap())
            }
            map["DataSources"] = tmp
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.duration != nil {
            map["Duration"] = self.duration!
        }
        if self.elasticSpec != nil {
            map["ElasticSpec"] = self.elasticSpec?.toMap()
        }
        if self.enabledDebugger != nil {
            map["EnabledDebugger"] = self.enabledDebugger!
        }
        if self.envs != nil {
            map["Envs"] = self.envs!
        }
        if self.GPUProfilingInjected != nil {
            map["GPUProfilingInjected"] = self.GPUProfilingInjected!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtFailedTime != nil {
            map["GmtFailedTime"] = self.gmtFailedTime!
        }
        if self.gmtFinishTime != nil {
            map["GmtFinishTime"] = self.gmtFinishTime!
        }
        if self.gmtRunningTime != nil {
            map["GmtRunningTime"] = self.gmtRunningTime!
        }
        if self.gmtStoppedTime != nil {
            map["GmtStoppedTime"] = self.gmtStoppedTime!
        }
        if self.gmtSubmittedTime != nil {
            map["GmtSubmittedTime"] = self.gmtSubmittedTime!
        }
        if self.gmtSuccessedTime != nil {
            map["GmtSuccessedTime"] = self.gmtSuccessedTime!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.jobReplicaStatuses != nil {
            var tmp : [Any] = []
            for k in self.jobReplicaStatuses! {
                tmp.append(k.toMap())
            }
            map["JobReplicaStatuses"] = tmp
        }
        if self.jobSpecs != nil {
            var tmp : [Any] = []
            for k in self.jobSpecs! {
                tmp.append(k.toMap())
            }
            map["JobSpecs"] = tmp
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.pods != nil {
            var tmp : [Any] = []
            for k in self.pods! {
                tmp.append(k.toMap())
            }
            map["Pods"] = tmp
        }
        if self.priority != nil {
            map["Priority"] = self.priority!
        }
        if self.profileSpec != nil {
            map["ProfileSpec"] = self.profileSpec?.toMap()
        }
        if self.reasonCode != nil {
            map["ReasonCode"] = self.reasonCode!
        }
        if self.reasonMessage != nil {
            map["ReasonMessage"] = self.reasonMessage!
        }
        if self.requestCPU != nil {
            map["RequestCPU"] = self.requestCPU!
        }
        if self.requestGPU != nil {
            map["RequestGPU"] = self.requestGPU!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.requestMemory != nil {
            map["RequestMemory"] = self.requestMemory!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceLevel != nil {
            map["ResourceLevel"] = self.resourceLevel!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.restartRecord != nil {
            var tmp : [Any] = []
            for k in self.restartRecord! {
                tmp.append(k.toMap())
            }
            map["RestartRecord"] = tmp
        }
        if self.restartTimes != nil {
            map["RestartTimes"] = self.restartTimes!
        }
        if self.roleSystemEnvs != nil {
            map["RoleSystemEnvs"] = self.roleSystemEnvs!
        }
        if self.runningDuration != nil {
            map["RunningDuration"] = self.runningDuration!
        }
        if self.schedulingStrategy != nil {
            map["SchedulingStrategy"] = self.schedulingStrategy!
        }
        if self.settings != nil {
            map["Settings"] = self.settings?.toMap()
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.statusHistory != nil {
            var tmp : [Any] = []
            for k in self.statusHistory! {
                tmp.append(k.toMap())
            }
            map["StatusHistory"] = tmp
        }
        if self.subStatus != nil {
            map["SubStatus"] = self.subStatus!
        }
        if self.successPolicy != nil {
            map["SuccessPolicy"] = self.successPolicy!
        }
        if self.tenantId != nil {
            map["TenantId"] = self.tenantId!
        }
        if self.thirdpartyLibDir != nil {
            map["ThirdpartyLibDir"] = self.thirdpartyLibDir!
        }
        if self.thirdpartyLibs != nil {
            map["ThirdpartyLibs"] = self.thirdpartyLibs!
        }
        if self.updateJobContext != nil {
            map["UpdateJobContext"] = self.updateJobContext?.toMap()
        }
        if self.userCommand != nil {
            map["UserCommand"] = self.userCommand!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.userVpc != nil {
            map["UserVpc"] = self.userVpc?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        if self.workspaceName != nil {
            map["WorkspaceName"] = self.workspaceName!
        }
        if self.supportedProfilingTypes != nil {
            map["supportedProfilingTypes"] = self.supportedProfilingTypes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["ClusterId"] as? String {
            self.clusterId = value
        }
        if let value = dict["CodeSource"] as? [String: Any?] {
            var model = GetJobResponseBody.CodeSource()
            model.fromMap(value)
            self.codeSource = model
        }
        if let value = dict["CredentialConfig"] as? [String: Any?] {
            var model = CredentialConfig()
            model.fromMap(value)
            self.credentialConfig = model
        }
        if let value = dict["CustomEnvs"] as? [Any?] {
            var tmp : [GetJobResponseBody.CustomEnvs] = []
            for v in value {
                if v != nil {
                    var model = GetJobResponseBody.CustomEnvs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.customEnvs = tmp
        }
        if let value = dict["DataSources"] as? [Any?] {
            var tmp : [GetJobResponseBody.DataSources] = []
            for v in value {
                if v != nil {
                    var model = GetJobResponseBody.DataSources()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.dataSources = tmp
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["Duration"] as? Int64 {
            self.duration = value
        }
        if let value = dict["ElasticSpec"] as? [String: Any?] {
            var model = JobElasticSpec()
            model.fromMap(value)
            self.elasticSpec = model
        }
        if let value = dict["EnabledDebugger"] as? Bool {
            self.enabledDebugger = value
        }
        if let value = dict["Envs"] as? [String: String] {
            self.envs = value
        }
        if let value = dict["GPUProfilingInjected"] as? Bool {
            self.GPUProfilingInjected = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtFailedTime"] as? String {
            self.gmtFailedTime = value
        }
        if let value = dict["GmtFinishTime"] as? String {
            self.gmtFinishTime = value
        }
        if let value = dict["GmtRunningTime"] as? String {
            self.gmtRunningTime = value
        }
        if let value = dict["GmtStoppedTime"] as? String {
            self.gmtStoppedTime = value
        }
        if let value = dict["GmtSubmittedTime"] as? String {
            self.gmtSubmittedTime = value
        }
        if let value = dict["GmtSuccessedTime"] as? String {
            self.gmtSuccessedTime = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["JobReplicaStatuses"] as? [Any?] {
            var tmp : [JobReplicaStatus] = []
            for v in value {
                if v != nil {
                    var model = JobReplicaStatus()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobReplicaStatuses = tmp
        }
        if let value = dict["JobSpecs"] as? [Any?] {
            var tmp : [JobSpec] = []
            for v in value {
                if v != nil {
                    var model = JobSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobSpecs = tmp
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Pods"] as? [Any?] {
            var tmp : [GetJobResponseBody.Pods] = []
            for v in value {
                if v != nil {
                    var model = GetJobResponseBody.Pods()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.pods = tmp
        }
        if let value = dict["Priority"] as? Int32 {
            self.priority = value
        }
        if let value = dict["ProfileSpec"] as? [String: Any?] {
            var model = GetJobResponseBody.ProfileSpec()
            model.fromMap(value)
            self.profileSpec = model
        }
        if let value = dict["ReasonCode"] as? String {
            self.reasonCode = value
        }
        if let value = dict["ReasonMessage"] as? String {
            self.reasonMessage = value
        }
        if let value = dict["RequestCPU"] as? Int32 {
            self.requestCPU = value
        }
        if let value = dict["RequestGPU"] as? Double {
            self.requestGPU = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["RequestMemory"] as? Double {
            self.requestMemory = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["ResourceLevel"] as? String {
            self.resourceLevel = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["RestartRecord"] as? [Any?] {
            var tmp : [GetJobResponseBody.RestartRecord] = []
            for v in value {
                if v != nil {
                    var model = GetJobResponseBody.RestartRecord()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.restartRecord = tmp
        }
        if let value = dict["RestartTimes"] as? String {
            self.restartTimes = value
        }
        if let value = dict["RoleSystemEnvs"] as? [String: [String: Any]] {
            self.roleSystemEnvs = value
        }
        if let value = dict["RunningDuration"] as? Double {
            self.runningDuration = value
        }
        if let value = dict["SchedulingStrategy"] as? String {
            self.schedulingStrategy = value
        }
        if let value = dict["Settings"] as? [String: Any?] {
            var model = JobSettings()
            model.fromMap(value)
            self.settings = model
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["StatusHistory"] as? [Any?] {
            var tmp : [StatusTransitionItem] = []
            for v in value {
                if v != nil {
                    var model = StatusTransitionItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.statusHistory = tmp
        }
        if let value = dict["SubStatus"] as? String {
            self.subStatus = value
        }
        if let value = dict["SuccessPolicy"] as? String {
            self.successPolicy = value
        }
        if let value = dict["TenantId"] as? String {
            self.tenantId = value
        }
        if let value = dict["ThirdpartyLibDir"] as? String {
            self.thirdpartyLibDir = value
        }
        if let value = dict["ThirdpartyLibs"] as? [String] {
            self.thirdpartyLibs = value
        }
        if let value = dict["UpdateJobContext"] as? [String: Any?] {
            var model = UpdateJobContext()
            model.fromMap(value)
            self.updateJobContext = model
        }
        if let value = dict["UserCommand"] as? String {
            self.userCommand = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["UserVpc"] as? [String: Any?] {
            var model = GetJobResponseBody.UserVpc()
            model.fromMap(value)
            self.userVpc = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
        if let value = dict["WorkspaceName"] as? String {
            self.workspaceName = value
        }
        if let value = dict["supportedProfilingTypes"] as? String {
            self.supportedProfilingTypes = value
        }
    }
}

public class GetJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetJobEventsRequest : Tea.TeaModel {
    public var endTime: String?

    public var maxEventsNum: Int32?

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
            map["EndTime"] = self.endTime!
        }
        if self.maxEventsNum != nil {
            map["MaxEventsNum"] = self.maxEventsNum!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["MaxEventsNum"] as? Int32 {
            self.maxEventsNum = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class GetJobEventsResponseBody : Tea.TeaModel {
    public var events: [String]?

    public var jobId: String?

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
        if self.events != nil {
            map["Events"] = self.events!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Events"] as? [String] {
            self.events = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetJobEventsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetJobEventsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetJobEventsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetJobMetricsRequest : Tea.TeaModel {
    public var endTime: String?

    public var metricType: String?

    public var startTime: String?

    public var timeStep: String?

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
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.metricType != nil {
            map["MetricType"] = self.metricType!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.timeStep != nil {
            map["TimeStep"] = self.timeStep!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["MetricType"] as? String {
            self.metricType = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["TimeStep"] as? String {
            self.timeStep = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetJobMetricsResponseBody : Tea.TeaModel {
    public var jobId: String?

    public var podMetrics: [PodMetric]?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.podMetrics != nil {
            var tmp : [Any] = []
            for k in self.podMetrics! {
                tmp.append(k.toMap())
            }
            map["PodMetrics"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["PodMetrics"] as? [Any?] {
            var tmp : [PodMetric] = []
            for v in value {
                if v != nil {
                    var model = PodMetric()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.podMetrics = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetJobMetricsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetJobMetricsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetJobMetricsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetJobPagedEventsRequest : Tea.TeaModel {
    public var endTime: String?

    public var keyWords: String?

    public var maxLines: Int32?

    public var offset: Int32?

    public var pods: String?

    public var reverse: Bool?

    public var startTime: String?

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
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.keyWords != nil {
            map["KeyWords"] = self.keyWords!
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.offset != nil {
            map["Offset"] = self.offset!
        }
        if self.pods != nil {
            map["Pods"] = self.pods!
        }
        if self.reverse != nil {
            map["Reverse"] = self.reverse!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["KeyWords"] as? String {
            self.keyWords = value
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["Offset"] as? Int32 {
            self.offset = value
        }
        if let value = dict["Pods"] as? String {
            self.pods = value
        }
        if let value = dict["Reverse"] as? Bool {
            self.reverse = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetJobPagedEventsResponseBody : Tea.TeaModel {
    public var endTime: String?

    public var events: [EventInfo]?

    public var jobId: String?

    public var latestEventOffest: Int32?

    public var maxLines: Int32?

    public var pods: [String]?

    public var requestId: String?

    public var reverse: Bool?

    public var startTime: String?

    public var totalEventsCount: Int32?

    public override init() {
        super.init()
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
        if self.events != nil {
            var tmp : [Any] = []
            for k in self.events! {
                tmp.append(k.toMap())
            }
            map["Events"] = tmp
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.latestEventOffest != nil {
            map["LatestEventOffest"] = self.latestEventOffest!
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.pods != nil {
            map["Pods"] = self.pods!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.reverse != nil {
            map["Reverse"] = self.reverse!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.totalEventsCount != nil {
            map["TotalEventsCount"] = self.totalEventsCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["Events"] as? [Any?] {
            var tmp : [EventInfo] = []
            for v in value {
                if v != nil {
                    var model = EventInfo()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.events = tmp
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["LatestEventOffest"] as? Int32 {
            self.latestEventOffest = value
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["Pods"] as? [String] {
            self.pods = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Reverse"] as? Bool {
            self.reverse = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["TotalEventsCount"] as? Int32 {
            self.totalEventsCount = value
        }
    }
}

public class GetJobPagedEventsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetJobPagedEventsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetJobPagedEventsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetJobPagedLogsRequest : Tea.TeaModel {
    public var containers: String?

    public var endTime: String?

    public var ignoreTruncate: Bool?

    public var keyWords: String?

    public var maxLines: Int32?

    public var offset: Int32?

    public var pods: String?

    public var reverse: Bool?

    public var source: String?

    public var startTime: String?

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
        if self.containers != nil {
            map["Containers"] = self.containers!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.ignoreTruncate != nil {
            map["IgnoreTruncate"] = self.ignoreTruncate!
        }
        if self.keyWords != nil {
            map["KeyWords"] = self.keyWords!
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.offset != nil {
            map["Offset"] = self.offset!
        }
        if self.pods != nil {
            map["Pods"] = self.pods!
        }
        if self.reverse != nil {
            map["Reverse"] = self.reverse!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Containers"] as? String {
            self.containers = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["IgnoreTruncate"] as? Bool {
            self.ignoreTruncate = value
        }
        if let value = dict["KeyWords"] as? String {
            self.keyWords = value
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["Offset"] as? Int32 {
            self.offset = value
        }
        if let value = dict["Pods"] as? String {
            self.pods = value
        }
        if let value = dict["Reverse"] as? Bool {
            self.reverse = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetJobPagedLogsResponseBody : Tea.TeaModel {
    public var containerInfo: ContainerInfo?

    public var containers: String?

    public var endTime: String?

    public var jobId: String?

    public var latestLogOffset: Int32?

    public var logs: [LogInfo]?

    public var maxLines: Int32?

    public var pods: [String]?

    public var requestId: String?

    public var reverse: Bool?

    public var startTime: String?

    public var totalLogsCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.containerInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.containerInfo != nil {
            map["ContainerInfo"] = self.containerInfo?.toMap()
        }
        if self.containers != nil {
            map["Containers"] = self.containers!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.latestLogOffset != nil {
            map["LatestLogOffset"] = self.latestLogOffset!
        }
        if self.logs != nil {
            var tmp : [Any] = []
            for k in self.logs! {
                tmp.append(k.toMap())
            }
            map["Logs"] = tmp
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.pods != nil {
            map["Pods"] = self.pods!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.reverse != nil {
            map["Reverse"] = self.reverse!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.totalLogsCount != nil {
            map["TotalLogsCount"] = self.totalLogsCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContainerInfo"] as? [String: Any?] {
            var model = ContainerInfo()
            model.fromMap(value)
            self.containerInfo = model
        }
        if let value = dict["Containers"] as? String {
            self.containers = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["LatestLogOffset"] as? Int32 {
            self.latestLogOffset = value
        }
        if let value = dict["Logs"] as? [Any?] {
            var tmp : [LogInfo] = []
            for v in value {
                if v != nil {
                    var model = LogInfo()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.logs = tmp
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["Pods"] as? [String] {
            self.pods = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Reverse"] as? Bool {
            self.reverse = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["TotalLogsCount"] as? Int32 {
            self.totalLogsCount = value
        }
    }
}

public class GetJobPagedLogsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetJobPagedLogsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetJobPagedLogsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetJobSanityCheckResultRequest : Tea.TeaModel {
    public var sanityCheckNumber: Int32?

    public var sanityCheckPhase: String?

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
        if self.sanityCheckNumber != nil {
            map["SanityCheckNumber"] = self.sanityCheckNumber!
        }
        if self.sanityCheckPhase != nil {
            map["SanityCheckPhase"] = self.sanityCheckPhase!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SanityCheckNumber"] as? Int32 {
            self.sanityCheckNumber = value
        }
        if let value = dict["SanityCheckPhase"] as? String {
            self.sanityCheckPhase = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetJobSanityCheckResultResponseBody : Tea.TeaModel {
    public var jobId: String?

    public var requestID: String?

    public var sanityCheckResult: [SanityCheckResultItem]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestID != nil {
            map["RequestID"] = self.requestID!
        }
        if self.sanityCheckResult != nil {
            var tmp : [Any] = []
            for k in self.sanityCheckResult! {
                tmp.append(k.toMap())
            }
            map["SanityCheckResult"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestID"] as? String {
            self.requestID = value
        }
        if let value = dict["SanityCheckResult"] as? [Any?] {
            var tmp : [SanityCheckResultItem] = []
            for v in value {
                if v != nil {
                    var model = SanityCheckResultItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.sanityCheckResult = tmp
        }
    }
}

public class GetJobSanityCheckResultResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetJobSanityCheckResultResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetJobSanityCheckResultResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetJobTemplateRequest : Tea.TeaModel {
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
            map["Version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Version"] as? String {
            self.version = value
        }
    }
}

public class GetJobTemplateResponseBody : Tea.TeaModel {
    public class Versions : Tea.TeaModel {
        public var constraints: [String: Any]?

        public var content: Any?

        public var createdBy: String?

        public var gmtCreateTime: String?

        public var version: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.constraints != nil {
                map["Constraints"] = self.constraints!
            }
            if self.content != nil {
                map["Content"] = self.content!
            }
            if self.createdBy != nil {
                map["CreatedBy"] = self.createdBy!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.version != nil {
                map["Version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Constraints"] as? [String: Any] {
                self.constraints = value
            }
            if let value = dict["Content"] as? Any {
                self.content = value
            }
            if let value = dict["CreatedBy"] as? String {
                self.createdBy = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["Version"] as? Int32 {
                self.version = value
            }
        }
    }
    public var defaultVersion: Int32?

    public var description_: String?

    public var gmtCreateTime: String?

    public var gmtModifyTime: String?

    public var lastUsedTime: String?

    public var metadata: [String: Any]?

    public var modifiedBy: String?

    public var requestId: String?

    public var templateId: String?

    public var templateName: String?

    public var tenantId: String?

    public var totalCount: Int32?

    public var userId: String?

    public var versions: [GetJobTemplateResponseBody.Versions]?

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
        if self.defaultVersion != nil {
            map["DefaultVersion"] = self.defaultVersion!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.lastUsedTime != nil {
            map["LastUsedTime"] = self.lastUsedTime!
        }
        if self.metadata != nil {
            map["Metadata"] = self.metadata!
        }
        if self.modifiedBy != nil {
            map["ModifiedBy"] = self.modifiedBy!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.templateId != nil {
            map["TemplateId"] = self.templateId!
        }
        if self.templateName != nil {
            map["TemplateName"] = self.templateName!
        }
        if self.tenantId != nil {
            map["TenantId"] = self.tenantId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.versions != nil {
            var tmp : [Any] = []
            for k in self.versions! {
                tmp.append(k.toMap())
            }
            map["Versions"] = tmp
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DefaultVersion"] as? Int32 {
            self.defaultVersion = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["LastUsedTime"] as? String {
            self.lastUsedTime = value
        }
        if let value = dict["Metadata"] as? [String: Any] {
            self.metadata = value
        }
        if let value = dict["ModifiedBy"] as? String {
            self.modifiedBy = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TemplateId"] as? String {
            self.templateId = value
        }
        if let value = dict["TemplateName"] as? String {
            self.templateName = value
        }
        if let value = dict["TenantId"] as? String {
            self.tenantId = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["Versions"] as? [Any?] {
            var tmp : [GetJobTemplateResponseBody.Versions] = []
            for v in value {
                if v != nil {
                    var model = GetJobTemplateResponseBody.Versions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.versions = tmp
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetJobTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetJobTemplateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetJobTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetMetricsRequest : Tea.TeaModel {
    public var dimensions: String?

    public var endTime: String?

    public var jobId: String?

    public var length: String?

    public var metricName: String?

    public var namespace: String?

    public var nextToken: String?

    public var period: String?

    public var startTime: String?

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
        if self.dimensions != nil {
            map["Dimensions"] = self.dimensions!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.length != nil {
            map["Length"] = self.length!
        }
        if self.metricName != nil {
            map["MetricName"] = self.metricName!
        }
        if self.namespace != nil {
            map["Namespace"] = self.namespace!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.period != nil {
            map["Period"] = self.period!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Dimensions"] as? String {
            self.dimensions = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["Length"] as? String {
            self.length = value
        }
        if let value = dict["MetricName"] as? String {
            self.metricName = value
        }
        if let value = dict["Namespace"] as? String {
            self.namespace = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["Period"] as? String {
            self.period = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetMetricsResponseBody : Tea.TeaModel {
    public var code: String?

    public var dataPoints: String?

    public var message: String?

    public var nextToken: String?

    public var period: String?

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
        if self.dataPoints != nil {
            map["DataPoints"] = self.dataPoints!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.period != nil {
            map["Period"] = self.period!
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
        if let value = dict["DataPoints"] as? String {
            self.dataPoints = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["Period"] as? String {
            self.period = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetMetricsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetMetricsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetMetricsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPodContextEventsRequest : Tea.TeaModel {
    public var backLines: Int32?

    public var forwardLines: Int32?

    public var id: String?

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
        if self.backLines != nil {
            map["BackLines"] = self.backLines!
        }
        if self.forwardLines != nil {
            map["ForwardLines"] = self.forwardLines!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BackLines"] as? Int32 {
            self.backLines = value
        }
        if let value = dict["ForwardLines"] as? Int32 {
            self.forwardLines = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetPodContextEventsResponseBody : Tea.TeaModel {
    public var events: [EventInfo]?

    public var jobId: String?

    public var podId: String?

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
        if self.events != nil {
            var tmp : [Any] = []
            for k in self.events! {
                tmp.append(k.toMap())
            }
            map["Events"] = tmp
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Events"] as? [Any?] {
            var tmp : [EventInfo] = []
            for v in value {
                if v != nil {
                    var model = EventInfo()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.events = tmp
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetPodContextEventsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPodContextEventsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPodContextEventsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPodContextLogsRequest : Tea.TeaModel {
    public var backLines: Int32?

    public var forwardLines: Int32?

    public var id: String?

    public var ignoreTruncate: Bool?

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
        if self.backLines != nil {
            map["BackLines"] = self.backLines!
        }
        if self.forwardLines != nil {
            map["ForwardLines"] = self.forwardLines!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.ignoreTruncate != nil {
            map["IgnoreTruncate"] = self.ignoreTruncate!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BackLines"] as? Int32 {
            self.backLines = value
        }
        if let value = dict["ForwardLines"] as? Int32 {
            self.forwardLines = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["IgnoreTruncate"] as? Bool {
            self.ignoreTruncate = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetPodContextLogsResponseBody : Tea.TeaModel {
    public var jobId: String?

    public var logs: [LogInfo]?

    public var podId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.logs != nil {
            var tmp : [Any] = []
            for k in self.logs! {
                tmp.append(k.toMap())
            }
            map["Logs"] = tmp
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["Logs"] as? [Any?] {
            var tmp : [LogInfo] = []
            for v in value {
                if v != nil {
                    var model = LogInfo()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.logs = tmp
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetPodContextLogsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPodContextLogsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPodContextLogsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPodEventsRequest : Tea.TeaModel {
    public var endTime: String?

    public var maxEventsNum: Int32?

    public var podUid: String?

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
            map["EndTime"] = self.endTime!
        }
        if self.maxEventsNum != nil {
            map["MaxEventsNum"] = self.maxEventsNum!
        }
        if self.podUid != nil {
            map["PodUid"] = self.podUid!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["MaxEventsNum"] as? Int32 {
            self.maxEventsNum = value
        }
        if let value = dict["PodUid"] as? String {
            self.podUid = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class GetPodEventsResponseBody : Tea.TeaModel {
    public var events: [String]?

    public var jobId: String?

    public var podId: String?

    public var podUid: String?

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
        if self.events != nil {
            map["Events"] = self.events!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.podUid != nil {
            map["PodUid"] = self.podUid!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Events"] as? [String] {
            self.events = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["PodUid"] as? String {
            self.podUid = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetPodEventsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPodEventsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPodEventsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPodLogsRequest : Tea.TeaModel {
    public var containers: String?

    public var downloadToFile: Bool?

    public var endTime: String?

    public var maxLines: Int32?

    public var podUid: String?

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
        if self.containers != nil {
            map["Containers"] = self.containers!
        }
        if self.downloadToFile != nil {
            map["DownloadToFile"] = self.downloadToFile!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.podUid != nil {
            map["PodUid"] = self.podUid!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Containers"] as? String {
            self.containers = value
        }
        if let value = dict["DownloadToFile"] as? Bool {
            self.downloadToFile = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["PodUid"] as? String {
            self.podUid = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class GetPodLogsResponseBody : Tea.TeaModel {
    public var containerInfo: ContainerInfo?

    public var containers: String?

    public var jobId: String?

    public var logs: [String]?

    public var podId: String?

    public var podUid: String?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.containerInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.containerInfo != nil {
            map["ContainerInfo"] = self.containerInfo?.toMap()
        }
        if self.containers != nil {
            map["Containers"] = self.containers!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.logs != nil {
            map["Logs"] = self.logs!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.podUid != nil {
            map["PodUid"] = self.podUid!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContainerInfo"] as? [String: Any?] {
            var model = ContainerInfo()
            model.fromMap(value)
            self.containerInfo = model
        }
        if let value = dict["Containers"] as? String {
            self.containers = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["Logs"] as? [String] {
            self.logs = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["PodUid"] as? String {
            self.podUid = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetPodLogsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPodLogsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPodLogsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPodPagedEventsRequest : Tea.TeaModel {
    public var endTime: String?

    public var keyWords: String?

    public var maxLines: Int32?

    public var offset: Int32?

    public var podUids: String?

    public var reverse: Bool?

    public var startTime: String?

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
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.keyWords != nil {
            map["KeyWords"] = self.keyWords!
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.offset != nil {
            map["Offset"] = self.offset!
        }
        if self.podUids != nil {
            map["PodUids"] = self.podUids!
        }
        if self.reverse != nil {
            map["Reverse"] = self.reverse!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["KeyWords"] as? String {
            self.keyWords = value
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["Offset"] as? Int32 {
            self.offset = value
        }
        if let value = dict["PodUids"] as? String {
            self.podUids = value
        }
        if let value = dict["Reverse"] as? Bool {
            self.reverse = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetPodPagedEventsResponseBody : Tea.TeaModel {
    public var endTime: String?

    public var events: [EventInfo]?

    public var jobId: String?

    public var latestEventOffset: Int32?

    public var maxLines: Int32?

    public var podId: String?

    public var podUids: [String]?

    public var requestId: String?

    public var reverse: Bool?

    public var startTime: String?

    public var totalEventsCount: Int32?

    public override init() {
        super.init()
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
        if self.events != nil {
            var tmp : [Any] = []
            for k in self.events! {
                tmp.append(k.toMap())
            }
            map["Events"] = tmp
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.latestEventOffset != nil {
            map["LatestEventOffset"] = self.latestEventOffset!
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.podUids != nil {
            map["PodUids"] = self.podUids!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.reverse != nil {
            map["Reverse"] = self.reverse!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.totalEventsCount != nil {
            map["TotalEventsCount"] = self.totalEventsCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["Events"] as? [Any?] {
            var tmp : [EventInfo] = []
            for v in value {
                if v != nil {
                    var model = EventInfo()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.events = tmp
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["LatestEventOffset"] as? Int32 {
            self.latestEventOffset = value
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["PodUids"] as? [String] {
            self.podUids = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Reverse"] as? Bool {
            self.reverse = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["TotalEventsCount"] as? Int32 {
            self.totalEventsCount = value
        }
    }
}

public class GetPodPagedEventsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPodPagedEventsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPodPagedEventsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPodPagedLogsRequest : Tea.TeaModel {
    public var containers: String?

    public var endTime: String?

    public var ignoreTruncate: Bool?

    public var keyWords: String?

    public var maxLines: Int32?

    public var offset: Int32?

    public var podUids: String?

    public var reverse: Bool?

    public var source: String?

    public var startTime: String?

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
        if self.containers != nil {
            map["Containers"] = self.containers!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.ignoreTruncate != nil {
            map["IgnoreTruncate"] = self.ignoreTruncate!
        }
        if self.keyWords != nil {
            map["KeyWords"] = self.keyWords!
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.offset != nil {
            map["Offset"] = self.offset!
        }
        if self.podUids != nil {
            map["PodUids"] = self.podUids!
        }
        if self.reverse != nil {
            map["Reverse"] = self.reverse!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Containers"] as? String {
            self.containers = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["IgnoreTruncate"] as? Bool {
            self.ignoreTruncate = value
        }
        if let value = dict["KeyWords"] as? String {
            self.keyWords = value
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["Offset"] as? Int32 {
            self.offset = value
        }
        if let value = dict["PodUids"] as? String {
            self.podUids = value
        }
        if let value = dict["Reverse"] as? Bool {
            self.reverse = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetPodPagedLogsResponseBody : Tea.TeaModel {
    public var container: String?

    public var containerInfo: ContainerInfo?

    public var endTime: String?

    public var jobId: String?

    public var latestLogOffset: Int32?

    public var logs: [LogInfo]?

    public var maxLines: Int32?

    public var podId: String?

    public var podUids: [String]?

    public var requestId: String?

    public var reverse: Bool?

    public var startTime: String?

    public var totalLogsCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.containerInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.container != nil {
            map["Container"] = self.container!
        }
        if self.containerInfo != nil {
            map["ContainerInfo"] = self.containerInfo?.toMap()
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.latestLogOffset != nil {
            map["LatestLogOffset"] = self.latestLogOffset!
        }
        if self.logs != nil {
            var tmp : [Any] = []
            for k in self.logs! {
                tmp.append(k.toMap())
            }
            map["Logs"] = tmp
        }
        if self.maxLines != nil {
            map["MaxLines"] = self.maxLines!
        }
        if self.podId != nil {
            map["PodId"] = self.podId!
        }
        if self.podUids != nil {
            map["PodUids"] = self.podUids!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.reverse != nil {
            map["Reverse"] = self.reverse!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.totalLogsCount != nil {
            map["TotalLogsCount"] = self.totalLogsCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Container"] as? String {
            self.container = value
        }
        if let value = dict["ContainerInfo"] as? [String: Any?] {
            var model = ContainerInfo()
            model.fromMap(value)
            self.containerInfo = model
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["LatestLogOffset"] as? Int32 {
            self.latestLogOffset = value
        }
        if let value = dict["Logs"] as? [Any?] {
            var tmp : [LogInfo] = []
            for v in value {
                if v != nil {
                    var model = LogInfo()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.logs = tmp
        }
        if let value = dict["MaxLines"] as? Int32 {
            self.maxLines = value
        }
        if let value = dict["PodId"] as? String {
            self.podId = value
        }
        if let value = dict["PodUids"] as? [String] {
            self.podUids = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Reverse"] as? Bool {
            self.reverse = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["TotalLogsCount"] as? Int32 {
            self.totalLogsCount = value
        }
    }
}

public class GetPodPagedLogsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPodPagedLogsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPodPagedLogsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRLFlowAnalysisRequest : Tea.TeaModel {
    public var endTime: String?

    public var startTime: String?

    public var trajectoryKind: String?

    public override init() {
        super.init()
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
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.trajectoryKind != nil {
            map["TrajectoryKind"] = self.trajectoryKind!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["TrajectoryKind"] as? String {
            self.trajectoryKind = value
        }
    }
}

public class GetRLFlowAnalysisResponseBody : Tea.TeaModel {
    public var evalOnly: Bool?

    public var found: Bool?

    public var funnel: [RLFlowFunnelStage]?

    public var inflightByMilestone: [RLFlowMilestoneCount]?

    public var jobId: String?

    public var megaStepOffset: Int64?

    public var nowMs: Int64?

    public var requestId: String?

    public var sankey: RLFlowSankey?

    public var stepSource: String?

    public var steps: [RLFlowStep]?

    public var stuck: [RLFlowStuckItem]?

    public var totals: RLFlowTotals?

    public var transitions: [RLFlowTransition]?

    public var turns: RLFlowTurns?

    public var waste: RLFlowWaste?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.sankey?.validate()
        try self.totals?.validate()
        try self.turns?.validate()
        try self.waste?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.evalOnly != nil {
            map["EvalOnly"] = self.evalOnly!
        }
        if self.found != nil {
            map["Found"] = self.found!
        }
        if self.funnel != nil {
            var tmp : [Any] = []
            for k in self.funnel! {
                tmp.append(k.toMap())
            }
            map["Funnel"] = tmp
        }
        if self.inflightByMilestone != nil {
            var tmp : [Any] = []
            for k in self.inflightByMilestone! {
                tmp.append(k.toMap())
            }
            map["InflightByMilestone"] = tmp
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.megaStepOffset != nil {
            map["MegaStepOffset"] = self.megaStepOffset!
        }
        if self.nowMs != nil {
            map["NowMs"] = self.nowMs!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.sankey != nil {
            map["Sankey"] = self.sankey?.toMap()
        }
        if self.stepSource != nil {
            map["StepSource"] = self.stepSource!
        }
        if self.steps != nil {
            var tmp : [Any] = []
            for k in self.steps! {
                tmp.append(k.toMap())
            }
            map["Steps"] = tmp
        }
        if self.stuck != nil {
            var tmp : [Any] = []
            for k in self.stuck! {
                tmp.append(k.toMap())
            }
            map["Stuck"] = tmp
        }
        if self.totals != nil {
            map["Totals"] = self.totals?.toMap()
        }
        if self.transitions != nil {
            var tmp : [Any] = []
            for k in self.transitions! {
                tmp.append(k.toMap())
            }
            map["Transitions"] = tmp
        }
        if self.turns != nil {
            map["Turns"] = self.turns?.toMap()
        }
        if self.waste != nil {
            map["Waste"] = self.waste?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EvalOnly"] as? Bool {
            self.evalOnly = value
        }
        if let value = dict["Found"] as? Bool {
            self.found = value
        }
        if let value = dict["Funnel"] as? [Any?] {
            var tmp : [RLFlowFunnelStage] = []
            for v in value {
                if v != nil {
                    var model = RLFlowFunnelStage()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.funnel = tmp
        }
        if let value = dict["InflightByMilestone"] as? [Any?] {
            var tmp : [RLFlowMilestoneCount] = []
            for v in value {
                if v != nil {
                    var model = RLFlowMilestoneCount()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.inflightByMilestone = tmp
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["MegaStepOffset"] as? Int64 {
            self.megaStepOffset = value
        }
        if let value = dict["NowMs"] as? Int64 {
            self.nowMs = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Sankey"] as? [String: Any?] {
            var model = RLFlowSankey()
            model.fromMap(value)
            self.sankey = model
        }
        if let value = dict["StepSource"] as? String {
            self.stepSource = value
        }
        if let value = dict["Steps"] as? [Any?] {
            var tmp : [RLFlowStep] = []
            for v in value {
                if v != nil {
                    var model = RLFlowStep()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.steps = tmp
        }
        if let value = dict["Stuck"] as? [Any?] {
            var tmp : [RLFlowStuckItem] = []
            for v in value {
                if v != nil {
                    var model = RLFlowStuckItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.stuck = tmp
        }
        if let value = dict["Totals"] as? [String: Any?] {
            var model = RLFlowTotals()
            model.fromMap(value)
            self.totals = model
        }
        if let value = dict["Transitions"] as? [Any?] {
            var tmp : [RLFlowTransition] = []
            for v in value {
                if v != nil {
                    var model = RLFlowTransition()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.transitions = tmp
        }
        if let value = dict["Turns"] as? [String: Any?] {
            var model = RLFlowTurns()
            model.fromMap(value)
            self.turns = model
        }
        if let value = dict["Waste"] as? [String: Any?] {
            var model = RLFlowWaste()
            model.fromMap(value)
            self.waste = model
        }
    }
}

public class GetRLFlowAnalysisResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRLFlowAnalysisResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRLFlowAnalysisResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRLLogContextRequest : Tea.TeaModel {
    public var anchorMessage: String?

    public var anchorTime: String?

    public var collectTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.anchorMessage != nil {
            map["AnchorMessage"] = self.anchorMessage!
        }
        if self.anchorTime != nil {
            map["AnchorTime"] = self.anchorTime!
        }
        if self.collectTime != nil {
            map["CollectTime"] = self.collectTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnchorMessage"] as? String {
            self.anchorMessage = value
        }
        if let value = dict["AnchorTime"] as? String {
            self.anchorTime = value
        }
        if let value = dict["CollectTime"] as? String {
            self.collectTime = value
        }
    }
}

public class GetRLLogContextResponseBody : Tea.TeaModel {
    public var anchorIndex: Int32?

    public var jobId: String?

    public var lines: [RLLogContextLine]?

    public var mode: String?

    public var requestId: String?

    public var truncated: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.anchorIndex != nil {
            map["AnchorIndex"] = self.anchorIndex!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.lines != nil {
            var tmp : [Any] = []
            for k in self.lines! {
                tmp.append(k.toMap())
            }
            map["Lines"] = tmp
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.truncated != nil {
            map["Truncated"] = self.truncated!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnchorIndex"] as? Int32 {
            self.anchorIndex = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["Lines"] as? [Any?] {
            var tmp : [RLLogContextLine] = []
            for v in value {
                if v != nil {
                    var model = RLLogContextLine()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.lines = tmp
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Truncated"] as? Bool {
            self.truncated = value
        }
    }
}

public class GetRLLogContextResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRLLogContextResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRLLogContextResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRLSampleRequest : Tea.TeaModel {
    public var endTime: String?

    public var promptUid: String?

    public var sampleIndex: String?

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
            map["EndTime"] = self.endTime!
        }
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.sampleIndex != nil {
            map["SampleIndex"] = self.sampleIndex!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["SampleIndex"] as? String {
            self.sampleIndex = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class GetRLSampleResponseBody : Tea.TeaModel {
    public var events: [RLSampleEvent]?

    public var jobId: String?

    public var promptUid: String?

    public var requestId: String?

    public var sampleIndex: String?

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
        if self.events != nil {
            var tmp : [Any] = []
            for k in self.events! {
                tmp.append(k.toMap())
            }
            map["Events"] = tmp
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.sampleIndex != nil {
            map["SampleIndex"] = self.sampleIndex!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Events"] as? [Any?] {
            var tmp : [RLSampleEvent] = []
            for v in value {
                if v != nil {
                    var model = RLSampleEvent()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.events = tmp
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SampleIndex"] as? String {
            self.sampleIndex = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class GetRLSampleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRLSampleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRLSampleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRLTrainingProgressRequest : Tea.TeaModel {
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
            map["EndTime"] = self.endTime!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class GetRLTrainingProgressResponseBody : Tea.TeaModel {
    public var buffer: RLProgressBuffer?

    public var config: RLProgressConfig?

    public var eval: RLProgressEval?

    public var fatal: [RLProgressFatal]?

    public var found: Bool?

    public var healthOk: Bool?

    public var jobId: String?

    public var lastLogTime: Int64?

    public var phase: String?

    public var phaseTime: Int64?

    public var requestId: String?

    public var rollout: RLProgressRollout?

    public var serverNow: Int64?

    public var slow: RLProgressSlow?

    public var stages: RLProgressStages?

    public var step: RLProgressStep?

    public var throughput: Double?

    public var trainMode: String?

    public var trainer: RLProgressTrainer?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.buffer?.validate()
        try self.config?.validate()
        try self.eval?.validate()
        try self.rollout?.validate()
        try self.slow?.validate()
        try self.stages?.validate()
        try self.step?.validate()
        try self.trainer?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.buffer != nil {
            map["Buffer"] = self.buffer?.toMap()
        }
        if self.config != nil {
            map["Config"] = self.config?.toMap()
        }
        if self.eval != nil {
            map["Eval"] = self.eval?.toMap()
        }
        if self.fatal != nil {
            var tmp : [Any] = []
            for k in self.fatal! {
                tmp.append(k.toMap())
            }
            map["Fatal"] = tmp
        }
        if self.found != nil {
            map["Found"] = self.found!
        }
        if self.healthOk != nil {
            map["HealthOk"] = self.healthOk!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.lastLogTime != nil {
            map["LastLogTime"] = self.lastLogTime!
        }
        if self.phase != nil {
            map["Phase"] = self.phase!
        }
        if self.phaseTime != nil {
            map["PhaseTime"] = self.phaseTime!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.rollout != nil {
            map["Rollout"] = self.rollout?.toMap()
        }
        if self.serverNow != nil {
            map["ServerNow"] = self.serverNow!
        }
        if self.slow != nil {
            map["Slow"] = self.slow?.toMap()
        }
        if self.stages != nil {
            map["Stages"] = self.stages?.toMap()
        }
        if self.step != nil {
            map["Step"] = self.step?.toMap()
        }
        if self.throughput != nil {
            map["Throughput"] = self.throughput!
        }
        if self.trainMode != nil {
            map["TrainMode"] = self.trainMode!
        }
        if self.trainer != nil {
            map["Trainer"] = self.trainer?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Buffer"] as? [String: Any?] {
            var model = RLProgressBuffer()
            model.fromMap(value)
            self.buffer = model
        }
        if let value = dict["Config"] as? [String: Any?] {
            var model = RLProgressConfig()
            model.fromMap(value)
            self.config = model
        }
        if let value = dict["Eval"] as? [String: Any?] {
            var model = RLProgressEval()
            model.fromMap(value)
            self.eval = model
        }
        if let value = dict["Fatal"] as? [Any?] {
            var tmp : [RLProgressFatal] = []
            for v in value {
                if v != nil {
                    var model = RLProgressFatal()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.fatal = tmp
        }
        if let value = dict["Found"] as? Bool {
            self.found = value
        }
        if let value = dict["HealthOk"] as? Bool {
            self.healthOk = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["LastLogTime"] as? Int64 {
            self.lastLogTime = value
        }
        if let value = dict["Phase"] as? String {
            self.phase = value
        }
        if let value = dict["PhaseTime"] as? Int64 {
            self.phaseTime = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Rollout"] as? [String: Any?] {
            var model = RLProgressRollout()
            model.fromMap(value)
            self.rollout = model
        }
        if let value = dict["ServerNow"] as? Int64 {
            self.serverNow = value
        }
        if let value = dict["Slow"] as? [String: Any?] {
            var model = RLProgressSlow()
            model.fromMap(value)
            self.slow = model
        }
        if let value = dict["Stages"] as? [String: Any?] {
            var model = RLProgressStages()
            model.fromMap(value)
            self.stages = model
        }
        if let value = dict["Step"] as? [String: Any?] {
            var model = RLProgressStep()
            model.fromMap(value)
            self.step = model
        }
        if let value = dict["Throughput"] as? Double {
            self.throughput = value
        }
        if let value = dict["TrainMode"] as? String {
            self.trainMode = value
        }
        if let value = dict["Trainer"] as? [String: Any?] {
            var model = RLProgressTrainer()
            model.fromMap(value)
            self.trainer = model
        }
    }
}

public class GetRLTrainingProgressResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRLTrainingProgressResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRLTrainingProgressResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRLTrajectoryRequest : Tea.TeaModel {
    public var endTime: String?

    public var promptUid: String?

    public var sampleIndex: String?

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
            map["EndTime"] = self.endTime!
        }
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.sampleIndex != nil {
            map["SampleIndex"] = self.sampleIndex!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["SampleIndex"] as? String {
            self.sampleIndex = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class GetRLTrajectoryResponseBody : Tea.TeaModel {
    public var jobId: String?

    public var promptUid: String?

    public var requestId: String?

    public var sampleIndex: String?

    public var totalCount: Int32?

    public var turns: [[String: Any]]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.sampleIndex != nil {
            map["SampleIndex"] = self.sampleIndex!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.turns != nil {
            map["Turns"] = self.turns!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SampleIndex"] as? String {
            self.sampleIndex = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["Turns"] as? [[String: Any]] {
            self.turns = value
        }
    }
}

public class GetRLTrajectoryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRLTrajectoryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRLTrajectoryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRayDashboardRequest : Tea.TeaModel {
    public var isShared: Bool?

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
        if self.isShared != nil {
            map["isShared"] = self.isShared!
        }
        if self.token != nil {
            map["token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["isShared"] as? Bool {
            self.isShared = value
        }
        if let value = dict["token"] as? String {
            self.token = value
        }
    }
}

public class GetRayDashboardResponseBody : Tea.TeaModel {
    public var metricsEnabled: String?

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
        if self.metricsEnabled != nil {
            map["metricsEnabled"] = self.metricsEnabled!
        }
        if self.url != nil {
            map["url"] = self.url!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["metricsEnabled"] as? String {
            self.metricsEnabled = value
        }
        if let value = dict["url"] as? String {
            self.url = value
        }
    }
}

public class GetRayDashboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRayDashboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRayDashboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRayHistoryServerRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetRayHistoryServerResponseBody : Tea.TeaModel {
    public var accessibility: String?

    public var displayName: String?

    public var ecsSpec: String?

    public var gmtCreateTime: String?

    public var gmtFinishTime: String?

    public var gmtModifyTime: String?

    public var maxRuntimeMinutes: Int32?

    public var rayHistoryServerId: String?

    public var rayHistoryServerUrl: String?

    public var reasonCode: String?

    public var reasonMessage: String?

    public var resourceId: String?

    public var resourceName: String?

    public var status: String?

    public var storagePath: String?

    public var tenantId: String?

    public var userId: String?

    public var username: String?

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
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.ecsSpec != nil {
            map["EcsSpec"] = self.ecsSpec!
        }
        if self.gmtCreateTime != nil {
            map["GmtCreateTime"] = self.gmtCreateTime!
        }
        if self.gmtFinishTime != nil {
            map["GmtFinishTime"] = self.gmtFinishTime!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.maxRuntimeMinutes != nil {
            map["MaxRuntimeMinutes"] = self.maxRuntimeMinutes!
        }
        if self.rayHistoryServerId != nil {
            map["RayHistoryServerId"] = self.rayHistoryServerId!
        }
        if self.rayHistoryServerUrl != nil {
            map["RayHistoryServerUrl"] = self.rayHistoryServerUrl!
        }
        if self.reasonCode != nil {
            map["ReasonCode"] = self.reasonCode!
        }
        if self.reasonMessage != nil {
            map["ReasonMessage"] = self.reasonMessage!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceName != nil {
            map["ResourceName"] = self.resourceName!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.storagePath != nil {
            map["StoragePath"] = self.storagePath!
        }
        if self.tenantId != nil {
            map["TenantId"] = self.tenantId!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["EcsSpec"] as? String {
            self.ecsSpec = value
        }
        if let value = dict["GmtCreateTime"] as? String {
            self.gmtCreateTime = value
        }
        if let value = dict["GmtFinishTime"] as? String {
            self.gmtFinishTime = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["MaxRuntimeMinutes"] as? Int32 {
            self.maxRuntimeMinutes = value
        }
        if let value = dict["RayHistoryServerId"] as? String {
            self.rayHistoryServerId = value
        }
        if let value = dict["RayHistoryServerUrl"] as? String {
            self.rayHistoryServerUrl = value
        }
        if let value = dict["ReasonCode"] as? String {
            self.reasonCode = value
        }
        if let value = dict["ReasonMessage"] as? String {
            self.reasonMessage = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["ResourceName"] as? String {
            self.resourceName = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["StoragePath"] as? String {
            self.storagePath = value
        }
        if let value = dict["TenantId"] as? String {
            self.tenantId = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetRayHistoryServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRayHistoryServerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRayHistoryServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSignalRequest : Tea.TeaModel {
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

public class GetSignalResponseBody : Tea.TeaModel {
    public var gmtCreated: String?

    public var gmtModified: String?

    public var jobId: String?

    public var message: String?

    public var podNames: [String]?

    public var reason: String?

    public var requestId: String?

    public var roles: [String]?

    public var scope: String?

    public var signal: String?

    public var signalId: String?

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
        if self.gmtCreated != nil {
            map["GmtCreated"] = self.gmtCreated!
        }
        if self.gmtModified != nil {
            map["GmtModified"] = self.gmtModified!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.podNames != nil {
            map["PodNames"] = self.podNames!
        }
        if self.reason != nil {
            map["Reason"] = self.reason!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.roles != nil {
            map["Roles"] = self.roles!
        }
        if self.scope != nil {
            map["Scope"] = self.scope!
        }
        if self.signal != nil {
            map["Signal"] = self.signal!
        }
        if self.signalId != nil {
            map["SignalId"] = self.signalId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GmtCreated"] as? String {
            self.gmtCreated = value
        }
        if let value = dict["GmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PodNames"] as? [String] {
            self.podNames = value
        }
        if let value = dict["Reason"] as? String {
            self.reason = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Roles"] as? [String] {
            self.roles = value
        }
        if let value = dict["Scope"] as? String {
            self.scope = value
        }
        if let value = dict["Signal"] as? String {
            self.signal = value
        }
        if let value = dict["SignalId"] as? String {
            self.signalId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class GetSignalResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSignalResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetSignalResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTensorboardRequest : Tea.TeaModel {
    public var jodId: String?

    public var token: String?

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
        if self.jodId != nil {
            map["JodId"] = self.jodId!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JodId"] as? String {
            self.jodId = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTensorboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: Tensorboard?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = Tensorboard()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTensorboardSharedUrlRequest : Tea.TeaModel {
    public var expireTimeSeconds: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expireTimeSeconds != nil {
            map["ExpireTimeSeconds"] = self.expireTimeSeconds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpireTimeSeconds"] as? String {
            self.expireTimeSeconds = value
        }
    }
}

public class GetTensorboardSharedUrlResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var tensorboardSharedUrl: String?

    public override init() {
        super.init()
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
        if self.tensorboardSharedUrl != nil {
            map["TensorboardSharedUrl"] = self.tensorboardSharedUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TensorboardSharedUrl"] as? String {
            self.tensorboardSharedUrl = value
        }
    }
}

public class GetTensorboardSharedUrlResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTensorboardSharedUrlResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetTensorboardSharedUrlResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTokenRequest : Tea.TeaModel {
    public var expireTime: Int64?

    public var targetId: String?

    public var targetType: String?

    public var tokenSettings: TokenSettings?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.tokenSettings?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expireTime != nil {
            map["ExpireTime"] = self.expireTime!
        }
        if self.targetId != nil {
            map["TargetId"] = self.targetId!
        }
        if self.targetType != nil {
            map["TargetType"] = self.targetType!
        }
        if self.tokenSettings != nil {
            map["TokenSettings"] = self.tokenSettings?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpireTime"] as? Int64 {
            self.expireTime = value
        }
        if let value = dict["TargetId"] as? String {
            self.targetId = value
        }
        if let value = dict["TargetType"] as? String {
            self.targetType = value
        }
        if let value = dict["TokenSettings"] as? [String: Any?] {
            var model = TokenSettings()
            model.fromMap(value)
            self.tokenSettings = model
        }
    }
}

public class GetTokenResponseBody : Tea.TeaModel {
    public var requestId: String?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class GetTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetWebTerminalRequest : Tea.TeaModel {
    public var containerName: String?

    public var isShared: Bool?

    public var podUid: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.containerName != nil {
            map["ContainerName"] = self.containerName!
        }
        if self.isShared != nil {
            map["IsShared"] = self.isShared!
        }
        if self.podUid != nil {
            map["PodUid"] = self.podUid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContainerName"] as? String {
            self.containerName = value
        }
        if let value = dict["IsShared"] as? Bool {
            self.isShared = value
        }
        if let value = dict["PodUid"] as? String {
            self.podUid = value
        }
    }
}

public class GetWebTerminalResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var webTerminalUrl: String?

    public override init() {
        super.init()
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
        if self.webTerminalUrl != nil {
            map["WebTerminalUrl"] = self.webTerminalUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["WebTerminalUrl"] as? String {
            self.webTerminalUrl = value
        }
    }
}

public class GetWebTerminalResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetWebTerminalResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetWebTerminalResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListEcsSpecsRequest : Tea.TeaModel {
    public var acceleratorType: String?

    public var instanceTypes: String?

    public var order: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var resourceType: String?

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
        if self.acceleratorType != nil {
            map["AcceleratorType"] = self.acceleratorType!
        }
        if self.instanceTypes != nil {
            map["InstanceTypes"] = self.instanceTypes!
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
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AcceleratorType"] as? String {
            self.acceleratorType = value
        }
        if let value = dict["InstanceTypes"] as? String {
            self.instanceTypes = value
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
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
    }
}

public class ListEcsSpecsResponseBody : Tea.TeaModel {
    public var ecsSpecs: [EcsSpec]?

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
        if self.ecsSpecs != nil {
            var tmp : [Any] = []
            for k in self.ecsSpecs! {
                tmp.append(k.toMap())
            }
            map["EcsSpecs"] = tmp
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
        if let value = dict["EcsSpecs"] as? [Any?] {
            var tmp : [EcsSpec] = []
            for v in value {
                if v != nil {
                    var model = EcsSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ecsSpecs = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListEcsSpecsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListEcsSpecsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListEcsSpecsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListJobSanityCheckResultsRequest : Tea.TeaModel {
    public var order: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.order != nil {
            map["Order"] = self.order!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Order"] as? String {
            self.order = value
        }
    }
}

public class ListJobSanityCheckResultsResponseBody : Tea.TeaModel {
    public var requestID: String?

    public var sanityCheckResults: [[SanityCheckResultItem]]?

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
        if self.requestID != nil {
            map["RequestID"] = self.requestID!
        }
        if self.sanityCheckResults != nil {
            var tmp : [Any] = []
            for k in self.sanityCheckResults! {
                var l1 : [Any] = []
                for k1 in k {
                    l1.append(k1.toMap())
                }
                tmp.append(l1)
            }
            map["SanityCheckResults"] = tmp
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestID"] as? String {
            self.requestID = value
        }
        if let value = dict["SanityCheckResults"] as? [Any?] {
            var tmp : [[SanityCheckResultItem]] = []
            for v in value {
                if v != nil {
                    var l1 : [SanityCheckResultItem] = []
                    for v1 in v as! [Any?] {
                        if v1 != nil {
                            var model = SanityCheckResultItem()
                            if v1 != nil {
                                model.fromMap(v1 as? [String: Any?])
                            }
                            l1.append(model)
                        }
                    }
                    tmp.append(l1)
                }
            }
            self.sanityCheckResults = tmp
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListJobSanityCheckResultsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListJobSanityCheckResultsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListJobSanityCheckResultsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListJobTemplatesRequest : Tea.TeaModel {
    public var description_: String?

    public var order: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var sortBy: String?

    public var templateId: String?

    public var templateName: String?

    public var userId: String?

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
        if self.description_ != nil {
            map["Description"] = self.description_!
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
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        if self.templateId != nil {
            map["TemplateId"] = self.templateId!
        }
        if self.templateName != nil {
            map["TemplateName"] = self.templateName!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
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
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
        if let value = dict["TemplateId"] as? String {
            self.templateId = value
        }
        if let value = dict["TemplateName"] as? String {
            self.templateName = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListJobTemplatesResponseBody : Tea.TeaModel {
    public class JobTemplates : Tea.TeaModel {
        public var defaultVersion: Int32?

        public var description_: String?

        public var gmtCreateTime: String?

        public var gmtModifyTime: String?

        public var lastUsedTime: String?

        public var metadata: [String: Any]?

        public var modifiedBy: String?

        public var templateId: String?

        public var templateName: String?

        public var tenantId: String?

        public var userId: String?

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
            if self.defaultVersion != nil {
                map["DefaultVersion"] = self.defaultVersion!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.gmtModifyTime != nil {
                map["GmtModifyTime"] = self.gmtModifyTime!
            }
            if self.lastUsedTime != nil {
                map["LastUsedTime"] = self.lastUsedTime!
            }
            if self.metadata != nil {
                map["Metadata"] = self.metadata!
            }
            if self.modifiedBy != nil {
                map["ModifiedBy"] = self.modifiedBy!
            }
            if self.templateId != nil {
                map["TemplateId"] = self.templateId!
            }
            if self.templateName != nil {
                map["TemplateName"] = self.templateName!
            }
            if self.tenantId != nil {
                map["TenantId"] = self.tenantId!
            }
            if self.userId != nil {
                map["UserId"] = self.userId!
            }
            if self.workspaceId != nil {
                map["WorkspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DefaultVersion"] as? Int32 {
                self.defaultVersion = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["GmtModifyTime"] as? String {
                self.gmtModifyTime = value
            }
            if let value = dict["LastUsedTime"] as? String {
                self.lastUsedTime = value
            }
            if let value = dict["Metadata"] as? [String: Any] {
                self.metadata = value
            }
            if let value = dict["ModifiedBy"] as? String {
                self.modifiedBy = value
            }
            if let value = dict["TemplateId"] as? String {
                self.templateId = value
            }
            if let value = dict["TemplateName"] as? String {
                self.templateName = value
            }
            if let value = dict["TenantId"] as? String {
                self.tenantId = value
            }
            if let value = dict["UserId"] as? String {
                self.userId = value
            }
            if let value = dict["WorkspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var jobTemplates: [ListJobTemplatesResponseBody.JobTemplates]?

    public var pageNumber: Int32?

    public var pageSize: Int32?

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
        if self.jobTemplates != nil {
            var tmp : [Any] = []
            for k in self.jobTemplates! {
                tmp.append(k.toMap())
            }
            map["JobTemplates"] = tmp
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobTemplates"] as? [Any?] {
            var tmp : [ListJobTemplatesResponseBody.JobTemplates] = []
            for v in value {
                if v != nil {
                    var model = ListJobTemplatesResponseBody.JobTemplates()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobTemplates = tmp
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
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListJobTemplatesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListJobTemplatesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListJobTemplatesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListJobsRequest : Tea.TeaModel {
    public var accessibility: String?

    public var businessUserId: String?

    public var caller: String?

    public var description_: String?

    public var displayName: String?

    public var displayNameSearchMode: String?

    public var enableAssignNode: String?

    public var endTime: String?

    public var fromAllWorkspaces: Bool?

    public var imageSearch: String?

    public var jobId: String?

    public var jobIds: String?

    public var jobType: String?

    public var numericRangeField: String?

    public var numericRangeMax: Int64?

    public var numericRangeMin: Int64?

    public var order: String?

    public var oversoldInfo: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var paymentType: String?

    public var pipelineId: String?

    public var reasonSearch: String?

    public var resourceId: String?

    public var resourceIds: String?

    public var resourceQuotaName: String?

    public var showOwn: Bool?

    public var sortBy: String?

    public var startTime: String?

    public var status: String?

    public var tags: [String: String]?

    public var templateId: String?

    public var timeRangeField: String?

    public var userCommandSearch: String?

    public var userIdForFilter: String?

    public var username: String?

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
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.businessUserId != nil {
            map["BusinessUserId"] = self.businessUserId!
        }
        if self.caller != nil {
            map["Caller"] = self.caller!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.displayNameSearchMode != nil {
            map["DisplayNameSearchMode"] = self.displayNameSearchMode!
        }
        if self.enableAssignNode != nil {
            map["EnableAssignNode"] = self.enableAssignNode!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.fromAllWorkspaces != nil {
            map["FromAllWorkspaces"] = self.fromAllWorkspaces!
        }
        if self.imageSearch != nil {
            map["ImageSearch"] = self.imageSearch!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.jobIds != nil {
            map["JobIds"] = self.jobIds!
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.numericRangeField != nil {
            map["NumericRangeField"] = self.numericRangeField!
        }
        if self.numericRangeMax != nil {
            map["NumericRangeMax"] = self.numericRangeMax!
        }
        if self.numericRangeMin != nil {
            map["NumericRangeMin"] = self.numericRangeMin!
        }
        if self.order != nil {
            map["Order"] = self.order!
        }
        if self.oversoldInfo != nil {
            map["OversoldInfo"] = self.oversoldInfo!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.paymentType != nil {
            map["PaymentType"] = self.paymentType!
        }
        if self.pipelineId != nil {
            map["PipelineId"] = self.pipelineId!
        }
        if self.reasonSearch != nil {
            map["ReasonSearch"] = self.reasonSearch!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceIds != nil {
            map["ResourceIds"] = self.resourceIds!
        }
        if self.resourceQuotaName != nil {
            map["ResourceQuotaName"] = self.resourceQuotaName!
        }
        if self.showOwn != nil {
            map["ShowOwn"] = self.showOwn!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.tags != nil {
            map["Tags"] = self.tags!
        }
        if self.templateId != nil {
            map["TemplateId"] = self.templateId!
        }
        if self.timeRangeField != nil {
            map["TimeRangeField"] = self.timeRangeField!
        }
        if self.userCommandSearch != nil {
            map["UserCommandSearch"] = self.userCommandSearch!
        }
        if self.userIdForFilter != nil {
            map["UserIdForFilter"] = self.userIdForFilter!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["BusinessUserId"] as? String {
            self.businessUserId = value
        }
        if let value = dict["Caller"] as? String {
            self.caller = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["DisplayNameSearchMode"] as? String {
            self.displayNameSearchMode = value
        }
        if let value = dict["EnableAssignNode"] as? String {
            self.enableAssignNode = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["FromAllWorkspaces"] as? Bool {
            self.fromAllWorkspaces = value
        }
        if let value = dict["ImageSearch"] as? String {
            self.imageSearch = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["JobIds"] as? String {
            self.jobIds = value
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["NumericRangeField"] as? String {
            self.numericRangeField = value
        }
        if let value = dict["NumericRangeMax"] as? Int64 {
            self.numericRangeMax = value
        }
        if let value = dict["NumericRangeMin"] as? Int64 {
            self.numericRangeMin = value
        }
        if let value = dict["Order"] as? String {
            self.order = value
        }
        if let value = dict["OversoldInfo"] as? String {
            self.oversoldInfo = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PaymentType"] as? String {
            self.paymentType = value
        }
        if let value = dict["PipelineId"] as? String {
            self.pipelineId = value
        }
        if let value = dict["ReasonSearch"] as? String {
            self.reasonSearch = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["ResourceIds"] as? String {
            self.resourceIds = value
        }
        if let value = dict["ResourceQuotaName"] as? String {
            self.resourceQuotaName = value
        }
        if let value = dict["ShowOwn"] as? Bool {
            self.showOwn = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Tags"] as? [String: String] {
            self.tags = value
        }
        if let value = dict["TemplateId"] as? String {
            self.templateId = value
        }
        if let value = dict["TimeRangeField"] as? String {
            self.timeRangeField = value
        }
        if let value = dict["UserCommandSearch"] as? String {
            self.userCommandSearch = value
        }
        if let value = dict["UserIdForFilter"] as? String {
            self.userIdForFilter = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListJobsShrinkRequest : Tea.TeaModel {
    public var accessibility: String?

    public var businessUserId: String?

    public var caller: String?

    public var description_: String?

    public var displayName: String?

    public var displayNameSearchMode: String?

    public var enableAssignNode: String?

    public var endTime: String?

    public var fromAllWorkspaces: Bool?

    public var imageSearch: String?

    public var jobId: String?

    public var jobIds: String?

    public var jobType: String?

    public var numericRangeField: String?

    public var numericRangeMax: Int64?

    public var numericRangeMin: Int64?

    public var order: String?

    public var oversoldInfo: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var paymentType: String?

    public var pipelineId: String?

    public var reasonSearch: String?

    public var resourceId: String?

    public var resourceIds: String?

    public var resourceQuotaName: String?

    public var showOwn: Bool?

    public var sortBy: String?

    public var startTime: String?

    public var status: String?

    public var tagsShrink: String?

    public var templateId: String?

    public var timeRangeField: String?

    public var userCommandSearch: String?

    public var userIdForFilter: String?

    public var username: String?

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
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.businessUserId != nil {
            map["BusinessUserId"] = self.businessUserId!
        }
        if self.caller != nil {
            map["Caller"] = self.caller!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.displayNameSearchMode != nil {
            map["DisplayNameSearchMode"] = self.displayNameSearchMode!
        }
        if self.enableAssignNode != nil {
            map["EnableAssignNode"] = self.enableAssignNode!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.fromAllWorkspaces != nil {
            map["FromAllWorkspaces"] = self.fromAllWorkspaces!
        }
        if self.imageSearch != nil {
            map["ImageSearch"] = self.imageSearch!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.jobIds != nil {
            map["JobIds"] = self.jobIds!
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.numericRangeField != nil {
            map["NumericRangeField"] = self.numericRangeField!
        }
        if self.numericRangeMax != nil {
            map["NumericRangeMax"] = self.numericRangeMax!
        }
        if self.numericRangeMin != nil {
            map["NumericRangeMin"] = self.numericRangeMin!
        }
        if self.order != nil {
            map["Order"] = self.order!
        }
        if self.oversoldInfo != nil {
            map["OversoldInfo"] = self.oversoldInfo!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.paymentType != nil {
            map["PaymentType"] = self.paymentType!
        }
        if self.pipelineId != nil {
            map["PipelineId"] = self.pipelineId!
        }
        if self.reasonSearch != nil {
            map["ReasonSearch"] = self.reasonSearch!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceIds != nil {
            map["ResourceIds"] = self.resourceIds!
        }
        if self.resourceQuotaName != nil {
            map["ResourceQuotaName"] = self.resourceQuotaName!
        }
        if self.showOwn != nil {
            map["ShowOwn"] = self.showOwn!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.tagsShrink != nil {
            map["Tags"] = self.tagsShrink!
        }
        if self.templateId != nil {
            map["TemplateId"] = self.templateId!
        }
        if self.timeRangeField != nil {
            map["TimeRangeField"] = self.timeRangeField!
        }
        if self.userCommandSearch != nil {
            map["UserCommandSearch"] = self.userCommandSearch!
        }
        if self.userIdForFilter != nil {
            map["UserIdForFilter"] = self.userIdForFilter!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["BusinessUserId"] as? String {
            self.businessUserId = value
        }
        if let value = dict["Caller"] as? String {
            self.caller = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["DisplayNameSearchMode"] as? String {
            self.displayNameSearchMode = value
        }
        if let value = dict["EnableAssignNode"] as? String {
            self.enableAssignNode = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["FromAllWorkspaces"] as? Bool {
            self.fromAllWorkspaces = value
        }
        if let value = dict["ImageSearch"] as? String {
            self.imageSearch = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["JobIds"] as? String {
            self.jobIds = value
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["NumericRangeField"] as? String {
            self.numericRangeField = value
        }
        if let value = dict["NumericRangeMax"] as? Int64 {
            self.numericRangeMax = value
        }
        if let value = dict["NumericRangeMin"] as? Int64 {
            self.numericRangeMin = value
        }
        if let value = dict["Order"] as? String {
            self.order = value
        }
        if let value = dict["OversoldInfo"] as? String {
            self.oversoldInfo = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PaymentType"] as? String {
            self.paymentType = value
        }
        if let value = dict["PipelineId"] as? String {
            self.pipelineId = value
        }
        if let value = dict["ReasonSearch"] as? String {
            self.reasonSearch = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["ResourceIds"] as? String {
            self.resourceIds = value
        }
        if let value = dict["ResourceQuotaName"] as? String {
            self.resourceQuotaName = value
        }
        if let value = dict["ShowOwn"] as? Bool {
            self.showOwn = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Tags"] as? String {
            self.tagsShrink = value
        }
        if let value = dict["TemplateId"] as? String {
            self.templateId = value
        }
        if let value = dict["TimeRangeField"] as? String {
            self.timeRangeField = value
        }
        if let value = dict["UserCommandSearch"] as? String {
            self.userCommandSearch = value
        }
        if let value = dict["UserIdForFilter"] as? String {
            self.userIdForFilter = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListJobsResponseBody : Tea.TeaModel {
    public var jobs: [JobItem]?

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
        if self.jobs != nil {
            var tmp : [Any] = []
            for k in self.jobs! {
                tmp.append(k.toMap())
            }
            map["Jobs"] = tmp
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
        if let value = dict["Jobs"] as? [Any?] {
            var tmp : [JobItem] = []
            for v in value {
                if v != nil {
                    var model = JobItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobs = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListJobsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListJobsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListJobsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRLSamplesRequest : Tea.TeaModel {
    public var endTime: String?

    public var globalStep: Int64?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var startTime: String?

    public var task: String?

    public var trajectoryKind: String?

    public override init() {
        super.init()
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
        if self.globalStep != nil {
            map["GlobalStep"] = self.globalStep!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.task != nil {
            map["Task"] = self.task!
        }
        if self.trajectoryKind != nil {
            map["TrajectoryKind"] = self.trajectoryKind!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["GlobalStep"] as? Int64 {
            self.globalStep = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Task"] as? String {
            self.task = value
        }
        if let value = dict["TrajectoryKind"] as? String {
            self.trajectoryKind = value
        }
    }
}

public class ListRLSamplesResponseBody : Tea.TeaModel {
    public var jobId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var samples: [RLSample]?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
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
        if self.samples != nil {
            var tmp : [Any] = []
            for k in self.samples! {
                tmp.append(k.toMap())
            }
            map["Samples"] = tmp
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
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
        if let value = dict["Samples"] as? [Any?] {
            var tmp : [RLSample] = []
            for v in value {
                if v != nil {
                    var model = RLSample()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.samples = tmp
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListRLSamplesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRLSamplesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRLSamplesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRLTrajectoriesRequest : Tea.TeaModel {
    public var endTime: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var promptUid: String?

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
            map["EndTime"] = self.endTime!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class ListRLTrajectoriesResponseBody : Tea.TeaModel {
    public var jobId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var promptUid: String?

    public var requestId: String?

    public var totalCount: Int32?

    public var trajectories: [RLTrajectory]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.promptUid != nil {
            map["PromptUid"] = self.promptUid!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.trajectories != nil {
            var tmp : [Any] = []
            for k in self.trajectories! {
                tmp.append(k.toMap())
            }
            map["Trajectories"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PromptUid"] as? String {
            self.promptUid = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["Trajectories"] as? [Any?] {
            var tmp : [RLTrajectory] = []
            for v in value {
                if v != nil {
                    var model = RLTrajectory()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.trajectories = tmp
        }
    }
}

public class ListRLTrajectoriesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRLTrajectoriesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRLTrajectoriesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListRayHistoryServersRequest : Tea.TeaModel {
    public var displayName: String?

    public var endTime: String?

    public var idPrefix: String?

    public var modifiedAfter: String?

    public var order: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var paymentType: String?

    public var resourceId: String?

    public var showOwn: Bool?

    public var sortBy: String?

    public var startTime: String?

    public var status: String?

    public var storagePath: String?

    public var userIdForFilter: String?

    public var username: String?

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
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.idPrefix != nil {
            map["IdPrefix"] = self.idPrefix!
        }
        if self.modifiedAfter != nil {
            map["ModifiedAfter"] = self.modifiedAfter!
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
        if self.paymentType != nil {
            map["PaymentType"] = self.paymentType!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.showOwn != nil {
            map["ShowOwn"] = self.showOwn!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.storagePath != nil {
            map["StoragePath"] = self.storagePath!
        }
        if self.userIdForFilter != nil {
            map["UserIdForFilter"] = self.userIdForFilter!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["IdPrefix"] as? String {
            self.idPrefix = value
        }
        if let value = dict["ModifiedAfter"] as? String {
            self.modifiedAfter = value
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
        if let value = dict["PaymentType"] as? String {
            self.paymentType = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
        if let value = dict["ShowOwn"] as? Bool {
            self.showOwn = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["StoragePath"] as? String {
            self.storagePath = value
        }
        if let value = dict["UserIdForFilter"] as? String {
            self.userIdForFilter = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListRayHistoryServersResponseBody : Tea.TeaModel {
    public class RayHistoryServers : Tea.TeaModel {
        public var accessibility: String?

        public var displayName: String?

        public var ecsSpec: String?

        public var gmtCreateTime: String?

        public var gmtFinishTime: String?

        public var gmtModifyTime: String?

        public var maxRuntimeMinutes: Int32?

        public var rayHistoryServerId: String?

        public var rayHistoryServerUrl: String?

        public var reasonCode: String?

        public var reasonMessage: String?

        public var resourceId: String?

        public var resourceName: String?

        public var status: String?

        public var storagePath: String?

        public var tenantId: String?

        public var userId: String?

        public var username: String?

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
            if self.accessibility != nil {
                map["Accessibility"] = self.accessibility!
            }
            if self.displayName != nil {
                map["DisplayName"] = self.displayName!
            }
            if self.ecsSpec != nil {
                map["EcsSpec"] = self.ecsSpec!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.gmtFinishTime != nil {
                map["GmtFinishTime"] = self.gmtFinishTime!
            }
            if self.gmtModifyTime != nil {
                map["GmtModifyTime"] = self.gmtModifyTime!
            }
            if self.maxRuntimeMinutes != nil {
                map["MaxRuntimeMinutes"] = self.maxRuntimeMinutes!
            }
            if self.rayHistoryServerId != nil {
                map["RayHistoryServerId"] = self.rayHistoryServerId!
            }
            if self.rayHistoryServerUrl != nil {
                map["RayHistoryServerUrl"] = self.rayHistoryServerUrl!
            }
            if self.reasonCode != nil {
                map["ReasonCode"] = self.reasonCode!
            }
            if self.reasonMessage != nil {
                map["ReasonMessage"] = self.reasonMessage!
            }
            if self.resourceId != nil {
                map["ResourceId"] = self.resourceId!
            }
            if self.resourceName != nil {
                map["ResourceName"] = self.resourceName!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.storagePath != nil {
                map["StoragePath"] = self.storagePath!
            }
            if self.tenantId != nil {
                map["TenantId"] = self.tenantId!
            }
            if self.userId != nil {
                map["UserId"] = self.userId!
            }
            if self.username != nil {
                map["Username"] = self.username!
            }
            if self.workspaceId != nil {
                map["WorkspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Accessibility"] as? String {
                self.accessibility = value
            }
            if let value = dict["DisplayName"] as? String {
                self.displayName = value
            }
            if let value = dict["EcsSpec"] as? String {
                self.ecsSpec = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["GmtFinishTime"] as? String {
                self.gmtFinishTime = value
            }
            if let value = dict["GmtModifyTime"] as? String {
                self.gmtModifyTime = value
            }
            if let value = dict["MaxRuntimeMinutes"] as? Int32 {
                self.maxRuntimeMinutes = value
            }
            if let value = dict["RayHistoryServerId"] as? String {
                self.rayHistoryServerId = value
            }
            if let value = dict["RayHistoryServerUrl"] as? String {
                self.rayHistoryServerUrl = value
            }
            if let value = dict["ReasonCode"] as? String {
                self.reasonCode = value
            }
            if let value = dict["ReasonMessage"] as? String {
                self.reasonMessage = value
            }
            if let value = dict["ResourceId"] as? String {
                self.resourceId = value
            }
            if let value = dict["ResourceName"] as? String {
                self.resourceName = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["StoragePath"] as? String {
                self.storagePath = value
            }
            if let value = dict["TenantId"] as? String {
                self.tenantId = value
            }
            if let value = dict["UserId"] as? String {
                self.userId = value
            }
            if let value = dict["Username"] as? String {
                self.username = value
            }
            if let value = dict["WorkspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var rayHistoryServers: [ListRayHistoryServersResponseBody.RayHistoryServers]?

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
        if self.rayHistoryServers != nil {
            var tmp : [Any] = []
            for k in self.rayHistoryServers! {
                tmp.append(k.toMap())
            }
            map["RayHistoryServers"] = tmp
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
        if let value = dict["RayHistoryServers"] as? [Any?] {
            var tmp : [ListRayHistoryServersResponseBody.RayHistoryServers] = []
            for v in value {
                if v != nil {
                    var model = ListRayHistoryServersResponseBody.RayHistoryServers()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rayHistoryServers = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListRayHistoryServersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListRayHistoryServersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListRayHistoryServersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSignalsRequest : Tea.TeaModel {
    public var order: String?

    public var pageNumber: String?

    public var pageSize: String?

    public var sortBy: String?

    public var status: String?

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
        if self.order != nil {
            map["Order"] = self.order!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.token != nil {
            map["Token"] = self.token!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Order"] as? String {
            self.order = value
        }
        if let value = dict["PageNumber"] as? String {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? String {
            self.pageSize = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Token"] as? String {
            self.token = value
        }
    }
}

public class ListSignalsResponseBody : Tea.TeaModel {
    public class Signals : Tea.TeaModel {
        public var gmtCreated: String?

        public var gmtModified: String?

        public var message: String?

        public var podNames: [String]?

        public var reason: String?

        public var roles: [String]?

        public var scope: String?

        public var signal: String?

        public var signalId: String?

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
            if self.gmtCreated != nil {
                map["GmtCreated"] = self.gmtCreated!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.message != nil {
                map["Message"] = self.message!
            }
            if self.podNames != nil {
                map["PodNames"] = self.podNames!
            }
            if self.reason != nil {
                map["Reason"] = self.reason!
            }
            if self.roles != nil {
                map["Roles"] = self.roles!
            }
            if self.scope != nil {
                map["Scope"] = self.scope!
            }
            if self.signal != nil {
                map["Signal"] = self.signal!
            }
            if self.signalId != nil {
                map["SignalId"] = self.signalId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["GmtCreated"] as? String {
                self.gmtCreated = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["Message"] as? String {
                self.message = value
            }
            if let value = dict["PodNames"] as? [String] {
                self.podNames = value
            }
            if let value = dict["Reason"] as? String {
                self.reason = value
            }
            if let value = dict["Roles"] as? [String] {
                self.roles = value
            }
            if let value = dict["Scope"] as? String {
                self.scope = value
            }
            if let value = dict["Signal"] as? String {
                self.signal = value
            }
            if let value = dict["SignalId"] as? String {
                self.signalId = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
        }
    }
    public var jobId: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public var requestId: String?

    public var signals: [ListSignalsResponseBody.Signals]?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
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
        if self.signals != nil {
            var tmp : [Any] = []
            for k in self.signals! {
                tmp.append(k.toMap())
            }
            map["Signals"] = tmp
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Signals"] as? [Any?] {
            var tmp : [ListSignalsResponseBody.Signals] = []
            for v in value {
                if v != nil {
                    var model = ListSignalsResponseBody.Signals()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.signals = tmp
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListSignalsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSignalsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListSignalsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTensorboardsRequest : Tea.TeaModel {
    public var accessibility: String?

    public var displayName: String?

    public var endTime: String?

    public var jobId: String?

    public var order: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var paymentType: String?

    public var quotaId: String?

    public var showOwn: Bool?

    public var sortBy: String?

    public var sourceId: String?

    public var sourceType: String?

    public var startTime: String?

    public var status: String?

    public var tensorboardId: String?

    public var userId: String?

    public var username: String?

    public var verbose: Bool?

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
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.endTime != nil {
            map["EndTime"] = self.endTime!
        }
        if self.jobId != nil {
            map["JobId"] = self.jobId!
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
        if self.paymentType != nil {
            map["PaymentType"] = self.paymentType!
        }
        if self.quotaId != nil {
            map["QuotaId"] = self.quotaId!
        }
        if self.showOwn != nil {
            map["ShowOwn"] = self.showOwn!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        if self.sourceId != nil {
            map["SourceId"] = self.sourceId!
        }
        if self.sourceType != nil {
            map["SourceType"] = self.sourceType!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.tensorboardId != nil {
            map["TensorboardId"] = self.tensorboardId!
        }
        if self.userId != nil {
            map["UserId"] = self.userId!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        if self.verbose != nil {
            map["Verbose"] = self.verbose!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["EndTime"] as? String {
            self.endTime = value
        }
        if let value = dict["JobId"] as? String {
            self.jobId = value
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
        if let value = dict["PaymentType"] as? String {
            self.paymentType = value
        }
        if let value = dict["QuotaId"] as? String {
            self.quotaId = value
        }
        if let value = dict["ShowOwn"] as? Bool {
            self.showOwn = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
        if let value = dict["SourceId"] as? String {
            self.sourceId = value
        }
        if let value = dict["SourceType"] as? String {
            self.sourceType = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["TensorboardId"] as? String {
            self.tensorboardId = value
        }
        if let value = dict["UserId"] as? String {
            self.userId = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
        if let value = dict["Verbose"] as? Bool {
            self.verbose = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListTensorboardsResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var tensorboards: [Tensorboard]?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.tensorboards != nil {
            var tmp : [Any] = []
            for k in self.tensorboards! {
                tmp.append(k.toMap())
            }
            map["Tensorboards"] = tmp
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Tensorboards"] as? [Any?] {
            var tmp : [Tensorboard] = []
            for v in value {
                if v != nil {
                    var model = Tensorboard()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tensorboards = tmp
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListTensorboardsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTensorboardsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListTensorboardsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RestartJobRequest : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.reason != nil {
            map["Reason"] = self.reason!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["Reason"] as? String {
            self.reason = value
        }
    }
}

public class RestartJobResponseBody : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class RestartJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RestartJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RestartJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SetJobTemplateDefaultVersionRequest : Tea.TeaModel {
    public var version: Int32?

    public override init() {
        super.init()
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
            map["Version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Version"] as? Int32 {
            self.version = value
        }
    }
}

public class SetJobTemplateDefaultVersionResponseBody : Tea.TeaModel {
    public var defaultVersion: Int32?

    public var gmtModifyTime: String?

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
        if self.defaultVersion != nil {
            map["DefaultVersion"] = self.defaultVersion!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DefaultVersion"] as? Int32 {
            self.defaultVersion = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SetJobTemplateDefaultVersionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SetJobTemplateDefaultVersionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SetJobTemplateDefaultVersionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartRayHistoryServerRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class StartRayHistoryServerResponseBody : Tea.TeaModel {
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

public class StartRayHistoryServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartRayHistoryServerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartRayHistoryServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartTensorboardRequest : Tea.TeaModel {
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
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class StartTensorboardResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var tensorboardId: String?

    public override init() {
        super.init()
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
        if self.tensorboardId != nil {
            map["TensorboardId"] = self.tensorboardId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TensorboardId"] as? String {
            self.tensorboardId = value
        }
    }
}

public class StartTensorboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartTensorboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartTensorboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StopJobResponseBody : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class StopJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StopJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StopJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StopRayHistoryServerRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class StopRayHistoryServerResponseBody : Tea.TeaModel {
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

public class StopRayHistoryServerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StopRayHistoryServerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StopRayHistoryServerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StopTensorboardRequest : Tea.TeaModel {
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
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class StopTensorboardResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var tensorboardId: String?

    public override init() {
        super.init()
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
        if self.tensorboardId != nil {
            map["TensorboardId"] = self.tensorboardId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TensorboardId"] as? String {
            self.tensorboardId = value
        }
    }
}

public class StopTensorboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StopTensorboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StopTensorboardResponseBody()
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

public class UntagResourcesRequest : Tea.TeaModel {
    public var all: String?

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
        if let value = dict["All"] as? String {
            self.all = value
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

public class UntagResourcesShrinkRequest : Tea.TeaModel {
    public var all: String?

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
        if let value = dict["All"] as? String {
            self.all = value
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

public class UntagResourcesResponseBody : Tea.TeaModel {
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

public class UpdateJobRequest : Tea.TeaModel {
    public var accessibility: String?

    public var description_: String?

    public var hotReplaceSpec: HotReplaceSpec?

    public var jobSpecs: [JobSpec]?

    public var priority: Int32?

    public var userCommand: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.hotReplaceSpec?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.hotReplaceSpec != nil {
            map["HotReplaceSpec"] = self.hotReplaceSpec?.toMap()
        }
        if self.jobSpecs != nil {
            var tmp : [Any] = []
            for k in self.jobSpecs! {
                tmp.append(k.toMap())
            }
            map["JobSpecs"] = tmp
        }
        if self.priority != nil {
            map["Priority"] = self.priority!
        }
        if self.userCommand != nil {
            map["UserCommand"] = self.userCommand!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["HotReplaceSpec"] as? [String: Any?] {
            var model = HotReplaceSpec()
            model.fromMap(value)
            self.hotReplaceSpec = model
        }
        if let value = dict["JobSpecs"] as? [Any?] {
            var tmp : [JobSpec] = []
            for v in value {
                if v != nil {
                    var model = JobSpec()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobSpecs = tmp
        }
        if let value = dict["Priority"] as? Int32 {
            self.priority = value
        }
        if let value = dict["UserCommand"] as? String {
            self.userCommand = value
        }
    }
}

public class UpdateJobResponseBody : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateJobTemplateRequest : Tea.TeaModel {
    public var constraints: [String: Any]?

    public var content: String?

    public var description_: String?

    public var metadata: [String: Any]?

    public var setAsDefault: Bool?

    public var templateName: String?

    public var version: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.constraints != nil {
            map["Constraints"] = self.constraints!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.metadata != nil {
            map["Metadata"] = self.metadata!
        }
        if self.setAsDefault != nil {
            map["SetAsDefault"] = self.setAsDefault!
        }
        if self.templateName != nil {
            map["TemplateName"] = self.templateName!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Constraints"] as? [String: Any] {
            self.constraints = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Metadata"] as? [String: Any] {
            self.metadata = value
        }
        if let value = dict["SetAsDefault"] as? Bool {
            self.setAsDefault = value
        }
        if let value = dict["TemplateName"] as? String {
            self.templateName = value
        }
        if let value = dict["version"] as? Int32 {
            self.version = value
        }
    }
}

public class UpdateJobTemplateResponseBody : Tea.TeaModel {
    public var defaultVersion: Int32?

    public var gmtModifyTime: String?

    public var requestId: String?

    public var version: Int32?

    public var versionCreated: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.defaultVersion != nil {
            map["DefaultVersion"] = self.defaultVersion!
        }
        if self.gmtModifyTime != nil {
            map["GmtModifyTime"] = self.gmtModifyTime!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.version != nil {
            map["Version"] = self.version!
        }
        if self.versionCreated != nil {
            map["VersionCreated"] = self.versionCreated!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DefaultVersion"] as? Int32 {
            self.defaultVersion = value
        }
        if let value = dict["GmtModifyTime"] as? String {
            self.gmtModifyTime = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Version"] as? Int32 {
            self.version = value
        }
        if let value = dict["VersionCreated"] as? Bool {
            self.versionCreated = value
        }
    }
}

public class UpdateJobTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateJobTemplateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateJobTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateTensorboardRequest : Tea.TeaModel {
    public var accessibility: String?

    public var maxRunningTimeMinutes: Int64?

    public var priority: String?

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
        if self.accessibility != nil {
            map["Accessibility"] = self.accessibility!
        }
        if self.maxRunningTimeMinutes != nil {
            map["MaxRunningTimeMinutes"] = self.maxRunningTimeMinutes!
        }
        if self.priority != nil {
            map["Priority"] = self.priority!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accessibility"] as? String {
            self.accessibility = value
        }
        if let value = dict["MaxRunningTimeMinutes"] as? Int64 {
            self.maxRunningTimeMinutes = value
        }
        if let value = dict["Priority"] as? String {
            self.priority = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateTensorboardResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var tensorboardId: String?

    public override init() {
        super.init()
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
        if self.tensorboardId != nil {
            map["TensorboardId"] = self.tensorboardId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TensorboardId"] as? String {
            self.tensorboardId = value
        }
    }
}

public class UpdateTensorboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateTensorboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateTensorboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
