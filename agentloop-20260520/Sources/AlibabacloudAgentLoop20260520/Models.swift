import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AnalysisTask : Tea.TeaModel {
    public var completedAt: Int64?

    public var createdAt: Int64?

    public var errorCode: String?

    public var errorMessage: String?

    public var report: [String: Any]?

    public var selectedCount: Int32?

    public var status: String?

    public var taskId: String?

    public var taskName: String?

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
        if self.completedAt != nil {
            map["completedAt"] = self.completedAt!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.report != nil {
            map["report"] = self.report!
        }
        if self.selectedCount != nil {
            map["selectedCount"] = self.selectedCount!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.taskId != nil {
            map["taskId"] = self.taskId!
        }
        if self.taskName != nil {
            map["taskName"] = self.taskName!
        }
        if self.taskType != nil {
            map["taskType"] = self.taskType!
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
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["report"] as? [String: Any] {
            self.report = value
        }
        if let value = dict["selectedCount"] as? Int32 {
            self.selectedCount = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
        if let value = dict["taskName"] as? String {
            self.taskName = value
        }
        if let value = dict["taskType"] as? String {
            self.taskType = value
        }
    }
}

public class AuditRuleConfig : Tea.TeaModel {
    public var enabled: Bool?

    public var id: String?

    public var name: String?

    public var revision: Int64?

    public var ruleGroup: String?

    public var ruleJson: [String: Any]?

    public var ruleKind: String?

    public override init() {
        super.init()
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
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.revision != nil {
            map["revision"] = self.revision!
        }
        if self.ruleGroup != nil {
            map["ruleGroup"] = self.ruleGroup!
        }
        if self.ruleJson != nil {
            map["ruleJson"] = self.ruleJson!
        }
        if self.ruleKind != nil {
            map["ruleKind"] = self.ruleKind!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["revision"] as? Int64 {
            self.revision = value
        }
        if let value = dict["ruleGroup"] as? String {
            self.ruleGroup = value
        }
        if let value = dict["ruleJson"] as? [String: Any] {
            self.ruleJson = value
        }
        if let value = dict["ruleKind"] as? String {
            self.ruleKind = value
        }
    }
}

public class AuditTaskState : Tea.TeaModel {
    public class RuntimeError : Tea.TeaModel {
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
    public var enabled: Bool?

    public var runtimeError: AuditTaskState.RuntimeError?

    public var runtimeStatus: String?

    public var runtimeStatusCheckedAt: String?

    public var task: [String: Any]?

    public var taskId: String?

    public var version: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.runtimeError?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.runtimeError != nil {
            map["runtimeError"] = self.runtimeError?.toMap()
        }
        if self.runtimeStatus != nil {
            map["runtimeStatus"] = self.runtimeStatus!
        }
        if self.runtimeStatusCheckedAt != nil {
            map["runtimeStatusCheckedAt"] = self.runtimeStatusCheckedAt!
        }
        if self.task != nil {
            map["task"] = self.task!
        }
        if self.taskId != nil {
            map["taskId"] = self.taskId!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["runtimeError"] as? [String: Any?] {
            var model = AuditTaskState.RuntimeError()
            model.fromMap(value)
            self.runtimeError = model
        }
        if let value = dict["runtimeStatus"] as? String {
            self.runtimeStatus = value
        }
        if let value = dict["runtimeStatusCheckedAt"] as? String {
            self.runtimeStatusCheckedAt = value
        }
        if let value = dict["task"] as? [String: Any] {
            self.task = value
        }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
        if let value = dict["version"] as? Int64 {
            self.version = value
        }
    }
}

public class BackfillStrategy : Tea.TeaModel {
    public var enabled: Bool?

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
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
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
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["endTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
    }
}

public class BatchGroup : Tea.TeaModel {
    public var batchId: String?

    public var records: [ExperimentRecord]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.batchId != nil {
            map["batchId"] = self.batchId!
        }
        if self.records != nil {
            var tmp : [Any] = []
            for k in self.records! {
                tmp.append(k.toMap())
            }
            map["records"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["batchId"] as? String {
            self.batchId = value
        }
        if let value = dict["records"] as? [Any?] {
            var tmp : [ExperimentRecord] = []
            for v in value {
                if v != nil {
                    var model = ExperimentRecord()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.records = tmp
        }
    }
}

public class ConnectorProperties : Tea.TeaModel {
    public var channelType: String?

    public var dryRunRequestBody: String?

    public var maxRetries: String?

    public var modelList: String?

    public var network: String?

    public var protocol_: String?

    public var qpsLimit: String?

    public var region: String?

    public var responseBodyPath: String?

    public var securityGroupId: String?

    public var timeoutMs: String?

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
        if self.channelType != nil {
            map["channelType"] = self.channelType!
        }
        if self.dryRunRequestBody != nil {
            map["dryRunRequestBody"] = self.dryRunRequestBody!
        }
        if self.maxRetries != nil {
            map["maxRetries"] = self.maxRetries!
        }
        if self.modelList != nil {
            map["modelList"] = self.modelList!
        }
        if self.network != nil {
            map["network"] = self.network!
        }
        if self.protocol_ != nil {
            map["protocol"] = self.protocol_!
        }
        if self.qpsLimit != nil {
            map["qpsLimit"] = self.qpsLimit!
        }
        if self.region != nil {
            map["region"] = self.region!
        }
        if self.responseBodyPath != nil {
            map["responseBodyPath"] = self.responseBodyPath!
        }
        if self.securityGroupId != nil {
            map["securityGroupId"] = self.securityGroupId!
        }
        if self.timeoutMs != nil {
            map["timeoutMs"] = self.timeoutMs!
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
        if let value = dict["channelType"] as? String {
            self.channelType = value
        }
        if let value = dict["dryRunRequestBody"] as? String {
            self.dryRunRequestBody = value
        }
        if let value = dict["maxRetries"] as? String {
            self.maxRetries = value
        }
        if let value = dict["modelList"] as? String {
            self.modelList = value
        }
        if let value = dict["network"] as? String {
            self.network = value
        }
        if let value = dict["protocol"] as? String {
            self.protocol_ = value
        }
        if let value = dict["qpsLimit"] as? String {
            self.qpsLimit = value
        }
        if let value = dict["region"] as? String {
            self.region = value
        }
        if let value = dict["responseBodyPath"] as? String {
            self.responseBodyPath = value
        }
        if let value = dict["securityGroupId"] as? String {
            self.securityGroupId = value
        }
        if let value = dict["timeoutMs"] as? String {
            self.timeoutMs = value
        }
        if let value = dict["vSwitchId"] as? String {
            self.vSwitchId = value
        }
        if let value = dict["vpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class ContinuousStrategy : Tea.TeaModel {
    public var dataDelayMinutes: Int32?

    public var enabled: Bool?

    public var intervalUnit: String?

    public var intervalValue: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dataDelayMinutes != nil {
            map["dataDelayMinutes"] = self.dataDelayMinutes!
        }
        if self.enabled != nil {
            map["enabled"] = self.enabled!
        }
        if self.intervalUnit != nil {
            map["intervalUnit"] = self.intervalUnit!
        }
        if self.intervalValue != nil {
            map["intervalValue"] = self.intervalValue!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["dataDelayMinutes"] as? Int32 {
            self.dataDelayMinutes = value
        }
        if let value = dict["enabled"] as? Bool {
            self.enabled = value
        }
        if let value = dict["intervalUnit"] as? String {
            self.intervalUnit = value
        }
        if let value = dict["intervalValue"] as? Int32 {
            self.intervalValue = value
        }
    }
}

public class DataFilter : Tea.TeaModel {
    public var maxRecords: Int32?

    public var provided: [String: Any]?

    public var query: String?

    public var samplingRate: Int32?

    public var serviceNames: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.maxRecords != nil {
            map["maxRecords"] = self.maxRecords!
        }
        if self.provided != nil {
            map["provided"] = self.provided!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        if self.samplingRate != nil {
            map["samplingRate"] = self.samplingRate!
        }
        if self.serviceNames != nil {
            map["serviceNames"] = self.serviceNames!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["maxRecords"] as? Int32 {
            self.maxRecords = value
        }
        if let value = dict["provided"] as? [String: Any] {
            self.provided = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
        if let value = dict["samplingRate"] as? Int32 {
            self.samplingRate = value
        }
        if let value = dict["serviceNames"] as? [String] {
            self.serviceNames = value
        }
    }
}

public class Evaluator : Tea.TeaModel {
    public var config: [String: Any]?

    public var evaluatorRef: String?

    public var filters: [String: Any]?

    public var name: String?

    public var resultName: String?

    public var resultType: String?

    public var type: String?

    public var variableExtractorMapping: [String: EvaluatorVariableExtractorMappingValue]?

    public var variableMapping: [String: String]?

    public var variableValueMapping: [String: String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.evaluatorRef != nil {
            map["evaluatorRef"] = self.evaluatorRef!
        }
        if self.filters != nil {
            map["filters"] = self.filters!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.resultName != nil {
            map["resultName"] = self.resultName!
        }
        if self.resultType != nil {
            map["resultType"] = self.resultType!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.variableExtractorMapping != nil {
            var tmp : [String: Any] = [:]
            for (k, v) in self.variableExtractorMapping! {
                tmp[k] = v.toMap()
            }
            map["variableExtractorMapping"] = tmp
        }
        if self.variableMapping != nil {
            map["variableMapping"] = self.variableMapping!
        }
        if self.variableValueMapping != nil {
            map["variableValueMapping"] = self.variableValueMapping!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["evaluatorRef"] as? String {
            self.evaluatorRef = value
        }
        if let value = dict["filters"] as? [String: Any] {
            self.filters = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["resultName"] as? String {
            self.resultName = value
        }
        if let value = dict["resultType"] as? String {
            self.resultType = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["variableExtractorMapping"] as? [String: Any?] {
            var tmp : [String: EvaluatorVariableExtractorMappingValue] = [:]
            for (k, v) in value {
                if v != nil {
                    var model = EvaluatorVariableExtractorMappingValue()
                    model.fromMap(v as? [String: Any?])
                    tmp[k] = model
                }
            }
            self.variableExtractorMapping = tmp
        }
        if let value = dict["variableMapping"] as? [String: String] {
            self.variableMapping = value
        }
        if let value = dict["variableValueMapping"] as? [String: String] {
            self.variableValueMapping = value
        }
    }
}

public class ExperimentConfig : Tea.TeaModel {
    public var endpointConnectorId: String?

    public var label: String?

    public var modelName: String?

    public var modelParameters: ModelParameters?

    public var modelProvider: String?

    public var name: String?

    public var promptTemplate: [PromptTemplateItem]?

    public var requestBodyTemplate: String?

    public var requestHeaderTemplate: String?

    public var requestMethod: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.modelParameters?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.endpointConnectorId != nil {
            map["endpointConnectorId"] = self.endpointConnectorId!
        }
        if self.label != nil {
            map["label"] = self.label!
        }
        if self.modelName != nil {
            map["modelName"] = self.modelName!
        }
        if self.modelParameters != nil {
            map["modelParameters"] = self.modelParameters?.toMap()
        }
        if self.modelProvider != nil {
            map["modelProvider"] = self.modelProvider!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.promptTemplate != nil {
            var tmp : [Any] = []
            for k in self.promptTemplate! {
                tmp.append(k.toMap())
            }
            map["promptTemplate"] = tmp
        }
        if self.requestBodyTemplate != nil {
            map["requestBodyTemplate"] = self.requestBodyTemplate!
        }
        if self.requestHeaderTemplate != nil {
            map["requestHeaderTemplate"] = self.requestHeaderTemplate!
        }
        if self.requestMethod != nil {
            map["requestMethod"] = self.requestMethod!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endpointConnectorId"] as? String {
            self.endpointConnectorId = value
        }
        if let value = dict["label"] as? String {
            self.label = value
        }
        if let value = dict["modelName"] as? String {
            self.modelName = value
        }
        if let value = dict["modelParameters"] as? [String: Any?] {
            var model = ModelParameters()
            model.fromMap(value)
            self.modelParameters = model
        }
        if let value = dict["modelProvider"] as? String {
            self.modelProvider = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["promptTemplate"] as? [Any?] {
            var tmp : [PromptTemplateItem] = []
            for v in value {
                if v != nil {
                    var model = PromptTemplateItem()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.promptTemplate = tmp
        }
        if let value = dict["requestBodyTemplate"] as? String {
            self.requestBodyTemplate = value
        }
        if let value = dict["requestHeaderTemplate"] as? String {
            self.requestHeaderTemplate = value
        }
        if let value = dict["requestMethod"] as? String {
            self.requestMethod = value
        }
    }
}

public class ExperimentPlanData : Tea.TeaModel {
    public var config: [String: Any]?

    public var createdAt: Int64?

    public var datasetId: String?

    public var description_: String?

    public var experimentCount: Int32?

    public var experimentType: String?

    public var pipelineName: String?

    public var planId: String?

    public var planName: String?

    public var querySql: String?

    public var status: String?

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
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.datasetId != nil {
            map["datasetId"] = self.datasetId!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.experimentCount != nil {
            map["experimentCount"] = self.experimentCount!
        }
        if self.experimentType != nil {
            map["experimentType"] = self.experimentType!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.planId != nil {
            map["planId"] = self.planId!
        }
        if self.planName != nil {
            map["planName"] = self.planName!
        }
        if self.querySql != nil {
            map["querySql"] = self.querySql!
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
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["datasetId"] as? String {
            self.datasetId = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["experimentCount"] as? Int32 {
            self.experimentCount = value
        }
        if let value = dict["experimentType"] as? String {
            self.experimentType = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["planId"] as? String {
            self.planId = value
        }
        if let value = dict["planName"] as? String {
            self.planName = value
        }
        if let value = dict["querySql"] as? String {
            self.querySql = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class ExperimentRecord : Tea.TeaModel {
    public var completedAt: Int64?

    public var completedTasks: Int32?

    public var config: [String: Any]?

    public var dataSourceType: String?

    public var datasetId: String?

    public var datasetProject: String?

    public var errorMessage: String?

    public var evaluationTaskId: String?

    public var evaluators: [Evaluator]?

    public var executedAt: Int64?

    public var experimentConfig: [ExperimentConfig]?

    public var experimentPlanId: String?

    public var failedTasks: Int32?

    public var input: [String: Any]?

    public var modelNames: [String]?

    public var planName: String?

    public var progress: Double?

    public var querySql: String?

    public var recordId: String?

    public var recordName: String?

    public var selectedItemIds: [String]?

    public var status: String?

    public var totalTasks: Int32?

    public override init() {
        super.init()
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
        if self.completedTasks != nil {
            map["completedTasks"] = self.completedTasks!
        }
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.dataSourceType != nil {
            map["dataSourceType"] = self.dataSourceType!
        }
        if self.datasetId != nil {
            map["datasetId"] = self.datasetId!
        }
        if self.datasetProject != nil {
            map["datasetProject"] = self.datasetProject!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.evaluationTaskId != nil {
            map["evaluationTaskId"] = self.evaluationTaskId!
        }
        if self.evaluators != nil {
            var tmp : [Any] = []
            for k in self.evaluators! {
                tmp.append(k.toMap())
            }
            map["evaluators"] = tmp
        }
        if self.executedAt != nil {
            map["executedAt"] = self.executedAt!
        }
        if self.experimentConfig != nil {
            var tmp : [Any] = []
            for k in self.experimentConfig! {
                tmp.append(k.toMap())
            }
            map["experimentConfig"] = tmp
        }
        if self.experimentPlanId != nil {
            map["experimentPlanId"] = self.experimentPlanId!
        }
        if self.failedTasks != nil {
            map["failedTasks"] = self.failedTasks!
        }
        if self.input != nil {
            map["input"] = self.input!
        }
        if self.modelNames != nil {
            map["modelNames"] = self.modelNames!
        }
        if self.planName != nil {
            map["planName"] = self.planName!
        }
        if self.progress != nil {
            map["progress"] = self.progress!
        }
        if self.querySql != nil {
            map["querySql"] = self.querySql!
        }
        if self.recordId != nil {
            map["recordId"] = self.recordId!
        }
        if self.recordName != nil {
            map["recordName"] = self.recordName!
        }
        if self.selectedItemIds != nil {
            map["selectedItemIds"] = self.selectedItemIds!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.totalTasks != nil {
            map["totalTasks"] = self.totalTasks!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["completedAt"] as? Int64 {
            self.completedAt = value
        }
        if let value = dict["completedTasks"] as? Int32 {
            self.completedTasks = value
        }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["dataSourceType"] as? String {
            self.dataSourceType = value
        }
        if let value = dict["datasetId"] as? String {
            self.datasetId = value
        }
        if let value = dict["datasetProject"] as? String {
            self.datasetProject = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["evaluationTaskId"] as? String {
            self.evaluationTaskId = value
        }
        if let value = dict["evaluators"] as? [Any?] {
            var tmp : [Evaluator] = []
            for v in value {
                if v != nil {
                    var model = Evaluator()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluators = tmp
        }
        if let value = dict["executedAt"] as? Int64 {
            self.executedAt = value
        }
        if let value = dict["experimentConfig"] as? [Any?] {
            var tmp : [ExperimentConfig] = []
            for v in value {
                if v != nil {
                    var model = ExperimentConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.experimentConfig = tmp
        }
        if let value = dict["experimentPlanId"] as? String {
            self.experimentPlanId = value
        }
        if let value = dict["failedTasks"] as? Int32 {
            self.failedTasks = value
        }
        if let value = dict["input"] as? [String: Any] {
            self.input = value
        }
        if let value = dict["modelNames"] as? [String] {
            self.modelNames = value
        }
        if let value = dict["planName"] as? String {
            self.planName = value
        }
        if let value = dict["progress"] as? Double {
            self.progress = value
        }
        if let value = dict["querySql"] as? String {
            self.querySql = value
        }
        if let value = dict["recordId"] as? String {
            self.recordId = value
        }
        if let value = dict["recordName"] as? String {
            self.recordName = value
        }
        if let value = dict["selectedItemIds"] as? [String] {
            self.selectedItemIds = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["totalTasks"] as? Int32 {
            self.totalTasks = value
        }
    }
}

public class Gym : Tea.TeaModel {
    public class Assets : Tea.TeaModel {
        public var prompts: [GymAsset]?

        public var skills: [GymAsset]?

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
            if self.prompts != nil {
                var tmp : [Any] = []
                for k in self.prompts! {
                    tmp.append(k.toMap())
                }
                map["prompts"] = tmp
            }
            if self.skills != nil {
                var tmp : [Any] = []
                for k in self.skills! {
                    tmp.append(k.toMap())
                }
                map["skills"] = tmp
            }
            if self.truncated != nil {
                map["truncated"] = self.truncated!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["prompts"] as? [Any?] {
                var tmp : [GymAsset] = []
                for v in value {
                    if v != nil {
                        var model = GymAsset()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.prompts = tmp
            }
            if let value = dict["skills"] as? [Any?] {
                var tmp : [GymAsset] = []
                for v in value {
                    if v != nil {
                        var model = GymAsset()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.skills = tmp
            }
            if let value = dict["truncated"] as? Bool {
                self.truncated = value
            }
        }
    }
    public var actions: [GymAction]?

    public var assets: Gym.Assets?

    public var config: [String: Any]?

    public var createTime: String?

    public var description_: String?

    public var desiredState: String?

    public var displayName: String?

    public var gymId: String?

    public var healthCode: String?

    public var lastSeenAt: String?

    public var maxConcurrency: Int64?

    public var occupancy: String?

    public var occupiedBy: String?

    public var runtimeInfo: [String: Any]?

    public var status: String?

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
        try self.assets?.validate()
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
        if self.assets != nil {
            map["assets"] = self.assets?.toMap()
        }
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.desiredState != nil {
            map["desiredState"] = self.desiredState!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.gymId != nil {
            map["gymId"] = self.gymId!
        }
        if self.healthCode != nil {
            map["healthCode"] = self.healthCode!
        }
        if self.lastSeenAt != nil {
            map["lastSeenAt"] = self.lastSeenAt!
        }
        if self.maxConcurrency != nil {
            map["maxConcurrency"] = self.maxConcurrency!
        }
        if self.occupancy != nil {
            map["occupancy"] = self.occupancy!
        }
        if self.occupiedBy != nil {
            map["occupiedBy"] = self.occupiedBy!
        }
        if self.runtimeInfo != nil {
            map["runtimeInfo"] = self.runtimeInfo!
        }
        if self.status != nil {
            map["status"] = self.status!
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
        if let value = dict["actions"] as? [Any?] {
            var tmp : [GymAction] = []
            for v in value {
                if v != nil {
                    var model = GymAction()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.actions = tmp
        }
        if let value = dict["assets"] as? [String: Any?] {
            var model = Gym.Assets()
            model.fromMap(value)
            self.assets = model
        }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["desiredState"] as? String {
            self.desiredState = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["gymId"] as? String {
            self.gymId = value
        }
        if let value = dict["healthCode"] as? String {
            self.healthCode = value
        }
        if let value = dict["lastSeenAt"] as? String {
            self.lastSeenAt = value
        }
        if let value = dict["maxConcurrency"] as? Int64 {
            self.maxConcurrency = value
        }
        if let value = dict["occupancy"] as? String {
            self.occupancy = value
        }
        if let value = dict["occupiedBy"] as? String {
            self.occupiedBy = value
        }
        if let value = dict["runtimeInfo"] as? [String: Any] {
            self.runtimeInfo = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class GymAction : Tea.TeaModel {
    public var action: String?

    public var failureReason: String?

    public var params: [String: Any]?

    public var result: [String: Any]?

    public var status: String?

    public var triggerId: String?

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
        if self.action != nil {
            map["action"] = self.action!
        }
        if self.failureReason != nil {
            map["failureReason"] = self.failureReason!
        }
        if self.params != nil {
            map["params"] = self.params!
        }
        if self.result != nil {
            map["result"] = self.result!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.triggerId != nil {
            map["triggerId"] = self.triggerId!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["failureReason"] as? String {
            self.failureReason = value
        }
        if let value = dict["params"] as? [String: Any] {
            self.params = value
        }
        if let value = dict["result"] as? [String: Any] {
            self.result = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["triggerId"] as? String {
            self.triggerId = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class GymAsset : Tea.TeaModel {
    public var assetId: String?

    public var available: Bool?

    public var byteSize: Int64?

    public var canPreview: Bool?

    public var content: String?

    public var digest: String?

    public var name: String?

    public var reason: String?

    public var relativePath: String?

    public var selectable: Bool?

    public var targetId: String?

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
        if self.assetId != nil {
            map["assetId"] = self.assetId!
        }
        if self.available != nil {
            map["available"] = self.available!
        }
        if self.byteSize != nil {
            map["byteSize"] = self.byteSize!
        }
        if self.canPreview != nil {
            map["canPreview"] = self.canPreview!
        }
        if self.content != nil {
            map["content"] = self.content!
        }
        if self.digest != nil {
            map["digest"] = self.digest!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.reason != nil {
            map["reason"] = self.reason!
        }
        if self.relativePath != nil {
            map["relativePath"] = self.relativePath!
        }
        if self.selectable != nil {
            map["selectable"] = self.selectable!
        }
        if self.targetId != nil {
            map["targetId"] = self.targetId!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["assetId"] as? String {
            self.assetId = value
        }
        if let value = dict["available"] as? Bool {
            self.available = value
        }
        if let value = dict["byteSize"] as? Int64 {
            self.byteSize = value
        }
        if let value = dict["canPreview"] as? Bool {
            self.canPreview = value
        }
        if let value = dict["content"] as? String {
            self.content = value
        }
        if let value = dict["digest"] as? String {
            self.digest = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["reason"] as? String {
            self.reason = value
        }
        if let value = dict["relativePath"] as? String {
            self.relativePath = value
        }
        if let value = dict["selectable"] as? Bool {
            self.selectable = value
        }
        if let value = dict["targetId"] as? String {
            self.targetId = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class IndexJsonKey : Tea.TeaModel {
    public var chn: Bool?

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
        if self.chn != nil {
            map["chn"] = self.chn!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["chn"] as? Bool {
            self.chn = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class IndexKey : Tea.TeaModel {
    public var chn: Bool?

    public var description_: String?

    public var embedding: String?

    public var jsonKeys: [String: IndexJsonKey]?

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
        if self.chn != nil {
            map["chn"] = self.chn!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.embedding != nil {
            map["embedding"] = self.embedding!
        }
        if self.jsonKeys != nil {
            var tmp : [String: Any] = [:]
            for (k, v) in self.jsonKeys! {
                tmp[k] = v.toMap()
            }
            map["jsonKeys"] = tmp
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["chn"] as? Bool {
            self.chn = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["embedding"] as? String {
            self.embedding = value
        }
        if let value = dict["jsonKeys"] as? [String: Any?] {
            var tmp : [String: IndexJsonKey] = [:]
            for (k, v) in value {
                if v != nil {
                    var model = IndexJsonKey()
                    model.fromMap(v as? [String: Any?])
                    tmp[k] = model
                }
            }
            self.jsonKeys = tmp
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class ModelParameters : Tea.TeaModel {
    public class ResponseFormat : Tea.TeaModel {
        public class JsonSchema : Tea.TeaModel {
            public var name: String?

            public var schema: String?

            public var strict: Bool?

            public override init() {
                super.init()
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
                if self.schema != nil {
                    map["schema"] = self.schema!
                }
                if self.strict != nil {
                    map["strict"] = self.strict!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["schema"] as? String {
                    self.schema = value
                }
                if let value = dict["strict"] as? Bool {
                    self.strict = value
                }
            }
        }
        public var jsonSchema: ModelParameters.ResponseFormat.JsonSchema?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.jsonSchema?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.jsonSchema != nil {
                map["jsonSchema"] = self.jsonSchema?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["jsonSchema"] as? [String: Any?] {
                var model = ModelParameters.ResponseFormat.JsonSchema()
                model.fromMap(value)
                self.jsonSchema = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var enableCacheControl: Bool?

    public var enableThinking: Bool?

    public var extraBody: String?

    public var frequencyPenalty: Double?

    public var maxCompletionTokens: Int32?

    public var maxTokens: Int64?

    public var presencePenalty: Double?

    public var reasoningEffort: String?

    public var repetitionPenalty: Double?

    public var responseFormat: ModelParameters.ResponseFormat?

    public var seed: Int32?

    public var stopSequences: [String]?

    public var temperature: Double?

    public var thinkingBudget: Int32?

    public var topK: Int32?

    public var topP: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.responseFormat?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.enableCacheControl != nil {
            map["enableCacheControl"] = self.enableCacheControl!
        }
        if self.enableThinking != nil {
            map["enableThinking"] = self.enableThinking!
        }
        if self.extraBody != nil {
            map["extraBody"] = self.extraBody!
        }
        if self.frequencyPenalty != nil {
            map["frequencyPenalty"] = self.frequencyPenalty!
        }
        if self.maxCompletionTokens != nil {
            map["maxCompletionTokens"] = self.maxCompletionTokens!
        }
        if self.maxTokens != nil {
            map["maxTokens"] = self.maxTokens!
        }
        if self.presencePenalty != nil {
            map["presencePenalty"] = self.presencePenalty!
        }
        if self.reasoningEffort != nil {
            map["reasoningEffort"] = self.reasoningEffort!
        }
        if self.repetitionPenalty != nil {
            map["repetitionPenalty"] = self.repetitionPenalty!
        }
        if self.responseFormat != nil {
            map["responseFormat"] = self.responseFormat?.toMap()
        }
        if self.seed != nil {
            map["seed"] = self.seed!
        }
        if self.stopSequences != nil {
            map["stopSequences"] = self.stopSequences!
        }
        if self.temperature != nil {
            map["temperature"] = self.temperature!
        }
        if self.thinkingBudget != nil {
            map["thinkingBudget"] = self.thinkingBudget!
        }
        if self.topK != nil {
            map["topK"] = self.topK!
        }
        if self.topP != nil {
            map["topP"] = self.topP!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["enableCacheControl"] as? Bool {
            self.enableCacheControl = value
        }
        if let value = dict["enableThinking"] as? Bool {
            self.enableThinking = value
        }
        if let value = dict["extraBody"] as? String {
            self.extraBody = value
        }
        if let value = dict["frequencyPenalty"] as? Double {
            self.frequencyPenalty = value
        }
        if let value = dict["maxCompletionTokens"] as? Int32 {
            self.maxCompletionTokens = value
        }
        if let value = dict["maxTokens"] as? Int64 {
            self.maxTokens = value
        }
        if let value = dict["presencePenalty"] as? Double {
            self.presencePenalty = value
        }
        if let value = dict["reasoningEffort"] as? String {
            self.reasoningEffort = value
        }
        if let value = dict["repetitionPenalty"] as? Double {
            self.repetitionPenalty = value
        }
        if let value = dict["responseFormat"] as? [String: Any?] {
            var model = ModelParameters.ResponseFormat()
            model.fromMap(value)
            self.responseFormat = model
        }
        if let value = dict["seed"] as? Int32 {
            self.seed = value
        }
        if let value = dict["stopSequences"] as? [String] {
            self.stopSequences = value
        }
        if let value = dict["temperature"] as? Double {
            self.temperature = value
        }
        if let value = dict["thinkingBudget"] as? Int32 {
            self.thinkingBudget = value
        }
        if let value = dict["topK"] as? Int32 {
            self.topK = value
        }
        if let value = dict["topP"] as? Double {
            self.topP = value
        }
    }
}

public class OfflineExperimentConfig : Tea.TeaModel {
    public var desc: String?

    public var label: String?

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
        if self.desc != nil {
            map["desc"] = self.desc!
        }
        if self.label != nil {
            map["label"] = self.label!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["desc"] as? String {
            self.desc = value
        }
        if let value = dict["label"] as? String {
            self.label = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
    }
}

public class OptimizationProject : Tea.TeaModel {
    public var agentSpaceName: String?

    public var config: [String: Any]?

    public var createTime: String?

    public var description_: String?

    public var displayName: String?

    public var projectId: String?

    public var projectName: String?

    public var regionId: String?

    public var resources: [OptimizationProjectResource]?

    public var status: String?

    public var summary: [String: Any]?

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
        if self.agentSpaceName != nil {
            map["agentSpaceName"] = self.agentSpaceName!
        }
        if self.config != nil {
            map["config"] = self.config!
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
        if self.projectId != nil {
            map["projectId"] = self.projectId!
        }
        if self.projectName != nil {
            map["projectName"] = self.projectName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.resources != nil {
            var tmp : [Any] = []
            for k in self.resources! {
                tmp.append(k.toMap())
            }
            map["resources"] = tmp
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.summary != nil {
            map["summary"] = self.summary!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpaceName"] as? String {
            self.agentSpaceName = value
        }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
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
        if let value = dict["projectId"] as? String {
            self.projectId = value
        }
        if let value = dict["projectName"] as? String {
            self.projectName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["resources"] as? [Any?] {
            var tmp : [OptimizationProjectResource] = []
            for v in value {
                if v != nil {
                    var model = OptimizationProjectResource()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.resources = tmp
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["summary"] as? [String: Any] {
            self.summary = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class OptimizationProjectResource : Tea.TeaModel {
    public var attributes: [String: Any]?

    public var id: String?

    public var name: String?

    public var purpose: String?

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
        if self.attributes != nil {
            map["attributes"] = self.attributes!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.purpose != nil {
            map["purpose"] = self.purpose!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["attributes"] as? [String: Any] {
            self.attributes = value
        }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["purpose"] as? String {
            self.purpose = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class OptimizationProjectSummary : Tea.TeaModel {
    public var agentSpaceName: String?

    public var createTime: String?

    public var description_: String?

    public var displayName: String?

    public var projectId: String?

    public var projectName: String?

    public var regionId: String?

    public var status: String?

    public var summary: [String: Any]?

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
        if self.agentSpaceName != nil {
            map["agentSpaceName"] = self.agentSpaceName!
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
        if self.projectId != nil {
            map["projectId"] = self.projectId!
        }
        if self.projectName != nil {
            map["projectName"] = self.projectName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.summary != nil {
            map["summary"] = self.summary!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpaceName"] as? String {
            self.agentSpaceName = value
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
        if let value = dict["projectId"] as? String {
            self.projectId = value
        }
        if let value = dict["projectName"] as? String {
            self.projectName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["summary"] as? [String: Any] {
            self.summary = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class PipelineOssSource : Tea.TeaModel {
    public var format: String?

    public var formatOptions: [String: Any]?

    public var region: String?

    public var roleArn: String?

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
        if self.format != nil {
            map["format"] = self.format!
        }
        if self.formatOptions != nil {
            map["formatOptions"] = self.formatOptions!
        }
        if self.region != nil {
            map["region"] = self.region!
        }
        if self.roleArn != nil {
            map["roleArn"] = self.roleArn!
        }
        if self.uri != nil {
            map["uri"] = self.uri!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["format"] as? String {
            self.format = value
        }
        if let value = dict["formatOptions"] as? [String: Any] {
            self.formatOptions = value
        }
        if let value = dict["region"] as? String {
            self.region = value
        }
        if let value = dict["roleArn"] as? String {
            self.roleArn = value
        }
        if let value = dict["uri"] as? String {
            self.uri = value
        }
    }
}

public class PromptTemplateItem : Tea.TeaModel {
    public var content: String?

    public var role: String?

    public override init() {
        super.init()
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
        if self.role != nil {
            map["role"] = self.role!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["content"] as? String {
            self.content = value
        }
        if let value = dict["role"] as? String {
            self.role = value
        }
    }
}

public class RunStrategies : Tea.TeaModel {
    public var backfill: BackfillStrategy?

    public var continuous: ContinuousStrategy?

    public var selectedData: SelectedDataStrategy?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.backfill?.validate()
        try self.continuous?.validate()
        try self.selectedData?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.backfill != nil {
            map["backfill"] = self.backfill?.toMap()
        }
        if self.continuous != nil {
            map["continuous"] = self.continuous?.toMap()
        }
        if self.selectedData != nil {
            map["selectedData"] = self.selectedData?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["backfill"] as? [String: Any?] {
            var model = BackfillStrategy()
            model.fromMap(value)
            self.backfill = model
        }
        if let value = dict["continuous"] as? [String: Any?] {
            var model = ContinuousStrategy()
            model.fromMap(value)
            self.continuous = model
        }
        if let value = dict["selectedData"] as? [String: Any?] {
            var model = SelectedDataStrategy()
            model.fromMap(value)
            self.selectedData = model
        }
    }
}

public class SelectedDataStrategy : Tea.TeaModel {
    public var endTime: Int64?

    public var evalIds: [String]?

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
        if self.evalIds != nil {
            map["evalIds"] = self.evalIds!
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
        if let value = dict["evalIds"] as? [String] {
            self.evalIds = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
    }
}

public class EvaluatorVariableExtractorMappingValue : Tea.TeaModel {
    public var originField: String?

    public var type: String?

    public var expression: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.originField != nil {
            map["originField"] = self.originField!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.expression != nil {
            map["expression"] = self.expression!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["originField"] as? String {
            self.originField = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["expression"] as? String {
            self.expression = value
        }
    }
}

public class MetaSchemaValue : Tea.TeaModel {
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
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class AddAuditConversionSourceRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class AddAuditConversionSourceResponse : Tea.TeaModel {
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

public class AddDatasetDataRequest : Tea.TeaModel {
    public var dataArray: [[String: Any]]?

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
        if self.dataArray != nil {
            map["dataArray"] = self.dataArray!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["dataArray"] as? [[String: Any]] {
            self.dataArray = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class AddDatasetDataResponseBody : Tea.TeaModel {
    public var affectedRows: Int32?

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
        if self.affectedRows != nil {
            map["affectedRows"] = self.affectedRows!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["affectedRows"] as? Int32 {
            self.affectedRows = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class AddDatasetDataResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AddDatasetDataResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AddDatasetDataResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelPipelineRunRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class CancelPipelineRunResponseBody : Tea.TeaModel {
    public var finishTime: String?

    public var requestId: String?

    public var runId: String?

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
        if self.finishTime != nil {
            map["finishTime"] = self.finishTime!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.runId != nil {
            map["runId"] = self.runId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["finishTime"] as? String {
            self.finishTime = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["runId"] as? String {
            self.runId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class CancelPipelineRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelPipelineRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelPipelineRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateAgentSpaceRequest : Tea.TeaModel {
    public var agentSpace: String?

    public var cmsWorkspace: String?

    public var description_: String?

    public var mseNamespaceId: String?

    public var trajectoryEmbeddingEnabled: Bool?

    public var trajectoryStoreEnabled: Bool?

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
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.cmsWorkspace != nil {
            map["cmsWorkspace"] = self.cmsWorkspace!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.mseNamespaceId != nil {
            map["mseNamespaceId"] = self.mseNamespaceId!
        }
        if self.trajectoryEmbeddingEnabled != nil {
            map["trajectoryEmbeddingEnabled"] = self.trajectoryEmbeddingEnabled!
        }
        if self.trajectoryStoreEnabled != nil {
            map["trajectoryStoreEnabled"] = self.trajectoryStoreEnabled!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["cmsWorkspace"] as? String {
            self.cmsWorkspace = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["mseNamespaceId"] as? String {
            self.mseNamespaceId = value
        }
        if let value = dict["trajectoryEmbeddingEnabled"] as? Bool {
            self.trajectoryEmbeddingEnabled = value
        }
        if let value = dict["trajectoryStoreEnabled"] as? Bool {
            self.trajectoryStoreEnabled = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateAgentSpaceResponseBody : Tea.TeaModel {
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

public class CreateAgentSpaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateAgentSpaceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateAgentSpaceResponseBody()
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

    public var name: String?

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
        if self.name != nil {
            map["name"] = self.name!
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
        if let value = dict["name"] as? String {
            self.name = value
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

public class CreateContextStoreRequest : Tea.TeaModel {
    public class Config : Tea.TeaModel {
        public class Audit : Tea.TeaModel {
            public var droppedCandidates: Bool?

            public var queryMode: String?

            public var retentionDays: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.droppedCandidates != nil {
                    map["droppedCandidates"] = self.droppedCandidates!
                }
                if self.queryMode != nil {
                    map["queryMode"] = self.queryMode!
                }
                if self.retentionDays != nil {
                    map["retentionDays"] = self.retentionDays!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["droppedCandidates"] as? Bool {
                    self.droppedCandidates = value
                }
                if let value = dict["queryMode"] as? String {
                    self.queryMode = value
                }
                if let value = dict["retentionDays"] as? Int32 {
                    self.retentionDays = value
                }
            }
        }
        public class ExtractionPolicies : Tea.TeaModel {
            public class Model : Tea.TeaModel {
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
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                }
            }
            public class StoragePolicy : Tea.TeaModel {
                public var allowedActions: [String]?

                public var dedupe: Bool?

                public var humanEditProtection: Bool?

                public var mergeKey: String?

                public var mode: String?

                public var similarityThreshold: Double?

                public var ttlDays: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.allowedActions != nil {
                        map["allowedActions"] = self.allowedActions!
                    }
                    if self.dedupe != nil {
                        map["dedupe"] = self.dedupe!
                    }
                    if self.humanEditProtection != nil {
                        map["humanEditProtection"] = self.humanEditProtection!
                    }
                    if self.mergeKey != nil {
                        map["mergeKey"] = self.mergeKey!
                    }
                    if self.mode != nil {
                        map["mode"] = self.mode!
                    }
                    if self.similarityThreshold != nil {
                        map["similarityThreshold"] = self.similarityThreshold!
                    }
                    if self.ttlDays != nil {
                        map["ttlDays"] = self.ttlDays!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["allowedActions"] as? [String] {
                        self.allowedActions = value
                    }
                    if let value = dict["dedupe"] as? Bool {
                        self.dedupe = value
                    }
                    if let value = dict["humanEditProtection"] as? Bool {
                        self.humanEditProtection = value
                    }
                    if let value = dict["mergeKey"] as? String {
                        self.mergeKey = value
                    }
                    if let value = dict["mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["similarityThreshold"] as? Double {
                        self.similarityThreshold = value
                    }
                    if let value = dict["ttlDays"] as? Int32 {
                        self.ttlDays = value
                    }
                }
            }
            public var categories: [String]?

            public var customInstructions: String?

            public var enabled: Bool?

            public var excludeRules: [String]?

            public var model: CreateContextStoreRequest.Config.ExtractionPolicies.Model?

            public var name: String?

            public var preset: String?

            public var storagePolicy: CreateContextStoreRequest.Config.ExtractionPolicies.StoragePolicy?

            public var strategyId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.model?.validate()
                try self.storagePolicy?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.categories != nil {
                    map["categories"] = self.categories!
                }
                if self.customInstructions != nil {
                    map["customInstructions"] = self.customInstructions!
                }
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.excludeRules != nil {
                    map["excludeRules"] = self.excludeRules!
                }
                if self.model != nil {
                    map["model"] = self.model?.toMap()
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.preset != nil {
                    map["preset"] = self.preset!
                }
                if self.storagePolicy != nil {
                    map["storagePolicy"] = self.storagePolicy?.toMap()
                }
                if self.strategyId != nil {
                    map["strategyId"] = self.strategyId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["categories"] as? [String] {
                    self.categories = value
                }
                if let value = dict["customInstructions"] as? String {
                    self.customInstructions = value
                }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["excludeRules"] as? [String] {
                    self.excludeRules = value
                }
                if let value = dict["model"] as? [String: Any?] {
                    var model = CreateContextStoreRequest.Config.ExtractionPolicies.Model()
                    model.fromMap(value)
                    self.model = model
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["preset"] as? String {
                    self.preset = value
                }
                if let value = dict["storagePolicy"] as? [String: Any?] {
                    var model = CreateContextStoreRequest.Config.ExtractionPolicies.StoragePolicy()
                    model.fromMap(value)
                    self.storagePolicy = model
                }
                if let value = dict["strategyId"] as? String {
                    self.strategyId = value
                }
            }
        }
        public class ExtractionPolicy : Tea.TeaModel {
            public class Model : Tea.TeaModel {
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
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                }
            }
            public var categories: [String]?

            public var customInstructions: String?

            public var excludeRules: [String]?

            public var model: CreateContextStoreRequest.Config.ExtractionPolicy.Model?

            public var preset: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.model?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.categories != nil {
                    map["categories"] = self.categories!
                }
                if self.customInstructions != nil {
                    map["customInstructions"] = self.customInstructions!
                }
                if self.excludeRules != nil {
                    map["excludeRules"] = self.excludeRules!
                }
                if self.model != nil {
                    map["model"] = self.model?.toMap()
                }
                if self.preset != nil {
                    map["preset"] = self.preset!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["categories"] as? [String] {
                    self.categories = value
                }
                if let value = dict["customInstructions"] as? String {
                    self.customInstructions = value
                }
                if let value = dict["excludeRules"] as? [String] {
                    self.excludeRules = value
                }
                if let value = dict["model"] as? [String: Any?] {
                    var model = CreateContextStoreRequest.Config.ExtractionPolicy.Model()
                    model.fromMap(value)
                    self.model = model
                }
                if let value = dict["preset"] as? String {
                    self.preset = value
                }
            }
        }
        public class ScopePolicy : Tea.TeaModel {
            public var requiredAnyOf: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.requiredAnyOf != nil {
                    map["requiredAnyOf"] = self.requiredAnyOf!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["requiredAnyOf"] as? [String] {
                    self.requiredAnyOf = value
                }
            }
        }
        public class Source : Tea.TeaModel {
            public class Dataset : Tea.TeaModel {
                public class CustomFields : Tea.TeaModel {
                    public var description_: String?

                    public var sensitive: Bool?

                    public var sourceField: String?

                    public var target: String?

                    public var usage: String?

                    public override init() {
                        super.init()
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
                        if self.sensitive != nil {
                            map["sensitive"] = self.sensitive!
                        }
                        if self.sourceField != nil {
                            map["sourceField"] = self.sourceField!
                        }
                        if self.target != nil {
                            map["target"] = self.target!
                        }
                        if self.usage != nil {
                            map["usage"] = self.usage!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["description"] as? String {
                            self.description_ = value
                        }
                        if let value = dict["sensitive"] as? Bool {
                            self.sensitive = value
                        }
                        if let value = dict["sourceField"] as? String {
                            self.sourceField = value
                        }
                        if let value = dict["target"] as? String {
                            self.target = value
                        }
                        if let value = dict["usage"] as? String {
                            self.usage = value
                        }
                    }
                }
                public class Filter : Tea.TeaModel {
                    public var where_: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.where_ != nil {
                            map["where"] = self.where_!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["where"] as? String {
                            self.where_ = value
                        }
                    }
                }
                public class VersionPolicy : Tea.TeaModel {
                    public var mode: String?

                    public var startSeq: Int64?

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
                        if self.mode != nil {
                            map["mode"] = self.mode!
                        }
                        if self.startSeq != nil {
                            map["startSeq"] = self.startSeq!
                        }
                        if self.version != nil {
                            map["version"] = self.version!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["mode"] as? String {
                            self.mode = value
                        }
                        if let value = dict["startSeq"] as? Int64 {
                            self.startSeq = value
                        }
                        if let value = dict["version"] as? String {
                            self.version = value
                        }
                    }
                }
                public var customFields: [CreateContextStoreRequest.Config.Source.Dataset.CustomFields]?

                public var datasetName: String?

                public var filter: CreateContextStoreRequest.Config.Source.Dataset.Filter?

                public var pollIntervalSeconds: Int32?

                public var schemaContract: String?

                public var versionPolicy: CreateContextStoreRequest.Config.Source.Dataset.VersionPolicy?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.filter?.validate()
                    try self.versionPolicy?.validate()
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
                    if self.datasetName != nil {
                        map["datasetName"] = self.datasetName!
                    }
                    if self.filter != nil {
                        map["filter"] = self.filter?.toMap()
                    }
                    if self.pollIntervalSeconds != nil {
                        map["pollIntervalSeconds"] = self.pollIntervalSeconds!
                    }
                    if self.schemaContract != nil {
                        map["schemaContract"] = self.schemaContract!
                    }
                    if self.versionPolicy != nil {
                        map["versionPolicy"] = self.versionPolicy?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["customFields"] as? [Any?] {
                        var tmp : [CreateContextStoreRequest.Config.Source.Dataset.CustomFields] = []
                        for v in value {
                            if v != nil {
                                var model = CreateContextStoreRequest.Config.Source.Dataset.CustomFields()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.customFields = tmp
                    }
                    if let value = dict["datasetName"] as? String {
                        self.datasetName = value
                    }
                    if let value = dict["filter"] as? [String: Any?] {
                        var model = CreateContextStoreRequest.Config.Source.Dataset.Filter()
                        model.fromMap(value)
                        self.filter = model
                    }
                    if let value = dict["pollIntervalSeconds"] as? Int32 {
                        self.pollIntervalSeconds = value
                    }
                    if let value = dict["schemaContract"] as? String {
                        self.schemaContract = value
                    }
                    if let value = dict["versionPolicy"] as? [String: Any?] {
                        var model = CreateContextStoreRequest.Config.Source.Dataset.VersionPolicy()
                        model.fromMap(value)
                        self.versionPolicy = model
                    }
                }
            }
            public class Trajectory : Tea.TeaModel {
                public class Filter : Tea.TeaModel {
                    public var agentNames: [String]?

                    public var excludeDegraded: Bool?

                    public var minStepCount: Int32?

                    public var query: String?

                    public var serviceNames: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.agentNames != nil {
                            map["agentNames"] = self.agentNames!
                        }
                        if self.excludeDegraded != nil {
                            map["excludeDegraded"] = self.excludeDegraded!
                        }
                        if self.minStepCount != nil {
                            map["minStepCount"] = self.minStepCount!
                        }
                        if self.query != nil {
                            map["query"] = self.query!
                        }
                        if self.serviceNames != nil {
                            map["serviceNames"] = self.serviceNames!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentNames"] as? [String] {
                            self.agentNames = value
                        }
                        if let value = dict["excludeDegraded"] as? Bool {
                            self.excludeDegraded = value
                        }
                        if let value = dict["minStepCount"] as? Int32 {
                            self.minStepCount = value
                        }
                        if let value = dict["query"] as? String {
                            self.query = value
                        }
                        if let value = dict["serviceNames"] as? [String] {
                            self.serviceNames = value
                        }
                    }
                }
                public class ScopeMapping : Tea.TeaModel {
                    public var agentId: String?

                    public var appId: String?

                    public var runId: String?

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
                        if self.agentId != nil {
                            map["agentId"] = self.agentId!
                        }
                        if self.appId != nil {
                            map["appId"] = self.appId!
                        }
                        if self.runId != nil {
                            map["runId"] = self.runId!
                        }
                        if self.userId != nil {
                            map["userId"] = self.userId!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentId"] as? String {
                            self.agentId = value
                        }
                        if let value = dict["appId"] as? String {
                            self.appId = value
                        }
                        if let value = dict["runId"] as? String {
                            self.runId = value
                        }
                        if let value = dict["userId"] as? String {
                            self.userId = value
                        }
                    }
                }
                public var filter: CreateContextStoreRequest.Config.Source.Trajectory.Filter?

                public var logstore: String?

                public var pollIntervalSeconds: Int32?

                public var scopeMapping: CreateContextStoreRequest.Config.Source.Trajectory.ScopeMapping?

                public var scopeMappingVersion: Int32?

                public var startTime: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.filter?.validate()
                    try self.scopeMapping?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.filter != nil {
                        map["filter"] = self.filter?.toMap()
                    }
                    if self.logstore != nil {
                        map["logstore"] = self.logstore!
                    }
                    if self.pollIntervalSeconds != nil {
                        map["pollIntervalSeconds"] = self.pollIntervalSeconds!
                    }
                    if self.scopeMapping != nil {
                        map["scopeMapping"] = self.scopeMapping?.toMap()
                    }
                    if self.scopeMappingVersion != nil {
                        map["scopeMappingVersion"] = self.scopeMappingVersion!
                    }
                    if self.startTime != nil {
                        map["startTime"] = self.startTime!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["filter"] as? [String: Any?] {
                        var model = CreateContextStoreRequest.Config.Source.Trajectory.Filter()
                        model.fromMap(value)
                        self.filter = model
                    }
                    if let value = dict["logstore"] as? String {
                        self.logstore = value
                    }
                    if let value = dict["pollIntervalSeconds"] as? Int32 {
                        self.pollIntervalSeconds = value
                    }
                    if let value = dict["scopeMapping"] as? [String: Any?] {
                        var model = CreateContextStoreRequest.Config.Source.Trajectory.ScopeMapping()
                        model.fromMap(value)
                        self.scopeMapping = model
                    }
                    if let value = dict["scopeMappingVersion"] as? Int32 {
                        self.scopeMappingVersion = value
                    }
                    if let value = dict["startTime"] as? String {
                        self.startTime = value
                    }
                }
            }
            public class VersionPolicy : Tea.TeaModel {
                public var mode: String?

                public var startSeq: String?

                public override init() {
                    super.init()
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
                    if self.startSeq != nil {
                        map["startSeq"] = self.startSeq!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["startSeq"] as? String {
                        self.startSeq = value
                    }
                }
            }
            public var agentSpace: String?

            public var binding: [String: Any]?

            public var dataset: CreateContextStoreRequest.Config.Source.Dataset?

            public var datasetName: String?

            public var format: String?

            public var maxRecords: Int32?

            public var startTime: String?

            public var trajectory: CreateContextStoreRequest.Config.Source.Trajectory?

            public var type: String?

            public var versionPolicy: CreateContextStoreRequest.Config.Source.VersionPolicy?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.dataset?.validate()
                try self.trajectory?.validate()
                try self.versionPolicy?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentSpace != nil {
                    map["agentSpace"] = self.agentSpace!
                }
                if self.binding != nil {
                    map["binding"] = self.binding!
                }
                if self.dataset != nil {
                    map["dataset"] = self.dataset?.toMap()
                }
                if self.datasetName != nil {
                    map["datasetName"] = self.datasetName!
                }
                if self.format != nil {
                    map["format"] = self.format!
                }
                if self.maxRecords != nil {
                    map["maxRecords"] = self.maxRecords!
                }
                if self.startTime != nil {
                    map["startTime"] = self.startTime!
                }
                if self.trajectory != nil {
                    map["trajectory"] = self.trajectory?.toMap()
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                if self.versionPolicy != nil {
                    map["versionPolicy"] = self.versionPolicy?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["agentSpace"] as? String {
                    self.agentSpace = value
                }
                if let value = dict["binding"] as? [String: Any] {
                    self.binding = value
                }
                if let value = dict["dataset"] as? [String: Any?] {
                    var model = CreateContextStoreRequest.Config.Source.Dataset()
                    model.fromMap(value)
                    self.dataset = model
                }
                if let value = dict["datasetName"] as? String {
                    self.datasetName = value
                }
                if let value = dict["format"] as? String {
                    self.format = value
                }
                if let value = dict["maxRecords"] as? Int32 {
                    self.maxRecords = value
                }
                if let value = dict["startTime"] as? String {
                    self.startTime = value
                }
                if let value = dict["trajectory"] as? [String: Any?] {
                    var model = CreateContextStoreRequest.Config.Source.Trajectory()
                    model.fromMap(value)
                    self.trajectory = model
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
                if let value = dict["versionPolicy"] as? [String: Any?] {
                    var model = CreateContextStoreRequest.Config.Source.VersionPolicy()
                    model.fromMap(value)
                    self.versionPolicy = model
                }
            }
        }
        public class StoragePolicy : Tea.TeaModel {
            public var allowedActions: [String]?

            public var dedupe: Bool?

            public var humanEditProtection: Bool?

            public var mergeKey: String?

            public var mode: String?

            public var similarityThreshold: Double?

            public var ttlDays: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allowedActions != nil {
                    map["allowedActions"] = self.allowedActions!
                }
                if self.dedupe != nil {
                    map["dedupe"] = self.dedupe!
                }
                if self.humanEditProtection != nil {
                    map["humanEditProtection"] = self.humanEditProtection!
                }
                if self.mergeKey != nil {
                    map["mergeKey"] = self.mergeKey!
                }
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.similarityThreshold != nil {
                    map["similarityThreshold"] = self.similarityThreshold!
                }
                if self.ttlDays != nil {
                    map["ttlDays"] = self.ttlDays!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["allowedActions"] as? [String] {
                    self.allowedActions = value
                }
                if let value = dict["dedupe"] as? Bool {
                    self.dedupe = value
                }
                if let value = dict["humanEditProtection"] as? Bool {
                    self.humanEditProtection = value
                }
                if let value = dict["mergeKey"] as? String {
                    self.mergeKey = value
                }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["similarityThreshold"] as? Double {
                    self.similarityThreshold = value
                }
                if let value = dict["ttlDays"] as? Int32 {
                    self.ttlDays = value
                }
            }
        }
        public var audit: CreateContextStoreRequest.Config.Audit?

        public var extractionPolicies: [CreateContextStoreRequest.Config.ExtractionPolicies]?

        public var extractionPolicy: CreateContextStoreRequest.Config.ExtractionPolicy?

        public var metadataField: [String: String]?

        public var miningInterval: String?

        public var scopePolicy: CreateContextStoreRequest.Config.ScopePolicy?

        public var serviceNames: [String]?

        public var source: CreateContextStoreRequest.Config.Source?

        public var storagePolicy: CreateContextStoreRequest.Config.StoragePolicy?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.audit?.validate()
            try self.extractionPolicy?.validate()
            try self.scopePolicy?.validate()
            try self.source?.validate()
            try self.storagePolicy?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.audit != nil {
                map["audit"] = self.audit?.toMap()
            }
            if self.extractionPolicies != nil {
                var tmp : [Any] = []
                for k in self.extractionPolicies! {
                    tmp.append(k.toMap())
                }
                map["extractionPolicies"] = tmp
            }
            if self.extractionPolicy != nil {
                map["extractionPolicy"] = self.extractionPolicy?.toMap()
            }
            if self.metadataField != nil {
                map["metadataField"] = self.metadataField!
            }
            if self.miningInterval != nil {
                map["miningInterval"] = self.miningInterval!
            }
            if self.scopePolicy != nil {
                map["scopePolicy"] = self.scopePolicy?.toMap()
            }
            if self.serviceNames != nil {
                map["serviceNames"] = self.serviceNames!
            }
            if self.source != nil {
                map["source"] = self.source?.toMap()
            }
            if self.storagePolicy != nil {
                map["storagePolicy"] = self.storagePolicy?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["audit"] as? [String: Any?] {
                var model = CreateContextStoreRequest.Config.Audit()
                model.fromMap(value)
                self.audit = model
            }
            if let value = dict["extractionPolicies"] as? [Any?] {
                var tmp : [CreateContextStoreRequest.Config.ExtractionPolicies] = []
                for v in value {
                    if v != nil {
                        var model = CreateContextStoreRequest.Config.ExtractionPolicies()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.extractionPolicies = tmp
            }
            if let value = dict["extractionPolicy"] as? [String: Any?] {
                var model = CreateContextStoreRequest.Config.ExtractionPolicy()
                model.fromMap(value)
                self.extractionPolicy = model
            }
            if let value = dict["metadataField"] as? [String: String] {
                self.metadataField = value
            }
            if let value = dict["miningInterval"] as? String {
                self.miningInterval = value
            }
            if let value = dict["scopePolicy"] as? [String: Any?] {
                var model = CreateContextStoreRequest.Config.ScopePolicy()
                model.fromMap(value)
                self.scopePolicy = model
            }
            if let value = dict["serviceNames"] as? [String] {
                self.serviceNames = value
            }
            if let value = dict["source"] as? [String: Any?] {
                var model = CreateContextStoreRequest.Config.Source()
                model.fromMap(value)
                self.source = model
            }
            if let value = dict["storagePolicy"] as? [String: Any?] {
                var model = CreateContextStoreRequest.Config.StoragePolicy()
                model.fromMap(value)
                self.storagePolicy = model
            }
        }
    }
    public var config: CreateContextStoreRequest.Config?

    public var contextStoreName: String?

    public var contextType: String?

    public var description_: String?

    public var clientToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.config?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.config != nil {
            map["config"] = self.config?.toMap()
        }
        if self.contextStoreName != nil {
            map["contextStoreName"] = self.contextStoreName!
        }
        if self.contextType != nil {
            map["contextType"] = self.contextType!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any?] {
            var model = CreateContextStoreRequest.Config()
            model.fromMap(value)
            self.config = model
        }
        if let value = dict["contextStoreName"] as? String {
            self.contextStoreName = value
        }
        if let value = dict["contextType"] as? String {
            self.contextType = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateContextStoreResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var strategyVersion: Int32?

    public override init() {
        super.init()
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
        if self.strategyVersion != nil {
            map["strategyVersion"] = self.strategyVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["strategyVersion"] as? Int32 {
            self.strategyVersion = value
        }
    }
}

public class CreateContextStoreResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateContextStoreResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateContextStoreResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateContextStoreAPIKeyRequest : Tea.TeaModel {
    public var name: String?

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
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateContextStoreAPIKeyResponseBody : Tea.TeaModel {
    public var apiKey: String?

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
        if self.apiKey != nil {
            map["apiKey"] = self.apiKey!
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
        if let value = dict["apiKey"] as? String {
            self.apiKey = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateContextStoreAPIKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateContextStoreAPIKeyResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateContextStoreAPIKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDatasetRequest : Tea.TeaModel {
    public var datasetName: String?

    public var description_: String?

    public var schema: [String: IndexKey]?

    public var ttlDays: Int32?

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
        if self.datasetName != nil {
            map["datasetName"] = self.datasetName!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.schema != nil {
            var tmp : [String: Any] = [:]
            for (k, v) in self.schema! {
                tmp[k] = v.toMap()
            }
            map["schema"] = tmp
        }
        if self.ttlDays != nil {
            map["ttlDays"] = self.ttlDays!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["datasetName"] as? String {
            self.datasetName = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["schema"] as? [String: Any?] {
            var tmp : [String: IndexKey] = [:]
            for (k, v) in value {
                if v != nil {
                    var model = IndexKey()
                    model.fromMap(v as? [String: Any?])
                    tmp[k] = model
                }
            }
            self.schema = tmp
        }
        if let value = dict["ttlDays"] as? Int32 {
            self.ttlDays = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateDatasetResponseBody : Tea.TeaModel {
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

public class CreateDatasetResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDatasetResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateDatasetResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDatasetVersionRequest : Tea.TeaModel {
    public var description_: String?

    public var version: String?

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
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateDatasetVersionResponseBody : Tea.TeaModel {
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

public class CreateDatasetVersionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDatasetVersionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateDatasetVersionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateEvaluationTaskRequest : Tea.TeaModel {
    public var channel: String?

    public var config: [String: String]?

    public var dataFilter: String?

    public var dataType: String?

    public var description_: String?

    public var evaluators: [Evaluator]?

    public var runStrategies: RunStrategies?

    public var tags: [String: String]?

    public var taskMode: String?

    public var taskName: String?

    public var clientToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.runStrategies?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.channel != nil {
            map["channel"] = self.channel!
        }
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.dataFilter != nil {
            map["dataFilter"] = self.dataFilter!
        }
        if self.dataType != nil {
            map["dataType"] = self.dataType!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.evaluators != nil {
            var tmp : [Any] = []
            for k in self.evaluators! {
                tmp.append(k.toMap())
            }
            map["evaluators"] = tmp
        }
        if self.runStrategies != nil {
            map["runStrategies"] = self.runStrategies?.toMap()
        }
        if self.tags != nil {
            map["tags"] = self.tags!
        }
        if self.taskMode != nil {
            map["taskMode"] = self.taskMode!
        }
        if self.taskName != nil {
            map["taskName"] = self.taskName!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["config"] as? [String: String] {
            self.config = value
        }
        if let value = dict["dataFilter"] as? String {
            self.dataFilter = value
        }
        if let value = dict["dataType"] as? String {
            self.dataType = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["evaluators"] as? [Any?] {
            var tmp : [Evaluator] = []
            for v in value {
                if v != nil {
                    var model = Evaluator()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluators = tmp
        }
        if let value = dict["runStrategies"] as? [String: Any?] {
            var model = RunStrategies()
            model.fromMap(value)
            self.runStrategies = model
        }
        if let value = dict["tags"] as? [String: String] {
            self.tags = value
        }
        if let value = dict["taskMode"] as? String {
            self.taskMode = value
        }
        if let value = dict["taskName"] as? String {
            self.taskName = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateEvaluationTaskResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var status: String?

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
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.taskId != nil {
            map["taskId"] = self.taskId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
    }
}

public class CreateEvaluationTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateEvaluationTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateEvaluationTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateEvaluatorRequest : Tea.TeaModel {
    public class Skills : Tea.TeaModel {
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

        public var files: [CreateEvaluatorRequest.Skills.Files]?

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
                var tmp : [CreateEvaluatorRequest.Skills.Files] = []
                for v in value {
                    if v != nil {
                        var model = CreateEvaluatorRequest.Skills.Files()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.files = tmp
            }
            if let value = dict["skillName"] as? String {
                self.skillName = value
            }
        }
    }
    public var annotations: [String]?

    public var config: [String: Any]?

    public var description_: String?

    public var displayName: String?

    public var metricName: String?

    public var name: String?

    public var properties: [String: Any]?

    public var skills: [CreateEvaluatorRequest.Skills]?

    public var status: String?

    public var type: String?

    public var version: String?

    public var versionDescription: String?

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
        if self.annotations != nil {
            map["annotations"] = self.annotations!
        }
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.metricName != nil {
            map["metricName"] = self.metricName!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        if self.properties != nil {
            map["properties"] = self.properties!
        }
        if self.skills != nil {
            var tmp : [Any] = []
            for k in self.skills! {
                tmp.append(k.toMap())
            }
            map["skills"] = tmp
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        if self.versionDescription != nil {
            map["versionDescription"] = self.versionDescription!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["annotations"] as? [String] {
            self.annotations = value
        }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["metricName"] as? String {
            self.metricName = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
        if let value = dict["properties"] as? [String: Any] {
            self.properties = value
        }
        if let value = dict["skills"] as? [Any?] {
            var tmp : [CreateEvaluatorRequest.Skills] = []
            for v in value {
                if v != nil {
                    var model = CreateEvaluatorRequest.Skills()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.skills = tmp
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
        if let value = dict["versionDescription"] as? String {
            self.versionDescription = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateEvaluatorResponseBody : Tea.TeaModel {
    public var name: String?

    public var requestId: String?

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
        if self.requestId != nil {
            map["requestId"] = self.requestId!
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
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class CreateEvaluatorResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateEvaluatorResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateEvaluatorResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateEvaluatorSkillRequest : Tea.TeaModel {
    public class Files : Tea.TeaModel {
        public var content: String?

        public var name: String?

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
            if self.content != nil {
                map["content"] = self.content!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.remark != nil {
                map["remark"] = self.remark!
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
            if let value = dict["remark"] as? String {
                self.remark = value
            }
        }
    }
    public var agentSpace: String?

    public var description_: String?

    public var displayName: String?

    public var enable: Bool?

    public var evaluatorVersion: String?

    public var files: [CreateEvaluatorSkillRequest.Files]?

    public var skillName: String?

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
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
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
        if self.evaluatorVersion != nil {
            map["evaluatorVersion"] = self.evaluatorVersion!
        }
        if self.files != nil {
            var tmp : [Any] = []
            for k in self.files! {
                tmp.append(k.toMap())
            }
            map["files"] = tmp
        }
        if self.skillName != nil {
            map["skillName"] = self.skillName!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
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
        if let value = dict["evaluatorVersion"] as? String {
            self.evaluatorVersion = value
        }
        if let value = dict["files"] as? [Any?] {
            var tmp : [CreateEvaluatorSkillRequest.Files] = []
            for v in value {
                if v != nil {
                    var model = CreateEvaluatorSkillRequest.Files()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.files = tmp
        }
        if let value = dict["skillName"] as? String {
            self.skillName = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateEvaluatorSkillResponseBody : Tea.TeaModel {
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

public class CreateEvaluatorSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateEvaluatorSkillResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateEvaluatorSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateExperimentPlanRequest : Tea.TeaModel {
    public var config: [String: Any]?

    public var datasetId: String?

    public var description_: String?

    public var evaluators: [Evaluator]?

    public var experimentType: String?

    public var experiments: [ExperimentConfig]?

    public var input: [String: Any]?

    public var pipelineName: String?

    public var planName: String?

    public var querySql: String?

    public var selectedItemIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.datasetId != nil {
            map["datasetId"] = self.datasetId!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.evaluators != nil {
            var tmp : [Any] = []
            for k in self.evaluators! {
                tmp.append(k.toMap())
            }
            map["evaluators"] = tmp
        }
        if self.experimentType != nil {
            map["experimentType"] = self.experimentType!
        }
        if self.experiments != nil {
            var tmp : [Any] = []
            for k in self.experiments! {
                tmp.append(k.toMap())
            }
            map["experiments"] = tmp
        }
        if self.input != nil {
            map["input"] = self.input!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.planName != nil {
            map["planName"] = self.planName!
        }
        if self.querySql != nil {
            map["querySql"] = self.querySql!
        }
        if self.selectedItemIds != nil {
            map["selectedItemIds"] = self.selectedItemIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["datasetId"] as? String {
            self.datasetId = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["evaluators"] as? [Any?] {
            var tmp : [Evaluator] = []
            for v in value {
                if v != nil {
                    var model = Evaluator()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluators = tmp
        }
        if let value = dict["experimentType"] as? String {
            self.experimentType = value
        }
        if let value = dict["experiments"] as? [Any?] {
            var tmp : [ExperimentConfig] = []
            for v in value {
                if v != nil {
                    var model = ExperimentConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.experiments = tmp
        }
        if let value = dict["input"] as? [String: Any] {
            self.input = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["planName"] as? String {
            self.planName = value
        }
        if let value = dict["querySql"] as? String {
            self.querySql = value
        }
        if let value = dict["selectedItemIds"] as? [String] {
            self.selectedItemIds = value
        }
    }
}

public class CreateExperimentPlanResponseBody : Tea.TeaModel {
    public var message: String?

    public var planId: String?

    public var requestId: String?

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
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.planId != nil {
            map["planId"] = self.planId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["planId"] as? String {
            self.planId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class CreateExperimentPlanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateExperimentPlanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateExperimentPlanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateExperimentRunRequest : Tea.TeaModel {
    public var completedAt: Int64?

    public var completedTasks: Int32?

    public var executedAt: Int64?

    public var experimentPlanId: String?

    public var failedTasks: Int32?

    public var offlineExperiments: [OfflineExperimentConfig]?

    public var recordName: String?

    public var status: String?

    public var totalTasks: Int32?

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
        if self.completedAt != nil {
            map["completedAt"] = self.completedAt!
        }
        if self.completedTasks != nil {
            map["completedTasks"] = self.completedTasks!
        }
        if self.executedAt != nil {
            map["executedAt"] = self.executedAt!
        }
        if self.experimentPlanId != nil {
            map["experimentPlanId"] = self.experimentPlanId!
        }
        if self.failedTasks != nil {
            map["failedTasks"] = self.failedTasks!
        }
        if self.offlineExperiments != nil {
            var tmp : [Any] = []
            for k in self.offlineExperiments! {
                tmp.append(k.toMap())
            }
            map["offlineExperiments"] = tmp
        }
        if self.recordName != nil {
            map["recordName"] = self.recordName!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.totalTasks != nil {
            map["totalTasks"] = self.totalTasks!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["completedAt"] as? Int64 {
            self.completedAt = value
        }
        if let value = dict["completedTasks"] as? Int32 {
            self.completedTasks = value
        }
        if let value = dict["executedAt"] as? Int64 {
            self.executedAt = value
        }
        if let value = dict["experimentPlanId"] as? String {
            self.experimentPlanId = value
        }
        if let value = dict["failedTasks"] as? Int32 {
            self.failedTasks = value
        }
        if let value = dict["offlineExperiments"] as? [Any?] {
            var tmp : [OfflineExperimentConfig] = []
            for v in value {
                if v != nil {
                    var model = OfflineExperimentConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.offlineExperiments = tmp
        }
        if let value = dict["recordName"] as? String {
            self.recordName = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["totalTasks"] as? Int32 {
            self.totalTasks = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateExperimentRunResponseBody : Tea.TeaModel {
    public var message: String?

    public var recordId: String?

    public var requestId: String?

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
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.recordId != nil {
            map["recordId"] = self.recordId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["recordId"] as? String {
            self.recordId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class CreateExperimentRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateExperimentRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateExperimentRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateGymRequest : Tea.TeaModel {
    public var config: [String: Any]?

    public var description_: String?

    public var displayName: String?

    public var gymId: String?

    public var type: String?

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
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.gymId != nil {
            map["gymId"] = self.gymId!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["gymId"] as? String {
            self.gymId = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateGymResponseBody : Tea.TeaModel {
    public var gym: Gym?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.gym?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gym != nil {
            map["gym"] = self.gym?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["gym"] as? [String: Any?] {
            var model = Gym()
            model.fromMap(value)
            self.gym = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateGymResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateGymResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateGymResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateLoopieAgentRequest : Tea.TeaModel {
    public var description_: String?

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
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.name != nil {
            map["name"] = self.name!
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
    }
}

public class CreateLoopieAgentResponseBody : Tea.TeaModel {
    public var createdAt: String?

    public var description_: String?

    public var name: String?

    public var requestId: String?

    public var updatedAt: String?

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
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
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
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? String {
            self.createdAt = value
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
        if let value = dict["updatedAt"] as? String {
            self.updatedAt = value
        }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
    }
}

public class CreateLoopieAgentResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateLoopieAgentResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateLoopieAgentResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateLoopieArtifactUploadTokenRequest : Tea.TeaModel {
    public var artifactPath: String?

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
        if self.artifactPath != nil {
            map["artifactPath"] = self.artifactPath!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["artifactPath"] as? String {
            self.artifactPath = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
    }
}

public class CreateLoopieArtifactUploadTokenResponseBody : Tea.TeaModel {
    public var accessId: String?

    public var artifactPath: String?

    public var dir: String?

    public var expire: Int64?

    public var host: String?

    public var maxSize: Int64?

    public var policy: String?

    public var requestId: String?

    public var securityToken: String?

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
        if self.securityToken != nil {
            map["securityToken"] = self.securityToken!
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
        if let value = dict["securityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["signature"] as? String {
            self.signature = value
        }
        if let value = dict["successActionStatus"] as? String {
            self.successActionStatus = value
        }
    }
}

public class CreateLoopieArtifactUploadTokenResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateLoopieArtifactUploadTokenResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateLoopieArtifactUploadTokenResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateLoopieThreadRequest : Tea.TeaModel {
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
    public var agentspace: String?

    public var attributes: [String: String]?

    public var title: String?

    public var variables: CreateLoopieThreadRequest.Variables?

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
        if self.agentspace != nil {
            map["agentspace"] = self.agentspace!
        }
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
        if let value = dict["agentspace"] as? String {
            self.agentspace = value
        }
        if let value = dict["attributes"] as? [String: String] {
            self.attributes = value
        }
        if let value = dict["title"] as? String {
            self.title = value
        }
        if let value = dict["variables"] as? [String: Any?] {
            var model = CreateLoopieThreadRequest.Variables()
            model.fromMap(value)
            self.variables = model
        }
    }
}

public class CreateLoopieThreadResponseBody : Tea.TeaModel {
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

public class CreateLoopieThreadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateLoopieThreadResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateLoopieThreadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateMultiModalTaskRequest : Tea.TeaModel {
    public var agentSpace: String?

    public var args: [String: Any]?

    public var arn: String?

    public var evaluatorRef: String?

    public var ossRegion: String?

    public var prompt: String?

    public var taskName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.args != nil {
            map["args"] = self.args!
        }
        if self.arn != nil {
            map["arn"] = self.arn!
        }
        if self.evaluatorRef != nil {
            map["evaluatorRef"] = self.evaluatorRef!
        }
        if self.ossRegion != nil {
            map["ossRegion"] = self.ossRegion!
        }
        if self.prompt != nil {
            map["prompt"] = self.prompt!
        }
        if self.taskName != nil {
            map["taskName"] = self.taskName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["args"] as? [String: Any] {
            self.args = value
        }
        if let value = dict["arn"] as? String {
            self.arn = value
        }
        if let value = dict["evaluatorRef"] as? String {
            self.evaluatorRef = value
        }
        if let value = dict["ossRegion"] as? String {
            self.ossRegion = value
        }
        if let value = dict["prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["taskName"] as? String {
            self.taskName = value
        }
    }
}

public class CreateMultiModalTaskResponseBody : Tea.TeaModel {
    public var msg: String?

    public var score: Double?

    public var taskId: String?

    public var taskName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.msg != nil {
            map["msg"] = self.msg!
        }
        if self.score != nil {
            map["score"] = self.score!
        }
        if self.taskId != nil {
            map["taskId"] = self.taskId!
        }
        if self.taskName != nil {
            map["taskName"] = self.taskName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["score"] as? Double {
            self.score = value
        }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
        if let value = dict["taskName"] as? String {
            self.taskName = value
        }
    }
}

public class CreateMultiModalTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateMultiModalTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateMultiModalTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateOptimizationProjectRequest : Tea.TeaModel {
    public var config: [String: Any]?

    public var description_: String?

    public var displayName: String?

    public var projectName: String?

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
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.projectName != nil {
            map["projectName"] = self.projectName!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["projectName"] as? String {
            self.projectName = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateOptimizationProjectResponseBody : Tea.TeaModel {
    public var project: OptimizationProject?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.project?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.project != nil {
            map["project"] = self.project?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["project"] as? [String: Any?] {
            var model = OptimizationProject()
            model.fromMap(value)
            self.project = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateOptimizationProjectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateOptimizationProjectResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateOptimizationProjectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateOptimizeRunRequest : Tea.TeaModel {
    public var input: Any?

    public var preview: Bool?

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
        if self.input != nil {
            map["input"] = self.input!
        }
        if self.preview != nil {
            map["preview"] = self.preview!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["input"] as? Any {
            self.input = value
        }
        if let value = dict["preview"] as? Bool {
            self.preview = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateOptimizeRunResponseBody : Tea.TeaModel {
    public var optimizeRun: [String: Any]?

    public var optimizeRunId: String?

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
        if self.optimizeRun != nil {
            map["optimizeRun"] = self.optimizeRun!
        }
        if self.optimizeRunId != nil {
            map["optimizeRunId"] = self.optimizeRunId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["optimizeRun"] as? [String: Any] {
            self.optimizeRun = value
        }
        if let value = dict["optimizeRunId"] as? String {
            self.optimizeRunId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateOptimizeRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateOptimizeRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateOptimizeRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateOptimizeTaskRequest : Tea.TeaModel {
    public var config: [String: Any]?

    public var optimizeTaskName: String?

    public var status: String?

    public var type: String?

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
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.optimizeTaskName != nil {
            map["optimizeTaskName"] = self.optimizeTaskName!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["optimizeTaskName"] as? String {
            self.optimizeTaskName = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreateOptimizeTaskResponseBody : Tea.TeaModel {
    public var optimizeTaskName: String?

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
        if self.optimizeTaskName != nil {
            map["optimizeTaskName"] = self.optimizeTaskName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["optimizeTaskName"] as? String {
            self.optimizeTaskName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateOptimizeTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateOptimizeTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateOptimizeTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreatePipelineRequest : Tea.TeaModel {
    public class ExecutePolicy : Tea.TeaModel {
        public class Continuous : Tea.TeaModel {
            public var fromTime: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
            }
        }
        public class RunOnce : Tea.TeaModel {
            public var fromTime: Int64?

            public var toTime: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                if self.toTime != nil {
                    map["toTime"] = self.toTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
                if let value = dict["toTime"] as? Int64 {
                    self.toTime = value
                }
            }
        }
        public class Scheduled : Tea.TeaModel {
            public var dataWindow: String?

            public var fromTime: Int64?

            public var interval: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.dataWindow != nil {
                    map["dataWindow"] = self.dataWindow!
                }
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                if self.interval != nil {
                    map["interval"] = self.interval!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dataWindow"] as? String {
                    self.dataWindow = value
                }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
                if let value = dict["interval"] as? String {
                    self.interval = value
                }
            }
        }
        public var continuous: CreatePipelineRequest.ExecutePolicy.Continuous?

        public var mode: String?

        public var runOnce: CreatePipelineRequest.ExecutePolicy.RunOnce?

        public var scheduled: CreatePipelineRequest.ExecutePolicy.Scheduled?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.continuous?.validate()
            try self.runOnce?.validate()
            try self.scheduled?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.continuous != nil {
                map["continuous"] = self.continuous?.toMap()
            }
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.runOnce != nil {
                map["runOnce"] = self.runOnce?.toMap()
            }
            if self.scheduled != nil {
                map["scheduled"] = self.scheduled?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["continuous"] as? [String: Any?] {
                var model = CreatePipelineRequest.ExecutePolicy.Continuous()
                model.fromMap(value)
                self.continuous = model
            }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["runOnce"] as? [String: Any?] {
                var model = CreatePipelineRequest.ExecutePolicy.RunOnce()
                model.fromMap(value)
                self.runOnce = model
            }
            if let value = dict["scheduled"] as? [String: Any?] {
                var model = CreatePipelineRequest.ExecutePolicy.Scheduled()
                model.fromMap(value)
                self.scheduled = model
            }
        }
    }
    public class Pipeline : Tea.TeaModel {
        public class Nodes : Tea.TeaModel {
            public var id: String?

            public var parameters: [String: Any]?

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
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.parameters != nil {
                    map["parameters"] = self.parameters!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["parameters"] as? [String: Any] {
                    self.parameters = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var nodes: [CreatePipelineRequest.Pipeline.Nodes]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.nodes != nil {
                var tmp : [Any] = []
                for k in self.nodes! {
                    tmp.append(k.toMap())
                }
                map["nodes"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["nodes"] as? [Any?] {
                var tmp : [CreatePipelineRequest.Pipeline.Nodes] = []
                for v in value {
                    if v != nil {
                        var model = CreatePipelineRequest.Pipeline.Nodes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.nodes = tmp
            }
        }
    }
    public class Sink : Tea.TeaModel {
        public class Condition : Tea.TeaModel {
            public class DefaultSink : Tea.TeaModel {
                public class Dataset : Tea.TeaModel {
                    public var agentSpace: String?

                    public var dataset: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.agentSpace != nil {
                            map["agentSpace"] = self.agentSpace!
                        }
                        if self.dataset != nil {
                            map["dataset"] = self.dataset!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentSpace"] as? String {
                            self.agentSpace = value
                        }
                        if let value = dict["dataset"] as? String {
                            self.dataset = value
                        }
                    }
                }
                public var dataset: CreatePipelineRequest.Sink.Condition.DefaultSink.Dataset?

                public var type: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.dataset?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.dataset != nil {
                        map["dataset"] = self.dataset?.toMap()
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["dataset"] as? [String: Any?] {
                        var model = CreatePipelineRequest.Sink.Condition.DefaultSink.Dataset()
                        model.fromMap(value)
                        self.dataset = model
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public class Routes : Tea.TeaModel {
                public class Sink : Tea.TeaModel {
                    public class Dataset : Tea.TeaModel {
                        public var agentSpace: String?

                        public var dataset: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.agentSpace != nil {
                                map["agentSpace"] = self.agentSpace!
                            }
                            if self.dataset != nil {
                                map["dataset"] = self.dataset!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["agentSpace"] as? String {
                                self.agentSpace = value
                            }
                            if let value = dict["dataset"] as? String {
                                self.dataset = value
                            }
                        }
                    }
                    public var dataset: CreatePipelineRequest.Sink.Condition.Routes.Sink.Dataset?

                    public var type: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.dataset?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.dataset != nil {
                            map["dataset"] = self.dataset?.toMap()
                        }
                        if self.type != nil {
                            map["type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["dataset"] as? [String: Any?] {
                            var model = CreatePipelineRequest.Sink.Condition.Routes.Sink.Dataset()
                            model.fromMap(value)
                            self.dataset = model
                        }
                        if let value = dict["type"] as? String {
                            self.type = value
                        }
                    }
                }
                public var expression: String?

                public var id: String?

                public var sink: CreatePipelineRequest.Sink.Condition.Routes.Sink?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.sink?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.expression != nil {
                        map["expression"] = self.expression!
                    }
                    if self.id != nil {
                        map["id"] = self.id!
                    }
                    if self.sink != nil {
                        map["sink"] = self.sink?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["expression"] as? String {
                        self.expression = value
                    }
                    if let value = dict["id"] as? String {
                        self.id = value
                    }
                    if let value = dict["sink"] as? [String: Any?] {
                        var model = CreatePipelineRequest.Sink.Condition.Routes.Sink()
                        model.fromMap(value)
                        self.sink = model
                    }
                }
            }
            public var defaultSink: CreatePipelineRequest.Sink.Condition.DefaultSink?

            public var matchMode: String?

            public var routes: [CreatePipelineRequest.Sink.Condition.Routes]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.defaultSink?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.defaultSink != nil {
                    map["defaultSink"] = self.defaultSink?.toMap()
                }
                if self.matchMode != nil {
                    map["matchMode"] = self.matchMode!
                }
                if self.routes != nil {
                    var tmp : [Any] = []
                    for k in self.routes! {
                        tmp.append(k.toMap())
                    }
                    map["routes"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["defaultSink"] as? [String: Any?] {
                    var model = CreatePipelineRequest.Sink.Condition.DefaultSink()
                    model.fromMap(value)
                    self.defaultSink = model
                }
                if let value = dict["matchMode"] as? String {
                    self.matchMode = value
                }
                if let value = dict["routes"] as? [Any?] {
                    var tmp : [CreatePipelineRequest.Sink.Condition.Routes] = []
                    for v in value {
                        if v != nil {
                            var model = CreatePipelineRequest.Sink.Condition.Routes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.routes = tmp
                }
            }
        }
        public class Dataset : Tea.TeaModel {
            public var agentSpace: String?

            public var dataset: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentSpace != nil {
                    map["agentSpace"] = self.agentSpace!
                }
                if self.dataset != nil {
                    map["dataset"] = self.dataset!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["agentSpace"] as? String {
                    self.agentSpace = value
                }
                if let value = dict["dataset"] as? String {
                    self.dataset = value
                }
            }
        }
        public var condition: CreatePipelineRequest.Sink.Condition?

        public var dataset: CreatePipelineRequest.Sink.Dataset?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.condition?.validate()
            try self.dataset?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.condition != nil {
                map["condition"] = self.condition?.toMap()
            }
            if self.dataset != nil {
                map["dataset"] = self.dataset?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["condition"] as? [String: Any?] {
                var model = CreatePipelineRequest.Sink.Condition()
                model.fromMap(value)
                self.condition = model
            }
            if let value = dict["dataset"] as? [String: Any?] {
                var model = CreatePipelineRequest.Sink.Dataset()
                model.fromMap(value)
                self.dataset = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public class Source : Tea.TeaModel {
        public class Dataset : Tea.TeaModel {
            public var dataset: String?

            public var filter: String?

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
                if self.dataset != nil {
                    map["dataset"] = self.dataset!
                }
                if self.filter != nil {
                    map["filter"] = self.filter!
                }
                if self.version != nil {
                    map["version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dataset"] as? String {
                    self.dataset = value
                }
                if let value = dict["filter"] as? String {
                    self.filter = value
                }
                if let value = dict["version"] as? String {
                    self.version = value
                }
            }
        }
        public class InputFields : Tea.TeaModel {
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
        public class Logstore : Tea.TeaModel {
            public var logstore: String?

            public var project: String?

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
                if self.logstore != nil {
                    map["logstore"] = self.logstore!
                }
                if self.project != nil {
                    map["project"] = self.project!
                }
                if self.query != nil {
                    map["query"] = self.query!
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
                if let value = dict["query"] as? String {
                    self.query = value
                }
            }
        }
        public class Trajectory : Tea.TeaModel {
            public class Enrich : Tea.TeaModel {
                public var columns: [String]?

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
                    if self.columns != nil {
                        map["columns"] = self.columns!
                    }
                    if self.enabled != nil {
                        map["enabled"] = self.enabled!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["columns"] as? [String] {
                        self.columns = value
                    }
                    if let value = dict["enabled"] as? Bool {
                        self.enabled = value
                    }
                }
            }
            public var enrich: CreatePipelineRequest.Source.Trajectory.Enrich?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.enrich?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enrich != nil {
                    map["enrich"] = self.enrich?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enrich"] as? [String: Any?] {
                    var model = CreatePipelineRequest.Source.Trajectory.Enrich()
                    model.fromMap(value)
                    self.enrich = model
                }
            }
        }
        public var dataset: CreatePipelineRequest.Source.Dataset?

        public var inputFields: [CreatePipelineRequest.Source.InputFields]?

        public var logstore: CreatePipelineRequest.Source.Logstore?

        public var oss: PipelineOssSource?

        public var trajectory: CreatePipelineRequest.Source.Trajectory?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.dataset?.validate()
            try self.logstore?.validate()
            try self.oss?.validate()
            try self.trajectory?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.dataset != nil {
                map["dataset"] = self.dataset?.toMap()
            }
            if self.inputFields != nil {
                var tmp : [Any] = []
                for k in self.inputFields! {
                    tmp.append(k.toMap())
                }
                map["inputFields"] = tmp
            }
            if self.logstore != nil {
                map["logstore"] = self.logstore?.toMap()
            }
            if self.oss != nil {
                map["oss"] = self.oss?.toMap()
            }
            if self.trajectory != nil {
                map["trajectory"] = self.trajectory?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["dataset"] as? [String: Any?] {
                var model = CreatePipelineRequest.Source.Dataset()
                model.fromMap(value)
                self.dataset = model
            }
            if let value = dict["inputFields"] as? [Any?] {
                var tmp : [CreatePipelineRequest.Source.InputFields] = []
                for v in value {
                    if v != nil {
                        var model = CreatePipelineRequest.Source.InputFields()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.inputFields = tmp
            }
            if let value = dict["logstore"] as? [String: Any?] {
                var model = CreatePipelineRequest.Source.Logstore()
                model.fromMap(value)
                self.logstore = model
            }
            if let value = dict["oss"] as? [String: Any?] {
                var model = PipelineOssSource()
                model.fromMap(value)
                self.oss = model
            }
            if let value = dict["trajectory"] as? [String: Any?] {
                var model = CreatePipelineRequest.Source.Trajectory()
                model.fromMap(value)
                self.trajectory = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var description_: String?

    public var executePolicy: CreatePipelineRequest.ExecutePolicy?

    public var pipeline: CreatePipelineRequest.Pipeline?

    public var pipelineKind: String?

    public var pipelineName: String?

    public var sink: CreatePipelineRequest.Sink?

    public var source: CreatePipelineRequest.Source?

    public var clientToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.executePolicy?.validate()
        try self.pipeline?.validate()
        try self.sink?.validate()
        try self.source?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.executePolicy != nil {
            map["executePolicy"] = self.executePolicy?.toMap()
        }
        if self.pipeline != nil {
            map["pipeline"] = self.pipeline?.toMap()
        }
        if self.pipelineKind != nil {
            map["pipelineKind"] = self.pipelineKind!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.sink != nil {
            map["sink"] = self.sink?.toMap()
        }
        if self.source != nil {
            map["source"] = self.source?.toMap()
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["executePolicy"] as? [String: Any?] {
            var model = CreatePipelineRequest.ExecutePolicy()
            model.fromMap(value)
            self.executePolicy = model
        }
        if let value = dict["pipeline"] as? [String: Any?] {
            var model = CreatePipelineRequest.Pipeline()
            model.fromMap(value)
            self.pipeline = model
        }
        if let value = dict["pipelineKind"] as? String {
            self.pipelineKind = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["sink"] as? [String: Any?] {
            var model = CreatePipelineRequest.Sink()
            model.fromMap(value)
            self.sink = model
        }
        if let value = dict["source"] as? [String: Any?] {
            var model = CreatePipelineRequest.Source()
            model.fromMap(value)
            self.source = model
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class CreatePipelineResponseBody : Tea.TeaModel {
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

public class CreatePipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreatePipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreatePipelineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteAgentSpaceRequest : Tea.TeaModel {
    public var deleteCmsWorkspace: Bool?

    public var deleteMseNamespace: Bool?

    public var deleteSlsProject: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.deleteCmsWorkspace != nil {
            map["deleteCmsWorkspace"] = self.deleteCmsWorkspace!
        }
        if self.deleteMseNamespace != nil {
            map["deleteMseNamespace"] = self.deleteMseNamespace!
        }
        if self.deleteSlsProject != nil {
            map["deleteSlsProject"] = self.deleteSlsProject!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["deleteCmsWorkspace"] as? Bool {
            self.deleteCmsWorkspace = value
        }
        if let value = dict["deleteMseNamespace"] as? Bool {
            self.deleteMseNamespace = value
        }
        if let value = dict["deleteSlsProject"] as? Bool {
            self.deleteSlsProject = value
        }
    }
}

public class DeleteAgentSpaceResponseBody : Tea.TeaModel {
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

public class DeleteAgentSpaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteAgentSpaceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteAgentSpaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteContextStoreRequest : Tea.TeaModel {
    public var deleteOutputDataset: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.deleteOutputDataset != nil {
            map["deleteOutputDataset"] = self.deleteOutputDataset!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["deleteOutputDataset"] as? Bool {
            self.deleteOutputDataset = value
        }
    }
}

public class DeleteContextStoreResponseBody : Tea.TeaModel {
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

public class DeleteContextStoreResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteContextStoreResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteContextStoreResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteContextStoreAPIKeyRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteContextStoreAPIKeyResponseBody : Tea.TeaModel {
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

public class DeleteContextStoreAPIKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteContextStoreAPIKeyResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteContextStoreAPIKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDatasetRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteDatasetResponseBody : Tea.TeaModel {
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

public class DeleteDatasetResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDatasetResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteDatasetResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDatasetVersionRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteDatasetVersionResponseBody : Tea.TeaModel {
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

public class DeleteDatasetVersionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDatasetVersionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteDatasetVersionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteEvaluationRunRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteEvaluationRunResponseBody : Tea.TeaModel {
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

public class DeleteEvaluationRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteEvaluationRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteEvaluationRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteEvaluationTaskRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteEvaluationTaskResponseBody : Tea.TeaModel {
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

public class DeleteEvaluationTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteEvaluationTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteEvaluationTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteEvaluatorRequest : Tea.TeaModel {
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

public class DeleteEvaluatorResponseBody : Tea.TeaModel {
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

public class DeleteEvaluatorResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteEvaluatorResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteEvaluatorResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteEvaluatorSkillRequest : Tea.TeaModel {
    public var agentSpace: String?

    public var evaluatorVersion: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.evaluatorVersion != nil {
            map["evaluatorVersion"] = self.evaluatorVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["evaluatorVersion"] as? String {
            self.evaluatorVersion = value
        }
    }
}

public class DeleteEvaluatorSkillResponseBody : Tea.TeaModel {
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

public class DeleteEvaluatorSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteEvaluatorSkillResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteEvaluatorSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteExperimentPlanRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteExperimentPlanResponseBody : Tea.TeaModel {
    public var planId: String?

    public var requestId: String?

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
        if self.planId != nil {
            map["planId"] = self.planId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["planId"] as? String {
            self.planId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class DeleteExperimentPlanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteExperimentPlanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteExperimentPlanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteExperimentRunRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeleteExperimentRunResponseBody : Tea.TeaModel {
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

public class DeleteExperimentRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteExperimentRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteExperimentRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteGymRequest : Tea.TeaModel {
    public var force: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.force != nil {
            map["force"] = self.force!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["force"] as? Bool {
            self.force = value
        }
    }
}

public class DeleteGymResponseBody : Tea.TeaModel {
    public var deleted: Bool?

    public var gymId: String?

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
        if self.deleted != nil {
            map["deleted"] = self.deleted!
        }
        if self.gymId != nil {
            map["gymId"] = self.gymId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["deleted"] as? Bool {
            self.deleted = value
        }
        if let value = dict["gymId"] as? String {
            self.gymId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteGymResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteGymResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteGymResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteOptimizationProjectRequest : Tea.TeaModel {
    public var retainData: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.retainData != nil {
            map["retainData"] = self.retainData!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["retainData"] as? Bool {
            self.retainData = value
        }
    }
}

public class DeleteOptimizationProjectResponseBody : Tea.TeaModel {
    public var deleted: Bool?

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
        if self.deleted != nil {
            map["deleted"] = self.deleted!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["deleted"] as? Bool {
            self.deleted = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteOptimizationProjectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteOptimizationProjectResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteOptimizationProjectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteOptimizeTaskRequest : Tea.TeaModel {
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

public class DeleteOptimizeTaskResponseBody : Tea.TeaModel {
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

public class DeleteOptimizeTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteOptimizeTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteOptimizeTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeletePipelineRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeletePipelineResponseBody : Tea.TeaModel {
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

public class DeletePipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeletePipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeletePipelineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeletePipelineDraftRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class DeletePipelineDraftResponseBody : Tea.TeaModel {
    public var deleted: Bool?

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
        if self.deleted != nil {
            map["deleted"] = self.deleted!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["deleted"] as? Bool {
            self.deleted = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeletePipelineDraftResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeletePipelineDraftResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeletePipelineDraftResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeRegionsRequest : Tea.TeaModel {
    public var language: String?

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
        if self.language != nil {
            map["language"] = self.language!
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
        if let value = dict["language"] as? String {
            self.language = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class DescribeRegionsResponseBody : Tea.TeaModel {
    public class Regions : Tea.TeaModel {
        public var internetEndpoint: String?

        public var localName: String?

        public var regionId: String?

        public var vpcEndpoint: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.internetEndpoint != nil {
                map["internetEndpoint"] = self.internetEndpoint!
            }
            if self.localName != nil {
                map["localName"] = self.localName!
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.vpcEndpoint != nil {
                map["vpcEndpoint"] = self.vpcEndpoint!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["internetEndpoint"] as? String {
                self.internetEndpoint = value
            }
            if let value = dict["localName"] as? String {
                self.localName = value
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["vpcEndpoint"] as? String {
                self.vpcEndpoint = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var regions: [DescribeRegionsResponseBody.Regions]?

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
        if let value = dict["requestId"] as? String {
            self.requestId = value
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

public class ExecuteQueryRequest : Tea.TeaModel {
    public class AnnotationFilter : Tea.TeaModel {
        public class Conditions : Tea.TeaModel {
            public var key: String?

            public var operator_: String?

            public var value: Any?

            public override init() {
                super.init()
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
                if self.operator_ != nil {
                    map["operator"] = self.operator_!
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
                if let value = dict["operator"] as? String {
                    self.operator_ = value
                }
                if let value = dict["value"] as? Any {
                    self.value = value
                }
            }
        }
        public var conditions: [ExecuteQueryRequest.AnnotationFilter.Conditions]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.conditions != nil {
                var tmp : [Any] = []
                for k in self.conditions! {
                    tmp.append(k.toMap())
                }
                map["conditions"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["conditions"] as? [Any?] {
                var tmp : [ExecuteQueryRequest.AnnotationFilter.Conditions] = []
                for v in value {
                    if v != nil {
                        var model = ExecuteQueryRequest.AnnotationFilter.Conditions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.conditions = tmp
            }
        }
    }
    public var annotationFilter: ExecuteQueryRequest.AnnotationFilter?

    public var from: Int32?

    public var length: Int32?

    public var maxOutputLength: Int32?

    public var offset: Int32?

    public var query: String?

    public var to: Int32?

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
        try self.annotationFilter?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.annotationFilter != nil {
            map["annotationFilter"] = self.annotationFilter?.toMap()
        }
        if self.from != nil {
            map["from"] = self.from!
        }
        if self.length != nil {
            map["length"] = self.length!
        }
        if self.maxOutputLength != nil {
            map["maxOutputLength"] = self.maxOutputLength!
        }
        if self.offset != nil {
            map["offset"] = self.offset!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        if self.to != nil {
            map["to"] = self.to!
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
        if let value = dict["annotationFilter"] as? [String: Any?] {
            var model = ExecuteQueryRequest.AnnotationFilter()
            model.fromMap(value)
            self.annotationFilter = model
        }
        if let value = dict["from"] as? Int32 {
            self.from = value
        }
        if let value = dict["length"] as? Int32 {
            self.length = value
        }
        if let value = dict["maxOutputLength"] as? Int32 {
            self.maxOutputLength = value
        }
        if let value = dict["offset"] as? Int32 {
            self.offset = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
        if let value = dict["to"] as? Int32 {
            self.to = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class ExecuteQueryResponseBody : Tea.TeaModel {
    public class Meta : Tea.TeaModel {
        public class Truncation : Tea.TeaModel {
            public var truncated: Bool?

            public var truncatedColumnIndexes: [[Int32]]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.truncated != nil {
                    map["truncated"] = self.truncated!
                }
                if self.truncatedColumnIndexes != nil {
                    map["truncatedColumnIndexes"] = self.truncatedColumnIndexes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["truncated"] as? Bool {
                    self.truncated = value
                }
                if let value = dict["truncatedColumnIndexes"] as? [[Int32]] {
                    self.truncatedColumnIndexes = value
                }
            }
        }
        public var affectedRows: Int32?

        public var count: Int32?

        public var elapsedMillisecond: Int64?

        public var progress: String?

        public var truncation: ExecuteQueryResponseBody.Meta.Truncation?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.truncation?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.affectedRows != nil {
                map["affectedRows"] = self.affectedRows!
            }
            if self.count != nil {
                map["count"] = self.count!
            }
            if self.elapsedMillisecond != nil {
                map["elapsedMillisecond"] = self.elapsedMillisecond!
            }
            if self.progress != nil {
                map["progress"] = self.progress!
            }
            if self.truncation != nil {
                map["truncation"] = self.truncation?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["affectedRows"] as? Int32 {
                self.affectedRows = value
            }
            if let value = dict["count"] as? Int32 {
                self.count = value
            }
            if let value = dict["elapsedMillisecond"] as? Int64 {
                self.elapsedMillisecond = value
            }
            if let value = dict["progress"] as? String {
                self.progress = value
            }
            if let value = dict["truncation"] as? [String: Any?] {
                var model = ExecuteQueryResponseBody.Meta.Truncation()
                model.fromMap(value)
                self.truncation = model
            }
        }
    }
    public var columnTypes: [String]?

    public var columns: [String]?

    public var meta: ExecuteQueryResponseBody.Meta?

    public var requestId: String?

    public var rows: [[Any]]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.meta?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.columnTypes != nil {
            map["columnTypes"] = self.columnTypes!
        }
        if self.columns != nil {
            map["columns"] = self.columns!
        }
        if self.meta != nil {
            map["meta"] = self.meta?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.rows != nil {
            map["rows"] = self.rows!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["columnTypes"] as? [String] {
            self.columnTypes = value
        }
        if let value = dict["columns"] as? [String] {
            self.columns = value
        }
        if let value = dict["meta"] as? [String: Any?] {
            var model = ExecuteQueryResponseBody.Meta()
            model.fromMap(value)
            self.meta = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["rows"] as? [[Any]] {
            self.rows = value
        }
    }
}

public class ExecuteQueryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ExecuteQueryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ExecuteQueryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAgentSpaceRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetAgentSpaceResponseBody : Tea.TeaModel {
    public class MseNamespace : Tea.TeaModel {
        public var bindType: String?

        public var namespaceId: String?

        public var namespaceName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bindType != nil {
                map["bindType"] = self.bindType!
            }
            if self.namespaceId != nil {
                map["namespaceId"] = self.namespaceId!
            }
            if self.namespaceName != nil {
                map["namespaceName"] = self.namespaceName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["bindType"] as? String {
                self.bindType = value
            }
            if let value = dict["namespaceId"] as? String {
                self.namespaceId = value
            }
            if let value = dict["namespaceName"] as? String {
                self.namespaceName = value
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
    public var agentSpace: String?

    public var cmsWorkspace: String?

    public var cmsWorkspaceBindType: String?

    public var createTime: String?

    public var description_: String?

    public var mseNamespace: GetAgentSpaceResponseBody.MseNamespace?

    public var regionId: String?

    public var requestId: String?

    public var slsProject: String?

    public var tags: [GetAgentSpaceResponseBody.Tags]?

    public var updateTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.mseNamespace?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.cmsWorkspace != nil {
            map["cmsWorkspace"] = self.cmsWorkspace!
        }
        if self.cmsWorkspaceBindType != nil {
            map["cmsWorkspaceBindType"] = self.cmsWorkspaceBindType!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.mseNamespace != nil {
            map["mseNamespace"] = self.mseNamespace?.toMap()
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.slsProject != nil {
            map["slsProject"] = self.slsProject!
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
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["cmsWorkspace"] as? String {
            self.cmsWorkspace = value
        }
        if let value = dict["cmsWorkspaceBindType"] as? String {
            self.cmsWorkspaceBindType = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["mseNamespace"] as? [String: Any?] {
            var model = GetAgentSpaceResponseBody.MseNamespace()
            model.fromMap(value)
            self.mseNamespace = model
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["slsProject"] as? String {
            self.slsProject = value
        }
        if let value = dict["tags"] as? [Any?] {
            var tmp : [GetAgentSpaceResponseBody.Tags] = []
            for v in value {
                if v != nil {
                    var model = GetAgentSpaceResponseBody.Tags()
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

public class GetAgentSpaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAgentSpaceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAgentSpaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAuditConversionSourceRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetAuditConversionSourceResponseBody : Tea.TeaModel {
    public var id: String?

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
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.selected != nil {
            map["selected"] = self.selected!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["id"] as? String {
            self.id = value
        }
        if let value = dict["selected"] as? Bool {
            self.selected = value
        }
    }
}

public class GetAuditConversionSourceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAuditConversionSourceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAuditConversionSourceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetContextStoreRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetContextStoreResponseBody : Tea.TeaModel {
    public class Config : Tea.TeaModel {
        public class Audit : Tea.TeaModel {
            public var droppedCandidates: Bool?

            public var queryMode: String?

            public var retentionDays: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.droppedCandidates != nil {
                    map["droppedCandidates"] = self.droppedCandidates!
                }
                if self.queryMode != nil {
                    map["queryMode"] = self.queryMode!
                }
                if self.retentionDays != nil {
                    map["retentionDays"] = self.retentionDays!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["droppedCandidates"] as? Bool {
                    self.droppedCandidates = value
                }
                if let value = dict["queryMode"] as? String {
                    self.queryMode = value
                }
                if let value = dict["retentionDays"] as? Int32 {
                    self.retentionDays = value
                }
            }
        }
        public class AuditLogStore : Tea.TeaModel {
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
        public class ExtractionPolicies : Tea.TeaModel {
            public class Model : Tea.TeaModel {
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
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                }
            }
            public class StoragePolicy : Tea.TeaModel {
                public var allowedActions: [String]?

                public var dedupe: Bool?

                public var humanEditProtection: Bool?

                public var mergeKey: String?

                public var mode: String?

                public var similarityThreshold: Double?

                public var ttlDays: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.allowedActions != nil {
                        map["allowedActions"] = self.allowedActions!
                    }
                    if self.dedupe != nil {
                        map["dedupe"] = self.dedupe!
                    }
                    if self.humanEditProtection != nil {
                        map["humanEditProtection"] = self.humanEditProtection!
                    }
                    if self.mergeKey != nil {
                        map["mergeKey"] = self.mergeKey!
                    }
                    if self.mode != nil {
                        map["mode"] = self.mode!
                    }
                    if self.similarityThreshold != nil {
                        map["similarityThreshold"] = self.similarityThreshold!
                    }
                    if self.ttlDays != nil {
                        map["ttlDays"] = self.ttlDays!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["allowedActions"] as? [String] {
                        self.allowedActions = value
                    }
                    if let value = dict["dedupe"] as? Bool {
                        self.dedupe = value
                    }
                    if let value = dict["humanEditProtection"] as? Bool {
                        self.humanEditProtection = value
                    }
                    if let value = dict["mergeKey"] as? String {
                        self.mergeKey = value
                    }
                    if let value = dict["mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["similarityThreshold"] as? Double {
                        self.similarityThreshold = value
                    }
                    if let value = dict["ttlDays"] as? Int32 {
                        self.ttlDays = value
                    }
                }
            }
            public var categories: [String]?

            public var customInstructions: String?

            public var enabled: Bool?

            public var excludeRules: [String]?

            public var model: GetContextStoreResponseBody.Config.ExtractionPolicies.Model?

            public var name: String?

            public var preset: String?

            public var storagePolicy: GetContextStoreResponseBody.Config.ExtractionPolicies.StoragePolicy?

            public var strategyId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.model?.validate()
                try self.storagePolicy?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.categories != nil {
                    map["categories"] = self.categories!
                }
                if self.customInstructions != nil {
                    map["customInstructions"] = self.customInstructions!
                }
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.excludeRules != nil {
                    map["excludeRules"] = self.excludeRules!
                }
                if self.model != nil {
                    map["model"] = self.model?.toMap()
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.preset != nil {
                    map["preset"] = self.preset!
                }
                if self.storagePolicy != nil {
                    map["storagePolicy"] = self.storagePolicy?.toMap()
                }
                if self.strategyId != nil {
                    map["strategyId"] = self.strategyId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["categories"] as? [String] {
                    self.categories = value
                }
                if let value = dict["customInstructions"] as? String {
                    self.customInstructions = value
                }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["excludeRules"] as? [String] {
                    self.excludeRules = value
                }
                if let value = dict["model"] as? [String: Any?] {
                    var model = GetContextStoreResponseBody.Config.ExtractionPolicies.Model()
                    model.fromMap(value)
                    self.model = model
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["preset"] as? String {
                    self.preset = value
                }
                if let value = dict["storagePolicy"] as? [String: Any?] {
                    var model = GetContextStoreResponseBody.Config.ExtractionPolicies.StoragePolicy()
                    model.fromMap(value)
                    self.storagePolicy = model
                }
                if let value = dict["strategyId"] as? String {
                    self.strategyId = value
                }
            }
        }
        public class ExtractionPolicy : Tea.TeaModel {
            public class Model : Tea.TeaModel {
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
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                }
            }
            public var categories: [String]?

            public var customInstructions: String?

            public var excludeRules: [String]?

            public var model: GetContextStoreResponseBody.Config.ExtractionPolicy.Model?

            public var preset: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.model?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.categories != nil {
                    map["categories"] = self.categories!
                }
                if self.customInstructions != nil {
                    map["customInstructions"] = self.customInstructions!
                }
                if self.excludeRules != nil {
                    map["excludeRules"] = self.excludeRules!
                }
                if self.model != nil {
                    map["model"] = self.model?.toMap()
                }
                if self.preset != nil {
                    map["preset"] = self.preset!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["categories"] as? [String] {
                    self.categories = value
                }
                if let value = dict["customInstructions"] as? String {
                    self.customInstructions = value
                }
                if let value = dict["excludeRules"] as? [String] {
                    self.excludeRules = value
                }
                if let value = dict["model"] as? [String: Any?] {
                    var model = GetContextStoreResponseBody.Config.ExtractionPolicy.Model()
                    model.fromMap(value)
                    self.model = model
                }
                if let value = dict["preset"] as? String {
                    self.preset = value
                }
            }
        }
        public class InnerSource : Tea.TeaModel {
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
        public class Observability : Tea.TeaModel {
            public var auditLogstore: String?

            public var eventsLogstore: String?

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
                if self.auditLogstore != nil {
                    map["auditLogstore"] = self.auditLogstore!
                }
                if self.eventsLogstore != nil {
                    map["eventsLogstore"] = self.eventsLogstore!
                }
                if self.project != nil {
                    map["project"] = self.project!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["auditLogstore"] as? String {
                    self.auditLogstore = value
                }
                if let value = dict["eventsLogstore"] as? String {
                    self.eventsLogstore = value
                }
                if let value = dict["project"] as? String {
                    self.project = value
                }
            }
        }
        public class OutputDataset : Tea.TeaModel {
            public var agentSpace: String?

            public var datasetName: String?

            public var schemaContract: String?

            public var schemaVersion: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentSpace != nil {
                    map["agentSpace"] = self.agentSpace!
                }
                if self.datasetName != nil {
                    map["datasetName"] = self.datasetName!
                }
                if self.schemaContract != nil {
                    map["schemaContract"] = self.schemaContract!
                }
                if self.schemaVersion != nil {
                    map["schemaVersion"] = self.schemaVersion!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["agentSpace"] as? String {
                    self.agentSpace = value
                }
                if let value = dict["datasetName"] as? String {
                    self.datasetName = value
                }
                if let value = dict["schemaContract"] as? String {
                    self.schemaContract = value
                }
                if let value = dict["schemaVersion"] as? Int32 {
                    self.schemaVersion = value
                }
            }
        }
        public class ScopePolicy : Tea.TeaModel {
            public var requiredAnyOf: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.requiredAnyOf != nil {
                    map["requiredAnyOf"] = self.requiredAnyOf!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["requiredAnyOf"] as? [String] {
                    self.requiredAnyOf = value
                }
            }
        }
        public class Source : Tea.TeaModel {
            public class Dataset : Tea.TeaModel {
                public class CustomFields : Tea.TeaModel {
                    public var description_: String?

                    public var sensitive: Bool?

                    public var sourceField: String?

                    public var target: String?

                    public var usage: String?

                    public override init() {
                        super.init()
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
                        if self.sensitive != nil {
                            map["sensitive"] = self.sensitive!
                        }
                        if self.sourceField != nil {
                            map["sourceField"] = self.sourceField!
                        }
                        if self.target != nil {
                            map["target"] = self.target!
                        }
                        if self.usage != nil {
                            map["usage"] = self.usage!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["description"] as? String {
                            self.description_ = value
                        }
                        if let value = dict["sensitive"] as? Bool {
                            self.sensitive = value
                        }
                        if let value = dict["sourceField"] as? String {
                            self.sourceField = value
                        }
                        if let value = dict["target"] as? String {
                            self.target = value
                        }
                        if let value = dict["usage"] as? String {
                            self.usage = value
                        }
                    }
                }
                public class Filter : Tea.TeaModel {
                    public var where_: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.where_ != nil {
                            map["where"] = self.where_!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["where"] as? String {
                            self.where_ = value
                        }
                    }
                }
                public class VersionPolicy : Tea.TeaModel {
                    public var mode: String?

                    public var startSeq: Int64?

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
                        if self.mode != nil {
                            map["mode"] = self.mode!
                        }
                        if self.startSeq != nil {
                            map["startSeq"] = self.startSeq!
                        }
                        if self.version != nil {
                            map["version"] = self.version!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["mode"] as? String {
                            self.mode = value
                        }
                        if let value = dict["startSeq"] as? Int64 {
                            self.startSeq = value
                        }
                        if let value = dict["version"] as? String {
                            self.version = value
                        }
                    }
                }
                public var customFields: [GetContextStoreResponseBody.Config.Source.Dataset.CustomFields]?

                public var datasetName: String?

                public var filter: GetContextStoreResponseBody.Config.Source.Dataset.Filter?

                public var pollIntervalSeconds: Int32?

                public var schemaContract: String?

                public var versionPolicy: GetContextStoreResponseBody.Config.Source.Dataset.VersionPolicy?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.filter?.validate()
                    try self.versionPolicy?.validate()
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
                    if self.datasetName != nil {
                        map["datasetName"] = self.datasetName!
                    }
                    if self.filter != nil {
                        map["filter"] = self.filter?.toMap()
                    }
                    if self.pollIntervalSeconds != nil {
                        map["pollIntervalSeconds"] = self.pollIntervalSeconds!
                    }
                    if self.schemaContract != nil {
                        map["schemaContract"] = self.schemaContract!
                    }
                    if self.versionPolicy != nil {
                        map["versionPolicy"] = self.versionPolicy?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["customFields"] as? [Any?] {
                        var tmp : [GetContextStoreResponseBody.Config.Source.Dataset.CustomFields] = []
                        for v in value {
                            if v != nil {
                                var model = GetContextStoreResponseBody.Config.Source.Dataset.CustomFields()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.customFields = tmp
                    }
                    if let value = dict["datasetName"] as? String {
                        self.datasetName = value
                    }
                    if let value = dict["filter"] as? [String: Any?] {
                        var model = GetContextStoreResponseBody.Config.Source.Dataset.Filter()
                        model.fromMap(value)
                        self.filter = model
                    }
                    if let value = dict["pollIntervalSeconds"] as? Int32 {
                        self.pollIntervalSeconds = value
                    }
                    if let value = dict["schemaContract"] as? String {
                        self.schemaContract = value
                    }
                    if let value = dict["versionPolicy"] as? [String: Any?] {
                        var model = GetContextStoreResponseBody.Config.Source.Dataset.VersionPolicy()
                        model.fromMap(value)
                        self.versionPolicy = model
                    }
                }
            }
            public class Trajectory : Tea.TeaModel {
                public class Filter : Tea.TeaModel {
                    public var agentNames: [String]?

                    public var excludeDegraded: Bool?

                    public var minStepCount: Int32?

                    public var query: String?

                    public var serviceNames: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.agentNames != nil {
                            map["agentNames"] = self.agentNames!
                        }
                        if self.excludeDegraded != nil {
                            map["excludeDegraded"] = self.excludeDegraded!
                        }
                        if self.minStepCount != nil {
                            map["minStepCount"] = self.minStepCount!
                        }
                        if self.query != nil {
                            map["query"] = self.query!
                        }
                        if self.serviceNames != nil {
                            map["serviceNames"] = self.serviceNames!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentNames"] as? [String] {
                            self.agentNames = value
                        }
                        if let value = dict["excludeDegraded"] as? Bool {
                            self.excludeDegraded = value
                        }
                        if let value = dict["minStepCount"] as? Int32 {
                            self.minStepCount = value
                        }
                        if let value = dict["query"] as? String {
                            self.query = value
                        }
                        if let value = dict["serviceNames"] as? [String] {
                            self.serviceNames = value
                        }
                    }
                }
                public class ScopeMapping : Tea.TeaModel {
                    public var agentId: String?

                    public var appId: String?

                    public var runId: String?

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
                        if self.agentId != nil {
                            map["agentId"] = self.agentId!
                        }
                        if self.appId != nil {
                            map["appId"] = self.appId!
                        }
                        if self.runId != nil {
                            map["runId"] = self.runId!
                        }
                        if self.userId != nil {
                            map["userId"] = self.userId!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentId"] as? String {
                            self.agentId = value
                        }
                        if let value = dict["appId"] as? String {
                            self.appId = value
                        }
                        if let value = dict["runId"] as? String {
                            self.runId = value
                        }
                        if let value = dict["userId"] as? String {
                            self.userId = value
                        }
                    }
                }
                public var filter: GetContextStoreResponseBody.Config.Source.Trajectory.Filter?

                public var logstore: String?

                public var pollIntervalSeconds: Int32?

                public var scopeMapping: GetContextStoreResponseBody.Config.Source.Trajectory.ScopeMapping?

                public var scopeMappingVersion: Int32?

                public var startTime: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.filter?.validate()
                    try self.scopeMapping?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.filter != nil {
                        map["filter"] = self.filter?.toMap()
                    }
                    if self.logstore != nil {
                        map["logstore"] = self.logstore!
                    }
                    if self.pollIntervalSeconds != nil {
                        map["pollIntervalSeconds"] = self.pollIntervalSeconds!
                    }
                    if self.scopeMapping != nil {
                        map["scopeMapping"] = self.scopeMapping?.toMap()
                    }
                    if self.scopeMappingVersion != nil {
                        map["scopeMappingVersion"] = self.scopeMappingVersion!
                    }
                    if self.startTime != nil {
                        map["startTime"] = self.startTime!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["filter"] as? [String: Any?] {
                        var model = GetContextStoreResponseBody.Config.Source.Trajectory.Filter()
                        model.fromMap(value)
                        self.filter = model
                    }
                    if let value = dict["logstore"] as? String {
                        self.logstore = value
                    }
                    if let value = dict["pollIntervalSeconds"] as? Int32 {
                        self.pollIntervalSeconds = value
                    }
                    if let value = dict["scopeMapping"] as? [String: Any?] {
                        var model = GetContextStoreResponseBody.Config.Source.Trajectory.ScopeMapping()
                        model.fromMap(value)
                        self.scopeMapping = model
                    }
                    if let value = dict["scopeMappingVersion"] as? Int32 {
                        self.scopeMappingVersion = value
                    }
                    if let value = dict["startTime"] as? String {
                        self.startTime = value
                    }
                }
            }
            public class VersionPolicy : Tea.TeaModel {
                public var mode: String?

                public var startSeq: String?

                public override init() {
                    super.init()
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
                    if self.startSeq != nil {
                        map["startSeq"] = self.startSeq!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["startSeq"] as? String {
                        self.startSeq = value
                    }
                }
            }
            public var agentSpace: String?

            public var binding: [String: Any]?

            public var dataset: GetContextStoreResponseBody.Config.Source.Dataset?

            public var datasetName: String?

            public var format: String?

            public var maxRecords: Int32?

            public var startTime: String?

            public var trajectory: GetContextStoreResponseBody.Config.Source.Trajectory?

            public var type: String?

            public var versionPolicy: GetContextStoreResponseBody.Config.Source.VersionPolicy?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.dataset?.validate()
                try self.trajectory?.validate()
                try self.versionPolicy?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentSpace != nil {
                    map["agentSpace"] = self.agentSpace!
                }
                if self.binding != nil {
                    map["binding"] = self.binding!
                }
                if self.dataset != nil {
                    map["dataset"] = self.dataset?.toMap()
                }
                if self.datasetName != nil {
                    map["datasetName"] = self.datasetName!
                }
                if self.format != nil {
                    map["format"] = self.format!
                }
                if self.maxRecords != nil {
                    map["maxRecords"] = self.maxRecords!
                }
                if self.startTime != nil {
                    map["startTime"] = self.startTime!
                }
                if self.trajectory != nil {
                    map["trajectory"] = self.trajectory?.toMap()
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                if self.versionPolicy != nil {
                    map["versionPolicy"] = self.versionPolicy?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["agentSpace"] as? String {
                    self.agentSpace = value
                }
                if let value = dict["binding"] as? [String: Any] {
                    self.binding = value
                }
                if let value = dict["dataset"] as? [String: Any?] {
                    var model = GetContextStoreResponseBody.Config.Source.Dataset()
                    model.fromMap(value)
                    self.dataset = model
                }
                if let value = dict["datasetName"] as? String {
                    self.datasetName = value
                }
                if let value = dict["format"] as? String {
                    self.format = value
                }
                if let value = dict["maxRecords"] as? Int32 {
                    self.maxRecords = value
                }
                if let value = dict["startTime"] as? String {
                    self.startTime = value
                }
                if let value = dict["trajectory"] as? [String: Any?] {
                    var model = GetContextStoreResponseBody.Config.Source.Trajectory()
                    model.fromMap(value)
                    self.trajectory = model
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
                if let value = dict["versionPolicy"] as? [String: Any?] {
                    var model = GetContextStoreResponseBody.Config.Source.VersionPolicy()
                    model.fromMap(value)
                    self.versionPolicy = model
                }
            }
        }
        public class SourceStatus : Tea.TeaModel {
            public var checkpoint: [String: Any]?

            public var currentWindow: [String: String]?

            public var lastError: String?

            public var lastRunId: String?

            public var lastWindowAt: String?

            public var retryCount: Int32?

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
                if self.checkpoint != nil {
                    map["checkpoint"] = self.checkpoint!
                }
                if self.currentWindow != nil {
                    map["currentWindow"] = self.currentWindow!
                }
                if self.lastError != nil {
                    map["lastError"] = self.lastError!
                }
                if self.lastRunId != nil {
                    map["lastRunId"] = self.lastRunId!
                }
                if self.lastWindowAt != nil {
                    map["lastWindowAt"] = self.lastWindowAt!
                }
                if self.retryCount != nil {
                    map["retryCount"] = self.retryCount!
                }
                if self.state != nil {
                    map["state"] = self.state!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["checkpoint"] as? [String: Any] {
                    self.checkpoint = value
                }
                if let value = dict["currentWindow"] as? [String: String] {
                    self.currentWindow = value
                }
                if let value = dict["lastError"] as? String {
                    self.lastError = value
                }
                if let value = dict["lastRunId"] as? String {
                    self.lastRunId = value
                }
                if let value = dict["lastWindowAt"] as? String {
                    self.lastWindowAt = value
                }
                if let value = dict["retryCount"] as? Int32 {
                    self.retryCount = value
                }
                if let value = dict["state"] as? String {
                    self.state = value
                }
            }
        }
        public class StoragePolicy : Tea.TeaModel {
            public var allowedActions: [String]?

            public var dedupe: Bool?

            public var humanEditProtection: Bool?

            public var mergeKey: String?

            public var mode: String?

            public var similarityThreshold: Double?

            public var ttlDays: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allowedActions != nil {
                    map["allowedActions"] = self.allowedActions!
                }
                if self.dedupe != nil {
                    map["dedupe"] = self.dedupe!
                }
                if self.humanEditProtection != nil {
                    map["humanEditProtection"] = self.humanEditProtection!
                }
                if self.mergeKey != nil {
                    map["mergeKey"] = self.mergeKey!
                }
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.similarityThreshold != nil {
                    map["similarityThreshold"] = self.similarityThreshold!
                }
                if self.ttlDays != nil {
                    map["ttlDays"] = self.ttlDays!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["allowedActions"] as? [String] {
                    self.allowedActions = value
                }
                if let value = dict["dedupe"] as? Bool {
                    self.dedupe = value
                }
                if let value = dict["humanEditProtection"] as? Bool {
                    self.humanEditProtection = value
                }
                if let value = dict["mergeKey"] as? String {
                    self.mergeKey = value
                }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["similarityThreshold"] as? Double {
                    self.similarityThreshold = value
                }
                if let value = dict["ttlDays"] as? Int32 {
                    self.ttlDays = value
                }
            }
        }
        public var audit: GetContextStoreResponseBody.Config.Audit?

        public var auditLogStore: GetContextStoreResponseBody.Config.AuditLogStore?

        public var extractionPolicies: [GetContextStoreResponseBody.Config.ExtractionPolicies]?

        public var extractionPolicy: GetContextStoreResponseBody.Config.ExtractionPolicy?

        public var innerSource: GetContextStoreResponseBody.Config.InnerSource?

        public var metadataField: [String: String]?

        public var miningInterval: String?

        public var miningTaskName: String?

        public var observability: GetContextStoreResponseBody.Config.Observability?

        public var outputDataset: GetContextStoreResponseBody.Config.OutputDataset?

        public var runtimeRecallEnabled: Bool?

        public var runtimeRecallRevision: Int64?

        public var scopePolicy: GetContextStoreResponseBody.Config.ScopePolicy?

        public var serviceNames: [String]?

        public var source: GetContextStoreResponseBody.Config.Source?

        public var sourceStatus: GetContextStoreResponseBody.Config.SourceStatus?

        public var storageModes: [String]?

        public var storagePolicy: GetContextStoreResponseBody.Config.StoragePolicy?

        public var strategyVersion: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.audit?.validate()
            try self.auditLogStore?.validate()
            try self.extractionPolicy?.validate()
            try self.innerSource?.validate()
            try self.observability?.validate()
            try self.outputDataset?.validate()
            try self.scopePolicy?.validate()
            try self.source?.validate()
            try self.sourceStatus?.validate()
            try self.storagePolicy?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.audit != nil {
                map["audit"] = self.audit?.toMap()
            }
            if self.auditLogStore != nil {
                map["auditLogStore"] = self.auditLogStore?.toMap()
            }
            if self.extractionPolicies != nil {
                var tmp : [Any] = []
                for k in self.extractionPolicies! {
                    tmp.append(k.toMap())
                }
                map["extractionPolicies"] = tmp
            }
            if self.extractionPolicy != nil {
                map["extractionPolicy"] = self.extractionPolicy?.toMap()
            }
            if self.innerSource != nil {
                map["innerSource"] = self.innerSource?.toMap()
            }
            if self.metadataField != nil {
                map["metadataField"] = self.metadataField!
            }
            if self.miningInterval != nil {
                map["miningInterval"] = self.miningInterval!
            }
            if self.miningTaskName != nil {
                map["miningTaskName"] = self.miningTaskName!
            }
            if self.observability != nil {
                map["observability"] = self.observability?.toMap()
            }
            if self.outputDataset != nil {
                map["outputDataset"] = self.outputDataset?.toMap()
            }
            if self.runtimeRecallEnabled != nil {
                map["runtimeRecallEnabled"] = self.runtimeRecallEnabled!
            }
            if self.runtimeRecallRevision != nil {
                map["runtimeRecallRevision"] = self.runtimeRecallRevision!
            }
            if self.scopePolicy != nil {
                map["scopePolicy"] = self.scopePolicy?.toMap()
            }
            if self.serviceNames != nil {
                map["serviceNames"] = self.serviceNames!
            }
            if self.source != nil {
                map["source"] = self.source?.toMap()
            }
            if self.sourceStatus != nil {
                map["sourceStatus"] = self.sourceStatus?.toMap()
            }
            if self.storageModes != nil {
                map["storageModes"] = self.storageModes!
            }
            if self.storagePolicy != nil {
                map["storagePolicy"] = self.storagePolicy?.toMap()
            }
            if self.strategyVersion != nil {
                map["strategyVersion"] = self.strategyVersion!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["audit"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.Audit()
                model.fromMap(value)
                self.audit = model
            }
            if let value = dict["auditLogStore"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.AuditLogStore()
                model.fromMap(value)
                self.auditLogStore = model
            }
            if let value = dict["extractionPolicies"] as? [Any?] {
                var tmp : [GetContextStoreResponseBody.Config.ExtractionPolicies] = []
                for v in value {
                    if v != nil {
                        var model = GetContextStoreResponseBody.Config.ExtractionPolicies()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.extractionPolicies = tmp
            }
            if let value = dict["extractionPolicy"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.ExtractionPolicy()
                model.fromMap(value)
                self.extractionPolicy = model
            }
            if let value = dict["innerSource"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.InnerSource()
                model.fromMap(value)
                self.innerSource = model
            }
            if let value = dict["metadataField"] as? [String: String] {
                self.metadataField = value
            }
            if let value = dict["miningInterval"] as? String {
                self.miningInterval = value
            }
            if let value = dict["miningTaskName"] as? String {
                self.miningTaskName = value
            }
            if let value = dict["observability"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.Observability()
                model.fromMap(value)
                self.observability = model
            }
            if let value = dict["outputDataset"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.OutputDataset()
                model.fromMap(value)
                self.outputDataset = model
            }
            if let value = dict["runtimeRecallEnabled"] as? Bool {
                self.runtimeRecallEnabled = value
            }
            if let value = dict["runtimeRecallRevision"] as? Int64 {
                self.runtimeRecallRevision = value
            }
            if let value = dict["scopePolicy"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.ScopePolicy()
                model.fromMap(value)
                self.scopePolicy = model
            }
            if let value = dict["serviceNames"] as? [String] {
                self.serviceNames = value
            }
            if let value = dict["source"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.Source()
                model.fromMap(value)
                self.source = model
            }
            if let value = dict["sourceStatus"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.SourceStatus()
                model.fromMap(value)
                self.sourceStatus = model
            }
            if let value = dict["storageModes"] as? [String] {
                self.storageModes = value
            }
            if let value = dict["storagePolicy"] as? [String: Any?] {
                var model = GetContextStoreResponseBody.Config.StoragePolicy()
                model.fromMap(value)
                self.storagePolicy = model
            }
            if let value = dict["strategyVersion"] as? Int32 {
                self.strategyVersion = value
            }
        }
    }
    public var agentSpace: String?

    public var config: GetContextStoreResponseBody.Config?

    public var contextStoreName: String?

    public var contextType: String?

    public var createTime: String?

    public var description_: String?

    public var regionId: String?

    public var requestId: String?

    public var status: String?

    public var updateTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.config?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.config != nil {
            map["config"] = self.config?.toMap()
        }
        if self.contextStoreName != nil {
            map["contextStoreName"] = self.contextStoreName!
        }
        if self.contextType != nil {
            map["contextType"] = self.contextType!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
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
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["config"] as? [String: Any?] {
            var model = GetContextStoreResponseBody.Config()
            model.fromMap(value)
            self.config = model
        }
        if let value = dict["contextStoreName"] as? String {
            self.contextStoreName = value
        }
        if let value = dict["contextType"] as? String {
            self.contextType = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class GetContextStoreResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetContextStoreResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetContextStoreResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetContextStoreAPIKeyRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetContextStoreAPIKeyResponseBody : Tea.TeaModel {
    public var agentSpace: String?

    public var apiKey: String?

    public var contextStoreName: String?

    public var createTime: String?

    public var name: String?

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
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.apiKey != nil {
            map["apiKey"] = self.apiKey!
        }
        if self.contextStoreName != nil {
            map["contextStoreName"] = self.contextStoreName!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["apiKey"] as? String {
            self.apiKey = value
        }
        if let value = dict["contextStoreName"] as? String {
            self.contextStoreName = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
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
    }
}

public class GetContextStoreAPIKeyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetContextStoreAPIKeyResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetContextStoreAPIKeyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDatasetRequest : Tea.TeaModel {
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

public class GetDatasetResponseBody : Tea.TeaModel {
    public var agentSpace: String?

    public var createTime: String?

    public var datasetName: String?

    public var description_: String?

    public var isFavorite: Bool?

    public var labels: [String: [String]]?

    public var regionId: String?

    public var requestId: String?

    public var schema: [String: IndexKey]?

    public var ttlDays: Int32?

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
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.datasetName != nil {
            map["datasetName"] = self.datasetName!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.isFavorite != nil {
            map["isFavorite"] = self.isFavorite!
        }
        if self.labels != nil {
            map["labels"] = self.labels!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.schema != nil {
            var tmp : [String: Any] = [:]
            for (k, v) in self.schema! {
                tmp[k] = v.toMap()
            }
            map["schema"] = tmp
        }
        if self.ttlDays != nil {
            map["ttlDays"] = self.ttlDays!
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["datasetName"] as? String {
            self.datasetName = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["isFavorite"] as? Bool {
            self.isFavorite = value
        }
        if let value = dict["labels"] as? [String: [String]] {
            self.labels = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["schema"] as? [String: Any?] {
            var tmp : [String: IndexKey] = [:]
            for (k, v) in value {
                if v != nil {
                    var model = IndexKey()
                    model.fromMap(v as? [String: Any?])
                    tmp[k] = model
                }
            }
            self.schema = tmp
        }
        if let value = dict["ttlDays"] as? Int32 {
            self.ttlDays = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class GetDatasetResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDatasetResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetDatasetResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetEvaluationRunRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetEvaluationRunResponseBody : Tea.TeaModel {
    public class EvaluatorProgress : Tea.TeaModel {
        public var evaluatorName: String?

        public var failedCount: Int32?

        public var successCount: Int32?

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
            if self.evaluatorName != nil {
                map["evaluatorName"] = self.evaluatorName!
            }
            if self.failedCount != nil {
                map["failedCount"] = self.failedCount!
            }
            if self.successCount != nil {
                map["successCount"] = self.successCount!
            }
            if self.totalCount != nil {
                map["totalCount"] = self.totalCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["evaluatorName"] as? String {
                self.evaluatorName = value
            }
            if let value = dict["failedCount"] as? Int32 {
                self.failedCount = value
            }
            if let value = dict["successCount"] as? Int32 {
                self.successCount = value
            }
            if let value = dict["totalCount"] as? Int32 {
                self.totalCount = value
            }
        }
    }
    public var createdAt: Int64?

    public var dataEndTime: Int64?

    public var dataStartTime: Int64?

    public var evaluatorProgress: [GetEvaluationRunResponseBody.EvaluatorProgress]?

    public var evaluators: String?

    public var failedCount: Int32?

    public var qualityMetrics: [String: Any]?

    public var requestId: String?

    public var runId: String?

    public var runName: String?

    public var runType: String?

    public var status: String?

    public var successCount: Int32?

    public var taskId: String?

    public var totalCount: Int32?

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
        if self.dataEndTime != nil {
            map["dataEndTime"] = self.dataEndTime!
        }
        if self.dataStartTime != nil {
            map["dataStartTime"] = self.dataStartTime!
        }
        if self.evaluatorProgress != nil {
            var tmp : [Any] = []
            for k in self.evaluatorProgress! {
                tmp.append(k.toMap())
            }
            map["evaluatorProgress"] = tmp
        }
        if self.evaluators != nil {
            map["evaluators"] = self.evaluators!
        }
        if self.failedCount != nil {
            map["failedCount"] = self.failedCount!
        }
        if self.qualityMetrics != nil {
            map["qualityMetrics"] = self.qualityMetrics!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.runId != nil {
            map["runId"] = self.runId!
        }
        if self.runName != nil {
            map["runName"] = self.runName!
        }
        if self.runType != nil {
            map["runType"] = self.runType!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.successCount != nil {
            map["successCount"] = self.successCount!
        }
        if self.taskId != nil {
            map["taskId"] = self.taskId!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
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
        if let value = dict["dataEndTime"] as? Int64 {
            self.dataEndTime = value
        }
        if let value = dict["dataStartTime"] as? Int64 {
            self.dataStartTime = value
        }
        if let value = dict["evaluatorProgress"] as? [Any?] {
            var tmp : [GetEvaluationRunResponseBody.EvaluatorProgress] = []
            for v in value {
                if v != nil {
                    var model = GetEvaluationRunResponseBody.EvaluatorProgress()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluatorProgress = tmp
        }
        if let value = dict["evaluators"] as? String {
            self.evaluators = value
        }
        if let value = dict["failedCount"] as? Int32 {
            self.failedCount = value
        }
        if let value = dict["qualityMetrics"] as? [String: Any] {
            self.qualityMetrics = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["runId"] as? String {
            self.runId = value
        }
        if let value = dict["runName"] as? String {
            self.runName = value
        }
        if let value = dict["runType"] as? String {
            self.runType = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["successCount"] as? Int32 {
            self.successCount = value
        }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class GetEvaluationRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetEvaluationRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetEvaluationRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetEvaluationTaskRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetEvaluationTaskResponseBody : Tea.TeaModel {
    public var agentSpace: String?

    public var channel: String?

    public var config: [String: String]?

    public var createdAt: Int64?

    public var dataFilter: String?

    public var dataType: String?

    public var description_: String?

    public var evaluators: [Evaluator]?

    public var qualityMetrics: [String: Any]?

    public var regionId: String?

    public var requestId: String?

    public var runStrategyConfig: RunStrategies?

    public var status: String?

    public var tags: [String: String]?

    public var taskId: String?

    public var taskMode: String?

    public var taskName: String?

    public var updatedAt: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.runStrategyConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.channel != nil {
            map["channel"] = self.channel!
        }
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.dataFilter != nil {
            map["dataFilter"] = self.dataFilter!
        }
        if self.dataType != nil {
            map["dataType"] = self.dataType!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.evaluators != nil {
            var tmp : [Any] = []
            for k in self.evaluators! {
                tmp.append(k.toMap())
            }
            map["evaluators"] = tmp
        }
        if self.qualityMetrics != nil {
            map["qualityMetrics"] = self.qualityMetrics!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.runStrategyConfig != nil {
            map["runStrategyConfig"] = self.runStrategyConfig?.toMap()
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tags != nil {
            map["tags"] = self.tags!
        }
        if self.taskId != nil {
            map["taskId"] = self.taskId!
        }
        if self.taskMode != nil {
            map["taskMode"] = self.taskMode!
        }
        if self.taskName != nil {
            map["taskName"] = self.taskName!
        }
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["config"] as? [String: String] {
            self.config = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["dataFilter"] as? String {
            self.dataFilter = value
        }
        if let value = dict["dataType"] as? String {
            self.dataType = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["evaluators"] as? [Any?] {
            var tmp : [Evaluator] = []
            for v in value {
                if v != nil {
                    var model = Evaluator()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluators = tmp
        }
        if let value = dict["qualityMetrics"] as? [String: Any] {
            self.qualityMetrics = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["runStrategyConfig"] as? [String: Any?] {
            var model = RunStrategies()
            model.fromMap(value)
            self.runStrategyConfig = model
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tags"] as? [String: String] {
            self.tags = value
        }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
        if let value = dict["taskMode"] as? String {
            self.taskMode = value
        }
        if let value = dict["taskName"] as? String {
            self.taskName = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class GetEvaluationTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetEvaluationTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetEvaluationTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetEvaluatorRequest : Tea.TeaModel {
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

public class GetEvaluatorResponseBody : Tea.TeaModel {
    public class Evaluator : Tea.TeaModel {
        public class Skills : Tea.TeaModel {
            public var currentVersion: String?

            public var description_: String?

            public var displayName: String?

            public var enable: Bool?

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
                if self.currentVersion != nil {
                    map["currentVersion"] = self.currentVersion!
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
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["currentVersion"] as? String {
                    self.currentVersion = value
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
            }
        }
        public class Versions : Tea.TeaModel {
            public var createdAt: Int64?

            public var selectable: Bool?

            public var status: String?

            public var updatedAt: Int64?

            public var version: String?

            public var versionDescription: String?

            public override init() {
                super.init()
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
                if self.selectable != nil {
                    map["selectable"] = self.selectable!
                }
                if self.status != nil {
                    map["status"] = self.status!
                }
                if self.updatedAt != nil {
                    map["updatedAt"] = self.updatedAt!
                }
                if self.version != nil {
                    map["version"] = self.version!
                }
                if self.versionDescription != nil {
                    map["versionDescription"] = self.versionDescription!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["createdAt"] as? Int64 {
                    self.createdAt = value
                }
                if let value = dict["selectable"] as? Bool {
                    self.selectable = value
                }
                if let value = dict["status"] as? String {
                    self.status = value
                }
                if let value = dict["updatedAt"] as? Int64 {
                    self.updatedAt = value
                }
                if let value = dict["version"] as? String {
                    self.version = value
                }
                if let value = dict["versionDescription"] as? String {
                    self.versionDescription = value
                }
            }
        }
        public var agentSpace: String?

        public var annotations: [String]?

        public var config: [String: Any]?

        public var createdAt: Int64?

        public var currentVersion: String?

        public var description_: String?

        public var displayName: String?

        public var latestVersion: String?

        public var metricName: String?

        public var name: String?

        public var properties: [String: Any]?

        public var selectable: Bool?

        public var skills: [GetEvaluatorResponseBody.Evaluator.Skills]?

        public var status: String?

        public var type: String?

        public var updatedAt: Int64?

        public var versions: [GetEvaluatorResponseBody.Evaluator.Versions]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.agentSpace != nil {
                map["agentSpace"] = self.agentSpace!
            }
            if self.annotations != nil {
                map["annotations"] = self.annotations!
            }
            if self.config != nil {
                map["config"] = self.config!
            }
            if self.createdAt != nil {
                map["createdAt"] = self.createdAt!
            }
            if self.currentVersion != nil {
                map["currentVersion"] = self.currentVersion!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.latestVersion != nil {
                map["latestVersion"] = self.latestVersion!
            }
            if self.metricName != nil {
                map["metricName"] = self.metricName!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.properties != nil {
                map["properties"] = self.properties!
            }
            if self.selectable != nil {
                map["selectable"] = self.selectable!
            }
            if self.skills != nil {
                var tmp : [Any] = []
                for k in self.skills! {
                    tmp.append(k.toMap())
                }
                map["skills"] = tmp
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
            if self.versions != nil {
                var tmp : [Any] = []
                for k in self.versions! {
                    tmp.append(k.toMap())
                }
                map["versions"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["agentSpace"] as? String {
                self.agentSpace = value
            }
            if let value = dict["annotations"] as? [String] {
                self.annotations = value
            }
            if let value = dict["config"] as? [String: Any] {
                self.config = value
            }
            if let value = dict["createdAt"] as? Int64 {
                self.createdAt = value
            }
            if let value = dict["currentVersion"] as? String {
                self.currentVersion = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["latestVersion"] as? String {
                self.latestVersion = value
            }
            if let value = dict["metricName"] as? String {
                self.metricName = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["properties"] as? [String: Any] {
                self.properties = value
            }
            if let value = dict["selectable"] as? Bool {
                self.selectable = value
            }
            if let value = dict["skills"] as? [Any?] {
                var tmp : [GetEvaluatorResponseBody.Evaluator.Skills] = []
                for v in value {
                    if v != nil {
                        var model = GetEvaluatorResponseBody.Evaluator.Skills()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.skills = tmp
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
            if let value = dict["versions"] as? [Any?] {
                var tmp : [GetEvaluatorResponseBody.Evaluator.Versions] = []
                for v in value {
                    if v != nil {
                        var model = GetEvaluatorResponseBody.Evaluator.Versions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.versions = tmp
            }
        }
    }
    public var evaluator: GetEvaluatorResponseBody.Evaluator?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.evaluator?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.evaluator != nil {
            map["evaluator"] = self.evaluator?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["evaluator"] as? [String: Any?] {
            var model = GetEvaluatorResponseBody.Evaluator()
            model.fromMap(value)
            self.evaluator = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetEvaluatorResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetEvaluatorResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetEvaluatorResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetEvaluatorSkillRequest : Tea.TeaModel {
    public var agentSpace: String?

    public var evaluatorVersion: String?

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
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.evaluatorVersion != nil {
            map["evaluatorVersion"] = self.evaluatorVersion!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["evaluatorVersion"] as? String {
            self.evaluatorVersion = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
    }
}

public class GetEvaluatorSkillResponseBody : Tea.TeaModel {
    public class Skill : Tea.TeaModel {
        public class Files : Tea.TeaModel {
            public var content: String?

            public var name: String?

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
                if self.content != nil {
                    map["content"] = self.content!
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.remark != nil {
                    map["remark"] = self.remark!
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
                if let value = dict["remark"] as? String {
                    self.remark = value
                }
            }
        }
        public class Versions : Tea.TeaModel {
            public var createdAt: Int64?

            public var version: String?

            public var versionDescription: String?

            public override init() {
                super.init()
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
                if self.version != nil {
                    map["version"] = self.version!
                }
                if self.versionDescription != nil {
                    map["versionDescription"] = self.versionDescription!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["createdAt"] as? Int64 {
                    self.createdAt = value
                }
                if let value = dict["version"] as? String {
                    self.version = value
                }
                if let value = dict["versionDescription"] as? String {
                    self.versionDescription = value
                }
            }
        }
        public var createdAt: Int64?

        public var currentVersion: String?

        public var description_: String?

        public var displayName: String?

        public var enable: Bool?

        public var files: [GetEvaluatorSkillResponseBody.Skill.Files]?

        public var latestVersion: String?

        public var skillName: String?

        public var updatedAt: Int64?

        public var versions: [GetEvaluatorSkillResponseBody.Skill.Versions]?

        public override init() {
            super.init()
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
            if self.currentVersion != nil {
                map["currentVersion"] = self.currentVersion!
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
            if self.latestVersion != nil {
                map["latestVersion"] = self.latestVersion!
            }
            if self.skillName != nil {
                map["skillName"] = self.skillName!
            }
            if self.updatedAt != nil {
                map["updatedAt"] = self.updatedAt!
            }
            if self.versions != nil {
                var tmp : [Any] = []
                for k in self.versions! {
                    tmp.append(k.toMap())
                }
                map["versions"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["createdAt"] as? Int64 {
                self.createdAt = value
            }
            if let value = dict["currentVersion"] as? String {
                self.currentVersion = value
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
                var tmp : [GetEvaluatorSkillResponseBody.Skill.Files] = []
                for v in value {
                    if v != nil {
                        var model = GetEvaluatorSkillResponseBody.Skill.Files()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.files = tmp
            }
            if let value = dict["latestVersion"] as? String {
                self.latestVersion = value
            }
            if let value = dict["skillName"] as? String {
                self.skillName = value
            }
            if let value = dict["updatedAt"] as? Int64 {
                self.updatedAt = value
            }
            if let value = dict["versions"] as? [Any?] {
                var tmp : [GetEvaluatorSkillResponseBody.Skill.Versions] = []
                for v in value {
                    if v != nil {
                        var model = GetEvaluatorSkillResponseBody.Skill.Versions()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.versions = tmp
            }
        }
    }
    public var requestId: String?

    public var skill: GetEvaluatorSkillResponseBody.Skill?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.skill?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.skill != nil {
            map["skill"] = self.skill?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["skill"] as? [String: Any?] {
            var model = GetEvaluatorSkillResponseBody.Skill()
            model.fromMap(value)
            self.skill = model
        }
    }
}

public class GetEvaluatorSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetEvaluatorSkillResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetEvaluatorSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetExperimentPlanRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetExperimentPlanResponseBody : Tea.TeaModel {
    public var config: [String: Any]?

    public var createdAt: Int64?

    public var datasetId: String?

    public var description_: String?

    public var evaluators: [Evaluator]?

    public var experimentType: String?

    public var experiments: [ExperimentConfig]?

    public var input: [String: Any]?

    public var pipelineName: String?

    public var planId: String?

    public var planName: String?

    public var querySql: String?

    public var requestId: String?

    public var selectedItemIds: [String]?

    public var status: String?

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
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
        }
        if self.datasetId != nil {
            map["datasetId"] = self.datasetId!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.evaluators != nil {
            var tmp : [Any] = []
            for k in self.evaluators! {
                tmp.append(k.toMap())
            }
            map["evaluators"] = tmp
        }
        if self.experimentType != nil {
            map["experimentType"] = self.experimentType!
        }
        if self.experiments != nil {
            var tmp : [Any] = []
            for k in self.experiments! {
                tmp.append(k.toMap())
            }
            map["experiments"] = tmp
        }
        if self.input != nil {
            map["input"] = self.input!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.planId != nil {
            map["planId"] = self.planId!
        }
        if self.planName != nil {
            map["planName"] = self.planName!
        }
        if self.querySql != nil {
            map["querySql"] = self.querySql!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.selectedItemIds != nil {
            map["selectedItemIds"] = self.selectedItemIds!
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
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["createdAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["datasetId"] as? String {
            self.datasetId = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["evaluators"] as? [Any?] {
            var tmp : [Evaluator] = []
            for v in value {
                if v != nil {
                    var model = Evaluator()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluators = tmp
        }
        if let value = dict["experimentType"] as? String {
            self.experimentType = value
        }
        if let value = dict["experiments"] as? [Any?] {
            var tmp : [ExperimentConfig] = []
            for v in value {
                if v != nil {
                    var model = ExperimentConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.experiments = tmp
        }
        if let value = dict["input"] as? [String: Any] {
            self.input = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["planId"] as? String {
            self.planId = value
        }
        if let value = dict["planName"] as? String {
            self.planName = value
        }
        if let value = dict["querySql"] as? String {
            self.querySql = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["selectedItemIds"] as? [String] {
            self.selectedItemIds = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["updatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class GetExperimentPlanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetExperimentPlanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetExperimentPlanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetExperimentRunRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetExperimentRunResponseBody : Tea.TeaModel {
    public var record: ExperimentRecord?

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
        try self.record?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.record != nil {
            map["record"] = self.record?.toMap()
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
        if let value = dict["record"] as? [String: Any?] {
            var model = ExperimentRecord()
            model.fromMap(value)
            self.record = model
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetExperimentRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetExperimentRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetExperimentRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetGymRequest : Tea.TeaModel {
    public var includeAssets: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.includeAssets != nil {
            map["includeAssets"] = self.includeAssets!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["includeAssets"] as? Bool {
            self.includeAssets = value
        }
    }
}

public class GetGymResponseBody : Tea.TeaModel {
    public var gym: Gym?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.gym?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gym != nil {
            map["gym"] = self.gym?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["gym"] as? [String: Any?] {
            var model = Gym()
            model.fromMap(value)
            self.gym = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetGymResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetGymResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetGymResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetLoopieAgentRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetLoopieAgentResponseBody : Tea.TeaModel {
    public var createdAt: String?

    public var description_: String?

    public var name: String?

    public var requestId: String?

    public var updatedAt: String?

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
        if self.createdAt != nil {
            map["createdAt"] = self.createdAt!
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
        if self.updatedAt != nil {
            map["updatedAt"] = self.updatedAt!
        }
        if self.userId != nil {
            map["userId"] = self.userId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["createdAt"] as? String {
            self.createdAt = value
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
        if let value = dict["updatedAt"] as? String {
            self.updatedAt = value
        }
        if let value = dict["userId"] as? String {
            self.userId = value
        }
    }
}

public class GetLoopieAgentResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetLoopieAgentResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetLoopieAgentResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetLoopieArtifactDownloadUrlRequest : Tea.TeaModel {
    public var artifactPath: String?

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
        if self.artifactPath != nil {
            map["artifactPath"] = self.artifactPath!
        }
        if self.name != nil {
            map["name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["artifactPath"] as? String {
            self.artifactPath = value
        }
        if let value = dict["name"] as? String {
            self.name = value
        }
    }
}

public class GetLoopieArtifactDownloadUrlResponseBody : Tea.TeaModel {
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

public class GetLoopieArtifactDownloadUrlResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetLoopieArtifactDownloadUrlResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetLoopieArtifactDownloadUrlResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetLoopieThreadRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetLoopieThreadResponseBody : Tea.TeaModel {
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

    public var requestId: String?

    public var status: String?

    public var threadId: String?

    public var title: String?

    public var updateTime: String?

    public var variables: GetLoopieThreadResponseBody.Variables?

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
            var model = GetLoopieThreadResponseBody.Variables()
            model.fromMap(value)
            self.variables = model
        }
        if let value = dict["version"] as? Int64 {
            self.version = value
        }
    }
}

public class GetLoopieThreadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetLoopieThreadResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetLoopieThreadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetLoopieThreadDataRequest : Tea.TeaModel {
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

public class GetLoopieThreadDataResponseBody : Tea.TeaModel {
    public var data: [[String: Any]]?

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
            map["data"] = self.data!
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
        if let value = dict["data"] as? [[String: Any]] {
            self.data = value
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

public class GetLoopieThreadDataResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetLoopieThreadDataResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetLoopieThreadDataResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetOptimizationProjectRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetOptimizationProjectResponseBody : Tea.TeaModel {
    public var project: OptimizationProject?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.project?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.project != nil {
            map["project"] = self.project?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["project"] as? [String: Any?] {
            var model = OptimizationProject()
            model.fromMap(value)
            self.project = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetOptimizationProjectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetOptimizationProjectResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetOptimizationProjectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetOptimizeRunRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetOptimizeRunResponseBody : Tea.TeaModel {
    public var attemptCount: Int32?

    public var createTime: String?

    public var currentStage: String?

    public var errorCode: String?

    public var errorMessage: String?

    public var extra: [String: Any]?

    public var finishTime: String?

    public var maxAttempts: Int32?

    public var optimizeRunId: String?

    public var optimizeTaskName: String?

    public var progress: [String: Any]?

    public var requestId: String?

    public var startTime: String?

    public var status: String?

    public var trajectoryCount: Int64?

    public var triggerType: String?

    public var type: String?

    public var windowEndTime: Int64?

    public var windowStartTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.attemptCount != nil {
            map["attemptCount"] = self.attemptCount!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.currentStage != nil {
            map["currentStage"] = self.currentStage!
        }
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.extra != nil {
            map["extra"] = self.extra!
        }
        if self.finishTime != nil {
            map["finishTime"] = self.finishTime!
        }
        if self.maxAttempts != nil {
            map["maxAttempts"] = self.maxAttempts!
        }
        if self.optimizeRunId != nil {
            map["optimizeRunId"] = self.optimizeRunId!
        }
        if self.optimizeTaskName != nil {
            map["optimizeTaskName"] = self.optimizeTaskName!
        }
        if self.progress != nil {
            map["progress"] = self.progress!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.trajectoryCount != nil {
            map["trajectoryCount"] = self.trajectoryCount!
        }
        if self.triggerType != nil {
            map["triggerType"] = self.triggerType!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        if self.windowEndTime != nil {
            map["windowEndTime"] = self.windowEndTime!
        }
        if self.windowStartTime != nil {
            map["windowStartTime"] = self.windowStartTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["attemptCount"] as? Int32 {
            self.attemptCount = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["currentStage"] as? String {
            self.currentStage = value
        }
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["extra"] as? [String: Any] {
            self.extra = value
        }
        if let value = dict["finishTime"] as? String {
            self.finishTime = value
        }
        if let value = dict["maxAttempts"] as? Int32 {
            self.maxAttempts = value
        }
        if let value = dict["optimizeRunId"] as? String {
            self.optimizeRunId = value
        }
        if let value = dict["optimizeTaskName"] as? String {
            self.optimizeTaskName = value
        }
        if let value = dict["progress"] as? [String: Any] {
            self.progress = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["trajectoryCount"] as? Int64 {
            self.trajectoryCount = value
        }
        if let value = dict["triggerType"] as? String {
            self.triggerType = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["windowEndTime"] as? Int64 {
            self.windowEndTime = value
        }
        if let value = dict["windowStartTime"] as? Int64 {
            self.windowStartTime = value
        }
    }
}

public class GetOptimizeRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetOptimizeRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetOptimizeRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetOptimizeTaskRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetOptimizeTaskResponseBody : Tea.TeaModel {
    public var checkpoint: [String: Any]?

    public var config: [String: Any]?

    public var createTime: String?

    public var nextTriggerTime: String?

    public var optimizeTaskName: String?

    public var regionId: String?

    public var requestId: String?

    public var status: String?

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
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.checkpoint != nil {
            map["checkpoint"] = self.checkpoint!
        }
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.nextTriggerTime != nil {
            map["nextTriggerTime"] = self.nextTriggerTime!
        }
        if self.optimizeTaskName != nil {
            map["optimizeTaskName"] = self.optimizeTaskName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.status != nil {
            map["status"] = self.status!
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
        if let value = dict["checkpoint"] as? [String: Any] {
            self.checkpoint = value
        }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["nextTriggerTime"] as? String {
            self.nextTriggerTime = value
        }
        if let value = dict["optimizeTaskName"] as? String {
            self.optimizeTaskName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class GetOptimizeTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetOptimizeTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetOptimizeTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPipelineRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetPipelineResponseBody : Tea.TeaModel {
    public class ExecutePolicy : Tea.TeaModel {
        public class Continuous : Tea.TeaModel {
            public var fromTime: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
            }
        }
        public class RunOnce : Tea.TeaModel {
            public var fromTime: Int64?

            public var toTime: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                if self.toTime != nil {
                    map["toTime"] = self.toTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
                if let value = dict["toTime"] as? Int64 {
                    self.toTime = value
                }
            }
        }
        public class Scheduled : Tea.TeaModel {
            public var dataWindow: String?

            public var fromTime: Int64?

            public var interval: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.dataWindow != nil {
                    map["dataWindow"] = self.dataWindow!
                }
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                if self.interval != nil {
                    map["interval"] = self.interval!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dataWindow"] as? String {
                    self.dataWindow = value
                }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
                if let value = dict["interval"] as? String {
                    self.interval = value
                }
            }
        }
        public var continuous: GetPipelineResponseBody.ExecutePolicy.Continuous?

        public var mode: String?

        public var runOnce: GetPipelineResponseBody.ExecutePolicy.RunOnce?

        public var scheduled: GetPipelineResponseBody.ExecutePolicy.Scheduled?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.continuous?.validate()
            try self.runOnce?.validate()
            try self.scheduled?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.continuous != nil {
                map["continuous"] = self.continuous?.toMap()
            }
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.runOnce != nil {
                map["runOnce"] = self.runOnce?.toMap()
            }
            if self.scheduled != nil {
                map["scheduled"] = self.scheduled?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["continuous"] as? [String: Any?] {
                var model = GetPipelineResponseBody.ExecutePolicy.Continuous()
                model.fromMap(value)
                self.continuous = model
            }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["runOnce"] as? [String: Any?] {
                var model = GetPipelineResponseBody.ExecutePolicy.RunOnce()
                model.fromMap(value)
                self.runOnce = model
            }
            if let value = dict["scheduled"] as? [String: Any?] {
                var model = GetPipelineResponseBody.ExecutePolicy.Scheduled()
                model.fromMap(value)
                self.scheduled = model
            }
        }
    }
    public class Pipeline : Tea.TeaModel {
        public class Nodes : Tea.TeaModel {
            public var id: String?

            public var parameters: [String: Any]?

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
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.parameters != nil {
                    map["parameters"] = self.parameters!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["parameters"] as? [String: Any] {
                    self.parameters = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var nodes: [GetPipelineResponseBody.Pipeline.Nodes]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.nodes != nil {
                var tmp : [Any] = []
                for k in self.nodes! {
                    tmp.append(k.toMap())
                }
                map["nodes"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["nodes"] as? [Any?] {
                var tmp : [GetPipelineResponseBody.Pipeline.Nodes] = []
                for v in value {
                    if v != nil {
                        var model = GetPipelineResponseBody.Pipeline.Nodes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.nodes = tmp
            }
        }
    }
    public class Sink : Tea.TeaModel {
        public class Condition : Tea.TeaModel {
            public class DefaultSink : Tea.TeaModel {
                public class Dataset : Tea.TeaModel {
                    public var agentSpace: String?

                    public var dataset: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.agentSpace != nil {
                            map["agentSpace"] = self.agentSpace!
                        }
                        if self.dataset != nil {
                            map["dataset"] = self.dataset!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentSpace"] as? String {
                            self.agentSpace = value
                        }
                        if let value = dict["dataset"] as? String {
                            self.dataset = value
                        }
                    }
                }
                public var dataset: GetPipelineResponseBody.Sink.Condition.DefaultSink.Dataset?

                public var type: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.dataset?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.dataset != nil {
                        map["dataset"] = self.dataset?.toMap()
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["dataset"] as? [String: Any?] {
                        var model = GetPipelineResponseBody.Sink.Condition.DefaultSink.Dataset()
                        model.fromMap(value)
                        self.dataset = model
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public class Routes : Tea.TeaModel {
                public class Sink : Tea.TeaModel {
                    public class Dataset : Tea.TeaModel {
                        public var agentSpace: String?

                        public var dataset: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.agentSpace != nil {
                                map["agentSpace"] = self.agentSpace!
                            }
                            if self.dataset != nil {
                                map["dataset"] = self.dataset!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["agentSpace"] as? String {
                                self.agentSpace = value
                            }
                            if let value = dict["dataset"] as? String {
                                self.dataset = value
                            }
                        }
                    }
                    public var dataset: GetPipelineResponseBody.Sink.Condition.Routes.Sink.Dataset?

                    public var type: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.dataset?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.dataset != nil {
                            map["dataset"] = self.dataset?.toMap()
                        }
                        if self.type != nil {
                            map["type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["dataset"] as? [String: Any?] {
                            var model = GetPipelineResponseBody.Sink.Condition.Routes.Sink.Dataset()
                            model.fromMap(value)
                            self.dataset = model
                        }
                        if let value = dict["type"] as? String {
                            self.type = value
                        }
                    }
                }
                public var expression: String?

                public var id: String?

                public var sink: GetPipelineResponseBody.Sink.Condition.Routes.Sink?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.sink?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.expression != nil {
                        map["expression"] = self.expression!
                    }
                    if self.id != nil {
                        map["id"] = self.id!
                    }
                    if self.sink != nil {
                        map["sink"] = self.sink?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["expression"] as? String {
                        self.expression = value
                    }
                    if let value = dict["id"] as? String {
                        self.id = value
                    }
                    if let value = dict["sink"] as? [String: Any?] {
                        var model = GetPipelineResponseBody.Sink.Condition.Routes.Sink()
                        model.fromMap(value)
                        self.sink = model
                    }
                }
            }
            public var defaultSink: GetPipelineResponseBody.Sink.Condition.DefaultSink?

            public var matchMode: String?

            public var routes: [GetPipelineResponseBody.Sink.Condition.Routes]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.defaultSink?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.defaultSink != nil {
                    map["defaultSink"] = self.defaultSink?.toMap()
                }
                if self.matchMode != nil {
                    map["matchMode"] = self.matchMode!
                }
                if self.routes != nil {
                    var tmp : [Any] = []
                    for k in self.routes! {
                        tmp.append(k.toMap())
                    }
                    map["routes"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["defaultSink"] as? [String: Any?] {
                    var model = GetPipelineResponseBody.Sink.Condition.DefaultSink()
                    model.fromMap(value)
                    self.defaultSink = model
                }
                if let value = dict["matchMode"] as? String {
                    self.matchMode = value
                }
                if let value = dict["routes"] as? [Any?] {
                    var tmp : [GetPipelineResponseBody.Sink.Condition.Routes] = []
                    for v in value {
                        if v != nil {
                            var model = GetPipelineResponseBody.Sink.Condition.Routes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.routes = tmp
                }
            }
        }
        public class Dataset : Tea.TeaModel {
            public var agentSpace: String?

            public var dataset: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentSpace != nil {
                    map["agentSpace"] = self.agentSpace!
                }
                if self.dataset != nil {
                    map["dataset"] = self.dataset!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["agentSpace"] as? String {
                    self.agentSpace = value
                }
                if let value = dict["dataset"] as? String {
                    self.dataset = value
                }
            }
        }
        public var condition: GetPipelineResponseBody.Sink.Condition?

        public var dataset: GetPipelineResponseBody.Sink.Dataset?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.condition?.validate()
            try self.dataset?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.condition != nil {
                map["condition"] = self.condition?.toMap()
            }
            if self.dataset != nil {
                map["dataset"] = self.dataset?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["condition"] as? [String: Any?] {
                var model = GetPipelineResponseBody.Sink.Condition()
                model.fromMap(value)
                self.condition = model
            }
            if let value = dict["dataset"] as? [String: Any?] {
                var model = GetPipelineResponseBody.Sink.Dataset()
                model.fromMap(value)
                self.dataset = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public class Source : Tea.TeaModel {
        public class Dataset : Tea.TeaModel {
            public var dataset: String?

            public var filter: String?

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
                if self.dataset != nil {
                    map["dataset"] = self.dataset!
                }
                if self.filter != nil {
                    map["filter"] = self.filter!
                }
                if self.version != nil {
                    map["version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dataset"] as? String {
                    self.dataset = value
                }
                if let value = dict["filter"] as? String {
                    self.filter = value
                }
                if let value = dict["version"] as? String {
                    self.version = value
                }
            }
        }
        public class InputFields : Tea.TeaModel {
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
        public class Logstore : Tea.TeaModel {
            public var logstore: String?

            public var project: String?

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
                if self.logstore != nil {
                    map["logstore"] = self.logstore!
                }
                if self.project != nil {
                    map["project"] = self.project!
                }
                if self.query != nil {
                    map["query"] = self.query!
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
                if let value = dict["query"] as? String {
                    self.query = value
                }
            }
        }
        public class Trajectory : Tea.TeaModel {
            public class Enrich : Tea.TeaModel {
                public var columns: [String]?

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
                    if self.columns != nil {
                        map["columns"] = self.columns!
                    }
                    if self.enabled != nil {
                        map["enabled"] = self.enabled!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["columns"] as? [String] {
                        self.columns = value
                    }
                    if let value = dict["enabled"] as? Bool {
                        self.enabled = value
                    }
                }
            }
            public var enrich: GetPipelineResponseBody.Source.Trajectory.Enrich?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.enrich?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enrich != nil {
                    map["enrich"] = self.enrich?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enrich"] as? [String: Any?] {
                    var model = GetPipelineResponseBody.Source.Trajectory.Enrich()
                    model.fromMap(value)
                    self.enrich = model
                }
            }
        }
        public var dataset: GetPipelineResponseBody.Source.Dataset?

        public var inputFields: [GetPipelineResponseBody.Source.InputFields]?

        public var logstore: GetPipelineResponseBody.Source.Logstore?

        public var oss: PipelineOssSource?

        public var trajectory: GetPipelineResponseBody.Source.Trajectory?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.dataset?.validate()
            try self.logstore?.validate()
            try self.oss?.validate()
            try self.trajectory?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.dataset != nil {
                map["dataset"] = self.dataset?.toMap()
            }
            if self.inputFields != nil {
                var tmp : [Any] = []
                for k in self.inputFields! {
                    tmp.append(k.toMap())
                }
                map["inputFields"] = tmp
            }
            if self.logstore != nil {
                map["logstore"] = self.logstore?.toMap()
            }
            if self.oss != nil {
                map["oss"] = self.oss?.toMap()
            }
            if self.trajectory != nil {
                map["trajectory"] = self.trajectory?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["dataset"] as? [String: Any?] {
                var model = GetPipelineResponseBody.Source.Dataset()
                model.fromMap(value)
                self.dataset = model
            }
            if let value = dict["inputFields"] as? [Any?] {
                var tmp : [GetPipelineResponseBody.Source.InputFields] = []
                for v in value {
                    if v != nil {
                        var model = GetPipelineResponseBody.Source.InputFields()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.inputFields = tmp
            }
            if let value = dict["logstore"] as? [String: Any?] {
                var model = GetPipelineResponseBody.Source.Logstore()
                model.fromMap(value)
                self.logstore = model
            }
            if let value = dict["oss"] as? [String: Any?] {
                var model = PipelineOssSource()
                model.fromMap(value)
                self.oss = model
            }
            if let value = dict["trajectory"] as? [String: Any?] {
                var model = GetPipelineResponseBody.Source.Trajectory()
                model.fromMap(value)
                self.trajectory = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var committedWatermark: Int64?

    public var createTime: String?

    public var description_: String?

    public var executePolicy: GetPipelineResponseBody.ExecutePolicy?

    public var lastRunId: String?

    public var lastRunStatus: String?

    public var nextTriggerTime: Int64?

    public var pipeline: GetPipelineResponseBody.Pipeline?

    public var pipelineKind: String?

    public var pipelineName: String?

    public var regionId: String?

    public var requestId: String?

    public var scheduleStatus: String?

    public var scheduleType: String?

    public var sink: GetPipelineResponseBody.Sink?

    public var source: GetPipelineResponseBody.Source?

    public var updateTime: String?

    public var version: Int32?

    public var workspace: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.executePolicy?.validate()
        try self.pipeline?.validate()
        try self.sink?.validate()
        try self.source?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.committedWatermark != nil {
            map["committedWatermark"] = self.committedWatermark!
        }
        if self.createTime != nil {
            map["createTime"] = self.createTime!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.executePolicy != nil {
            map["executePolicy"] = self.executePolicy?.toMap()
        }
        if self.lastRunId != nil {
            map["lastRunId"] = self.lastRunId!
        }
        if self.lastRunStatus != nil {
            map["lastRunStatus"] = self.lastRunStatus!
        }
        if self.nextTriggerTime != nil {
            map["nextTriggerTime"] = self.nextTriggerTime!
        }
        if self.pipeline != nil {
            map["pipeline"] = self.pipeline?.toMap()
        }
        if self.pipelineKind != nil {
            map["pipelineKind"] = self.pipelineKind!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.regionId != nil {
            map["regionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.scheduleStatus != nil {
            map["scheduleStatus"] = self.scheduleStatus!
        }
        if self.scheduleType != nil {
            map["scheduleType"] = self.scheduleType!
        }
        if self.sink != nil {
            map["sink"] = self.sink?.toMap()
        }
        if self.source != nil {
            map["source"] = self.source?.toMap()
        }
        if self.updateTime != nil {
            map["updateTime"] = self.updateTime!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        if self.workspace != nil {
            map["workspace"] = self.workspace!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["committedWatermark"] as? Int64 {
            self.committedWatermark = value
        }
        if let value = dict["createTime"] as? String {
            self.createTime = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["executePolicy"] as? [String: Any?] {
            var model = GetPipelineResponseBody.ExecutePolicy()
            model.fromMap(value)
            self.executePolicy = model
        }
        if let value = dict["lastRunId"] as? String {
            self.lastRunId = value
        }
        if let value = dict["lastRunStatus"] as? String {
            self.lastRunStatus = value
        }
        if let value = dict["nextTriggerTime"] as? Int64 {
            self.nextTriggerTime = value
        }
        if let value = dict["pipeline"] as? [String: Any?] {
            var model = GetPipelineResponseBody.Pipeline()
            model.fromMap(value)
            self.pipeline = model
        }
        if let value = dict["pipelineKind"] as? String {
            self.pipelineKind = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["regionId"] as? String {
            self.regionId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["scheduleStatus"] as? String {
            self.scheduleStatus = value
        }
        if let value = dict["scheduleType"] as? String {
            self.scheduleType = value
        }
        if let value = dict["sink"] as? [String: Any?] {
            var model = GetPipelineResponseBody.Sink()
            model.fromMap(value)
            self.sink = model
        }
        if let value = dict["source"] as? [String: Any?] {
            var model = GetPipelineResponseBody.Source()
            model.fromMap(value)
            self.source = model
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
        if let value = dict["version"] as? Int32 {
            self.version = value
        }
        if let value = dict["workspace"] as? String {
            self.workspace = value
        }
    }
}

public class GetPipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPipelineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPipelineDraftRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetPipelineDraftResponseBody : Tea.TeaModel {
    public var createTime: String?

    public var draftId: String?

    public var draftType: String?

    public var payload: Any?

    public var pipelineName: String?

    public var requestId: String?

    public var summary: Any?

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
        if self.draftId != nil {
            map["draftId"] = self.draftId!
        }
        if self.draftType != nil {
            map["draftType"] = self.draftType!
        }
        if self.payload != nil {
            map["payload"] = self.payload!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.summary != nil {
            map["summary"] = self.summary!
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
        if let value = dict["draftId"] as? String {
            self.draftId = value
        }
        if let value = dict["draftType"] as? String {
            self.draftType = value
        }
        if let value = dict["payload"] as? Any {
            self.payload = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["summary"] as? Any {
            self.summary = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class GetPipelineDraftResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPipelineDraftResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPipelineDraftResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPipelineRunRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetPipelineRunResponseBody : Tea.TeaModel {
    public class AsyncNodes : Tea.TeaModel {
        public var attempt: Int32?

        public var externalTaskId: String?

        public var failedCount: Int64?

        public var inputTokens: Int64?

        public var itemReadyCount: Int64?

        public var lastError: String?

        public var nodeExecutionId: String?

        public var nodeId: String?

        public var nodeType: String?

        public var outputTokens: Int64?

        public var recordCount: Int64?

        public var routed: Bool?

        public var signalType: String?

        public var startAttempts: Int32?

        public var status: String?

        public var taskVersion: Int32?

        public var totalTokens: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.attempt != nil {
                map["attempt"] = self.attempt!
            }
            if self.externalTaskId != nil {
                map["externalTaskId"] = self.externalTaskId!
            }
            if self.failedCount != nil {
                map["failedCount"] = self.failedCount!
            }
            if self.inputTokens != nil {
                map["inputTokens"] = self.inputTokens!
            }
            if self.itemReadyCount != nil {
                map["itemReadyCount"] = self.itemReadyCount!
            }
            if self.lastError != nil {
                map["lastError"] = self.lastError!
            }
            if self.nodeExecutionId != nil {
                map["nodeExecutionId"] = self.nodeExecutionId!
            }
            if self.nodeId != nil {
                map["nodeId"] = self.nodeId!
            }
            if self.nodeType != nil {
                map["nodeType"] = self.nodeType!
            }
            if self.outputTokens != nil {
                map["outputTokens"] = self.outputTokens!
            }
            if self.recordCount != nil {
                map["recordCount"] = self.recordCount!
            }
            if self.routed != nil {
                map["routed"] = self.routed!
            }
            if self.signalType != nil {
                map["signalType"] = self.signalType!
            }
            if self.startAttempts != nil {
                map["startAttempts"] = self.startAttempts!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.taskVersion != nil {
                map["taskVersion"] = self.taskVersion!
            }
            if self.totalTokens != nil {
                map["totalTokens"] = self.totalTokens!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["attempt"] as? Int32 {
                self.attempt = value
            }
            if let value = dict["externalTaskId"] as? String {
                self.externalTaskId = value
            }
            if let value = dict["failedCount"] as? Int64 {
                self.failedCount = value
            }
            if let value = dict["inputTokens"] as? Int64 {
                self.inputTokens = value
            }
            if let value = dict["itemReadyCount"] as? Int64 {
                self.itemReadyCount = value
            }
            if let value = dict["lastError"] as? String {
                self.lastError = value
            }
            if let value = dict["nodeExecutionId"] as? String {
                self.nodeExecutionId = value
            }
            if let value = dict["nodeId"] as? String {
                self.nodeId = value
            }
            if let value = dict["nodeType"] as? String {
                self.nodeType = value
            }
            if let value = dict["outputTokens"] as? Int64 {
                self.outputTokens = value
            }
            if let value = dict["recordCount"] as? Int64 {
                self.recordCount = value
            }
            if let value = dict["routed"] as? Bool {
                self.routed = value
            }
            if let value = dict["signalType"] as? String {
                self.signalType = value
            }
            if let value = dict["startAttempts"] as? Int32 {
                self.startAttempts = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["taskVersion"] as? Int32 {
                self.taskVersion = value
            }
            if let value = dict["totalTokens"] as? Int64 {
                self.totalTokens = value
            }
        }
    }
    public class Backfill : Tea.TeaModel {
        public var backfillId: String?

        public var keyColumns: [String]?

        public var onConflict: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.backfillId != nil {
                map["backfillId"] = self.backfillId!
            }
            if self.keyColumns != nil {
                map["keyColumns"] = self.keyColumns!
            }
            if self.onConflict != nil {
                map["onConflict"] = self.onConflict!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["backfillId"] as? String {
                self.backfillId = value
            }
            if let value = dict["keyColumns"] as? [String] {
                self.keyColumns = value
            }
            if let value = dict["onConflict"] as? String {
                self.onConflict = value
            }
        }
    }
    public class BackfillStats : Tea.TeaModel {
        public var conflicts: Int64?

        public var inserted: Int64?

        public var skipped: Int64?

        public var unconfirmed: Int64?

        public var updated: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.conflicts != nil {
                map["conflicts"] = self.conflicts!
            }
            if self.inserted != nil {
                map["inserted"] = self.inserted!
            }
            if self.skipped != nil {
                map["skipped"] = self.skipped!
            }
            if self.unconfirmed != nil {
                map["unconfirmed"] = self.unconfirmed!
            }
            if self.updated != nil {
                map["updated"] = self.updated!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["conflicts"] as? Int64 {
                self.conflicts = value
            }
            if let value = dict["inserted"] as? Int64 {
                self.inserted = value
            }
            if let value = dict["skipped"] as? Int64 {
                self.skipped = value
            }
            if let value = dict["unconfirmed"] as? Int64 {
                self.unconfirmed = value
            }
            if let value = dict["updated"] as? Int64 {
                self.updated = value
            }
        }
    }
    public class NodeExecutions : Tea.TeaModel {
        public class InputRef : Tea.TeaModel {
            public var boundary: String?

            public var digest: String?

            public var kind: String?

            public var owner: String?

            public var resource: String?

            public var schemaVersion: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.boundary != nil {
                    map["boundary"] = self.boundary!
                }
                if self.digest != nil {
                    map["digest"] = self.digest!
                }
                if self.kind != nil {
                    map["kind"] = self.kind!
                }
                if self.owner != nil {
                    map["owner"] = self.owner!
                }
                if self.resource != nil {
                    map["resource"] = self.resource!
                }
                if self.schemaVersion != nil {
                    map["schemaVersion"] = self.schemaVersion!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["boundary"] as? String {
                    self.boundary = value
                }
                if let value = dict["digest"] as? String {
                    self.digest = value
                }
                if let value = dict["kind"] as? String {
                    self.kind = value
                }
                if let value = dict["owner"] as? String {
                    self.owner = value
                }
                if let value = dict["resource"] as? String {
                    self.resource = value
                }
                if let value = dict["schemaVersion"] as? String {
                    self.schemaVersion = value
                }
            }
        }
        public class OutputRef : Tea.TeaModel {
            public var boundary: String?

            public var digest: String?

            public var kind: String?

            public var owner: String?

            public var resource: String?

            public var schemaVersion: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.boundary != nil {
                    map["boundary"] = self.boundary!
                }
                if self.digest != nil {
                    map["digest"] = self.digest!
                }
                if self.kind != nil {
                    map["kind"] = self.kind!
                }
                if self.owner != nil {
                    map["owner"] = self.owner!
                }
                if self.resource != nil {
                    map["resource"] = self.resource!
                }
                if self.schemaVersion != nil {
                    map["schemaVersion"] = self.schemaVersion!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["boundary"] as? String {
                    self.boundary = value
                }
                if let value = dict["digest"] as? String {
                    self.digest = value
                }
                if let value = dict["kind"] as? String {
                    self.kind = value
                }
                if let value = dict["owner"] as? String {
                    self.owner = value
                }
                if let value = dict["resource"] as? String {
                    self.resource = value
                }
                if let value = dict["schemaVersion"] as? String {
                    self.schemaVersion = value
                }
            }
        }
        public var attempt: Int32?

        public var completionEventId: String?

        public var errorCode: String?

        public var errorMessage: String?

        public var externalTaskId: String?

        public var finishedAtTime: String?

        public var inputCount: Int64?

        public var inputRef: GetPipelineRunResponseBody.NodeExecutions.InputRef?

        public var mode: String?

        public var nodeExecutionId: String?

        public var nodeId: String?

        public var nodeType: String?

        public var order: Int32?

        public var outputCount: Int64?

        public var outputRef: GetPipelineRunResponseBody.NodeExecutions.OutputRef?

        public var outputStartResource: String?

        public var outputStartSeq: Int64?

        public var runId: String?

        public var startedAtTime: String?

        public var status: String?

        public var taskVersion: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.inputRef?.validate()
            try self.outputRef?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.attempt != nil {
                map["attempt"] = self.attempt!
            }
            if self.completionEventId != nil {
                map["completionEventId"] = self.completionEventId!
            }
            if self.errorCode != nil {
                map["errorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["errorMessage"] = self.errorMessage!
            }
            if self.externalTaskId != nil {
                map["externalTaskId"] = self.externalTaskId!
            }
            if self.finishedAtTime != nil {
                map["finishedAtTime"] = self.finishedAtTime!
            }
            if self.inputCount != nil {
                map["inputCount"] = self.inputCount!
            }
            if self.inputRef != nil {
                map["inputRef"] = self.inputRef?.toMap()
            }
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.nodeExecutionId != nil {
                map["nodeExecutionId"] = self.nodeExecutionId!
            }
            if self.nodeId != nil {
                map["nodeId"] = self.nodeId!
            }
            if self.nodeType != nil {
                map["nodeType"] = self.nodeType!
            }
            if self.order != nil {
                map["order"] = self.order!
            }
            if self.outputCount != nil {
                map["outputCount"] = self.outputCount!
            }
            if self.outputRef != nil {
                map["outputRef"] = self.outputRef?.toMap()
            }
            if self.outputStartResource != nil {
                map["outputStartResource"] = self.outputStartResource!
            }
            if self.outputStartSeq != nil {
                map["outputStartSeq"] = self.outputStartSeq!
            }
            if self.runId != nil {
                map["runId"] = self.runId!
            }
            if self.startedAtTime != nil {
                map["startedAtTime"] = self.startedAtTime!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.taskVersion != nil {
                map["taskVersion"] = self.taskVersion!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["attempt"] as? Int32 {
                self.attempt = value
            }
            if let value = dict["completionEventId"] as? String {
                self.completionEventId = value
            }
            if let value = dict["errorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["errorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["externalTaskId"] as? String {
                self.externalTaskId = value
            }
            if let value = dict["finishedAtTime"] as? String {
                self.finishedAtTime = value
            }
            if let value = dict["inputCount"] as? Int64 {
                self.inputCount = value
            }
            if let value = dict["inputRef"] as? [String: Any?] {
                var model = GetPipelineRunResponseBody.NodeExecutions.InputRef()
                model.fromMap(value)
                self.inputRef = model
            }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["nodeExecutionId"] as? String {
                self.nodeExecutionId = value
            }
            if let value = dict["nodeId"] as? String {
                self.nodeId = value
            }
            if let value = dict["nodeType"] as? String {
                self.nodeType = value
            }
            if let value = dict["order"] as? Int32 {
                self.order = value
            }
            if let value = dict["outputCount"] as? Int64 {
                self.outputCount = value
            }
            if let value = dict["outputRef"] as? [String: Any?] {
                var model = GetPipelineRunResponseBody.NodeExecutions.OutputRef()
                model.fromMap(value)
                self.outputRef = model
            }
            if let value = dict["outputStartResource"] as? String {
                self.outputStartResource = value
            }
            if let value = dict["outputStartSeq"] as? Int64 {
                self.outputStartSeq = value
            }
            if let value = dict["runId"] as? String {
                self.runId = value
            }
            if let value = dict["startedAtTime"] as? String {
                self.startedAtTime = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["taskVersion"] as? Int32 {
                self.taskVersion = value
            }
        }
    }
    public class PipelineSnapshot : Tea.TeaModel {
        public class Nodes : Tea.TeaModel {
            public var id: String?

            public var parameters: [String: Any]?

            public var path: String?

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
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.parameters != nil {
                    map["parameters"] = self.parameters!
                }
                if self.path != nil {
                    map["path"] = self.path!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["parameters"] as? [String: Any] {
                    self.parameters = value
                }
                if let value = dict["path"] as? String {
                    self.path = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var nodes: [GetPipelineRunResponseBody.PipelineSnapshot.Nodes]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.nodes != nil {
                var tmp : [Any] = []
                for k in self.nodes! {
                    tmp.append(k.toMap())
                }
                map["nodes"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["nodes"] as? [Any?] {
                var tmp : [GetPipelineRunResponseBody.PipelineSnapshot.Nodes] = []
                for v in value {
                    if v != nil {
                        var model = GetPipelineRunResponseBody.PipelineSnapshot.Nodes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.nodes = tmp
            }
        }
    }
    public var agentSpaceName: String?

    public var asyncNodes: [GetPipelineRunResponseBody.AsyncNodes]?

    public var attempt: Int32?

    public var backfill: GetPipelineRunResponseBody.Backfill?

    public var backfillStats: GetPipelineRunResponseBody.BackfillStats?

    public var errorCode: String?

    public var errorMessage: String?

    public var finishTime: String?

    public var fromTime: Int64?

    public var maxAttempts: Int32?

    public var nextRetryTime: String?

    public var nodeExecutions: [GetPipelineRunResponseBody.NodeExecutions]?

    public var pipelineName: String?

    public var pipelineSnapshot: GetPipelineRunResponseBody.PipelineSnapshot?

    public var requestId: String?

    public var results: [String: Any]?

    public var runId: String?

    public var startTime: String?

    public var stats: [String: Any]?

    public var status: String?

    public var taskVersion: Int32?

    public var toTime: Int64?

    public var totalCount: Int64?

    public var triggerTime: String?

    public var triggerType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.backfill?.validate()
        try self.backfillStats?.validate()
        try self.pipelineSnapshot?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpaceName != nil {
            map["agentSpaceName"] = self.agentSpaceName!
        }
        if self.asyncNodes != nil {
            var tmp : [Any] = []
            for k in self.asyncNodes! {
                tmp.append(k.toMap())
            }
            map["asyncNodes"] = tmp
        }
        if self.attempt != nil {
            map["attempt"] = self.attempt!
        }
        if self.backfill != nil {
            map["backfill"] = self.backfill?.toMap()
        }
        if self.backfillStats != nil {
            map["backfillStats"] = self.backfillStats?.toMap()
        }
        if self.errorCode != nil {
            map["errorCode"] = self.errorCode!
        }
        if self.errorMessage != nil {
            map["errorMessage"] = self.errorMessage!
        }
        if self.finishTime != nil {
            map["finishTime"] = self.finishTime!
        }
        if self.fromTime != nil {
            map["fromTime"] = self.fromTime!
        }
        if self.maxAttempts != nil {
            map["maxAttempts"] = self.maxAttempts!
        }
        if self.nextRetryTime != nil {
            map["nextRetryTime"] = self.nextRetryTime!
        }
        if self.nodeExecutions != nil {
            var tmp : [Any] = []
            for k in self.nodeExecutions! {
                tmp.append(k.toMap())
            }
            map["nodeExecutions"] = tmp
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.pipelineSnapshot != nil {
            map["pipelineSnapshot"] = self.pipelineSnapshot?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.results != nil {
            map["results"] = self.results!
        }
        if self.runId != nil {
            map["runId"] = self.runId!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.stats != nil {
            map["stats"] = self.stats!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.taskVersion != nil {
            map["taskVersion"] = self.taskVersion!
        }
        if self.toTime != nil {
            map["toTime"] = self.toTime!
        }
        if self.totalCount != nil {
            map["totalCount"] = self.totalCount!
        }
        if self.triggerTime != nil {
            map["triggerTime"] = self.triggerTime!
        }
        if self.triggerType != nil {
            map["triggerType"] = self.triggerType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpaceName"] as? String {
            self.agentSpaceName = value
        }
        if let value = dict["asyncNodes"] as? [Any?] {
            var tmp : [GetPipelineRunResponseBody.AsyncNodes] = []
            for v in value {
                if v != nil {
                    var model = GetPipelineRunResponseBody.AsyncNodes()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.asyncNodes = tmp
        }
        if let value = dict["attempt"] as? Int32 {
            self.attempt = value
        }
        if let value = dict["backfill"] as? [String: Any?] {
            var model = GetPipelineRunResponseBody.Backfill()
            model.fromMap(value)
            self.backfill = model
        }
        if let value = dict["backfillStats"] as? [String: Any?] {
            var model = GetPipelineRunResponseBody.BackfillStats()
            model.fromMap(value)
            self.backfillStats = model
        }
        if let value = dict["errorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["errorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["finishTime"] as? String {
            self.finishTime = value
        }
        if let value = dict["fromTime"] as? Int64 {
            self.fromTime = value
        }
        if let value = dict["maxAttempts"] as? Int32 {
            self.maxAttempts = value
        }
        if let value = dict["nextRetryTime"] as? String {
            self.nextRetryTime = value
        }
        if let value = dict["nodeExecutions"] as? [Any?] {
            var tmp : [GetPipelineRunResponseBody.NodeExecutions] = []
            for v in value {
                if v != nil {
                    var model = GetPipelineRunResponseBody.NodeExecutions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.nodeExecutions = tmp
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["pipelineSnapshot"] as? [String: Any?] {
            var model = GetPipelineRunResponseBody.PipelineSnapshot()
            model.fromMap(value)
            self.pipelineSnapshot = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["results"] as? [String: Any] {
            self.results = value
        }
        if let value = dict["runId"] as? String {
            self.runId = value
        }
        if let value = dict["startTime"] as? String {
            self.startTime = value
        }
        if let value = dict["stats"] as? [String: Any] {
            self.stats = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["taskVersion"] as? Int32 {
            self.taskVersion = value
        }
        if let value = dict["toTime"] as? Int64 {
            self.toTime = value
        }
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
        if let value = dict["triggerTime"] as? String {
            self.triggerTime = value
        }
        if let value = dict["triggerType"] as? String {
            self.triggerType = value
        }
    }
}

public class GetPipelineRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPipelineRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPipelineRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPipelineStatsRequest : Tea.TeaModel {
    public var endTime: Int64?

    public var granularity: String?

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
        if self.granularity != nil {
            map["granularity"] = self.granularity!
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
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
    }
}

public class GetPipelineStatsResponseBody : Tea.TeaModel {
    public class Summary : Tea.TeaModel {
        public var avgElapsedMs: Int64?

        public var cancelledRuns: Int64?

        public var committedWatermark: Int64?

        public var failedRuns: Int64?

        public var scheduleLagSeconds: Int64?

        public var succeededRuns: Int64?

        public var successRate: Double?

        public var totalOutputBytes: Int64?

        public var totalOutputRows: Int64?

        public var totalProcessedBytes: Int64?

        public var totalProcessedRows: Int64?

        public var totalRuns: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.avgElapsedMs != nil {
                map["avgElapsedMs"] = self.avgElapsedMs!
            }
            if self.cancelledRuns != nil {
                map["cancelledRuns"] = self.cancelledRuns!
            }
            if self.committedWatermark != nil {
                map["committedWatermark"] = self.committedWatermark!
            }
            if self.failedRuns != nil {
                map["failedRuns"] = self.failedRuns!
            }
            if self.scheduleLagSeconds != nil {
                map["scheduleLagSeconds"] = self.scheduleLagSeconds!
            }
            if self.succeededRuns != nil {
                map["succeededRuns"] = self.succeededRuns!
            }
            if self.successRate != nil {
                map["successRate"] = self.successRate!
            }
            if self.totalOutputBytes != nil {
                map["totalOutputBytes"] = self.totalOutputBytes!
            }
            if self.totalOutputRows != nil {
                map["totalOutputRows"] = self.totalOutputRows!
            }
            if self.totalProcessedBytes != nil {
                map["totalProcessedBytes"] = self.totalProcessedBytes!
            }
            if self.totalProcessedRows != nil {
                map["totalProcessedRows"] = self.totalProcessedRows!
            }
            if self.totalRuns != nil {
                map["totalRuns"] = self.totalRuns!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["avgElapsedMs"] as? Int64 {
                self.avgElapsedMs = value
            }
            if let value = dict["cancelledRuns"] as? Int64 {
                self.cancelledRuns = value
            }
            if let value = dict["committedWatermark"] as? Int64 {
                self.committedWatermark = value
            }
            if let value = dict["failedRuns"] as? Int64 {
                self.failedRuns = value
            }
            if let value = dict["scheduleLagSeconds"] as? Int64 {
                self.scheduleLagSeconds = value
            }
            if let value = dict["succeededRuns"] as? Int64 {
                self.succeededRuns = value
            }
            if let value = dict["successRate"] as? Double {
                self.successRate = value
            }
            if let value = dict["totalOutputBytes"] as? Int64 {
                self.totalOutputBytes = value
            }
            if let value = dict["totalOutputRows"] as? Int64 {
                self.totalOutputRows = value
            }
            if let value = dict["totalProcessedBytes"] as? Int64 {
                self.totalProcessedBytes = value
            }
            if let value = dict["totalProcessedRows"] as? Int64 {
                self.totalProcessedRows = value
            }
            if let value = dict["totalRuns"] as? Int64 {
                self.totalRuns = value
            }
        }
    }
    public class TimeSeries : Tea.TeaModel {
        public var avgElapsedMs: Int64?

        public var outputBytes: Int64?

        public var outputRows: Int64?

        public var processedBytes: Int64?

        public var processedRows: Int64?

        public var runs: Int64?

        public var succeededRuns: Int64?

        public var timestamp: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.avgElapsedMs != nil {
                map["avgElapsedMs"] = self.avgElapsedMs!
            }
            if self.outputBytes != nil {
                map["outputBytes"] = self.outputBytes!
            }
            if self.outputRows != nil {
                map["outputRows"] = self.outputRows!
            }
            if self.processedBytes != nil {
                map["processedBytes"] = self.processedBytes!
            }
            if self.processedRows != nil {
                map["processedRows"] = self.processedRows!
            }
            if self.runs != nil {
                map["runs"] = self.runs!
            }
            if self.succeededRuns != nil {
                map["succeededRuns"] = self.succeededRuns!
            }
            if self.timestamp != nil {
                map["timestamp"] = self.timestamp!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["avgElapsedMs"] as? Int64 {
                self.avgElapsedMs = value
            }
            if let value = dict["outputBytes"] as? Int64 {
                self.outputBytes = value
            }
            if let value = dict["outputRows"] as? Int64 {
                self.outputRows = value
            }
            if let value = dict["processedBytes"] as? Int64 {
                self.processedBytes = value
            }
            if let value = dict["processedRows"] as? Int64 {
                self.processedRows = value
            }
            if let value = dict["runs"] as? Int64 {
                self.runs = value
            }
            if let value = dict["succeededRuns"] as? Int64 {
                self.succeededRuns = value
            }
            if let value = dict["timestamp"] as? Int64 {
                self.timestamp = value
            }
        }
    }
    public var endTime: Int64?

    public var granularity: String?

    public var pipelineName: String?

    public var requestId: String?

    public var startTime: Int64?

    public var summary: GetPipelineStatsResponseBody.Summary?

    public var timeSeries: [GetPipelineStatsResponseBody.TimeSeries]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.summary?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.endTime != nil {
            map["endTime"] = self.endTime!
        }
        if self.granularity != nil {
            map["granularity"] = self.granularity!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.startTime != nil {
            map["startTime"] = self.startTime!
        }
        if self.summary != nil {
            map["summary"] = self.summary?.toMap()
        }
        if self.timeSeries != nil {
            var tmp : [Any] = []
            for k in self.timeSeries! {
                tmp.append(k.toMap())
            }
            map["timeSeries"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["endTime"] as? Int64 {
            self.endTime = value
        }
        if let value = dict["granularity"] as? String {
            self.granularity = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["startTime"] as? Int64 {
            self.startTime = value
        }
        if let value = dict["summary"] as? [String: Any?] {
            var model = GetPipelineStatsResponseBody.Summary()
            model.fromMap(value)
            self.summary = model
        }
        if let value = dict["timeSeries"] as? [Any?] {
            var tmp : [GetPipelineStatsResponseBody.TimeSeries] = []
            for v in value {
                if v != nil {
                    var model = GetPipelineStatsResponseBody.TimeSeries()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.timeSeries = tmp
        }
    }
}

public class GetPipelineStatsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPipelineStatsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetPipelineStatsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class InvokeGymActionRequest : Tea.TeaModel {
    public var action: String?

    public var params: [String: Any]?

    public var triggerId: String?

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
        if self.action != nil {
            map["action"] = self.action!
        }
        if self.params != nil {
            map["params"] = self.params!
        }
        if self.triggerId != nil {
            map["triggerId"] = self.triggerId!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["params"] as? [String: Any] {
            self.params = value
        }
        if let value = dict["triggerId"] as? String {
            self.triggerId = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class InvokeGymActionResponseBody : Tea.TeaModel {
    public var action: String?

    public var gym: Gym?

    public var requestId: String?

    public var triggerId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.gym?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.action != nil {
            map["action"] = self.action!
        }
        if self.gym != nil {
            map["gym"] = self.gym?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.triggerId != nil {
            map["triggerId"] = self.triggerId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["action"] as? String {
            self.action = value
        }
        if let value = dict["gym"] as? [String: Any?] {
            var model = Gym()
            model.fromMap(value)
            self.gym = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["triggerId"] as? String {
            self.triggerId = value
        }
    }
}

public class InvokeGymActionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: InvokeGymActionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = InvokeGymActionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAgentSpacesRequest : Tea.TeaModel {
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
    public var agentSpace: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var regionId: String?

    public var tag: [ListAgentSpacesRequest.Tag]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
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
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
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
        if let value = dict["tag"] as? [Any?] {
            var tmp : [ListAgentSpacesRequest.Tag] = []
            for v in value {
                if v != nil {
                    var model = ListAgentSpacesRequest.Tag()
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

public class ListAgentSpacesShrinkRequest : Tea.TeaModel {
    public var agentSpace: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var regionId: String?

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
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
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
        if self.tagShrink != nil {
            map["tag"] = self.tagShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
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
        if let value = dict["tag"] as? String {
            self.tagShrink = value
        }
    }
}

public class ListAgentSpacesResponseBody : Tea.TeaModel {
    public class AgentSpaces : Tea.TeaModel {
        public class MseNamespace : Tea.TeaModel {
            public var bindType: String?

            public var namespaceId: String?

            public var namespaceName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bindType != nil {
                    map["bindType"] = self.bindType!
                }
                if self.namespaceId != nil {
                    map["namespaceId"] = self.namespaceId!
                }
                if self.namespaceName != nil {
                    map["namespaceName"] = self.namespaceName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["bindType"] as? String {
                    self.bindType = value
                }
                if let value = dict["namespaceId"] as? String {
                    self.namespaceId = value
                }
                if let value = dict["namespaceName"] as? String {
                    self.namespaceName = value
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
        public var agentSpace: String?

        public var cmsWorkspace: String?

        public var createTime: String?

        public var description_: String?

        public var mseNamespace: ListAgentSpacesResponseBody.AgentSpaces.MseNamespace?

        public var regionId: String?

        public var slsProject: String?

        public var tags: [ListAgentSpacesResponseBody.AgentSpaces.Tags]?

        public var updateTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.mseNamespace?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.agentSpace != nil {
                map["agentSpace"] = self.agentSpace!
            }
            if self.cmsWorkspace != nil {
                map["cmsWorkspace"] = self.cmsWorkspace!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.mseNamespace != nil {
                map["mseNamespace"] = self.mseNamespace?.toMap()
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.slsProject != nil {
                map["slsProject"] = self.slsProject!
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
            if let value = dict["agentSpace"] as? String {
                self.agentSpace = value
            }
            if let value = dict["cmsWorkspace"] as? String {
                self.cmsWorkspace = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["mseNamespace"] as? [String: Any?] {
                var model = ListAgentSpacesResponseBody.AgentSpaces.MseNamespace()
                model.fromMap(value)
                self.mseNamespace = model
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["slsProject"] as? String {
                self.slsProject = value
            }
            if let value = dict["tags"] as? [Any?] {
                var tmp : [ListAgentSpacesResponseBody.AgentSpaces.Tags] = []
                for v in value {
                    if v != nil {
                        var model = ListAgentSpacesResponseBody.AgentSpaces.Tags()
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
    public var agentSpaces: [ListAgentSpacesResponseBody.AgentSpaces]?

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
        if self.agentSpaces != nil {
            var tmp : [Any] = []
            for k in self.agentSpaces! {
                tmp.append(k.toMap())
            }
            map["agentSpaces"] = tmp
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
        if let value = dict["agentSpaces"] as? [Any?] {
            var tmp : [ListAgentSpacesResponseBody.AgentSpaces] = []
            for v in value {
                if v != nil {
                    var model = ListAgentSpacesResponseBody.AgentSpaces()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.agentSpaces = tmp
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

public class ListAgentSpacesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAgentSpacesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListAgentSpacesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListContextStoreAPIKeysRequest : Tea.TeaModel {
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

public class ListContextStoreAPIKeysResponseBody : Tea.TeaModel {
    public class Results : Tea.TeaModel {
        public var agentSpace: String?

        public var apiKey: String?

        public var contextStoreName: String?

        public var createTime: String?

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
            if self.agentSpace != nil {
                map["agentSpace"] = self.agentSpace!
            }
            if self.apiKey != nil {
                map["apiKey"] = self.apiKey!
            }
            if self.contextStoreName != nil {
                map["contextStoreName"] = self.contextStoreName!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["agentSpace"] as? String {
                self.agentSpace = value
            }
            if let value = dict["apiKey"] as? String {
                self.apiKey = value
            }
            if let value = dict["contextStoreName"] as? String {
                self.contextStoreName = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var results: [ListContextStoreAPIKeysResponseBody.Results]?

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
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.results != nil {
            var tmp : [Any] = []
            for k in self.results! {
                tmp.append(k.toMap())
            }
            map["results"] = tmp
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
        if let value = dict["results"] as? [Any?] {
            var tmp : [ListContextStoreAPIKeysResponseBody.Results] = []
            for v in value {
                if v != nil {
                    var model = ListContextStoreAPIKeysResponseBody.Results()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.results = tmp
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListContextStoreAPIKeysResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListContextStoreAPIKeysResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListContextStoreAPIKeysResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListContextStoresRequest : Tea.TeaModel {
    public var contextStoreName: String?

    public var contextType: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var sourceType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.contextStoreName != nil {
            map["contextStoreName"] = self.contextStoreName!
        }
        if self.contextType != nil {
            map["contextType"] = self.contextType!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.sourceType != nil {
            map["sourceType"] = self.sourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["contextStoreName"] as? String {
            self.contextStoreName = value
        }
        if let value = dict["contextType"] as? String {
            self.contextType = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["sourceType"] as? String {
            self.sourceType = value
        }
    }
}

public class ListContextStoresResponseBody : Tea.TeaModel {
    public class Results : Tea.TeaModel {
        public var agentSpace: String?

        public var contextStoreName: String?

        public var contextType: String?

        public var createTime: String?

        public var description_: String?

        public var regionId: String?

        public var serviceNames: [String]?

        public var sourceType: String?

        public var status: String?

        public var storageMode: String?

        public var storageModes: [String]?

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
            if self.agentSpace != nil {
                map["agentSpace"] = self.agentSpace!
            }
            if self.contextStoreName != nil {
                map["contextStoreName"] = self.contextStoreName!
            }
            if self.contextType != nil {
                map["contextType"] = self.contextType!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.serviceNames != nil {
                map["serviceNames"] = self.serviceNames!
            }
            if self.sourceType != nil {
                map["sourceType"] = self.sourceType!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.storageMode != nil {
                map["storageMode"] = self.storageMode!
            }
            if self.storageModes != nil {
                map["storageModes"] = self.storageModes!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["agentSpace"] as? String {
                self.agentSpace = value
            }
            if let value = dict["contextStoreName"] as? String {
                self.contextStoreName = value
            }
            if let value = dict["contextType"] as? String {
                self.contextType = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["serviceNames"] as? [String] {
                self.serviceNames = value
            }
            if let value = dict["sourceType"] as? String {
                self.sourceType = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["storageMode"] as? String {
                self.storageMode = value
            }
            if let value = dict["storageModes"] as? [String] {
                self.storageModes = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var results: [ListContextStoresResponseBody.Results]?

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
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.results != nil {
            var tmp : [Any] = []
            for k in self.results! {
                tmp.append(k.toMap())
            }
            map["results"] = tmp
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
        if let value = dict["results"] as? [Any?] {
            var tmp : [ListContextStoresResponseBody.Results] = []
            for v in value {
                if v != nil {
                    var model = ListContextStoresResponseBody.Results()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.results = tmp
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListContextStoresResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListContextStoresResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListContextStoresResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDatasetVersionsRequest : Tea.TeaModel {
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

public class ListDatasetVersionsResponseBody : Tea.TeaModel {
    public class Versions : Tea.TeaModel {
        public var createTime: String?

        public var description_: String?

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
            if let value = dict["version"] as? String {
                self.version = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var total: Int32?

    public var versions: [ListDatasetVersionsResponseBody.Versions]?

    public override init() {
        super.init()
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
        if self.total != nil {
            map["total"] = self.total!
        }
        if self.versions != nil {
            var tmp : [Any] = []
            for k in self.versions! {
                tmp.append(k.toMap())
            }
            map["versions"] = tmp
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
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
        if let value = dict["versions"] as? [Any?] {
            var tmp : [ListDatasetVersionsResponseBody.Versions] = []
            for v in value {
                if v != nil {
                    var model = ListDatasetVersionsResponseBody.Versions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.versions = tmp
        }
    }
}

public class ListDatasetVersionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDatasetVersionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDatasetVersionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDatasetsRequest : Tea.TeaModel {
    public var datasetName: String?

    public var labels: [String: [String]]?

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
        if self.datasetName != nil {
            map["datasetName"] = self.datasetName!
        }
        if self.labels != nil {
            map["labels"] = self.labels!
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
        if let value = dict["datasetName"] as? String {
            self.datasetName = value
        }
        if let value = dict["labels"] as? [String: [String]] {
            self.labels = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListDatasetsShrinkRequest : Tea.TeaModel {
    public var datasetName: String?

    public var labelsShrink: String?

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
        if self.datasetName != nil {
            map["datasetName"] = self.datasetName!
        }
        if self.labelsShrink != nil {
            map["labels"] = self.labelsShrink!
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
        if let value = dict["datasetName"] as? String {
            self.datasetName = value
        }
        if let value = dict["labels"] as? String {
            self.labelsShrink = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListDatasetsResponseBody : Tea.TeaModel {
    public class Datasets : Tea.TeaModel {
        public var agentSpace: String?

        public var createTime: String?

        public var datasetName: String?

        public var description_: String?

        public var isFavorite: Bool?

        public var labels: [String: [String]]?

        public var regionId: String?

        public var ttlDays: Int32?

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
            if self.agentSpace != nil {
                map["agentSpace"] = self.agentSpace!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.datasetName != nil {
                map["datasetName"] = self.datasetName!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.isFavorite != nil {
                map["isFavorite"] = self.isFavorite!
            }
            if self.labels != nil {
                map["labels"] = self.labels!
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.ttlDays != nil {
                map["ttlDays"] = self.ttlDays!
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["agentSpace"] as? String {
                self.agentSpace = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["datasetName"] as? String {
                self.datasetName = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["isFavorite"] as? Bool {
                self.isFavorite = value
            }
            if let value = dict["labels"] as? [String: [String]] {
                self.labels = value
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["ttlDays"] as? Int32 {
                self.ttlDays = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var datasets: [ListDatasetsResponseBody.Datasets]?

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
        if self.datasets != nil {
            var tmp : [Any] = []
            for k in self.datasets! {
                tmp.append(k.toMap())
            }
            map["datasets"] = tmp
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
        if let value = dict["datasets"] as? [Any?] {
            var tmp : [ListDatasetsResponseBody.Datasets] = []
            for v in value {
                if v != nil {
                    var model = ListDatasetsResponseBody.Datasets()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.datasets = tmp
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

public class ListDatasetsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDatasetsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDatasetsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListEvaluationRunsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var runType: String?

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
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.runType != nil {
            map["runType"] = self.runType!
        }
        if self.status != nil {
            map["status"] = self.status!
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
        if let value = dict["runType"] as? String {
            self.runType = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class ListEvaluationRunsResponseBody : Tea.TeaModel {
    public class EvaluationRuns : Tea.TeaModel {
        public var createdAt: Int64?

        public var dataEndTime: Int64?

        public var dataStartTime: Int64?

        public var failedCount: Int32?

        public var runId: String?

        public var runName: String?

        public var runType: String?

        public var status: String?

        public var successCount: Int32?

        public var taskId: String?

        public var totalCount: Int32?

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
            if self.dataEndTime != nil {
                map["dataEndTime"] = self.dataEndTime!
            }
            if self.dataStartTime != nil {
                map["dataStartTime"] = self.dataStartTime!
            }
            if self.failedCount != nil {
                map["failedCount"] = self.failedCount!
            }
            if self.runId != nil {
                map["runId"] = self.runId!
            }
            if self.runName != nil {
                map["runName"] = self.runName!
            }
            if self.runType != nil {
                map["runType"] = self.runType!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.successCount != nil {
                map["successCount"] = self.successCount!
            }
            if self.taskId != nil {
                map["taskId"] = self.taskId!
            }
            if self.totalCount != nil {
                map["totalCount"] = self.totalCount!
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
            if let value = dict["dataEndTime"] as? Int64 {
                self.dataEndTime = value
            }
            if let value = dict["dataStartTime"] as? Int64 {
                self.dataStartTime = value
            }
            if let value = dict["failedCount"] as? Int32 {
                self.failedCount = value
            }
            if let value = dict["runId"] as? String {
                self.runId = value
            }
            if let value = dict["runName"] as? String {
                self.runName = value
            }
            if let value = dict["runType"] as? String {
                self.runType = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["successCount"] as? Int32 {
                self.successCount = value
            }
            if let value = dict["taskId"] as? String {
                self.taskId = value
            }
            if let value = dict["totalCount"] as? Int32 {
                self.totalCount = value
            }
            if let value = dict["updatedAt"] as? Int64 {
                self.updatedAt = value
            }
        }
    }
    public var evaluationRuns: [ListEvaluationRunsResponseBody.EvaluationRuns]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.evaluationRuns != nil {
            var tmp : [Any] = []
            for k in self.evaluationRuns! {
                tmp.append(k.toMap())
            }
            map["evaluationRuns"] = tmp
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
        if let value = dict["evaluationRuns"] as? [Any?] {
            var tmp : [ListEvaluationRunsResponseBody.EvaluationRuns] = []
            for v in value {
                if v != nil {
                    var model = ListEvaluationRunsResponseBody.EvaluationRuns()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluationRuns = tmp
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
        if let value = dict["totalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class ListEvaluationRunsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListEvaluationRunsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListEvaluationRunsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListEvaluationTasksRequest : Tea.TeaModel {
    public var agentSpace: String?

    public var channel: String?

    public var dataType: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var status: String?

    public var taskMode: String?

    public var taskName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.channel != nil {
            map["channel"] = self.channel!
        }
        if self.dataType != nil {
            map["dataType"] = self.dataType!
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
        if self.taskMode != nil {
            map["taskMode"] = self.taskMode!
        }
        if self.taskName != nil {
            map["taskName"] = self.taskName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["dataType"] as? String {
            self.dataType = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["taskMode"] as? String {
            self.taskMode = value
        }
        if let value = dict["taskName"] as? String {
            self.taskName = value
        }
    }
}

public class ListEvaluationTasksResponseBody : Tea.TeaModel {
    public class EvaluationTasks : Tea.TeaModel {
        public var config: [String: String]?

        public var createdAt: Int64?

        public var dataType: String?

        public var description_: String?

        public var evaluators: String?

        public var runStrategyConfig: RunStrategies?

        public var status: String?

        public var tags: [String: String]?

        public var taskId: String?

        public var taskMode: String?

        public var taskName: String?

        public var updatedAt: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.runStrategyConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.config != nil {
                map["config"] = self.config!
            }
            if self.createdAt != nil {
                map["createdAt"] = self.createdAt!
            }
            if self.dataType != nil {
                map["dataType"] = self.dataType!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.evaluators != nil {
                map["evaluators"] = self.evaluators!
            }
            if self.runStrategyConfig != nil {
                map["runStrategyConfig"] = self.runStrategyConfig?.toMap()
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.tags != nil {
                map["tags"] = self.tags!
            }
            if self.taskId != nil {
                map["taskId"] = self.taskId!
            }
            if self.taskMode != nil {
                map["taskMode"] = self.taskMode!
            }
            if self.taskName != nil {
                map["taskName"] = self.taskName!
            }
            if self.updatedAt != nil {
                map["updatedAt"] = self.updatedAt!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["config"] as? [String: String] {
                self.config = value
            }
            if let value = dict["createdAt"] as? Int64 {
                self.createdAt = value
            }
            if let value = dict["dataType"] as? String {
                self.dataType = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["evaluators"] as? String {
                self.evaluators = value
            }
            if let value = dict["runStrategyConfig"] as? [String: Any?] {
                var model = RunStrategies()
                model.fromMap(value)
                self.runStrategyConfig = model
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["tags"] as? [String: String] {
                self.tags = value
            }
            if let value = dict["taskId"] as? String {
                self.taskId = value
            }
            if let value = dict["taskMode"] as? String {
                self.taskMode = value
            }
            if let value = dict["taskName"] as? String {
                self.taskName = value
            }
            if let value = dict["updatedAt"] as? Int64 {
                self.updatedAt = value
            }
        }
    }
    public var evaluationTasks: [ListEvaluationTasksResponseBody.EvaluationTasks]?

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
        if self.evaluationTasks != nil {
            var tmp : [Any] = []
            for k in self.evaluationTasks! {
                tmp.append(k.toMap())
            }
            map["evaluationTasks"] = tmp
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
        if let value = dict["evaluationTasks"] as? [Any?] {
            var tmp : [ListEvaluationTasksResponseBody.EvaluationTasks] = []
            for v in value {
                if v != nil {
                    var model = ListEvaluationTasksResponseBody.EvaluationTasks()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluationTasks = tmp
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

public class ListEvaluationTasksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListEvaluationTasksResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListEvaluationTasksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListEvaluatorSkillsRequest : Tea.TeaModel {
    public var agentSpace: String?

    public var evaluatorVersion: String?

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
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
        }
        if self.evaluatorVersion != nil {
            map["evaluatorVersion"] = self.evaluatorVersion!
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
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
        }
        if let value = dict["evaluatorVersion"] as? String {
            self.evaluatorVersion = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListEvaluatorSkillsResponseBody : Tea.TeaModel {
    public class Skills : Tea.TeaModel {
        public var createdAt: Int64?

        public var description_: String?

        public var displayName: String?

        public var enable: Bool?

        public var latestVersion: String?

        public var skillName: String?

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
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.enable != nil {
                map["enable"] = self.enable!
            }
            if self.latestVersion != nil {
                map["latestVersion"] = self.latestVersion!
            }
            if self.skillName != nil {
                map["skillName"] = self.skillName!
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
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["enable"] as? Bool {
                self.enable = value
            }
            if let value = dict["latestVersion"] as? String {
                self.latestVersion = value
            }
            if let value = dict["skillName"] as? String {
                self.skillName = value
            }
            if let value = dict["updatedAt"] as? Int64 {
                self.updatedAt = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var skills: [ListEvaluatorSkillsResponseBody.Skills]?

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
            var tmp : [ListEvaluatorSkillsResponseBody.Skills] = []
            for v in value {
                if v != nil {
                    var model = ListEvaluatorSkillsResponseBody.Skills()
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

public class ListEvaluatorSkillsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListEvaluatorSkillsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListEvaluatorSkillsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListEvaluatorsRequest : Tea.TeaModel {
    public var agentSpace: String?

    public var maxResults: Int32?

    public var name: String?

    public var nextToken: String?

    public var source: String?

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
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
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
        if self.source != nil {
            map["source"] = self.source!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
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
        if let value = dict["source"] as? String {
            self.source = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class ListEvaluatorsResponseBody : Tea.TeaModel {
    public class Evaluators : Tea.TeaModel {
        public var annotations: [String]?

        public var createdAt: Int64?

        public var description_: String?

        public var displayName: String?

        public var latestVersion: String?

        public var metricName: String?

        public var name: String?

        public var properties: [String: Any]?

        public var selectable: Bool?

        public var status: String?

        public var type: String?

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
            if self.annotations != nil {
                map["annotations"] = self.annotations!
            }
            if self.createdAt != nil {
                map["createdAt"] = self.createdAt!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.displayName != nil {
                map["displayName"] = self.displayName!
            }
            if self.latestVersion != nil {
                map["latestVersion"] = self.latestVersion!
            }
            if self.metricName != nil {
                map["metricName"] = self.metricName!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.properties != nil {
                map["properties"] = self.properties!
            }
            if self.selectable != nil {
                map["selectable"] = self.selectable!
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["annotations"] as? [String] {
                self.annotations = value
            }
            if let value = dict["createdAt"] as? Int64 {
                self.createdAt = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["displayName"] as? String {
                self.displayName = value
            }
            if let value = dict["latestVersion"] as? String {
                self.latestVersion = value
            }
            if let value = dict["metricName"] as? String {
                self.metricName = value
            }
            if let value = dict["name"] as? String {
                self.name = value
            }
            if let value = dict["properties"] as? [String: Any] {
                self.properties = value
            }
            if let value = dict["selectable"] as? Bool {
                self.selectable = value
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
        }
    }
    public var evaluators: [ListEvaluatorsResponseBody.Evaluators]?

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
        if self.evaluators != nil {
            var tmp : [Any] = []
            for k in self.evaluators! {
                tmp.append(k.toMap())
            }
            map["evaluators"] = tmp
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
        if let value = dict["evaluators"] as? [Any?] {
            var tmp : [ListEvaluatorsResponseBody.Evaluators] = []
            for v in value {
                if v != nil {
                    var model = ListEvaluatorsResponseBody.Evaluators()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluators = tmp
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

public class ListEvaluatorsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListEvaluatorsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListEvaluatorsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListExperimentPlansRequest : Tea.TeaModel {
    public var limit: Int32?

    public var maxResults: Int32?

    public var nextToken: String?

    public var offset: Int32?

    public var planName: String?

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
        if self.limit != nil {
            map["limit"] = self.limit!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.offset != nil {
            map["offset"] = self.offset!
        }
        if self.planName != nil {
            map["planName"] = self.planName!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["limit"] as? Int32 {
            self.limit = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["offset"] as? Int32 {
            self.offset = value
        }
        if let value = dict["planName"] as? String {
            self.planName = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class ListExperimentPlansResponseBody : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var page: Int32?

    public var pageSize: Int32?

    public var plans: [ExperimentPlanData]?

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
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.page != nil {
            map["page"] = self.page!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.plans != nil {
            var tmp : [Any] = []
            for k in self.plans! {
                tmp.append(k.toMap())
            }
            map["plans"] = tmp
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
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["page"] as? Int32 {
            self.page = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["plans"] as? [Any?] {
            var tmp : [ExperimentPlanData] = []
            for v in value {
                if v != nil {
                    var model = ExperimentPlanData()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.plans = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListExperimentPlansResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListExperimentPlansResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListExperimentPlansResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListExperimentRunsRequest : Tea.TeaModel {
    public var datasetId: String?

    public var experimentName: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var page: Int32?

    public var pageSize: Int32?

    public var planName: String?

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
        if self.datasetId != nil {
            map["datasetId"] = self.datasetId!
        }
        if self.experimentName != nil {
            map["experimentName"] = self.experimentName!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.page != nil {
            map["page"] = self.page!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.planName != nil {
            map["planName"] = self.planName!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["datasetId"] as? String {
            self.datasetId = value
        }
        if let value = dict["experimentName"] as? String {
            self.experimentName = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["page"] as? Int32 {
            self.page = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["planName"] as? String {
            self.planName = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class ListExperimentRunsResponseBody : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var page: Int32?

    public var pageSize: Int32?

    public var records: [ExperimentRecord]?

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
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.page != nil {
            map["page"] = self.page!
        }
        if self.pageSize != nil {
            map["pageSize"] = self.pageSize!
        }
        if self.records != nil {
            var tmp : [Any] = []
            for k in self.records! {
                tmp.append(k.toMap())
            }
            map["records"] = tmp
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
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["page"] as? Int32 {
            self.page = value
        }
        if let value = dict["pageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["records"] as? [Any?] {
            var tmp : [ExperimentRecord] = []
            for v in value {
                if v != nil {
                    var model = ExperimentRecord()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.records = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListExperimentRunsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListExperimentRunsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListExperimentRunsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListGymsRequest : Tea.TeaModel {
    public var desiredState: String?

    public var keyword: String?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.desiredState != nil {
            map["desiredState"] = self.desiredState!
        }
        if self.keyword != nil {
            map["keyword"] = self.keyword!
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
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["desiredState"] as? String {
            self.desiredState = value
        }
        if let value = dict["keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class ListGymsResponseBody : Tea.TeaModel {
    public var gyms: [Gym]?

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
        if self.gyms != nil {
            var tmp : [Any] = []
            for k in self.gyms! {
                tmp.append(k.toMap())
            }
            map["gyms"] = tmp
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
        if let value = dict["gyms"] as? [Any?] {
            var tmp : [Gym] = []
            for v in value {
                if v != nil {
                    var model = Gym()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.gyms = tmp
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

public class ListGymsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListGymsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListGymsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListLoopieArtifactsRequest : Tea.TeaModel {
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

public class ListLoopieArtifactsResponseBody : Tea.TeaModel {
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
    public var artifacts: [ListLoopieArtifactsResponseBody.Artifacts]?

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
            var tmp : [ListLoopieArtifactsResponseBody.Artifacts] = []
            for v in value {
                if v != nil {
                    var model = ListLoopieArtifactsResponseBody.Artifacts()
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

public class ListLoopieArtifactsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListLoopieArtifactsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListLoopieArtifactsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListLoopieThreadsRequest : Tea.TeaModel {
    public var agentspace: String?

    public var includeMission: Bool?

    public var maxResults: Int32?

    public var nextToken: String?

    public var objectId: String?

    public var objectType: String?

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
        if self.agentspace != nil {
            map["agentspace"] = self.agentspace!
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
        if self.objectId != nil {
            map["objectId"] = self.objectId!
        }
        if self.objectType != nil {
            map["objectType"] = self.objectType!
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
        if let value = dict["agentspace"] as? String {
            self.agentspace = value
        }
        if let value = dict["includeMission"] as? Bool {
            self.includeMission = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["objectId"] as? String {
            self.objectId = value
        }
        if let value = dict["objectType"] as? String {
            self.objectType = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["threadId"] as? String {
            self.threadId = value
        }
    }
}

public class ListLoopieThreadsResponseBody : Tea.TeaModel {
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

        public var status: String?

        public var threadId: String?

        public var title: String?

        public var updateTime: String?

        public var variables: ListLoopieThreadsResponseBody.Threads.Variables?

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
                var model = ListLoopieThreadsResponseBody.Threads.Variables()
                model.fromMap(value)
                self.variables = model
            }
            if let value = dict["version"] as? Int64 {
                self.version = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var threadId: String?

    public var threads: [ListLoopieThreadsResponseBody.Threads]?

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
        if let value = dict["maxResults"] as? Int32 {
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
            var tmp : [ListLoopieThreadsResponseBody.Threads] = []
            for v in value {
                if v != nil {
                    var model = ListLoopieThreadsResponseBody.Threads()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.threads = tmp
        }
        if let value = dict["total"] as? Int32 {
            self.total = value
        }
    }
}

public class ListLoopieThreadsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListLoopieThreadsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListLoopieThreadsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListOptimizationProjectsRequest : Tea.TeaModel {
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

public class ListOptimizationProjectsResponseBody : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var projects: [OptimizationProjectSummary]?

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
        if self.projects != nil {
            var tmp : [Any] = []
            for k in self.projects! {
                tmp.append(k.toMap())
            }
            map["projects"] = tmp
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
        if let value = dict["projects"] as? [Any?] {
            var tmp : [OptimizationProjectSummary] = []
            for v in value {
                if v != nil {
                    var model = OptimizationProjectSummary()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.projects = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListOptimizationProjectsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListOptimizationProjectsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListOptimizationProjectsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListOptimizeRunsRequest : Tea.TeaModel {
    public var filters: [String: String]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var status: String?

    public var windowStartTimeBegin: Int64?

    public var windowStartTimeEnd: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.filters != nil {
            map["filters"] = self.filters!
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
        if self.windowStartTimeBegin != nil {
            map["windowStartTimeBegin"] = self.windowStartTimeBegin!
        }
        if self.windowStartTimeEnd != nil {
            map["windowStartTimeEnd"] = self.windowStartTimeEnd!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["filters"] as? [String: String] {
            self.filters = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["windowStartTimeBegin"] as? Int64 {
            self.windowStartTimeBegin = value
        }
        if let value = dict["windowStartTimeEnd"] as? Int64 {
            self.windowStartTimeEnd = value
        }
    }
}

public class ListOptimizeRunsShrinkRequest : Tea.TeaModel {
    public var filtersShrink: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var status: String?

    public var windowStartTimeBegin: Int64?

    public var windowStartTimeEnd: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.filtersShrink != nil {
            map["filters"] = self.filtersShrink!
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
        if self.windowStartTimeBegin != nil {
            map["windowStartTimeBegin"] = self.windowStartTimeBegin!
        }
        if self.windowStartTimeEnd != nil {
            map["windowStartTimeEnd"] = self.windowStartTimeEnd!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["filters"] as? String {
            self.filtersShrink = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["windowStartTimeBegin"] as? Int64 {
            self.windowStartTimeBegin = value
        }
        if let value = dict["windowStartTimeEnd"] as? Int64 {
            self.windowStartTimeEnd = value
        }
    }
}

public class ListOptimizeRunsResponseBody : Tea.TeaModel {
    public class OptimizeRuns : Tea.TeaModel {
        public var attemptCount: Int32?

        public var createTime: String?

        public var currentStage: String?

        public var errorCode: String?

        public var errorMessage: String?

        public var extra: [String: Any]?

        public var finishTime: String?

        public var maxAttempts: Int32?

        public var optimizeRunId: String?

        public var optimizeTaskName: String?

        public var progress: [String: Any]?

        public var startTime: String?

        public var status: String?

        public var trajectoryCount: Int64?

        public var triggerType: String?

        public var type: String?

        public var windowEndTime: Int64?

        public var windowStartTime: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.attemptCount != nil {
                map["attemptCount"] = self.attemptCount!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.currentStage != nil {
                map["currentStage"] = self.currentStage!
            }
            if self.errorCode != nil {
                map["errorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["errorMessage"] = self.errorMessage!
            }
            if self.extra != nil {
                map["extra"] = self.extra!
            }
            if self.finishTime != nil {
                map["finishTime"] = self.finishTime!
            }
            if self.maxAttempts != nil {
                map["maxAttempts"] = self.maxAttempts!
            }
            if self.optimizeRunId != nil {
                map["optimizeRunId"] = self.optimizeRunId!
            }
            if self.optimizeTaskName != nil {
                map["optimizeTaskName"] = self.optimizeTaskName!
            }
            if self.progress != nil {
                map["progress"] = self.progress!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.trajectoryCount != nil {
                map["trajectoryCount"] = self.trajectoryCount!
            }
            if self.triggerType != nil {
                map["triggerType"] = self.triggerType!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.windowEndTime != nil {
                map["windowEndTime"] = self.windowEndTime!
            }
            if self.windowStartTime != nil {
                map["windowStartTime"] = self.windowStartTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["attemptCount"] as? Int32 {
                self.attemptCount = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["currentStage"] as? String {
                self.currentStage = value
            }
            if let value = dict["errorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["errorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["extra"] as? [String: Any] {
                self.extra = value
            }
            if let value = dict["finishTime"] as? String {
                self.finishTime = value
            }
            if let value = dict["maxAttempts"] as? Int32 {
                self.maxAttempts = value
            }
            if let value = dict["optimizeRunId"] as? String {
                self.optimizeRunId = value
            }
            if let value = dict["optimizeTaskName"] as? String {
                self.optimizeTaskName = value
            }
            if let value = dict["progress"] as? [String: Any] {
                self.progress = value
            }
            if let value = dict["startTime"] as? String {
                self.startTime = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["trajectoryCount"] as? Int64 {
                self.trajectoryCount = value
            }
            if let value = dict["triggerType"] as? String {
                self.triggerType = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["windowEndTime"] as? Int64 {
                self.windowEndTime = value
            }
            if let value = dict["windowStartTime"] as? Int64 {
                self.windowStartTime = value
            }
        }
    }
    public var extra: [String: Any]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var optimizeRuns: [ListOptimizeRunsResponseBody.OptimizeRuns]?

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
        if self.extra != nil {
            map["extra"] = self.extra!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.optimizeRuns != nil {
            var tmp : [Any] = []
            for k in self.optimizeRuns! {
                tmp.append(k.toMap())
            }
            map["optimizeRuns"] = tmp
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
        if let value = dict["extra"] as? [String: Any] {
            self.extra = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["optimizeRuns"] as? [Any?] {
            var tmp : [ListOptimizeRunsResponseBody.OptimizeRuns] = []
            for v in value {
                if v != nil {
                    var model = ListOptimizeRunsResponseBody.OptimizeRuns()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.optimizeRuns = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListOptimizeRunsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListOptimizeRunsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListOptimizeRunsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListOptimizeTasksRequest : Tea.TeaModel {
    public var hasActiveRun: Bool?

    public var maxResults: Int32?

    public var namePrefix: String?

    public var nextToken: String?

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
        if self.hasActiveRun != nil {
            map["hasActiveRun"] = self.hasActiveRun!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.namePrefix != nil {
            map["namePrefix"] = self.namePrefix!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.type != nil {
            map["type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["hasActiveRun"] as? Bool {
            self.hasActiveRun = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["namePrefix"] as? String {
            self.namePrefix = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["type"] as? String {
            self.type = value
        }
    }
}

public class ListOptimizeTasksResponseBody : Tea.TeaModel {
    public class OptimizeTasks : Tea.TeaModel {
        public var checkpoint: [String: Any]?

        public var config: [String: Any]?

        public var createTime: String?

        public var nextTriggerTime: String?

        public var optimizeTaskName: String?

        public var regionId: String?

        public var status: String?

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
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.checkpoint != nil {
                map["checkpoint"] = self.checkpoint!
            }
            if self.config != nil {
                map["config"] = self.config!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.nextTriggerTime != nil {
                map["nextTriggerTime"] = self.nextTriggerTime!
            }
            if self.optimizeTaskName != nil {
                map["optimizeTaskName"] = self.optimizeTaskName!
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.status != nil {
                map["status"] = self.status!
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
            if let value = dict["checkpoint"] as? [String: Any] {
                self.checkpoint = value
            }
            if let value = dict["config"] as? [String: Any] {
                self.config = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["nextTriggerTime"] as? String {
                self.nextTriggerTime = value
            }
            if let value = dict["optimizeTaskName"] as? String {
                self.optimizeTaskName = value
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var optimizeTasks: [ListOptimizeTasksResponseBody.OptimizeTasks]?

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
        if self.optimizeTasks != nil {
            var tmp : [Any] = []
            for k in self.optimizeTasks! {
                tmp.append(k.toMap())
            }
            map["optimizeTasks"] = tmp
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
        if let value = dict["optimizeTasks"] as? [Any?] {
            var tmp : [ListOptimizeTasksResponseBody.OptimizeTasks] = []
            for v in value {
                if v != nil {
                    var model = ListOptimizeTasksResponseBody.OptimizeTasks()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.optimizeTasks = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListOptimizeTasksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListOptimizeTasksResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListOptimizeTasksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListPipelineDraftsRequest : Tea.TeaModel {
    public var draftType: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pipelineName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.draftType != nil {
            map["draftType"] = self.draftType!
        }
        if self.maxResults != nil {
            map["maxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["nextToken"] = self.nextToken!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["draftType"] as? String {
            self.draftType = value
        }
        if let value = dict["maxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["nextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
    }
}

public class ListPipelineDraftsResponseBody : Tea.TeaModel {
    public class Drafts : Tea.TeaModel {
        public var createTime: String?

        public var draftId: String?

        public var draftType: String?

        public var pipelineName: String?

        public var summary: Any?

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
            if self.draftId != nil {
                map["draftId"] = self.draftId!
            }
            if self.draftType != nil {
                map["draftType"] = self.draftType!
            }
            if self.pipelineName != nil {
                map["pipelineName"] = self.pipelineName!
            }
            if self.summary != nil {
                map["summary"] = self.summary!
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
            if let value = dict["draftId"] as? String {
                self.draftId = value
            }
            if let value = dict["draftType"] as? String {
                self.draftType = value
            }
            if let value = dict["pipelineName"] as? String {
                self.pipelineName = value
            }
            if let value = dict["summary"] as? Any {
                self.summary = value
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
        }
    }
    public var drafts: [ListPipelineDraftsResponseBody.Drafts]?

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
        if self.drafts != nil {
            var tmp : [Any] = []
            for k in self.drafts! {
                tmp.append(k.toMap())
            }
            map["drafts"] = tmp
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
        if let value = dict["drafts"] as? [Any?] {
            var tmp : [ListPipelineDraftsResponseBody.Drafts] = []
            for v in value {
                if v != nil {
                    var model = ListPipelineDraftsResponseBody.Drafts()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.drafts = tmp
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

public class ListPipelineDraftsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListPipelineDraftsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListPipelineDraftsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListPipelineRunsRequest : Tea.TeaModel {
    public var endTime: Int64?

    public var maxResults: Int32?

    public var nextToken: String?

    public var startTime: Int64?

    public var status: String?

    public var triggerType: String?

    public override init() {
        super.init()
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
        if self.triggerType != nil {
            map["triggerType"] = self.triggerType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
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
        if let value = dict["triggerType"] as? String {
            self.triggerType = value
        }
    }
}

public class ListPipelineRunsResponseBody : Tea.TeaModel {
    public class Runs : Tea.TeaModel {
        public var agentSpaceName: String?

        public var attempt: Int32?

        public var errorCode: String?

        public var errorMessage: String?

        public var finishTime: String?

        public var fromTime: Int64?

        public var maxAttempts: Int32?

        public var nextRetryTime: String?

        public var pipelineName: String?

        public var runId: String?

        public var startTime: String?

        public var stats: [String: Any]?

        public var status: String?

        public var taskVersion: Int32?

        public var toTime: Int64?

        public var totalCount: Int64?

        public var triggerTime: String?

        public var triggerType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.agentSpaceName != nil {
                map["agentSpaceName"] = self.agentSpaceName!
            }
            if self.attempt != nil {
                map["attempt"] = self.attempt!
            }
            if self.errorCode != nil {
                map["errorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["errorMessage"] = self.errorMessage!
            }
            if self.finishTime != nil {
                map["finishTime"] = self.finishTime!
            }
            if self.fromTime != nil {
                map["fromTime"] = self.fromTime!
            }
            if self.maxAttempts != nil {
                map["maxAttempts"] = self.maxAttempts!
            }
            if self.nextRetryTime != nil {
                map["nextRetryTime"] = self.nextRetryTime!
            }
            if self.pipelineName != nil {
                map["pipelineName"] = self.pipelineName!
            }
            if self.runId != nil {
                map["runId"] = self.runId!
            }
            if self.startTime != nil {
                map["startTime"] = self.startTime!
            }
            if self.stats != nil {
                map["stats"] = self.stats!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.taskVersion != nil {
                map["taskVersion"] = self.taskVersion!
            }
            if self.toTime != nil {
                map["toTime"] = self.toTime!
            }
            if self.totalCount != nil {
                map["totalCount"] = self.totalCount!
            }
            if self.triggerTime != nil {
                map["triggerTime"] = self.triggerTime!
            }
            if self.triggerType != nil {
                map["triggerType"] = self.triggerType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["agentSpaceName"] as? String {
                self.agentSpaceName = value
            }
            if let value = dict["attempt"] as? Int32 {
                self.attempt = value
            }
            if let value = dict["errorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["errorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["finishTime"] as? String {
                self.finishTime = value
            }
            if let value = dict["fromTime"] as? Int64 {
                self.fromTime = value
            }
            if let value = dict["maxAttempts"] as? Int32 {
                self.maxAttempts = value
            }
            if let value = dict["nextRetryTime"] as? String {
                self.nextRetryTime = value
            }
            if let value = dict["pipelineName"] as? String {
                self.pipelineName = value
            }
            if let value = dict["runId"] as? String {
                self.runId = value
            }
            if let value = dict["startTime"] as? String {
                self.startTime = value
            }
            if let value = dict["stats"] as? [String: Any] {
                self.stats = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["taskVersion"] as? Int32 {
                self.taskVersion = value
            }
            if let value = dict["toTime"] as? Int64 {
                self.toTime = value
            }
            if let value = dict["totalCount"] as? Int64 {
                self.totalCount = value
            }
            if let value = dict["triggerTime"] as? String {
                self.triggerTime = value
            }
            if let value = dict["triggerType"] as? String {
                self.triggerType = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var runs: [ListPipelineRunsResponseBody.Runs]?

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
        if self.runs != nil {
            var tmp : [Any] = []
            for k in self.runs! {
                tmp.append(k.toMap())
            }
            map["runs"] = tmp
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
        if let value = dict["runs"] as? [Any?] {
            var tmp : [ListPipelineRunsResponseBody.Runs] = []
            for v in value {
                if v != nil {
                    var model = ListPipelineRunsResponseBody.Runs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.runs = tmp
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListPipelineRunsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListPipelineRunsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListPipelineRunsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListPipelinesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var pipelineKind: String?

    public var pipelineName: String?

    public var scheduleStatus: String?

    public var scheduleType: String?

    public var sinkName: String?

    public override init() {
        super.init()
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
        if self.pipelineKind != nil {
            map["pipelineKind"] = self.pipelineKind!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.scheduleStatus != nil {
            map["scheduleStatus"] = self.scheduleStatus!
        }
        if self.scheduleType != nil {
            map["scheduleType"] = self.scheduleType!
        }
        if self.sinkName != nil {
            map["sinkName"] = self.sinkName!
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
        if let value = dict["pipelineKind"] as? String {
            self.pipelineKind = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["scheduleStatus"] as? String {
            self.scheduleStatus = value
        }
        if let value = dict["scheduleType"] as? String {
            self.scheduleType = value
        }
        if let value = dict["sinkName"] as? String {
            self.sinkName = value
        }
    }
}

public class ListPipelinesResponseBody : Tea.TeaModel {
    public class Pipelines : Tea.TeaModel {
        public class ExecutePolicy : Tea.TeaModel {
            public class Continuous : Tea.TeaModel {
                public var fromTime: Int64?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.fromTime != nil {
                        map["fromTime"] = self.fromTime!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["fromTime"] as? Int64 {
                        self.fromTime = value
                    }
                }
            }
            public class RunOnce : Tea.TeaModel {
                public var fromTime: Int64?

                public var toTime: Int64?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.fromTime != nil {
                        map["fromTime"] = self.fromTime!
                    }
                    if self.toTime != nil {
                        map["toTime"] = self.toTime!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["fromTime"] as? Int64 {
                        self.fromTime = value
                    }
                    if let value = dict["toTime"] as? Int64 {
                        self.toTime = value
                    }
                }
            }
            public class Scheduled : Tea.TeaModel {
                public var dataWindow: String?

                public var fromTime: Int64?

                public var interval: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.dataWindow != nil {
                        map["dataWindow"] = self.dataWindow!
                    }
                    if self.fromTime != nil {
                        map["fromTime"] = self.fromTime!
                    }
                    if self.interval != nil {
                        map["interval"] = self.interval!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["dataWindow"] as? String {
                        self.dataWindow = value
                    }
                    if let value = dict["fromTime"] as? Int64 {
                        self.fromTime = value
                    }
                    if let value = dict["interval"] as? String {
                        self.interval = value
                    }
                }
            }
            public var continuous: ListPipelinesResponseBody.Pipelines.ExecutePolicy.Continuous?

            public var mode: String?

            public var runOnce: ListPipelinesResponseBody.Pipelines.ExecutePolicy.RunOnce?

            public var scheduled: ListPipelinesResponseBody.Pipelines.ExecutePolicy.Scheduled?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.continuous?.validate()
                try self.runOnce?.validate()
                try self.scheduled?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.continuous != nil {
                    map["continuous"] = self.continuous?.toMap()
                }
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.runOnce != nil {
                    map["runOnce"] = self.runOnce?.toMap()
                }
                if self.scheduled != nil {
                    map["scheduled"] = self.scheduled?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["continuous"] as? [String: Any?] {
                    var model = ListPipelinesResponseBody.Pipelines.ExecutePolicy.Continuous()
                    model.fromMap(value)
                    self.continuous = model
                }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["runOnce"] as? [String: Any?] {
                    var model = ListPipelinesResponseBody.Pipelines.ExecutePolicy.RunOnce()
                    model.fromMap(value)
                    self.runOnce = model
                }
                if let value = dict["scheduled"] as? [String: Any?] {
                    var model = ListPipelinesResponseBody.Pipelines.ExecutePolicy.Scheduled()
                    model.fromMap(value)
                    self.scheduled = model
                }
            }
        }
        public class Pipeline : Tea.TeaModel {
            public class Nodes : Tea.TeaModel {
                public var id: String?

                public var parameters: [String: Any]?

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
                    if self.id != nil {
                        map["id"] = self.id!
                    }
                    if self.parameters != nil {
                        map["parameters"] = self.parameters!
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["id"] as? String {
                        self.id = value
                    }
                    if let value = dict["parameters"] as? [String: Any] {
                        self.parameters = value
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public var nodes: [ListPipelinesResponseBody.Pipelines.Pipeline.Nodes]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.nodes != nil {
                    var tmp : [Any] = []
                    for k in self.nodes! {
                        tmp.append(k.toMap())
                    }
                    map["nodes"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["nodes"] as? [Any?] {
                    var tmp : [ListPipelinesResponseBody.Pipelines.Pipeline.Nodes] = []
                    for v in value {
                        if v != nil {
                            var model = ListPipelinesResponseBody.Pipelines.Pipeline.Nodes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.nodes = tmp
                }
            }
        }
        public class Sink : Tea.TeaModel {
            public class Condition : Tea.TeaModel {
                public class DefaultSink : Tea.TeaModel {
                    public class Dataset : Tea.TeaModel {
                        public var agentSpace: String?

                        public var dataset: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.agentSpace != nil {
                                map["agentSpace"] = self.agentSpace!
                            }
                            if self.dataset != nil {
                                map["dataset"] = self.dataset!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["agentSpace"] as? String {
                                self.agentSpace = value
                            }
                            if let value = dict["dataset"] as? String {
                                self.dataset = value
                            }
                        }
                    }
                    public var dataset: ListPipelinesResponseBody.Pipelines.Sink.Condition.DefaultSink.Dataset?

                    public var type: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.dataset?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.dataset != nil {
                            map["dataset"] = self.dataset?.toMap()
                        }
                        if self.type != nil {
                            map["type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["dataset"] as? [String: Any?] {
                            var model = ListPipelinesResponseBody.Pipelines.Sink.Condition.DefaultSink.Dataset()
                            model.fromMap(value)
                            self.dataset = model
                        }
                        if let value = dict["type"] as? String {
                            self.type = value
                        }
                    }
                }
                public class Routes : Tea.TeaModel {
                    public class Sink : Tea.TeaModel {
                        public class Dataset : Tea.TeaModel {
                            public var agentSpace: String?

                            public var dataset: String?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.agentSpace != nil {
                                    map["agentSpace"] = self.agentSpace!
                                }
                                if self.dataset != nil {
                                    map["dataset"] = self.dataset!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["agentSpace"] as? String {
                                    self.agentSpace = value
                                }
                                if let value = dict["dataset"] as? String {
                                    self.dataset = value
                                }
                            }
                        }
                        public var dataset: ListPipelinesResponseBody.Pipelines.Sink.Condition.Routes.Sink.Dataset?

                        public var type: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                            try self.dataset?.validate()
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.dataset != nil {
                                map["dataset"] = self.dataset?.toMap()
                            }
                            if self.type != nil {
                                map["type"] = self.type!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["dataset"] as? [String: Any?] {
                                var model = ListPipelinesResponseBody.Pipelines.Sink.Condition.Routes.Sink.Dataset()
                                model.fromMap(value)
                                self.dataset = model
                            }
                            if let value = dict["type"] as? String {
                                self.type = value
                            }
                        }
                    }
                    public var expression: String?

                    public var id: String?

                    public var sink: ListPipelinesResponseBody.Pipelines.Sink.Condition.Routes.Sink?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.sink?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.expression != nil {
                            map["expression"] = self.expression!
                        }
                        if self.id != nil {
                            map["id"] = self.id!
                        }
                        if self.sink != nil {
                            map["sink"] = self.sink?.toMap()
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["expression"] as? String {
                            self.expression = value
                        }
                        if let value = dict["id"] as? String {
                            self.id = value
                        }
                        if let value = dict["sink"] as? [String: Any?] {
                            var model = ListPipelinesResponseBody.Pipelines.Sink.Condition.Routes.Sink()
                            model.fromMap(value)
                            self.sink = model
                        }
                    }
                }
                public var defaultSink: ListPipelinesResponseBody.Pipelines.Sink.Condition.DefaultSink?

                public var matchMode: String?

                public var routes: [ListPipelinesResponseBody.Pipelines.Sink.Condition.Routes]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.defaultSink?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.defaultSink != nil {
                        map["defaultSink"] = self.defaultSink?.toMap()
                    }
                    if self.matchMode != nil {
                        map["matchMode"] = self.matchMode!
                    }
                    if self.routes != nil {
                        var tmp : [Any] = []
                        for k in self.routes! {
                            tmp.append(k.toMap())
                        }
                        map["routes"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["defaultSink"] as? [String: Any?] {
                        var model = ListPipelinesResponseBody.Pipelines.Sink.Condition.DefaultSink()
                        model.fromMap(value)
                        self.defaultSink = model
                    }
                    if let value = dict["matchMode"] as? String {
                        self.matchMode = value
                    }
                    if let value = dict["routes"] as? [Any?] {
                        var tmp : [ListPipelinesResponseBody.Pipelines.Sink.Condition.Routes] = []
                        for v in value {
                            if v != nil {
                                var model = ListPipelinesResponseBody.Pipelines.Sink.Condition.Routes()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.routes = tmp
                    }
                }
            }
            public class Dataset : Tea.TeaModel {
                public var agentSpace: String?

                public var dataset: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.agentSpace != nil {
                        map["agentSpace"] = self.agentSpace!
                    }
                    if self.dataset != nil {
                        map["dataset"] = self.dataset!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["agentSpace"] as? String {
                        self.agentSpace = value
                    }
                    if let value = dict["dataset"] as? String {
                        self.dataset = value
                    }
                }
            }
            public var condition: ListPipelinesResponseBody.Pipelines.Sink.Condition?

            public var dataset: ListPipelinesResponseBody.Pipelines.Sink.Dataset?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.condition?.validate()
                try self.dataset?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.condition != nil {
                    map["condition"] = self.condition?.toMap()
                }
                if self.dataset != nil {
                    map["dataset"] = self.dataset?.toMap()
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["condition"] as? [String: Any?] {
                    var model = ListPipelinesResponseBody.Pipelines.Sink.Condition()
                    model.fromMap(value)
                    self.condition = model
                }
                if let value = dict["dataset"] as? [String: Any?] {
                    var model = ListPipelinesResponseBody.Pipelines.Sink.Dataset()
                    model.fromMap(value)
                    self.dataset = model
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public class Source : Tea.TeaModel {
            public class Dataset : Tea.TeaModel {
                public var dataset: String?

                public var filter: String?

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
                    if self.dataset != nil {
                        map["dataset"] = self.dataset!
                    }
                    if self.filter != nil {
                        map["filter"] = self.filter!
                    }
                    if self.version != nil {
                        map["version"] = self.version!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["dataset"] as? String {
                        self.dataset = value
                    }
                    if let value = dict["filter"] as? String {
                        self.filter = value
                    }
                    if let value = dict["version"] as? String {
                        self.version = value
                    }
                }
            }
            public class InputFields : Tea.TeaModel {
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
            public class Logstore : Tea.TeaModel {
                public var logstore: String?

                public var project: String?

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
                    if self.logstore != nil {
                        map["logstore"] = self.logstore!
                    }
                    if self.project != nil {
                        map["project"] = self.project!
                    }
                    if self.query != nil {
                        map["query"] = self.query!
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
                    if let value = dict["query"] as? String {
                        self.query = value
                    }
                }
            }
            public class Trajectory : Tea.TeaModel {
                public class Enrich : Tea.TeaModel {
                    public var columns: [String]?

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
                        if self.columns != nil {
                            map["columns"] = self.columns!
                        }
                        if self.enabled != nil {
                            map["enabled"] = self.enabled!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["columns"] as? [String] {
                            self.columns = value
                        }
                        if let value = dict["enabled"] as? Bool {
                            self.enabled = value
                        }
                    }
                }
                public var enrich: ListPipelinesResponseBody.Pipelines.Source.Trajectory.Enrich?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.enrich?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.enrich != nil {
                        map["enrich"] = self.enrich?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["enrich"] as? [String: Any?] {
                        var model = ListPipelinesResponseBody.Pipelines.Source.Trajectory.Enrich()
                        model.fromMap(value)
                        self.enrich = model
                    }
                }
            }
            public var dataset: ListPipelinesResponseBody.Pipelines.Source.Dataset?

            public var inputFields: [ListPipelinesResponseBody.Pipelines.Source.InputFields]?

            public var logstore: ListPipelinesResponseBody.Pipelines.Source.Logstore?

            public var oss: PipelineOssSource?

            public var trajectory: ListPipelinesResponseBody.Pipelines.Source.Trajectory?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.dataset?.validate()
                try self.logstore?.validate()
                try self.oss?.validate()
                try self.trajectory?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.dataset != nil {
                    map["dataset"] = self.dataset?.toMap()
                }
                if self.inputFields != nil {
                    var tmp : [Any] = []
                    for k in self.inputFields! {
                        tmp.append(k.toMap())
                    }
                    map["inputFields"] = tmp
                }
                if self.logstore != nil {
                    map["logstore"] = self.logstore?.toMap()
                }
                if self.oss != nil {
                    map["oss"] = self.oss?.toMap()
                }
                if self.trajectory != nil {
                    map["trajectory"] = self.trajectory?.toMap()
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dataset"] as? [String: Any?] {
                    var model = ListPipelinesResponseBody.Pipelines.Source.Dataset()
                    model.fromMap(value)
                    self.dataset = model
                }
                if let value = dict["inputFields"] as? [Any?] {
                    var tmp : [ListPipelinesResponseBody.Pipelines.Source.InputFields] = []
                    for v in value {
                        if v != nil {
                            var model = ListPipelinesResponseBody.Pipelines.Source.InputFields()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.inputFields = tmp
                }
                if let value = dict["logstore"] as? [String: Any?] {
                    var model = ListPipelinesResponseBody.Pipelines.Source.Logstore()
                    model.fromMap(value)
                    self.logstore = model
                }
                if let value = dict["oss"] as? [String: Any?] {
                    var model = PipelineOssSource()
                    model.fromMap(value)
                    self.oss = model
                }
                if let value = dict["trajectory"] as? [String: Any?] {
                    var model = ListPipelinesResponseBody.Pipelines.Source.Trajectory()
                    model.fromMap(value)
                    self.trajectory = model
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var committedWatermark: Int64?

        public var createTime: String?

        public var description_: String?

        public var executePolicy: ListPipelinesResponseBody.Pipelines.ExecutePolicy?

        public var lastRunId: String?

        public var lastRunStatus: String?

        public var nextTriggerTime: Int64?

        public var pausedReason: String?

        public var pipeline: ListPipelinesResponseBody.Pipelines.Pipeline?

        public var pipelineKind: String?

        public var pipelineName: String?

        public var regionId: String?

        public var scheduleStatus: String?

        public var scheduleType: String?

        public var sink: ListPipelinesResponseBody.Pipelines.Sink?

        public var source: ListPipelinesResponseBody.Pipelines.Source?

        public var updateTime: String?

        public var version: Int32?

        public var workspace: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.executePolicy?.validate()
            try self.pipeline?.validate()
            try self.sink?.validate()
            try self.source?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.committedWatermark != nil {
                map["committedWatermark"] = self.committedWatermark!
            }
            if self.createTime != nil {
                map["createTime"] = self.createTime!
            }
            if self.description_ != nil {
                map["description"] = self.description_!
            }
            if self.executePolicy != nil {
                map["executePolicy"] = self.executePolicy?.toMap()
            }
            if self.lastRunId != nil {
                map["lastRunId"] = self.lastRunId!
            }
            if self.lastRunStatus != nil {
                map["lastRunStatus"] = self.lastRunStatus!
            }
            if self.nextTriggerTime != nil {
                map["nextTriggerTime"] = self.nextTriggerTime!
            }
            if self.pausedReason != nil {
                map["pausedReason"] = self.pausedReason!
            }
            if self.pipeline != nil {
                map["pipeline"] = self.pipeline?.toMap()
            }
            if self.pipelineKind != nil {
                map["pipelineKind"] = self.pipelineKind!
            }
            if self.pipelineName != nil {
                map["pipelineName"] = self.pipelineName!
            }
            if self.regionId != nil {
                map["regionId"] = self.regionId!
            }
            if self.scheduleStatus != nil {
                map["scheduleStatus"] = self.scheduleStatus!
            }
            if self.scheduleType != nil {
                map["scheduleType"] = self.scheduleType!
            }
            if self.sink != nil {
                map["sink"] = self.sink?.toMap()
            }
            if self.source != nil {
                map["source"] = self.source?.toMap()
            }
            if self.updateTime != nil {
                map["updateTime"] = self.updateTime!
            }
            if self.version != nil {
                map["version"] = self.version!
            }
            if self.workspace != nil {
                map["workspace"] = self.workspace!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["committedWatermark"] as? Int64 {
                self.committedWatermark = value
            }
            if let value = dict["createTime"] as? String {
                self.createTime = value
            }
            if let value = dict["description"] as? String {
                self.description_ = value
            }
            if let value = dict["executePolicy"] as? [String: Any?] {
                var model = ListPipelinesResponseBody.Pipelines.ExecutePolicy()
                model.fromMap(value)
                self.executePolicy = model
            }
            if let value = dict["lastRunId"] as? String {
                self.lastRunId = value
            }
            if let value = dict["lastRunStatus"] as? String {
                self.lastRunStatus = value
            }
            if let value = dict["nextTriggerTime"] as? Int64 {
                self.nextTriggerTime = value
            }
            if let value = dict["pausedReason"] as? String {
                self.pausedReason = value
            }
            if let value = dict["pipeline"] as? [String: Any?] {
                var model = ListPipelinesResponseBody.Pipelines.Pipeline()
                model.fromMap(value)
                self.pipeline = model
            }
            if let value = dict["pipelineKind"] as? String {
                self.pipelineKind = value
            }
            if let value = dict["pipelineName"] as? String {
                self.pipelineName = value
            }
            if let value = dict["regionId"] as? String {
                self.regionId = value
            }
            if let value = dict["scheduleStatus"] as? String {
                self.scheduleStatus = value
            }
            if let value = dict["scheduleType"] as? String {
                self.scheduleType = value
            }
            if let value = dict["sink"] as? [String: Any?] {
                var model = ListPipelinesResponseBody.Pipelines.Sink()
                model.fromMap(value)
                self.sink = model
            }
            if let value = dict["source"] as? [String: Any?] {
                var model = ListPipelinesResponseBody.Pipelines.Source()
                model.fromMap(value)
                self.source = model
            }
            if let value = dict["updateTime"] as? String {
                self.updateTime = value
            }
            if let value = dict["version"] as? Int32 {
                self.version = value
            }
            if let value = dict["workspace"] as? String {
                self.workspace = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var pipelines: [ListPipelinesResponseBody.Pipelines]?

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
        if self.pipelines != nil {
            var tmp : [Any] = []
            for k in self.pipelines! {
                tmp.append(k.toMap())
            }
            map["pipelines"] = tmp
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
        if let value = dict["pipelines"] as? [Any?] {
            var tmp : [ListPipelinesResponseBody.Pipelines] = []
            for v in value {
                if v != nil {
                    var model = ListPipelinesResponseBody.Pipelines()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.pipelines = tmp
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["totalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListPipelinesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListPipelinesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListPipelinesResponseBody()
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

public class PausePipelineRequest : Tea.TeaModel {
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
        if self.reason != nil {
            map["reason"] = self.reason!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["reason"] as? String {
            self.reason = value
        }
    }
}

public class PausePipelineResponseBody : Tea.TeaModel {
    public var agentSpaceName: String?

    public var pauseTime: String?

    public var pausedReason: String?

    public var pipelineName: String?

    public var requestId: String?

    public var scheduleStatus: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpaceName != nil {
            map["agentSpaceName"] = self.agentSpaceName!
        }
        if self.pauseTime != nil {
            map["pauseTime"] = self.pauseTime!
        }
        if self.pausedReason != nil {
            map["pausedReason"] = self.pausedReason!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.scheduleStatus != nil {
            map["scheduleStatus"] = self.scheduleStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpaceName"] as? String {
            self.agentSpaceName = value
        }
        if let value = dict["pauseTime"] as? String {
            self.pauseTime = value
        }
        if let value = dict["pausedReason"] as? String {
            self.pausedReason = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["scheduleStatus"] as? String {
            self.scheduleStatus = value
        }
    }
}

public class PausePipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PausePipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PausePipelineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PreviewPipelineRequest : Tea.TeaModel {
    public class Pipeline : Tea.TeaModel {
        public class Nodes : Tea.TeaModel {
            public var id: String?

            public var parameters: [String: Any]?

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
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.parameters != nil {
                    map["parameters"] = self.parameters!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["parameters"] as? [String: Any] {
                    self.parameters = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var nodes: [PreviewPipelineRequest.Pipeline.Nodes]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.nodes != nil {
                var tmp : [Any] = []
                for k in self.nodes! {
                    tmp.append(k.toMap())
                }
                map["nodes"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["nodes"] as? [Any?] {
                var tmp : [PreviewPipelineRequest.Pipeline.Nodes] = []
                for v in value {
                    if v != nil {
                        var model = PreviewPipelineRequest.Pipeline.Nodes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.nodes = tmp
            }
        }
    }
    public class Source : Tea.TeaModel {
        public class Dataset : Tea.TeaModel {
            public var dataset: String?

            public var filter: String?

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
                if self.dataset != nil {
                    map["dataset"] = self.dataset!
                }
                if self.filter != nil {
                    map["filter"] = self.filter!
                }
                if self.version != nil {
                    map["version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dataset"] as? String {
                    self.dataset = value
                }
                if let value = dict["filter"] as? String {
                    self.filter = value
                }
                if let value = dict["version"] as? String {
                    self.version = value
                }
            }
        }
        public class InputFields : Tea.TeaModel {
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
        public class Logstore : Tea.TeaModel {
            public var logstore: String?

            public var project: String?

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
                if self.logstore != nil {
                    map["logstore"] = self.logstore!
                }
                if self.project != nil {
                    map["project"] = self.project!
                }
                if self.query != nil {
                    map["query"] = self.query!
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
                if let value = dict["query"] as? String {
                    self.query = value
                }
            }
        }
        public class Trajectory : Tea.TeaModel {
            public class Enrich : Tea.TeaModel {
                public var columns: [String]?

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
                    if self.columns != nil {
                        map["columns"] = self.columns!
                    }
                    if self.enabled != nil {
                        map["enabled"] = self.enabled!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["columns"] as? [String] {
                        self.columns = value
                    }
                    if let value = dict["enabled"] as? Bool {
                        self.enabled = value
                    }
                }
            }
            public var enrich: PreviewPipelineRequest.Source.Trajectory.Enrich?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.enrich?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enrich != nil {
                    map["enrich"] = self.enrich?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enrich"] as? [String: Any?] {
                    var model = PreviewPipelineRequest.Source.Trajectory.Enrich()
                    model.fromMap(value)
                    self.enrich = model
                }
            }
        }
        public var dataset: PreviewPipelineRequest.Source.Dataset?

        public var inputFields: [PreviewPipelineRequest.Source.InputFields]?

        public var logstore: PreviewPipelineRequest.Source.Logstore?

        public var oss: PipelineOssSource?

        public var trajectory: PreviewPipelineRequest.Source.Trajectory?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.dataset?.validate()
            try self.logstore?.validate()
            try self.oss?.validate()
            try self.trajectory?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.dataset != nil {
                map["dataset"] = self.dataset?.toMap()
            }
            if self.inputFields != nil {
                var tmp : [Any] = []
                for k in self.inputFields! {
                    tmp.append(k.toMap())
                }
                map["inputFields"] = tmp
            }
            if self.logstore != nil {
                map["logstore"] = self.logstore?.toMap()
            }
            if self.oss != nil {
                map["oss"] = self.oss?.toMap()
            }
            if self.trajectory != nil {
                map["trajectory"] = self.trajectory?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["dataset"] as? [String: Any?] {
                var model = PreviewPipelineRequest.Source.Dataset()
                model.fromMap(value)
                self.dataset = model
            }
            if let value = dict["inputFields"] as? [Any?] {
                var tmp : [PreviewPipelineRequest.Source.InputFields] = []
                for v in value {
                    if v != nil {
                        var model = PreviewPipelineRequest.Source.InputFields()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.inputFields = tmp
            }
            if let value = dict["logstore"] as? [String: Any?] {
                var model = PreviewPipelineRequest.Source.Logstore()
                model.fromMap(value)
                self.logstore = model
            }
            if let value = dict["oss"] as? [String: Any?] {
                var model = PipelineOssSource()
                model.fromMap(value)
                self.oss = model
            }
            if let value = dict["trajectory"] as? [String: Any?] {
                var model = PreviewPipelineRequest.Source.Trajectory()
                model.fromMap(value)
                self.trajectory = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var fromTime: Int64?

    public var pipeline: PreviewPipelineRequest.Pipeline?

    public var source: PreviewPipelineRequest.Source?

    public var toTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.pipeline?.validate()
        try self.source?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.fromTime != nil {
            map["fromTime"] = self.fromTime!
        }
        if self.pipeline != nil {
            map["pipeline"] = self.pipeline?.toMap()
        }
        if self.source != nil {
            map["source"] = self.source?.toMap()
        }
        if self.toTime != nil {
            map["toTime"] = self.toTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["fromTime"] as? Int64 {
            self.fromTime = value
        }
        if let value = dict["pipeline"] as? [String: Any?] {
            var model = PreviewPipelineRequest.Pipeline()
            model.fromMap(value)
            self.pipeline = model
        }
        if let value = dict["source"] as? [String: Any?] {
            var model = PreviewPipelineRequest.Source()
            model.fromMap(value)
            self.source = model
        }
        if let value = dict["toTime"] as? Int64 {
            self.toTime = value
        }
    }
}

public class PreviewPipelineResponseBody : Tea.TeaModel {
    public class Meta : Tea.TeaModel {
        public var aggQuery: String?

        public var columnTypes: [String]?

        public var count: Int32?

        public var cpuCores: Int32?

        public var cpuSec: Double?

        public var elapsedMillisecond: Int64?

        public var failedRows: Int64?

        public var hasSQL: Bool?

        public var isAccurate: Bool?

        public var keys: [String]?

        public var limited: Int32?

        public var mode: Int32?

        public var processedBytes: Int64?

        public var processedRows: Int64?

        public var progress: String?

        public var scanBytes: Int64?

        public var schema: [String: MetaSchemaValue]?

        public var skippedRows: Int64?

        public var terms: [[String: Any]]?

        public var whereQuery: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aggQuery != nil {
                map["aggQuery"] = self.aggQuery!
            }
            if self.columnTypes != nil {
                map["columnTypes"] = self.columnTypes!
            }
            if self.count != nil {
                map["count"] = self.count!
            }
            if self.cpuCores != nil {
                map["cpuCores"] = self.cpuCores!
            }
            if self.cpuSec != nil {
                map["cpuSec"] = self.cpuSec!
            }
            if self.elapsedMillisecond != nil {
                map["elapsedMillisecond"] = self.elapsedMillisecond!
            }
            if self.failedRows != nil {
                map["failedRows"] = self.failedRows!
            }
            if self.hasSQL != nil {
                map["hasSQL"] = self.hasSQL!
            }
            if self.isAccurate != nil {
                map["isAccurate"] = self.isAccurate!
            }
            if self.keys != nil {
                map["keys"] = self.keys!
            }
            if self.limited != nil {
                map["limited"] = self.limited!
            }
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.processedBytes != nil {
                map["processedBytes"] = self.processedBytes!
            }
            if self.processedRows != nil {
                map["processedRows"] = self.processedRows!
            }
            if self.progress != nil {
                map["progress"] = self.progress!
            }
            if self.scanBytes != nil {
                map["scanBytes"] = self.scanBytes!
            }
            if self.schema != nil {
                var tmp : [String: Any] = [:]
                for (k, v) in self.schema! {
                    tmp[k] = v.toMap()
                }
                map["schema"] = tmp
            }
            if self.skippedRows != nil {
                map["skippedRows"] = self.skippedRows!
            }
            if self.terms != nil {
                map["terms"] = self.terms!
            }
            if self.whereQuery != nil {
                map["whereQuery"] = self.whereQuery!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["aggQuery"] as? String {
                self.aggQuery = value
            }
            if let value = dict["columnTypes"] as? [String] {
                self.columnTypes = value
            }
            if let value = dict["count"] as? Int32 {
                self.count = value
            }
            if let value = dict["cpuCores"] as? Int32 {
                self.cpuCores = value
            }
            if let value = dict["cpuSec"] as? Double {
                self.cpuSec = value
            }
            if let value = dict["elapsedMillisecond"] as? Int64 {
                self.elapsedMillisecond = value
            }
            if let value = dict["failedRows"] as? Int64 {
                self.failedRows = value
            }
            if let value = dict["hasSQL"] as? Bool {
                self.hasSQL = value
            }
            if let value = dict["isAccurate"] as? Bool {
                self.isAccurate = value
            }
            if let value = dict["keys"] as? [String] {
                self.keys = value
            }
            if let value = dict["limited"] as? Int32 {
                self.limited = value
            }
            if let value = dict["mode"] as? Int32 {
                self.mode = value
            }
            if let value = dict["processedBytes"] as? Int64 {
                self.processedBytes = value
            }
            if let value = dict["processedRows"] as? Int64 {
                self.processedRows = value
            }
            if let value = dict["progress"] as? String {
                self.progress = value
            }
            if let value = dict["scanBytes"] as? Int64 {
                self.scanBytes = value
            }
            if let value = dict["schema"] as? [String: Any?] {
                var tmp : [String: MetaSchemaValue] = [:]
                for (k, v) in value {
                    if v != nil {
                        var model = MetaSchemaValue()
                        model.fromMap(v as? [String: Any?])
                        tmp[k] = model
                    }
                }
                self.schema = tmp
            }
            if let value = dict["skippedRows"] as? Int64 {
                self.skippedRows = value
            }
            if let value = dict["terms"] as? [[String: Any]] {
                self.terms = value
            }
            if let value = dict["whereQuery"] as? String {
                self.whereQuery = value
            }
        }
    }
    public var data: [[String: String]]?

    public var meta: PreviewPipelineResponseBody.Meta?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.meta?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.data != nil {
            map["data"] = self.data!
        }
        if self.meta != nil {
            map["meta"] = self.meta?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["data"] as? [[String: String]] {
            self.data = value
        }
        if let value = dict["meta"] as? [String: Any?] {
            var model = PreviewPipelineResponseBody.Meta()
            model.fromMap(value)
            self.meta = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class PreviewPipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PreviewPipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PreviewPipelineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PutPipelineDraftRequest : Tea.TeaModel {
    public var draftType: String?

    public var payload: Any?

    public var pipelineName: String?

    public var summary: Any?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.draftType != nil {
            map["draftType"] = self.draftType!
        }
        if self.payload != nil {
            map["payload"] = self.payload!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.summary != nil {
            map["summary"] = self.summary!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["draftType"] as? String {
            self.draftType = value
        }
        if let value = dict["payload"] as? Any {
            self.payload = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["summary"] as? Any {
            self.summary = value
        }
    }
}

public class PutPipelineDraftResponseBody : Tea.TeaModel {
    public var createTime: String?

    public var draftId: String?

    public var draftType: String?

    public var payload: Any?

    public var pipelineName: String?

    public var requestId: String?

    public var summary: Any?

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
        if self.draftId != nil {
            map["draftId"] = self.draftId!
        }
        if self.draftType != nil {
            map["draftType"] = self.draftType!
        }
        if self.payload != nil {
            map["payload"] = self.payload!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.summary != nil {
            map["summary"] = self.summary!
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
        if let value = dict["draftId"] as? String {
            self.draftId = value
        }
        if let value = dict["draftType"] as? String {
            self.draftType = value
        }
        if let value = dict["payload"] as? Any {
            self.payload = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["summary"] as? Any {
            self.summary = value
        }
        if let value = dict["updateTime"] as? String {
            self.updateTime = value
        }
    }
}

public class PutPipelineDraftResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PutPipelineDraftResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PutPipelineDraftResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RemoveAuditConversionSourceRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class RemoveAuditConversionSourceResponse : Tea.TeaModel {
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

public class ResumePipelineRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ResumePipelineResponseBody : Tea.TeaModel {
    public var agentSpaceName: String?

    public var committedWatermark: Int64?

    public var nextTriggerTime: Int64?

    public var pipelineName: String?

    public var requestId: String?

    public var scheduleStatus: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpaceName != nil {
            map["agentSpaceName"] = self.agentSpaceName!
        }
        if self.committedWatermark != nil {
            map["committedWatermark"] = self.committedWatermark!
        }
        if self.nextTriggerTime != nil {
            map["nextTriggerTime"] = self.nextTriggerTime!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.scheduleStatus != nil {
            map["scheduleStatus"] = self.scheduleStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpaceName"] as? String {
            self.agentSpaceName = value
        }
        if let value = dict["committedWatermark"] as? Int64 {
            self.committedWatermark = value
        }
        if let value = dict["nextTriggerTime"] as? Int64 {
            self.nextTriggerTime = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["scheduleStatus"] as? String {
            self.scheduleStatus = value
        }
    }
}

public class ResumePipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ResumePipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ResumePipelineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RunPipelineRequest : Tea.TeaModel {
    public class Backfill : Tea.TeaModel {
        public var backfillId: String?

        public var clientToken: String?

        public var expectedVersion: Int32?

        public var keyColumns: [String]?

        public var onConflict: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.backfillId != nil {
                map["backfillId"] = self.backfillId!
            }
            if self.clientToken != nil {
                map["clientToken"] = self.clientToken!
            }
            if self.expectedVersion != nil {
                map["expectedVersion"] = self.expectedVersion!
            }
            if self.keyColumns != nil {
                map["keyColumns"] = self.keyColumns!
            }
            if self.onConflict != nil {
                map["onConflict"] = self.onConflict!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["backfillId"] as? String {
                self.backfillId = value
            }
            if let value = dict["clientToken"] as? String {
                self.clientToken = value
            }
            if let value = dict["expectedVersion"] as? Int32 {
                self.expectedVersion = value
            }
            if let value = dict["keyColumns"] as? [String] {
                self.keyColumns = value
            }
            if let value = dict["onConflict"] as? String {
                self.onConflict = value
            }
        }
    }
    public class Output : Tea.TeaModel {
        public var dataset: Bool?

        public var inline: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.dataset != nil {
                map["dataset"] = self.dataset!
            }
            if self.inline != nil {
                map["inline"] = self.inline!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["dataset"] as? Bool {
                self.dataset = value
            }
            if let value = dict["inline"] as? Bool {
                self.inline = value
            }
        }
    }
    public var backfill: RunPipelineRequest.Backfill?

    public var fromTime: Int64?

    public var output: RunPipelineRequest.Output?

    public var toTime: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.backfill?.validate()
        try self.output?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.backfill != nil {
            map["backfill"] = self.backfill?.toMap()
        }
        if self.fromTime != nil {
            map["fromTime"] = self.fromTime!
        }
        if self.output != nil {
            map["output"] = self.output?.toMap()
        }
        if self.toTime != nil {
            map["toTime"] = self.toTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["backfill"] as? [String: Any?] {
            var model = RunPipelineRequest.Backfill()
            model.fromMap(value)
            self.backfill = model
        }
        if let value = dict["fromTime"] as? Int64 {
            self.fromTime = value
        }
        if let value = dict["output"] as? [String: Any?] {
            var model = RunPipelineRequest.Output()
            model.fromMap(value)
            self.output = model
        }
        if let value = dict["toTime"] as? Int64 {
            self.toTime = value
        }
    }
}

public class RunPipelineResponseBody : Tea.TeaModel {
    public var agentSpaceName: String?

    public var pipelineName: String?

    public var requestId: String?

    public var runId: String?

    public var status: String?

    public var triggerType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpaceName != nil {
            map["agentSpaceName"] = self.agentSpaceName!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.runId != nil {
            map["runId"] = self.runId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.triggerType != nil {
            map["triggerType"] = self.triggerType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpaceName"] as? String {
            self.agentSpaceName = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["runId"] as? String {
            self.runId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["triggerType"] as? String {
            self.triggerType = value
        }
    }
}

public class RunPipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RunPipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RunPipelineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SearchContextRequest : Tea.TeaModel {
    public class Scope : Tea.TeaModel {
        public var agentId: String?

        public var appId: String?

        public var runId: String?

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
            if self.agentId != nil {
                map["agentId"] = self.agentId!
            }
            if self.appId != nil {
                map["appId"] = self.appId!
            }
            if self.runId != nil {
                map["runId"] = self.runId!
            }
            if self.userId != nil {
                map["userId"] = self.userId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["agentId"] as? String {
                self.agentId = value
            }
            if let value = dict["appId"] as? String {
                self.appId = value
            }
            if let value = dict["runId"] as? String {
                self.runId = value
            }
            if let value = dict["userId"] as? String {
                self.userId = value
            }
        }
    }
    public var filter: [String: Any]?

    public var formatted: Bool?

    public var includeInactive: Bool?

    public var limit: Int32?

    public var query: String?

    public var retrievalOption: String?

    public var scope: SearchContextRequest.Scope?

    public var strategyIds: [String]?

    public var threshold: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.scope?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.filter != nil {
            map["filter"] = self.filter!
        }
        if self.formatted != nil {
            map["formatted"] = self.formatted!
        }
        if self.includeInactive != nil {
            map["includeInactive"] = self.includeInactive!
        }
        if self.limit != nil {
            map["limit"] = self.limit!
        }
        if self.query != nil {
            map["query"] = self.query!
        }
        if self.retrievalOption != nil {
            map["retrievalOption"] = self.retrievalOption!
        }
        if self.scope != nil {
            map["scope"] = self.scope?.toMap()
        }
        if self.strategyIds != nil {
            map["strategyIds"] = self.strategyIds!
        }
        if self.threshold != nil {
            map["threshold"] = self.threshold!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["filter"] as? [String: Any] {
            self.filter = value
        }
        if let value = dict["formatted"] as? Bool {
            self.formatted = value
        }
        if let value = dict["includeInactive"] as? Bool {
            self.includeInactive = value
        }
        if let value = dict["limit"] as? Int32 {
            self.limit = value
        }
        if let value = dict["query"] as? String {
            self.query = value
        }
        if let value = dict["retrievalOption"] as? String {
            self.retrievalOption = value
        }
        if let value = dict["scope"] as? [String: Any?] {
            var model = SearchContextRequest.Scope()
            model.fromMap(value)
            self.scope = model
        }
        if let value = dict["strategyIds"] as? [String] {
            self.strategyIds = value
        }
        if let value = dict["threshold"] as? Double {
            self.threshold = value
        }
    }
}

public class SearchContextResponseBody : Tea.TeaModel {
    public var auditStatus: String?

    public var callId: String?

    public var diagnostics: [String: Any]?

    public var mode: String?

    public var recallEventId: String?

    public var relevance: [[String: Any]]?

    public var requestId: String?

    public var results: [[String: Any]]?

    public var rewrittenQueries: [String]?

    public var status: String?

    public var strategyVersion: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.auditStatus != nil {
            map["auditStatus"] = self.auditStatus!
        }
        if self.callId != nil {
            map["callId"] = self.callId!
        }
        if self.diagnostics != nil {
            map["diagnostics"] = self.diagnostics!
        }
        if self.mode != nil {
            map["mode"] = self.mode!
        }
        if self.recallEventId != nil {
            map["recallEventId"] = self.recallEventId!
        }
        if self.relevance != nil {
            map["relevance"] = self.relevance!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.results != nil {
            map["results"] = self.results!
        }
        if self.rewrittenQueries != nil {
            map["rewrittenQueries"] = self.rewrittenQueries!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.strategyVersion != nil {
            map["strategyVersion"] = self.strategyVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["auditStatus"] as? String {
            self.auditStatus = value
        }
        if let value = dict["callId"] as? String {
            self.callId = value
        }
        if let value = dict["diagnostics"] as? [String: Any] {
            self.diagnostics = value
        }
        if let value = dict["mode"] as? String {
            self.mode = value
        }
        if let value = dict["recallEventId"] as? String {
            self.recallEventId = value
        }
        if let value = dict["relevance"] as? [[String: Any]] {
            self.relevance = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["results"] as? [[String: Any]] {
            self.results = value
        }
        if let value = dict["rewrittenQueries"] as? [String] {
            self.rewrittenQueries = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["strategyVersion"] as? String {
            self.strategyVersion = value
        }
    }
}

public class SearchContextResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SearchContextResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SearchContextResponseBody()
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

    public override init() {
        super.init()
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

public class TerminatePipelineRequest : Tea.TeaModel {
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
        if self.reason != nil {
            map["reason"] = self.reason!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["reason"] as? String {
            self.reason = value
        }
    }
}

public class TerminatePipelineResponseBody : Tea.TeaModel {
    public var agentSpaceName: String?

    public var pipelineName: String?

    public var requestId: String?

    public var scheduleStatus: String?

    public var terminateTime: String?

    public var terminatedReason: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentSpaceName != nil {
            map["agentSpaceName"] = self.agentSpaceName!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.scheduleStatus != nil {
            map["scheduleStatus"] = self.scheduleStatus!
        }
        if self.terminateTime != nil {
            map["terminateTime"] = self.terminateTime!
        }
        if self.terminatedReason != nil {
            map["terminatedReason"] = self.terminatedReason!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpaceName"] as? String {
            self.agentSpaceName = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["scheduleStatus"] as? String {
            self.scheduleStatus = value
        }
        if let value = dict["terminateTime"] as? String {
            self.terminateTime = value
        }
        if let value = dict["terminatedReason"] as? String {
            self.terminatedReason = value
        }
    }
}

public class TerminatePipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TerminatePipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TerminatePipelineResponseBody()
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
        if let value = dict["all"] as? String {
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
        if let value = dict["all"] as? String {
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

public class UpdateAgentSpaceRequest : Tea.TeaModel {
    public var cmsWorkspace: String?

    public var description_: String?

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
        if self.cmsWorkspace != nil {
            map["cmsWorkspace"] = self.cmsWorkspace!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["cmsWorkspace"] as? String {
            self.cmsWorkspace = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateAgentSpaceResponseBody : Tea.TeaModel {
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

public class UpdateAgentSpaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateAgentSpaceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateAgentSpaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateContextStoreRequest : Tea.TeaModel {
    public class Config : Tea.TeaModel {
        public class Audit : Tea.TeaModel {
            public var droppedCandidates: Bool?

            public var queryMode: String?

            public var retentionDays: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.droppedCandidates != nil {
                    map["droppedCandidates"] = self.droppedCandidates!
                }
                if self.queryMode != nil {
                    map["queryMode"] = self.queryMode!
                }
                if self.retentionDays != nil {
                    map["retentionDays"] = self.retentionDays!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["droppedCandidates"] as? Bool {
                    self.droppedCandidates = value
                }
                if let value = dict["queryMode"] as? String {
                    self.queryMode = value
                }
                if let value = dict["retentionDays"] as? Int32 {
                    self.retentionDays = value
                }
            }
        }
        public class ExtractionPolicies : Tea.TeaModel {
            public class Model : Tea.TeaModel {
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
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                }
            }
            public class StoragePolicy : Tea.TeaModel {
                public var allowedActions: [String]?

                public var dedupe: Bool?

                public var humanEditProtection: Bool?

                public var mergeKey: String?

                public var mode: String?

                public var similarityThreshold: Double?

                public var ttlDays: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.allowedActions != nil {
                        map["allowedActions"] = self.allowedActions!
                    }
                    if self.dedupe != nil {
                        map["dedupe"] = self.dedupe!
                    }
                    if self.humanEditProtection != nil {
                        map["humanEditProtection"] = self.humanEditProtection!
                    }
                    if self.mergeKey != nil {
                        map["mergeKey"] = self.mergeKey!
                    }
                    if self.mode != nil {
                        map["mode"] = self.mode!
                    }
                    if self.similarityThreshold != nil {
                        map["similarityThreshold"] = self.similarityThreshold!
                    }
                    if self.ttlDays != nil {
                        map["ttlDays"] = self.ttlDays!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["allowedActions"] as? [String] {
                        self.allowedActions = value
                    }
                    if let value = dict["dedupe"] as? Bool {
                        self.dedupe = value
                    }
                    if let value = dict["humanEditProtection"] as? Bool {
                        self.humanEditProtection = value
                    }
                    if let value = dict["mergeKey"] as? String {
                        self.mergeKey = value
                    }
                    if let value = dict["mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["similarityThreshold"] as? Double {
                        self.similarityThreshold = value
                    }
                    if let value = dict["ttlDays"] as? Int32 {
                        self.ttlDays = value
                    }
                }
            }
            public var categories: [String]?

            public var customInstructions: String?

            public var enabled: Bool?

            public var excludeRules: [String]?

            public var model: UpdateContextStoreRequest.Config.ExtractionPolicies.Model?

            public var name: String?

            public var preset: String?

            public var storagePolicy: UpdateContextStoreRequest.Config.ExtractionPolicies.StoragePolicy?

            public var strategyId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.model?.validate()
                try self.storagePolicy?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.categories != nil {
                    map["categories"] = self.categories!
                }
                if self.customInstructions != nil {
                    map["customInstructions"] = self.customInstructions!
                }
                if self.enabled != nil {
                    map["enabled"] = self.enabled!
                }
                if self.excludeRules != nil {
                    map["excludeRules"] = self.excludeRules!
                }
                if self.model != nil {
                    map["model"] = self.model?.toMap()
                }
                if self.name != nil {
                    map["name"] = self.name!
                }
                if self.preset != nil {
                    map["preset"] = self.preset!
                }
                if self.storagePolicy != nil {
                    map["storagePolicy"] = self.storagePolicy?.toMap()
                }
                if self.strategyId != nil {
                    map["strategyId"] = self.strategyId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["categories"] as? [String] {
                    self.categories = value
                }
                if let value = dict["customInstructions"] as? String {
                    self.customInstructions = value
                }
                if let value = dict["enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["excludeRules"] as? [String] {
                    self.excludeRules = value
                }
                if let value = dict["model"] as? [String: Any?] {
                    var model = UpdateContextStoreRequest.Config.ExtractionPolicies.Model()
                    model.fromMap(value)
                    self.model = model
                }
                if let value = dict["name"] as? String {
                    self.name = value
                }
                if let value = dict["preset"] as? String {
                    self.preset = value
                }
                if let value = dict["storagePolicy"] as? [String: Any?] {
                    var model = UpdateContextStoreRequest.Config.ExtractionPolicies.StoragePolicy()
                    model.fromMap(value)
                    self.storagePolicy = model
                }
                if let value = dict["strategyId"] as? String {
                    self.strategyId = value
                }
            }
        }
        public class ExtractionPolicy : Tea.TeaModel {
            public class Model : Tea.TeaModel {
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
                    if self.name != nil {
                        map["name"] = self.name!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["name"] as? String {
                        self.name = value
                    }
                }
            }
            public var categories: [String]?

            public var customInstructions: String?

            public var excludeRules: [String]?

            public var model: UpdateContextStoreRequest.Config.ExtractionPolicy.Model?

            public var preset: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.model?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.categories != nil {
                    map["categories"] = self.categories!
                }
                if self.customInstructions != nil {
                    map["customInstructions"] = self.customInstructions!
                }
                if self.excludeRules != nil {
                    map["excludeRules"] = self.excludeRules!
                }
                if self.model != nil {
                    map["model"] = self.model?.toMap()
                }
                if self.preset != nil {
                    map["preset"] = self.preset!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["categories"] as? [String] {
                    self.categories = value
                }
                if let value = dict["customInstructions"] as? String {
                    self.customInstructions = value
                }
                if let value = dict["excludeRules"] as? [String] {
                    self.excludeRules = value
                }
                if let value = dict["model"] as? [String: Any?] {
                    var model = UpdateContextStoreRequest.Config.ExtractionPolicy.Model()
                    model.fromMap(value)
                    self.model = model
                }
                if let value = dict["preset"] as? String {
                    self.preset = value
                }
            }
        }
        public class ScopePolicy : Tea.TeaModel {
            public var requiredAnyOf: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.requiredAnyOf != nil {
                    map["requiredAnyOf"] = self.requiredAnyOf!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["requiredAnyOf"] as? [String] {
                    self.requiredAnyOf = value
                }
            }
        }
        public class Source : Tea.TeaModel {
            public class Dataset : Tea.TeaModel {
                public class CustomFields : Tea.TeaModel {
                    public var description_: String?

                    public var sensitive: Bool?

                    public var sourceField: String?

                    public var target: String?

                    public var usage: String?

                    public override init() {
                        super.init()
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
                        if self.sensitive != nil {
                            map["sensitive"] = self.sensitive!
                        }
                        if self.sourceField != nil {
                            map["sourceField"] = self.sourceField!
                        }
                        if self.target != nil {
                            map["target"] = self.target!
                        }
                        if self.usage != nil {
                            map["usage"] = self.usage!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["description"] as? String {
                            self.description_ = value
                        }
                        if let value = dict["sensitive"] as? Bool {
                            self.sensitive = value
                        }
                        if let value = dict["sourceField"] as? String {
                            self.sourceField = value
                        }
                        if let value = dict["target"] as? String {
                            self.target = value
                        }
                        if let value = dict["usage"] as? String {
                            self.usage = value
                        }
                    }
                }
                public class Filter : Tea.TeaModel {
                    public var where_: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.where_ != nil {
                            map["where"] = self.where_!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["where"] as? String {
                            self.where_ = value
                        }
                    }
                }
                public var customFields: [UpdateContextStoreRequest.Config.Source.Dataset.CustomFields]?

                public var filter: UpdateContextStoreRequest.Config.Source.Dataset.Filter?

                public var pollIntervalSeconds: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.filter?.validate()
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
                    if self.filter != nil {
                        map["filter"] = self.filter?.toMap()
                    }
                    if self.pollIntervalSeconds != nil {
                        map["pollIntervalSeconds"] = self.pollIntervalSeconds!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["customFields"] as? [Any?] {
                        var tmp : [UpdateContextStoreRequest.Config.Source.Dataset.CustomFields] = []
                        for v in value {
                            if v != nil {
                                var model = UpdateContextStoreRequest.Config.Source.Dataset.CustomFields()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.customFields = tmp
                    }
                    if let value = dict["filter"] as? [String: Any?] {
                        var model = UpdateContextStoreRequest.Config.Source.Dataset.Filter()
                        model.fromMap(value)
                        self.filter = model
                    }
                    if let value = dict["pollIntervalSeconds"] as? Int32 {
                        self.pollIntervalSeconds = value
                    }
                }
            }
            public class Trajectory : Tea.TeaModel {
                public class Filter : Tea.TeaModel {
                    public var agentNames: [String]?

                    public var excludeDegraded: Bool?

                    public var minStepCount: Int32?

                    public var query: String?

                    public var serviceNames: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.agentNames != nil {
                            map["agentNames"] = self.agentNames!
                        }
                        if self.excludeDegraded != nil {
                            map["excludeDegraded"] = self.excludeDegraded!
                        }
                        if self.minStepCount != nil {
                            map["minStepCount"] = self.minStepCount!
                        }
                        if self.query != nil {
                            map["query"] = self.query!
                        }
                        if self.serviceNames != nil {
                            map["serviceNames"] = self.serviceNames!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentNames"] as? [String] {
                            self.agentNames = value
                        }
                        if let value = dict["excludeDegraded"] as? Bool {
                            self.excludeDegraded = value
                        }
                        if let value = dict["minStepCount"] as? Int32 {
                            self.minStepCount = value
                        }
                        if let value = dict["query"] as? String {
                            self.query = value
                        }
                        if let value = dict["serviceNames"] as? [String] {
                            self.serviceNames = value
                        }
                    }
                }
                public class ScopeMapping : Tea.TeaModel {
                    public var agentId: String?

                    public var appId: String?

                    public var runId: String?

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
                        if self.agentId != nil {
                            map["agentId"] = self.agentId!
                        }
                        if self.appId != nil {
                            map["appId"] = self.appId!
                        }
                        if self.runId != nil {
                            map["runId"] = self.runId!
                        }
                        if self.userId != nil {
                            map["userId"] = self.userId!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentId"] as? String {
                            self.agentId = value
                        }
                        if let value = dict["appId"] as? String {
                            self.appId = value
                        }
                        if let value = dict["runId"] as? String {
                            self.runId = value
                        }
                        if let value = dict["userId"] as? String {
                            self.userId = value
                        }
                    }
                }
                public var filter: UpdateContextStoreRequest.Config.Source.Trajectory.Filter?

                public var logstore: String?

                public var pollIntervalSeconds: Int32?

                public var scopeMapping: UpdateContextStoreRequest.Config.Source.Trajectory.ScopeMapping?

                public var scopeMappingVersion: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.filter?.validate()
                    try self.scopeMapping?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.filter != nil {
                        map["filter"] = self.filter?.toMap()
                    }
                    if self.logstore != nil {
                        map["logstore"] = self.logstore!
                    }
                    if self.pollIntervalSeconds != nil {
                        map["pollIntervalSeconds"] = self.pollIntervalSeconds!
                    }
                    if self.scopeMapping != nil {
                        map["scopeMapping"] = self.scopeMapping?.toMap()
                    }
                    if self.scopeMappingVersion != nil {
                        map["scopeMappingVersion"] = self.scopeMappingVersion!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["filter"] as? [String: Any?] {
                        var model = UpdateContextStoreRequest.Config.Source.Trajectory.Filter()
                        model.fromMap(value)
                        self.filter = model
                    }
                    if let value = dict["logstore"] as? String {
                        self.logstore = value
                    }
                    if let value = dict["pollIntervalSeconds"] as? Int32 {
                        self.pollIntervalSeconds = value
                    }
                    if let value = dict["scopeMapping"] as? [String: Any?] {
                        var model = UpdateContextStoreRequest.Config.Source.Trajectory.ScopeMapping()
                        model.fromMap(value)
                        self.scopeMapping = model
                    }
                    if let value = dict["scopeMappingVersion"] as? Int32 {
                        self.scopeMappingVersion = value
                    }
                }
            }
            public var agentSpace: String?

            public var dataset: UpdateContextStoreRequest.Config.Source.Dataset?

            public var startTime: String?

            public var trajectory: UpdateContextStoreRequest.Config.Source.Trajectory?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.dataset?.validate()
                try self.trajectory?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentSpace != nil {
                    map["agentSpace"] = self.agentSpace!
                }
                if self.dataset != nil {
                    map["dataset"] = self.dataset?.toMap()
                }
                if self.startTime != nil {
                    map["startTime"] = self.startTime!
                }
                if self.trajectory != nil {
                    map["trajectory"] = self.trajectory?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["agentSpace"] as? String {
                    self.agentSpace = value
                }
                if let value = dict["dataset"] as? [String: Any?] {
                    var model = UpdateContextStoreRequest.Config.Source.Dataset()
                    model.fromMap(value)
                    self.dataset = model
                }
                if let value = dict["startTime"] as? String {
                    self.startTime = value
                }
                if let value = dict["trajectory"] as? [String: Any?] {
                    var model = UpdateContextStoreRequest.Config.Source.Trajectory()
                    model.fromMap(value)
                    self.trajectory = model
                }
            }
        }
        public class StoragePolicy : Tea.TeaModel {
            public var allowedActions: [String]?

            public var dedupe: Bool?

            public var humanEditProtection: Bool?

            public var mergeKey: String?

            public var mode: String?

            public var similarityThreshold: Double?

            public var ttlDays: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allowedActions != nil {
                    map["allowedActions"] = self.allowedActions!
                }
                if self.dedupe != nil {
                    map["dedupe"] = self.dedupe!
                }
                if self.humanEditProtection != nil {
                    map["humanEditProtection"] = self.humanEditProtection!
                }
                if self.mergeKey != nil {
                    map["mergeKey"] = self.mergeKey!
                }
                if self.mode != nil {
                    map["mode"] = self.mode!
                }
                if self.similarityThreshold != nil {
                    map["similarityThreshold"] = self.similarityThreshold!
                }
                if self.ttlDays != nil {
                    map["ttlDays"] = self.ttlDays!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["allowedActions"] as? [String] {
                    self.allowedActions = value
                }
                if let value = dict["dedupe"] as? Bool {
                    self.dedupe = value
                }
                if let value = dict["humanEditProtection"] as? Bool {
                    self.humanEditProtection = value
                }
                if let value = dict["mergeKey"] as? String {
                    self.mergeKey = value
                }
                if let value = dict["mode"] as? String {
                    self.mode = value
                }
                if let value = dict["similarityThreshold"] as? Double {
                    self.similarityThreshold = value
                }
                if let value = dict["ttlDays"] as? Int32 {
                    self.ttlDays = value
                }
            }
        }
        public var audit: UpdateContextStoreRequest.Config.Audit?

        public var extractionPolicies: [UpdateContextStoreRequest.Config.ExtractionPolicies]?

        public var extractionPolicy: UpdateContextStoreRequest.Config.ExtractionPolicy?

        public var metadataField: [String: String]?

        public var runtimeRecallEnabled: Bool?

        public var scopePolicy: UpdateContextStoreRequest.Config.ScopePolicy?

        public var source: UpdateContextStoreRequest.Config.Source?

        public var storagePolicy: UpdateContextStoreRequest.Config.StoragePolicy?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.audit?.validate()
            try self.extractionPolicy?.validate()
            try self.scopePolicy?.validate()
            try self.source?.validate()
            try self.storagePolicy?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.audit != nil {
                map["audit"] = self.audit?.toMap()
            }
            if self.extractionPolicies != nil {
                var tmp : [Any] = []
                for k in self.extractionPolicies! {
                    tmp.append(k.toMap())
                }
                map["extractionPolicies"] = tmp
            }
            if self.extractionPolicy != nil {
                map["extractionPolicy"] = self.extractionPolicy?.toMap()
            }
            if self.metadataField != nil {
                map["metadataField"] = self.metadataField!
            }
            if self.runtimeRecallEnabled != nil {
                map["runtimeRecallEnabled"] = self.runtimeRecallEnabled!
            }
            if self.scopePolicy != nil {
                map["scopePolicy"] = self.scopePolicy?.toMap()
            }
            if self.source != nil {
                map["source"] = self.source?.toMap()
            }
            if self.storagePolicy != nil {
                map["storagePolicy"] = self.storagePolicy?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["audit"] as? [String: Any?] {
                var model = UpdateContextStoreRequest.Config.Audit()
                model.fromMap(value)
                self.audit = model
            }
            if let value = dict["extractionPolicies"] as? [Any?] {
                var tmp : [UpdateContextStoreRequest.Config.ExtractionPolicies] = []
                for v in value {
                    if v != nil {
                        var model = UpdateContextStoreRequest.Config.ExtractionPolicies()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.extractionPolicies = tmp
            }
            if let value = dict["extractionPolicy"] as? [String: Any?] {
                var model = UpdateContextStoreRequest.Config.ExtractionPolicy()
                model.fromMap(value)
                self.extractionPolicy = model
            }
            if let value = dict["metadataField"] as? [String: String] {
                self.metadataField = value
            }
            if let value = dict["runtimeRecallEnabled"] as? Bool {
                self.runtimeRecallEnabled = value
            }
            if let value = dict["scopePolicy"] as? [String: Any?] {
                var model = UpdateContextStoreRequest.Config.ScopePolicy()
                model.fromMap(value)
                self.scopePolicy = model
            }
            if let value = dict["source"] as? [String: Any?] {
                var model = UpdateContextStoreRequest.Config.Source()
                model.fromMap(value)
                self.source = model
            }
            if let value = dict["storagePolicy"] as? [String: Any?] {
                var model = UpdateContextStoreRequest.Config.StoragePolicy()
                model.fromMap(value)
                self.storagePolicy = model
            }
        }
    }
    public var changeNote: String?

    public var config: UpdateContextStoreRequest.Config?

    public var contextType: String?

    public var description_: String?

    public var expectedRuntimeRecallRevision: Int64?

    public var reason: String?

    public var status: String?

    public var clientToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.config?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.changeNote != nil {
            map["changeNote"] = self.changeNote!
        }
        if self.config != nil {
            map["config"] = self.config?.toMap()
        }
        if self.contextType != nil {
            map["contextType"] = self.contextType!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.expectedRuntimeRecallRevision != nil {
            map["expectedRuntimeRecallRevision"] = self.expectedRuntimeRecallRevision!
        }
        if self.reason != nil {
            map["reason"] = self.reason!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["changeNote"] as? String {
            self.changeNote = value
        }
        if let value = dict["config"] as? [String: Any?] {
            var model = UpdateContextStoreRequest.Config()
            model.fromMap(value)
            self.config = model
        }
        if let value = dict["contextType"] as? String {
            self.contextType = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["expectedRuntimeRecallRevision"] as? Int64 {
            self.expectedRuntimeRecallRevision = value
        }
        if let value = dict["reason"] as? String {
            self.reason = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateContextStoreResponseBody : Tea.TeaModel {
    public class Config : Tea.TeaModel {
        public var runtimeRecallEnabled: Bool?

        public var runtimeRecallRevision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.runtimeRecallEnabled != nil {
                map["runtimeRecallEnabled"] = self.runtimeRecallEnabled!
            }
            if self.runtimeRecallRevision != nil {
                map["runtimeRecallRevision"] = self.runtimeRecallRevision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["runtimeRecallEnabled"] as? Bool {
                self.runtimeRecallEnabled = value
            }
            if let value = dict["runtimeRecallRevision"] as? Int64 {
                self.runtimeRecallRevision = value
            }
        }
    }
    public var config: UpdateContextStoreResponseBody.Config?

    public var requestId: String?

    public var strategyVersion: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.config?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.config != nil {
            map["config"] = self.config?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.strategyVersion != nil {
            map["strategyVersion"] = self.strategyVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any?] {
            var model = UpdateContextStoreResponseBody.Config()
            model.fromMap(value)
            self.config = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["strategyVersion"] as? Int32 {
            self.strategyVersion = value
        }
    }
}

public class UpdateContextStoreResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateContextStoreResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateContextStoreResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDatasetRequest : Tea.TeaModel {
    public class Renames : Tea.TeaModel {
        public var newName: String?

        public var oldName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.newName != nil {
                map["newName"] = self.newName!
            }
            if self.oldName != nil {
                map["oldName"] = self.oldName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["newName"] as? String {
                self.newName = value
            }
            if let value = dict["oldName"] as? String {
                self.oldName = value
            }
        }
    }
    public var description_: String?

    public var renames: [UpdateDatasetRequest.Renames]?

    public var schema: [String: IndexKey]?

    public var ttlDays: Int32?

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
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.renames != nil {
            var tmp : [Any] = []
            for k in self.renames! {
                tmp.append(k.toMap())
            }
            map["renames"] = tmp
        }
        if self.schema != nil {
            var tmp : [String: Any] = [:]
            for (k, v) in self.schema! {
                tmp[k] = v.toMap()
            }
            map["schema"] = tmp
        }
        if self.ttlDays != nil {
            map["ttlDays"] = self.ttlDays!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["renames"] as? [Any?] {
            var tmp : [UpdateDatasetRequest.Renames] = []
            for v in value {
                if v != nil {
                    var model = UpdateDatasetRequest.Renames()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.renames = tmp
        }
        if let value = dict["schema"] as? [String: Any?] {
            var tmp : [String: IndexKey] = [:]
            for (k, v) in value {
                if v != nil {
                    var model = IndexKey()
                    model.fromMap(v as? [String: Any?])
                    tmp[k] = model
                }
            }
            self.schema = tmp
        }
        if let value = dict["ttlDays"] as? Int32 {
            self.ttlDays = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateDatasetResponseBody : Tea.TeaModel {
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

public class UpdateDatasetResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDatasetResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateDatasetResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateEvaluationRunRequest : Tea.TeaModel {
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
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class UpdateEvaluationRunResponseBody : Tea.TeaModel {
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

public class UpdateEvaluationRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateEvaluationRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateEvaluationRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateEvaluationTaskRequest : Tea.TeaModel {
    public var config: [String: String]?

    public var dataFilter: String?

    public var description_: String?

    public var evaluators: [Evaluator]?

    public var runStrategies: RunStrategies?

    public var status: String?

    public var tags: [String: String]?

    public var clientToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.runStrategies?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.dataFilter != nil {
            map["dataFilter"] = self.dataFilter!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.evaluators != nil {
            var tmp : [Any] = []
            for k in self.evaluators! {
                tmp.append(k.toMap())
            }
            map["evaluators"] = tmp
        }
        if self.runStrategies != nil {
            map["runStrategies"] = self.runStrategies?.toMap()
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.tags != nil {
            map["tags"] = self.tags!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: String] {
            self.config = value
        }
        if let value = dict["dataFilter"] as? String {
            self.dataFilter = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["evaluators"] as? [Any?] {
            var tmp : [Evaluator] = []
            for v in value {
                if v != nil {
                    var model = Evaluator()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluators = tmp
        }
        if let value = dict["runStrategies"] as? [String: Any?] {
            var model = RunStrategies()
            model.fromMap(value)
            self.runStrategies = model
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["tags"] as? [String: String] {
            self.tags = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateEvaluationTaskResponseBody : Tea.TeaModel {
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

public class UpdateEvaluationTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateEvaluationTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateEvaluationTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateEvaluatorRequest : Tea.TeaModel {
    public class Skills : Tea.TeaModel {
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

        public var files: [UpdateEvaluatorRequest.Skills.Files]?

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
                var tmp : [UpdateEvaluatorRequest.Skills.Files] = []
                for v in value {
                    if v != nil {
                        var model = UpdateEvaluatorRequest.Skills.Files()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.files = tmp
            }
            if let value = dict["skillName"] as? String {
                self.skillName = value
            }
        }
    }
    public var annotations: [String]?

    public var config: [String: Any]?

    public var createVersion: Bool?

    public var description_: String?

    public var displayName: String?

    public var properties: [String: Any]?

    public var skills: [UpdateEvaluatorRequest.Skills]?

    public var status: String?

    public var version: String?

    public var versionDescription: String?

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
        if self.annotations != nil {
            map["annotations"] = self.annotations!
        }
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.createVersion != nil {
            map["createVersion"] = self.createVersion!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.properties != nil {
            map["properties"] = self.properties!
        }
        if self.skills != nil {
            var tmp : [Any] = []
            for k in self.skills! {
                tmp.append(k.toMap())
            }
            map["skills"] = tmp
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        if self.versionDescription != nil {
            map["versionDescription"] = self.versionDescription!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["annotations"] as? [String] {
            self.annotations = value
        }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["createVersion"] as? Bool {
            self.createVersion = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["properties"] as? [String: Any] {
            self.properties = value
        }
        if let value = dict["skills"] as? [Any?] {
            var tmp : [UpdateEvaluatorRequest.Skills] = []
            for v in value {
                if v != nil {
                    var model = UpdateEvaluatorRequest.Skills()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.skills = tmp
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
        if let value = dict["versionDescription"] as? String {
            self.versionDescription = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateEvaluatorResponseBody : Tea.TeaModel {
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

public class UpdateEvaluatorResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateEvaluatorResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateEvaluatorResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateEvaluatorSkillRequest : Tea.TeaModel {
    public class Files : Tea.TeaModel {
        public var content: String?

        public var name: String?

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
            if self.content != nil {
                map["content"] = self.content!
            }
            if self.name != nil {
                map["name"] = self.name!
            }
            if self.remark != nil {
                map["remark"] = self.remark!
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
            if let value = dict["remark"] as? String {
                self.remark = value
            }
        }
    }
    public var agentSpace: String?

    public var description_: String?

    public var displayName: String?

    public var enable: Bool?

    public var evaluatorVersion: String?

    public var files: [UpdateEvaluatorSkillRequest.Files]?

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
        if self.agentSpace != nil {
            map["agentSpace"] = self.agentSpace!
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
        if self.evaluatorVersion != nil {
            map["evaluatorVersion"] = self.evaluatorVersion!
        }
        if self.files != nil {
            var tmp : [Any] = []
            for k in self.files! {
                tmp.append(k.toMap())
            }
            map["files"] = tmp
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["agentSpace"] as? String {
            self.agentSpace = value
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
        if let value = dict["evaluatorVersion"] as? String {
            self.evaluatorVersion = value
        }
        if let value = dict["files"] as? [Any?] {
            var tmp : [UpdateEvaluatorSkillRequest.Files] = []
            for v in value {
                if v != nil {
                    var model = UpdateEvaluatorSkillRequest.Files()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.files = tmp
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateEvaluatorSkillResponseBody : Tea.TeaModel {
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

public class UpdateEvaluatorSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateEvaluatorSkillResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateEvaluatorSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateEvaluatorVersionStatusRequest : Tea.TeaModel {
    public var expectedStatus: String?

    public var status: String?

    public var version: String?

    public var versionDescription: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expectedStatus != nil {
            map["expectedStatus"] = self.expectedStatus!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.version != nil {
            map["version"] = self.version!
        }
        if self.versionDescription != nil {
            map["versionDescription"] = self.versionDescription!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["expectedStatus"] as? String {
            self.expectedStatus = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["version"] as? String {
            self.version = value
        }
        if let value = dict["versionDescription"] as? String {
            self.versionDescription = value
        }
    }
}

public class UpdateEvaluatorVersionStatusResponseBody : Tea.TeaModel {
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

public class UpdateEvaluatorVersionStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateEvaluatorVersionStatusResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateEvaluatorVersionStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateExperimentPlanRequest : Tea.TeaModel {
    public var config: [String: Any]?

    public var datasetId: String?

    public var datasetProject: String?

    public var description_: String?

    public var evaluators: [Evaluator]?

    public var experimentType: String?

    public var experiments: [ExperimentConfig]?

    public var input: [String: Any]?

    public var pipelineName: String?

    public var planName: String?

    public var querySql: String?

    public var selectedItemIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.datasetId != nil {
            map["datasetId"] = self.datasetId!
        }
        if self.datasetProject != nil {
            map["datasetProject"] = self.datasetProject!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.evaluators != nil {
            var tmp : [Any] = []
            for k in self.evaluators! {
                tmp.append(k.toMap())
            }
            map["evaluators"] = tmp
        }
        if self.experimentType != nil {
            map["experimentType"] = self.experimentType!
        }
        if self.experiments != nil {
            var tmp : [Any] = []
            for k in self.experiments! {
                tmp.append(k.toMap())
            }
            map["experiments"] = tmp
        }
        if self.input != nil {
            map["input"] = self.input!
        }
        if self.pipelineName != nil {
            map["pipelineName"] = self.pipelineName!
        }
        if self.planName != nil {
            map["planName"] = self.planName!
        }
        if self.querySql != nil {
            map["querySql"] = self.querySql!
        }
        if self.selectedItemIds != nil {
            map["selectedItemIds"] = self.selectedItemIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["datasetId"] as? String {
            self.datasetId = value
        }
        if let value = dict["datasetProject"] as? String {
            self.datasetProject = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["evaluators"] as? [Any?] {
            var tmp : [Evaluator] = []
            for v in value {
                if v != nil {
                    var model = Evaluator()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.evaluators = tmp
        }
        if let value = dict["experimentType"] as? String {
            self.experimentType = value
        }
        if let value = dict["experiments"] as? [Any?] {
            var tmp : [ExperimentConfig] = []
            for v in value {
                if v != nil {
                    var model = ExperimentConfig()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.experiments = tmp
        }
        if let value = dict["input"] as? [String: Any] {
            self.input = value
        }
        if let value = dict["pipelineName"] as? String {
            self.pipelineName = value
        }
        if let value = dict["planName"] as? String {
            self.planName = value
        }
        if let value = dict["querySql"] as? String {
            self.querySql = value
        }
        if let value = dict["selectedItemIds"] as? [String] {
            self.selectedItemIds = value
        }
    }
}

public class UpdateExperimentPlanResponseBody : Tea.TeaModel {
    public var message: String?

    public var planId: String?

    public var requestId: String?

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
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.planId != nil {
            map["planId"] = self.planId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["planId"] as? String {
            self.planId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class UpdateExperimentPlanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateExperimentPlanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateExperimentPlanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateExperimentRunRequest : Tea.TeaModel {
    public var completedAt: Int64?

    public var completedTasks: Int32?

    public var executedAt: Int64?

    public var failedTasks: Int32?

    public var recordName: String?

    public var status: String?

    public var totalTasks: Int32?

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
        if self.completedAt != nil {
            map["completedAt"] = self.completedAt!
        }
        if self.completedTasks != nil {
            map["completedTasks"] = self.completedTasks!
        }
        if self.executedAt != nil {
            map["executedAt"] = self.executedAt!
        }
        if self.failedTasks != nil {
            map["failedTasks"] = self.failedTasks!
        }
        if self.recordName != nil {
            map["recordName"] = self.recordName!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.totalTasks != nil {
            map["totalTasks"] = self.totalTasks!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["completedAt"] as? Int64 {
            self.completedAt = value
        }
        if let value = dict["completedTasks"] as? Int32 {
            self.completedTasks = value
        }
        if let value = dict["executedAt"] as? Int64 {
            self.executedAt = value
        }
        if let value = dict["failedTasks"] as? Int32 {
            self.failedTasks = value
        }
        if let value = dict["recordName"] as? String {
            self.recordName = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["totalTasks"] as? Int32 {
            self.totalTasks = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateExperimentRunResponseBody : Tea.TeaModel {
    public var message: String?

    public var recordId: String?

    public var requestId: String?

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
        if self.message != nil {
            map["message"] = self.message!
        }
        if self.recordId != nil {
            map["recordId"] = self.recordId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["recordId"] as? String {
            self.recordId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
    }
}

public class UpdateExperimentRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateExperimentRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateExperimentRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateGymRequest : Tea.TeaModel {
    public var config: [String: Any]?

    public var description_: String?

    public var desiredState: String?

    public var displayName: String?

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
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.desiredState != nil {
            map["desiredState"] = self.desiredState!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["desiredState"] as? String {
            self.desiredState = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateGymResponseBody : Tea.TeaModel {
    public var gym: Gym?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.gym?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gym != nil {
            map["gym"] = self.gym?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["gym"] as? [String: Any?] {
            var model = Gym()
            model.fromMap(value)
            self.gym = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateGymResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateGymResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateGymResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateOptimizationProjectRequest : Tea.TeaModel {
    public var config: [String: Any]?

    public var description_: String?

    public var displayName: String?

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
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.displayName != nil {
            map["displayName"] = self.displayName!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["displayName"] as? String {
            self.displayName = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateOptimizationProjectResponseBody : Tea.TeaModel {
    public var project: OptimizationProject?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.project?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.project != nil {
            map["project"] = self.project?.toMap()
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["project"] as? [String: Any?] {
            var model = OptimizationProject()
            model.fromMap(value)
            self.project = model
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateOptimizationProjectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateOptimizationProjectResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateOptimizationProjectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateOptimizeRunRequest : Tea.TeaModel {
    public var extra: [String: Any]?

    public var status: String?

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
        if self.extra != nil {
            map["extra"] = self.extra!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["extra"] as? [String: Any] {
            self.extra = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateOptimizeRunResponseBody : Tea.TeaModel {
    public var optimizeRunId: String?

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
        if self.optimizeRunId != nil {
            map["optimizeRunId"] = self.optimizeRunId!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["optimizeRunId"] as? String {
            self.optimizeRunId = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateOptimizeRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateOptimizeRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateOptimizeRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateOptimizeTaskRequest : Tea.TeaModel {
    public var config: [String: Any]?

    public var expectedUpdateTime: String?

    public var status: String?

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
        if self.config != nil {
            map["config"] = self.config!
        }
        if self.expectedUpdateTime != nil {
            map["expectedUpdateTime"] = self.expectedUpdateTime!
        }
        if self.status != nil {
            map["status"] = self.status!
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["config"] as? [String: Any] {
            self.config = value
        }
        if let value = dict["expectedUpdateTime"] as? String {
            self.expectedUpdateTime = value
        }
        if let value = dict["status"] as? String {
            self.status = value
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdateOptimizeTaskResponseBody : Tea.TeaModel {
    public var extra: [String: Any]?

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
        if self.extra != nil {
            map["extra"] = self.extra!
        }
        if self.requestId != nil {
            map["requestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["extra"] as? [String: Any] {
            self.extra = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateOptimizeTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateOptimizeTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateOptimizeTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdatePipelineRequest : Tea.TeaModel {
    public class ExecutePolicy : Tea.TeaModel {
        public class Continuous : Tea.TeaModel {
            public var fromTime: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
            }
        }
        public class RunOnce : Tea.TeaModel {
            public var fromTime: Int64?

            public var toTime: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                if self.toTime != nil {
                    map["toTime"] = self.toTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
                if let value = dict["toTime"] as? Int64 {
                    self.toTime = value
                }
            }
        }
        public class Scheduled : Tea.TeaModel {
            public var dataWindow: String?

            public var fromTime: Int64?

            public var interval: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.dataWindow != nil {
                    map["dataWindow"] = self.dataWindow!
                }
                if self.fromTime != nil {
                    map["fromTime"] = self.fromTime!
                }
                if self.interval != nil {
                    map["interval"] = self.interval!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dataWindow"] as? String {
                    self.dataWindow = value
                }
                if let value = dict["fromTime"] as? Int64 {
                    self.fromTime = value
                }
                if let value = dict["interval"] as? String {
                    self.interval = value
                }
            }
        }
        public var continuous: UpdatePipelineRequest.ExecutePolicy.Continuous?

        public var mode: String?

        public var runOnce: UpdatePipelineRequest.ExecutePolicy.RunOnce?

        public var scheduled: UpdatePipelineRequest.ExecutePolicy.Scheduled?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.continuous?.validate()
            try self.runOnce?.validate()
            try self.scheduled?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.continuous != nil {
                map["continuous"] = self.continuous?.toMap()
            }
            if self.mode != nil {
                map["mode"] = self.mode!
            }
            if self.runOnce != nil {
                map["runOnce"] = self.runOnce?.toMap()
            }
            if self.scheduled != nil {
                map["scheduled"] = self.scheduled?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["continuous"] as? [String: Any?] {
                var model = UpdatePipelineRequest.ExecutePolicy.Continuous()
                model.fromMap(value)
                self.continuous = model
            }
            if let value = dict["mode"] as? String {
                self.mode = value
            }
            if let value = dict["runOnce"] as? [String: Any?] {
                var model = UpdatePipelineRequest.ExecutePolicy.RunOnce()
                model.fromMap(value)
                self.runOnce = model
            }
            if let value = dict["scheduled"] as? [String: Any?] {
                var model = UpdatePipelineRequest.ExecutePolicy.Scheduled()
                model.fromMap(value)
                self.scheduled = model
            }
        }
    }
    public class Pipeline : Tea.TeaModel {
        public class Nodes : Tea.TeaModel {
            public var id: String?

            public var parameters: [String: Any]?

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
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.parameters != nil {
                    map["parameters"] = self.parameters!
                }
                if self.type != nil {
                    map["type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["parameters"] as? [String: Any] {
                    self.parameters = value
                }
                if let value = dict["type"] as? String {
                    self.type = value
                }
            }
        }
        public var nodes: [UpdatePipelineRequest.Pipeline.Nodes]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.nodes != nil {
                var tmp : [Any] = []
                for k in self.nodes! {
                    tmp.append(k.toMap())
                }
                map["nodes"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["nodes"] as? [Any?] {
                var tmp : [UpdatePipelineRequest.Pipeline.Nodes] = []
                for v in value {
                    if v != nil {
                        var model = UpdatePipelineRequest.Pipeline.Nodes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.nodes = tmp
            }
        }
    }
    public class Sink : Tea.TeaModel {
        public class Condition : Tea.TeaModel {
            public class DefaultSink : Tea.TeaModel {
                public class Dataset : Tea.TeaModel {
                    public var agentSpace: String?

                    public var dataset: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.agentSpace != nil {
                            map["agentSpace"] = self.agentSpace!
                        }
                        if self.dataset != nil {
                            map["dataset"] = self.dataset!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["agentSpace"] as? String {
                            self.agentSpace = value
                        }
                        if let value = dict["dataset"] as? String {
                            self.dataset = value
                        }
                    }
                }
                public var dataset: UpdatePipelineRequest.Sink.Condition.DefaultSink.Dataset?

                public var type: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.dataset?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.dataset != nil {
                        map["dataset"] = self.dataset?.toMap()
                    }
                    if self.type != nil {
                        map["type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["dataset"] as? [String: Any?] {
                        var model = UpdatePipelineRequest.Sink.Condition.DefaultSink.Dataset()
                        model.fromMap(value)
                        self.dataset = model
                    }
                    if let value = dict["type"] as? String {
                        self.type = value
                    }
                }
            }
            public class Routes : Tea.TeaModel {
                public class Sink : Tea.TeaModel {
                    public class Dataset : Tea.TeaModel {
                        public var agentSpace: String?

                        public var dataset: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.agentSpace != nil {
                                map["agentSpace"] = self.agentSpace!
                            }
                            if self.dataset != nil {
                                map["dataset"] = self.dataset!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["agentSpace"] as? String {
                                self.agentSpace = value
                            }
                            if let value = dict["dataset"] as? String {
                                self.dataset = value
                            }
                        }
                    }
                    public var dataset: UpdatePipelineRequest.Sink.Condition.Routes.Sink.Dataset?

                    public var type: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.dataset?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.dataset != nil {
                            map["dataset"] = self.dataset?.toMap()
                        }
                        if self.type != nil {
                            map["type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["dataset"] as? [String: Any?] {
                            var model = UpdatePipelineRequest.Sink.Condition.Routes.Sink.Dataset()
                            model.fromMap(value)
                            self.dataset = model
                        }
                        if let value = dict["type"] as? String {
                            self.type = value
                        }
                    }
                }
                public var expression: String?

                public var id: String?

                public var sink: UpdatePipelineRequest.Sink.Condition.Routes.Sink?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.sink?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.expression != nil {
                        map["expression"] = self.expression!
                    }
                    if self.id != nil {
                        map["id"] = self.id!
                    }
                    if self.sink != nil {
                        map["sink"] = self.sink?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["expression"] as? String {
                        self.expression = value
                    }
                    if let value = dict["id"] as? String {
                        self.id = value
                    }
                    if let value = dict["sink"] as? [String: Any?] {
                        var model = UpdatePipelineRequest.Sink.Condition.Routes.Sink()
                        model.fromMap(value)
                        self.sink = model
                    }
                }
            }
            public var defaultSink: UpdatePipelineRequest.Sink.Condition.DefaultSink?

            public var matchMode: String?

            public var routes: [UpdatePipelineRequest.Sink.Condition.Routes]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.defaultSink?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.defaultSink != nil {
                    map["defaultSink"] = self.defaultSink?.toMap()
                }
                if self.matchMode != nil {
                    map["matchMode"] = self.matchMode!
                }
                if self.routes != nil {
                    var tmp : [Any] = []
                    for k in self.routes! {
                        tmp.append(k.toMap())
                    }
                    map["routes"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["defaultSink"] as? [String: Any?] {
                    var model = UpdatePipelineRequest.Sink.Condition.DefaultSink()
                    model.fromMap(value)
                    self.defaultSink = model
                }
                if let value = dict["matchMode"] as? String {
                    self.matchMode = value
                }
                if let value = dict["routes"] as? [Any?] {
                    var tmp : [UpdatePipelineRequest.Sink.Condition.Routes] = []
                    for v in value {
                        if v != nil {
                            var model = UpdatePipelineRequest.Sink.Condition.Routes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.routes = tmp
                }
            }
        }
        public class Dataset : Tea.TeaModel {
            public var agentSpace: String?

            public var dataset: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentSpace != nil {
                    map["agentSpace"] = self.agentSpace!
                }
                if self.dataset != nil {
                    map["dataset"] = self.dataset!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["agentSpace"] as? String {
                    self.agentSpace = value
                }
                if let value = dict["dataset"] as? String {
                    self.dataset = value
                }
            }
        }
        public var condition: UpdatePipelineRequest.Sink.Condition?

        public var dataset: UpdatePipelineRequest.Sink.Dataset?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.condition?.validate()
            try self.dataset?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.condition != nil {
                map["condition"] = self.condition?.toMap()
            }
            if self.dataset != nil {
                map["dataset"] = self.dataset?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["condition"] as? [String: Any?] {
                var model = UpdatePipelineRequest.Sink.Condition()
                model.fromMap(value)
                self.condition = model
            }
            if let value = dict["dataset"] as? [String: Any?] {
                var model = UpdatePipelineRequest.Sink.Dataset()
                model.fromMap(value)
                self.dataset = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public class Source : Tea.TeaModel {
        public class Dataset : Tea.TeaModel {
            public var dataset: String?

            public var filter: String?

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
                if self.dataset != nil {
                    map["dataset"] = self.dataset!
                }
                if self.filter != nil {
                    map["filter"] = self.filter!
                }
                if self.version != nil {
                    map["version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["dataset"] as? String {
                    self.dataset = value
                }
                if let value = dict["filter"] as? String {
                    self.filter = value
                }
                if let value = dict["version"] as? String {
                    self.version = value
                }
            }
        }
        public class InputFields : Tea.TeaModel {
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
        public class Logstore : Tea.TeaModel {
            public var logstore: String?

            public var project: String?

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
                if self.logstore != nil {
                    map["logstore"] = self.logstore!
                }
                if self.project != nil {
                    map["project"] = self.project!
                }
                if self.query != nil {
                    map["query"] = self.query!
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
                if let value = dict["query"] as? String {
                    self.query = value
                }
            }
        }
        public class Trajectory : Tea.TeaModel {
            public class Enrich : Tea.TeaModel {
                public var columns: [String]?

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
                    if self.columns != nil {
                        map["columns"] = self.columns!
                    }
                    if self.enabled != nil {
                        map["enabled"] = self.enabled!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["columns"] as? [String] {
                        self.columns = value
                    }
                    if let value = dict["enabled"] as? Bool {
                        self.enabled = value
                    }
                }
            }
            public var enrich: UpdatePipelineRequest.Source.Trajectory.Enrich?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.enrich?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enrich != nil {
                    map["enrich"] = self.enrich?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["enrich"] as? [String: Any?] {
                    var model = UpdatePipelineRequest.Source.Trajectory.Enrich()
                    model.fromMap(value)
                    self.enrich = model
                }
            }
        }
        public var dataset: UpdatePipelineRequest.Source.Dataset?

        public var inputFields: [UpdatePipelineRequest.Source.InputFields]?

        public var logstore: UpdatePipelineRequest.Source.Logstore?

        public var oss: PipelineOssSource?

        public var trajectory: UpdatePipelineRequest.Source.Trajectory?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.dataset?.validate()
            try self.logstore?.validate()
            try self.oss?.validate()
            try self.trajectory?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.dataset != nil {
                map["dataset"] = self.dataset?.toMap()
            }
            if self.inputFields != nil {
                var tmp : [Any] = []
                for k in self.inputFields! {
                    tmp.append(k.toMap())
                }
                map["inputFields"] = tmp
            }
            if self.logstore != nil {
                map["logstore"] = self.logstore?.toMap()
            }
            if self.oss != nil {
                map["oss"] = self.oss?.toMap()
            }
            if self.trajectory != nil {
                map["trajectory"] = self.trajectory?.toMap()
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["dataset"] as? [String: Any?] {
                var model = UpdatePipelineRequest.Source.Dataset()
                model.fromMap(value)
                self.dataset = model
            }
            if let value = dict["inputFields"] as? [Any?] {
                var tmp : [UpdatePipelineRequest.Source.InputFields] = []
                for v in value {
                    if v != nil {
                        var model = UpdatePipelineRequest.Source.InputFields()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.inputFields = tmp
            }
            if let value = dict["logstore"] as? [String: Any?] {
                var model = UpdatePipelineRequest.Source.Logstore()
                model.fromMap(value)
                self.logstore = model
            }
            if let value = dict["oss"] as? [String: Any?] {
                var model = PipelineOssSource()
                model.fromMap(value)
                self.oss = model
            }
            if let value = dict["trajectory"] as? [String: Any?] {
                var model = UpdatePipelineRequest.Source.Trajectory()
                model.fromMap(value)
                self.trajectory = model
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
        }
    }
    public var description_: String?

    public var executePolicy: UpdatePipelineRequest.ExecutePolicy?

    public var pipeline: UpdatePipelineRequest.Pipeline?

    public var sink: UpdatePipelineRequest.Sink?

    public var source: UpdatePipelineRequest.Source?

    public var clientToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.executePolicy?.validate()
        try self.pipeline?.validate()
        try self.sink?.validate()
        try self.source?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.description_ != nil {
            map["description"] = self.description_!
        }
        if self.executePolicy != nil {
            map["executePolicy"] = self.executePolicy?.toMap()
        }
        if self.pipeline != nil {
            map["pipeline"] = self.pipeline?.toMap()
        }
        if self.sink != nil {
            map["sink"] = self.sink?.toMap()
        }
        if self.source != nil {
            map["source"] = self.source?.toMap()
        }
        if self.clientToken != nil {
            map["clientToken"] = self.clientToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["description"] as? String {
            self.description_ = value
        }
        if let value = dict["executePolicy"] as? [String: Any?] {
            var model = UpdatePipelineRequest.ExecutePolicy()
            model.fromMap(value)
            self.executePolicy = model
        }
        if let value = dict["pipeline"] as? [String: Any?] {
            var model = UpdatePipelineRequest.Pipeline()
            model.fromMap(value)
            self.pipeline = model
        }
        if let value = dict["sink"] as? [String: Any?] {
            var model = UpdatePipelineRequest.Sink()
            model.fromMap(value)
            self.sink = model
        }
        if let value = dict["source"] as? [String: Any?] {
            var model = UpdatePipelineRequest.Source()
            model.fromMap(value)
            self.source = model
        }
        if let value = dict["clientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class UpdatePipelineResponseBody : Tea.TeaModel {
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

public class UpdatePipelineResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdatePipelineResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdatePipelineResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
