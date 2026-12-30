import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class BatchSaveDataPermissionCustomerIdentitiesRequest : Tea.TeaModel {
    public class Bindings : Tea.TeaModel {
        public var customerUserId: String?

        public var email: String?

        public var employeeId: String?

        public var principalId: String?

        public var principalType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.customerUserId != nil {
                map["CustomerUserId"] = self.customerUserId!
            }
            if self.email != nil {
                map["Email"] = self.email!
            }
            if self.employeeId != nil {
                map["EmployeeId"] = self.employeeId!
            }
            if self.principalId != nil {
                map["PrincipalId"] = self.principalId!
            }
            if self.principalType != nil {
                map["PrincipalType"] = self.principalType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CustomerUserId"] as? String {
                self.customerUserId = value
            }
            if let value = dict["Email"] as? String {
                self.email = value
            }
            if let value = dict["EmployeeId"] as? String {
                self.employeeId = value
            }
            if let value = dict["PrincipalId"] as? String {
                self.principalId = value
            }
            if let value = dict["PrincipalType"] as? String {
                self.principalType = value
            }
        }
    }
    public var bindings: [BatchSaveDataPermissionCustomerIdentitiesRequest.Bindings]?

    public var connectorId: String?

    public var integrationId: String?

    public var userSourceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bindings != nil {
            var tmp : [Any] = []
            for k in self.bindings! {
                tmp.append(k.toMap())
            }
            map["Bindings"] = tmp
        }
        if self.connectorId != nil {
            map["ConnectorId"] = self.connectorId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.userSourceId != nil {
            map["UserSourceId"] = self.userSourceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Bindings"] as? [Any?] {
            var tmp : [BatchSaveDataPermissionCustomerIdentitiesRequest.Bindings] = []
            for v in value {
                if v != nil {
                    var model = BatchSaveDataPermissionCustomerIdentitiesRequest.Bindings()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.bindings = tmp
        }
        if let value = dict["ConnectorId"] as? String {
            self.connectorId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["UserSourceId"] as? String {
            self.userSourceId = value
        }
    }
}

public class BatchSaveDataPermissionCustomerIdentitiesShrinkRequest : Tea.TeaModel {
    public var bindingsShrink: String?

    public var connectorId: String?

    public var integrationId: String?

    public var userSourceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bindingsShrink != nil {
            map["Bindings"] = self.bindingsShrink!
        }
        if self.connectorId != nil {
            map["ConnectorId"] = self.connectorId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.userSourceId != nil {
            map["UserSourceId"] = self.userSourceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Bindings"] as? String {
            self.bindingsShrink = value
        }
        if let value = dict["ConnectorId"] as? String {
            self.connectorId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["UserSourceId"] as? String {
            self.userSourceId = value
        }
    }
}

public class BatchSaveDataPermissionCustomerIdentitiesResponseBody : Tea.TeaModel {
    public class SyncResult : Tea.TeaModel {
        public var engineUser: String?

        public var error: String?

        public var synced: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.engineUser != nil {
                map["EngineUser"] = self.engineUser!
            }
            if self.error != nil {
                map["Error"] = self.error!
            }
            if self.synced != nil {
                map["Synced"] = self.synced!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["EngineUser"] as? String {
                self.engineUser = value
            }
            if let value = dict["Error"] as? String {
                self.error = value
            }
            if let value = dict["Synced"] as? Bool {
                self.synced = value
            }
        }
    }
    public var clearedCount: Int32?

    public var requestId: String?

    public var success: Bool?

    public var syncResult: BatchSaveDataPermissionCustomerIdentitiesResponseBody.SyncResult?

    public var unchangedCount: Int32?

    public var updatedCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.syncResult?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clearedCount != nil {
            map["ClearedCount"] = self.clearedCount!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.syncResult != nil {
            map["SyncResult"] = self.syncResult?.toMap()
        }
        if self.unchangedCount != nil {
            map["UnchangedCount"] = self.unchangedCount!
        }
        if self.updatedCount != nil {
            map["UpdatedCount"] = self.updatedCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClearedCount"] as? Int32 {
            self.clearedCount = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["SyncResult"] as? [String: Any?] {
            var model = BatchSaveDataPermissionCustomerIdentitiesResponseBody.SyncResult()
            model.fromMap(value)
            self.syncResult = model
        }
        if let value = dict["UnchangedCount"] as? Int32 {
            self.unchangedCount = value
        }
        if let value = dict["UpdatedCount"] as? Int32 {
            self.updatedCount = value
        }
    }
}

public class BatchSaveDataPermissionCustomerIdentitiesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: BatchSaveDataPermissionCustomerIdentitiesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = BatchSaveDataPermissionCustomerIdentitiesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelAgentSessionRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class CancelAgentSessionShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class CancelAgentSessionResponseBody : Tea.TeaModel {
    public var jsonRpcResponse: Any?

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
        if self.jsonRpcResponse != nil {
            map["JsonRpcResponse"] = self.jsonRpcResponse!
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
        if let value = dict["JsonRpcResponse"] as? Any {
            self.jsonRpcResponse = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CancelAgentSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelAgentSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelAgentSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelDashboardExecutionRequest : Tea.TeaModel {
    public var dashboardId: String?

    public var executionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.executionId != nil {
            map["ExecutionId"] = self.executionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["ExecutionId"] as? String {
            self.executionId = value
        }
    }
}

public class CancelDashboardExecutionResponseBody : Tea.TeaModel {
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class CancelDashboardExecutionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelDashboardExecutionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelDashboardExecutionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CancelEmbodiedOperatorTaskRequest : Tea.TeaModel {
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

public class CancelEmbodiedOperatorTaskResponseBody : Tea.TeaModel {
    public var cancelRequested: Bool?

    public var requestId: String?

    public var state: String?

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
        if self.cancelRequested != nil {
            map["CancelRequested"] = self.cancelRequested!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.state != nil {
            map["State"] = self.state!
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
        if let value = dict["CancelRequested"] as? Bool {
            self.cancelRequested = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["State"] as? String {
            self.state = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class CancelEmbodiedOperatorTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelEmbodiedOperatorTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelEmbodiedOperatorTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateAgentRequest : Tea.TeaModel {
    public var description_: String?

    public var displayName: String?

    public var knowledgeBases: Any?

    public var name: String?

    public var skills: Any?

    public var systemPrompt: String?

    public var tools: Any?

    public var visibility: String?

    public override init() {
        super.init()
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
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.knowledgeBases != nil {
            map["KnowledgeBases"] = self.knowledgeBases!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.skills != nil {
            map["Skills"] = self.skills!
        }
        if self.systemPrompt != nil {
            map["SystemPrompt"] = self.systemPrompt!
        }
        if self.tools != nil {
            map["Tools"] = self.tools!
        }
        if self.visibility != nil {
            map["Visibility"] = self.visibility!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["KnowledgeBases"] as? Any {
            self.knowledgeBases = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Skills"] as? Any {
            self.skills = value
        }
        if let value = dict["SystemPrompt"] as? String {
            self.systemPrompt = value
        }
        if let value = dict["Tools"] as? Any {
            self.tools = value
        }
        if let value = dict["Visibility"] as? String {
            self.visibility = value
        }
    }
}

public class CreateAgentResponseBody : Tea.TeaModel {
    public var agentId: String?

    public var name: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.agentId != nil {
            map["AgentId"] = self.agentId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.updatedAt != nil {
            map["UpdatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentId"] as? String {
            self.agentId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["UpdatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class CreateAgentResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateAgentResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateAgentResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateAgentSessionRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class CreateAgentSessionShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class CreateAgentSessionResponseBody : Tea.TeaModel {
    public var jsonRpcResponse: Any?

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
        if self.jsonRpcResponse != nil {
            map["JsonRpcResponse"] = self.jsonRpcResponse!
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
        if let value = dict["JsonRpcResponse"] as? Any {
            self.jsonRpcResponse = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateAgentSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateAgentSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateAgentSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDashboardRequest : Tea.TeaModel {
    public var commitMessage: String?

    public var description_: String?

    public var filterValues: String?

    public var name: String?

    public var source: String?

    public var sourceUploadId: String?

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
        if self.commitMessage != nil {
            map["CommitMessage"] = self.commitMessage!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.filterValues != nil {
            map["FilterValues"] = self.filterValues!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.sourceUploadId != nil {
            map["SourceUploadId"] = self.sourceUploadId!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CommitMessage"] as? String {
            self.commitMessage = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["FilterValues"] as? String {
            self.filterValues = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["SourceUploadId"] as? String {
            self.sourceUploadId = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
    }
}

public class CreateDashboardResponseBody : Tea.TeaModel {
    public class Dashboard : Tea.TeaModel {
        public var dashboardId: String?

        public var description_: String?

        public var gmtCreate: Int64?

        public var gmtModified: Int64?

        public var latestVersion: String?

        public var name: String?

        public var permission: String?

        public var publishedVersion: String?

        public var revision: String?

        public var thumbnailUrl: String?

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
            if self.dashboardId != nil {
                map["DashboardId"] = self.dashboardId!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.latestVersion != nil {
                map["LatestVersion"] = self.latestVersion!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.permission != nil {
                map["Permission"] = self.permission!
            }
            if self.publishedVersion != nil {
                map["PublishedVersion"] = self.publishedVersion!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.thumbnailUrl != nil {
                map["ThumbnailUrl"] = self.thumbnailUrl!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DashboardId"] as? String {
                self.dashboardId = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? Int64 {
                self.gmtModified = value
            }
            if let value = dict["LatestVersion"] as? String {
                self.latestVersion = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Permission"] as? String {
                self.permission = value
            }
            if let value = dict["PublishedVersion"] as? String {
                self.publishedVersion = value
            }
            if let value = dict["Revision"] as? String {
                self.revision = value
            }
            if let value = dict["ThumbnailUrl"] as? String {
                self.thumbnailUrl = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
        }
    }
    public var dashboard: CreateDashboardResponseBody.Dashboard?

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
        try self.dashboard?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dashboard != nil {
            map["Dashboard"] = self.dashboard?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.version != nil {
            map["Version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Dashboard"] as? [String: Any?] {
            var model = CreateDashboardResponseBody.Dashboard()
            model.fromMap(value)
            self.dashboard = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Version"] as? String {
            self.version = value
        }
    }
}

public class CreateDashboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDashboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateDashboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateDashboardSourceUploadRequest : Tea.TeaModel {
    public var endpoint: String?

    public var purpose: String?

    public var sizeBytes: Int32?

    public override init() {
        super.init()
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
            map["Endpoint"] = self.endpoint!
        }
        if self.purpose != nil {
            map["Purpose"] = self.purpose!
        }
        if self.sizeBytes != nil {
            map["SizeBytes"] = self.sizeBytes!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Endpoint"] as? String {
            self.endpoint = value
        }
        if let value = dict["Purpose"] as? String {
            self.purpose = value
        }
        if let value = dict["SizeBytes"] as? Int32 {
            self.sizeBytes = value
        }
    }
}

public class CreateDashboardSourceUploadResponseBody : Tea.TeaModel {
    public var expiresAt: Int64?

    public var formFields: [String: String]?

    public var requestId: String?

    public var uploadId: String?

    public var uploadUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expiresAt != nil {
            map["ExpiresAt"] = self.expiresAt!
        }
        if self.formFields != nil {
            map["FormFields"] = self.formFields!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.uploadId != nil {
            map["UploadId"] = self.uploadId!
        }
        if self.uploadUrl != nil {
            map["UploadUrl"] = self.uploadUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpiresAt"] as? Int64 {
            self.expiresAt = value
        }
        if let value = dict["FormFields"] as? [String: String] {
            self.formFields = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["UploadId"] as? String {
            self.uploadId = value
        }
        if let value = dict["UploadUrl"] as? String {
            self.uploadUrl = value
        }
    }
}

public class CreateDashboardSourceUploadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateDashboardSourceUploadResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateDashboardSourceUploadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSkillRequest : Tea.TeaModel {
    public var description_: String?

    public var displayName: String?

    public var metadata: Any?

    public var name: String?

    public var visibility: String?

    public override init() {
        super.init()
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
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.metadata != nil {
            map["Metadata"] = self.metadata!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.visibility != nil {
            map["Visibility"] = self.visibility!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["Metadata"] as? Any {
            self.metadata = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Visibility"] as? String {
            self.visibility = value
        }
    }
}

public class CreateSkillResponseBody : Tea.TeaModel {
    public var name: String?

    public var requestId: String?

    public var skillId: String?

    public var success: Bool?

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
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.skillId != nil {
            map["SkillId"] = self.skillId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.updatedAt != nil {
            map["UpdatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SkillId"] as? String {
            self.skillId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["UpdatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class CreateSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSkillResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateTransitUploadPolicyRequest : Tea.TeaModel {
    public var expireMs: Int64?

    public var fileShowName: String?

    public var network: String?

    public var pathPrefix: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expireMs != nil {
            map["ExpireMs"] = self.expireMs!
        }
        if self.fileShowName != nil {
            map["FileShowName"] = self.fileShowName!
        }
        if self.network != nil {
            map["Network"] = self.network!
        }
        if self.pathPrefix != nil {
            map["PathPrefix"] = self.pathPrefix!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpireMs"] as? Int64 {
            self.expireMs = value
        }
        if let value = dict["FileShowName"] as? String {
            self.fileShowName = value
        }
        if let value = dict["Network"] as? String {
            self.network = value
        }
        if let value = dict["PathPrefix"] as? String {
            self.pathPrefix = value
        }
    }
}

public class CreateTransitUploadPolicyResponseBody : Tea.TeaModel {
    public class PolicyInfo : Tea.TeaModel {
        public var accessId: String?

        public var dir: String?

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
                map["AccessId"] = self.accessId!
            }
            if self.dir != nil {
                map["Dir"] = self.dir!
            }
            if self.host != nil {
                map["Host"] = self.host!
            }
            if self.policy != nil {
                map["Policy"] = self.policy!
            }
            if self.securityToken != nil {
                map["SecurityToken"] = self.securityToken!
            }
            if self.signature != nil {
                map["Signature"] = self.signature!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccessId"] as? String {
                self.accessId = value
            }
            if let value = dict["Dir"] as? String {
                self.dir = value
            }
            if let value = dict["Host"] as? String {
                self.host = value
            }
            if let value = dict["Policy"] as? String {
                self.policy = value
            }
            if let value = dict["SecurityToken"] as? String {
                self.securityToken = value
            }
            if let value = dict["Signature"] as? String {
                self.signature = value
            }
        }
    }
    public var filePath: String?

    public var policyInfo: CreateTransitUploadPolicyResponseBody.PolicyInfo?

    public var requestId: String?

    public var success: Bool?

    public var transitId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.policyInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.filePath != nil {
            map["FilePath"] = self.filePath!
        }
        if self.policyInfo != nil {
            map["PolicyInfo"] = self.policyInfo?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.transitId != nil {
            map["TransitId"] = self.transitId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FilePath"] as? String {
            self.filePath = value
        }
        if let value = dict["PolicyInfo"] as? [String: Any?] {
            var model = CreateTransitUploadPolicyResponseBody.PolicyInfo()
            model.fromMap(value)
            self.policyInfo = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TransitId"] as? String {
            self.transitId = value
        }
    }
}

public class CreateTransitUploadPolicyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateTransitUploadPolicyResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateTransitUploadPolicyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteAgentRequest : Tea.TeaModel {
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
            map["Name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
    }
}

public class DeleteAgentResponseBody : Tea.TeaModel {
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
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DeleteAgentResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteAgentResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteAgentResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteAgentSessionRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class DeleteAgentSessionShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class DeleteAgentSessionResponseBody : Tea.TeaModel {
    public var jsonRpcResponse: Any?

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
        if self.jsonRpcResponse != nil {
            map["JsonRpcResponse"] = self.jsonRpcResponse!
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
        if let value = dict["JsonRpcResponse"] as? Any {
            self.jsonRpcResponse = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DeleteAgentSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteAgentSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteAgentSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDashboardRequest : Tea.TeaModel {
    public var dashboardId: String?

    public var expectedRevision: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.expectedRevision != nil {
            map["ExpectedRevision"] = self.expectedRevision!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["ExpectedRevision"] as? String {
            self.expectedRevision = value
        }
    }
}

public class DeleteDashboardResponseBody : Tea.TeaModel {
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

public class DeleteDashboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDashboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteDashboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDataPermissionGranularityRowsRequest : Tea.TeaModel {
    public class Rows : Tea.TeaModel {
        public var customerUserId: String?

        public var dimensions: [String: Any]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.customerUserId != nil {
                map["CustomerUserId"] = self.customerUserId!
            }
            if self.dimensions != nil {
                map["Dimensions"] = self.dimensions!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CustomerUserId"] as? String {
                self.customerUserId = value
            }
            if let value = dict["Dimensions"] as? [String: Any] {
                self.dimensions = value
            }
        }
    }
    public var customerUserIds: [String]?

    public var granularityId: String?

    public var integrationId: String?

    public var rows: [DeleteDataPermissionGranularityRowsRequest.Rows]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customerUserIds != nil {
            map["CustomerUserIds"] = self.customerUserIds!
        }
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.rows != nil {
            var tmp : [Any] = []
            for k in self.rows! {
                tmp.append(k.toMap())
            }
            map["Rows"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CustomerUserIds"] as? [String] {
            self.customerUserIds = value
        }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["Rows"] as? [Any?] {
            var tmp : [DeleteDataPermissionGranularityRowsRequest.Rows] = []
            for v in value {
                if v != nil {
                    var model = DeleteDataPermissionGranularityRowsRequest.Rows()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rows = tmp
        }
    }
}

public class DeleteDataPermissionGranularityRowsShrinkRequest : Tea.TeaModel {
    public var customerUserIdsShrink: String?

    public var granularityId: String?

    public var integrationId: String?

    public var rowsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customerUserIdsShrink != nil {
            map["CustomerUserIds"] = self.customerUserIdsShrink!
        }
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.rowsShrink != nil {
            map["Rows"] = self.rowsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CustomerUserIds"] as? String {
            self.customerUserIdsShrink = value
        }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["Rows"] as? String {
            self.rowsShrink = value
        }
    }
}

public class DeleteDataPermissionGranularityRowsResponseBody : Tea.TeaModel {
    public var deletedCount: Int32?

    public var granularityId: String?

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
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.deletedCount != nil {
            map["DeletedCount"] = self.deletedCount!
        }
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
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
        if let value = dict["DeletedCount"] as? Int32 {
            self.deletedCount = value
        }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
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

public class DeleteDataPermissionGranularityRowsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDataPermissionGranularityRowsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteDataPermissionGranularityRowsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteSkillRequest : Tea.TeaModel {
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
            map["Name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
    }
}

public class DeleteSkillResponseBody : Tea.TeaModel {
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
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DeleteSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteSkillResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ExecuteDashboardQueriesRequest : Tea.TeaModel {
    public var autoPin: Bool?

    public var dashboardId: String?

    public var dashboardVersion: String?

    public var filterValues: String?

    public var queryIds: [String]?

    public var reuseSucceededResults: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoPin != nil {
            map["AutoPin"] = self.autoPin!
        }
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.dashboardVersion != nil {
            map["DashboardVersion"] = self.dashboardVersion!
        }
        if self.filterValues != nil {
            map["FilterValues"] = self.filterValues!
        }
        if self.queryIds != nil {
            map["QueryIds"] = self.queryIds!
        }
        if self.reuseSucceededResults != nil {
            map["ReuseSucceededResults"] = self.reuseSucceededResults!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoPin"] as? Bool {
            self.autoPin = value
        }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["DashboardVersion"] as? String {
            self.dashboardVersion = value
        }
        if let value = dict["FilterValues"] as? String {
            self.filterValues = value
        }
        if let value = dict["QueryIds"] as? [String] {
            self.queryIds = value
        }
        if let value = dict["ReuseSucceededResults"] as? Bool {
            self.reuseSucceededResults = value
        }
    }
}

public class ExecuteDashboardQueriesShrinkRequest : Tea.TeaModel {
    public var autoPin: Bool?

    public var dashboardId: String?

    public var dashboardVersion: String?

    public var filterValues: String?

    public var queryIdsShrink: String?

    public var reuseSucceededResults: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoPin != nil {
            map["AutoPin"] = self.autoPin!
        }
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.dashboardVersion != nil {
            map["DashboardVersion"] = self.dashboardVersion!
        }
        if self.filterValues != nil {
            map["FilterValues"] = self.filterValues!
        }
        if self.queryIdsShrink != nil {
            map["QueryIds"] = self.queryIdsShrink!
        }
        if self.reuseSucceededResults != nil {
            map["ReuseSucceededResults"] = self.reuseSucceededResults!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AutoPin"] as? Bool {
            self.autoPin = value
        }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["DashboardVersion"] as? String {
            self.dashboardVersion = value
        }
        if let value = dict["FilterValues"] as? String {
            self.filterValues = value
        }
        if let value = dict["QueryIds"] as? String {
            self.queryIdsShrink = value
        }
        if let value = dict["ReuseSucceededResults"] as? Bool {
            self.reuseSucceededResults = value
        }
    }
}

public class ExecuteDashboardQueriesResponseBody : Tea.TeaModel {
    public class Executions : Tea.TeaModel {
        public var executionId: String?

        public var queryId: String?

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
            if self.executionId != nil {
                map["ExecutionId"] = self.executionId!
            }
            if self.queryId != nil {
                map["QueryId"] = self.queryId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ExecutionId"] as? String {
                self.executionId = value
            }
            if let value = dict["QueryId"] as? String {
                self.queryId = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
        }
    }
    public var executions: [ExecuteDashboardQueriesResponseBody.Executions]?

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
        if self.executions != nil {
            var tmp : [Any] = []
            for k in self.executions! {
                tmp.append(k.toMap())
            }
            map["Executions"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Executions"] as? [Any?] {
            var tmp : [ExecuteDashboardQueriesResponseBody.Executions] = []
            for v in value {
                if v != nil {
                    var model = ExecuteDashboardQueriesResponseBody.Executions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.executions = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ExecuteDashboardQueriesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ExecuteDashboardQueriesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ExecuteDashboardQueriesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAgentRequest : Tea.TeaModel {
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
            map["Name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
    }
}

public class GetAgentResponseBody : Tea.TeaModel {
    public var agentId: String?

    public var agentVersion: Int64?

    public var canDelete: Bool?

    public var canModify: Bool?

    public var createdAt: Int64?

    public var description_: String?

    public var displayName: String?

    public var knowledgeBases: Any?

    public var metadata: Any?

    public var model: Any?

    public var name: String?

    public var official: Bool?

    public var requestId: String?

    public var skills: Any?

    public var status: String?

    public var systemPrompt: String?

    public var tags: [String]?

    public var tools: Any?

    public var updatedAt: Int64?

    public var visibility: String?

    public override init() {
        super.init()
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
            map["AgentId"] = self.agentId!
        }
        if self.agentVersion != nil {
            map["AgentVersion"] = self.agentVersion!
        }
        if self.canDelete != nil {
            map["CanDelete"] = self.canDelete!
        }
        if self.canModify != nil {
            map["CanModify"] = self.canModify!
        }
        if self.createdAt != nil {
            map["CreatedAt"] = self.createdAt!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.knowledgeBases != nil {
            map["KnowledgeBases"] = self.knowledgeBases!
        }
        if self.metadata != nil {
            map["Metadata"] = self.metadata!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.official != nil {
            map["Official"] = self.official!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.skills != nil {
            map["Skills"] = self.skills!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.systemPrompt != nil {
            map["SystemPrompt"] = self.systemPrompt!
        }
        if self.tags != nil {
            map["Tags"] = self.tags!
        }
        if self.tools != nil {
            map["Tools"] = self.tools!
        }
        if self.updatedAt != nil {
            map["UpdatedAt"] = self.updatedAt!
        }
        if self.visibility != nil {
            map["Visibility"] = self.visibility!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentId"] as? String {
            self.agentId = value
        }
        if let value = dict["AgentVersion"] as? Int64 {
            self.agentVersion = value
        }
        if let value = dict["CanDelete"] as? Bool {
            self.canDelete = value
        }
        if let value = dict["CanModify"] as? Bool {
            self.canModify = value
        }
        if let value = dict["CreatedAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["KnowledgeBases"] as? Any {
            self.knowledgeBases = value
        }
        if let value = dict["Metadata"] as? Any {
            self.metadata = value
        }
        if let value = dict["Model"] as? Any {
            self.model = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Official"] as? Bool {
            self.official = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Skills"] as? Any {
            self.skills = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["SystemPrompt"] as? String {
            self.systemPrompt = value
        }
        if let value = dict["Tags"] as? [String] {
            self.tags = value
        }
        if let value = dict["Tools"] as? Any {
            self.tools = value
        }
        if let value = dict["UpdatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["Visibility"] as? String {
            self.visibility = value
        }
    }
}

public class GetAgentResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAgentResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAgentResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAgentSessionRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class GetAgentSessionShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class GetAgentSessionResponseBody : Tea.TeaModel {
    public var jsonRpcResponse: Any?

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
        if self.jsonRpcResponse != nil {
            map["JsonRpcResponse"] = self.jsonRpcResponse!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JsonRpcResponse"] as? Any {
            self.jsonRpcResponse = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetAgentSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAgentSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAgentSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAgentSessionModelRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class GetAgentSessionModelShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class GetAgentSessionModelResponseBody : Tea.TeaModel {
    public var jsonRpcResponse: Any?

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
        if self.jsonRpcResponse != nil {
            map["JsonRpcResponse"] = self.jsonRpcResponse!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JsonRpcResponse"] as? Any {
            self.jsonRpcResponse = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetAgentSessionModelResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAgentSessionModelResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAgentSessionModelResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDashboardRequest : Tea.TeaModel {
    public var dashboardId: String?

    public var dashboardVersion: String?

    public var includeContent: Bool?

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
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.dashboardVersion != nil {
            map["DashboardVersion"] = self.dashboardVersion!
        }
        if self.includeContent != nil {
            map["IncludeContent"] = self.includeContent!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["DashboardVersion"] as? String {
            self.dashboardVersion = value
        }
        if let value = dict["IncludeContent"] as? Bool {
            self.includeContent = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
    }
}

public class GetDashboardResponseBody : Tea.TeaModel {
    public class Dashboard : Tea.TeaModel {
        public var dashboardId: String?

        public var description_: String?

        public var gmtCreate: Int64?

        public var gmtModified: Int64?

        public var latestVersion: String?

        public var name: String?

        public var permission: String?

        public var publishedVersion: String?

        public var revision: String?

        public var thumbnailUrl: String?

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
            if self.dashboardId != nil {
                map["DashboardId"] = self.dashboardId!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.latestVersion != nil {
                map["LatestVersion"] = self.latestVersion!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.permission != nil {
                map["Permission"] = self.permission!
            }
            if self.publishedVersion != nil {
                map["PublishedVersion"] = self.publishedVersion!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.thumbnailUrl != nil {
                map["ThumbnailUrl"] = self.thumbnailUrl!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DashboardId"] as? String {
                self.dashboardId = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? Int64 {
                self.gmtModified = value
            }
            if let value = dict["LatestVersion"] as? String {
                self.latestVersion = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Permission"] as? String {
                self.permission = value
            }
            if let value = dict["PublishedVersion"] as? String {
                self.publishedVersion = value
            }
            if let value = dict["Revision"] as? String {
                self.revision = value
            }
            if let value = dict["ThumbnailUrl"] as? String {
                self.thumbnailUrl = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
        }
    }
    public class Queries : Tea.TeaModel {
        public var connectorId: String?

        public var dataUpdateTime: Int64?

        public var dialect: String?

        public var executionConfig: String?

        public var filterBindings: Any?

        public var outputContract: Any?

        public var pinnedExecutionId: String?

        public var pinnedFinishedAt: Int64?

        public var queryId: String?

        public var sql: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.connectorId != nil {
                map["ConnectorId"] = self.connectorId!
            }
            if self.dataUpdateTime != nil {
                map["DataUpdateTime"] = self.dataUpdateTime!
            }
            if self.dialect != nil {
                map["Dialect"] = self.dialect!
            }
            if self.executionConfig != nil {
                map["ExecutionConfig"] = self.executionConfig!
            }
            if self.filterBindings != nil {
                map["FilterBindings"] = self.filterBindings!
            }
            if self.outputContract != nil {
                map["OutputContract"] = self.outputContract!
            }
            if self.pinnedExecutionId != nil {
                map["PinnedExecutionId"] = self.pinnedExecutionId!
            }
            if self.pinnedFinishedAt != nil {
                map["PinnedFinishedAt"] = self.pinnedFinishedAt!
            }
            if self.queryId != nil {
                map["QueryId"] = self.queryId!
            }
            if self.sql != nil {
                map["Sql"] = self.sql!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ConnectorId"] as? String {
                self.connectorId = value
            }
            if let value = dict["DataUpdateTime"] as? Int64 {
                self.dataUpdateTime = value
            }
            if let value = dict["Dialect"] as? String {
                self.dialect = value
            }
            if let value = dict["ExecutionConfig"] as? String {
                self.executionConfig = value
            }
            if let value = dict["FilterBindings"] as? Any {
                self.filterBindings = value
            }
            if let value = dict["OutputContract"] as? Any {
                self.outputContract = value
            }
            if let value = dict["PinnedExecutionId"] as? String {
                self.pinnedExecutionId = value
            }
            if let value = dict["PinnedFinishedAt"] as? Int64 {
                self.pinnedFinishedAt = value
            }
            if let value = dict["QueryId"] as? String {
                self.queryId = value
            }
            if let value = dict["Sql"] as? String {
                self.sql = value
            }
        }
    }
    public var changeOrigin: String?

    public var commitMessage: String?

    public var content: String?

    public var dashboard: GetDashboardResponseBody.Dashboard?

    public var dataUpdateTime: Int64?

    public var filterValues: String?

    public var filters: String?

    public var gmtCreate: Int64?

    public var hasUnpublishedChanges: Bool?

    public var insightSlots: String?

    public var permission: String?

    public var publishedVersion: String?

    public var queries: [GetDashboardResponseBody.Queries]?

    public var refreshIntervalSeconds: Int32?

    public var refreshPolicy: String?

    public var requestId: String?

    public var restoredFromVersion: String?

    public var source: String?

    public var timeZone: String?

    public var version: String?

    public var viewMode: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.dashboard?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.changeOrigin != nil {
            map["ChangeOrigin"] = self.changeOrigin!
        }
        if self.commitMessage != nil {
            map["CommitMessage"] = self.commitMessage!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.dashboard != nil {
            map["Dashboard"] = self.dashboard?.toMap()
        }
        if self.dataUpdateTime != nil {
            map["DataUpdateTime"] = self.dataUpdateTime!
        }
        if self.filterValues != nil {
            map["FilterValues"] = self.filterValues!
        }
        if self.filters != nil {
            map["Filters"] = self.filters!
        }
        if self.gmtCreate != nil {
            map["GmtCreate"] = self.gmtCreate!
        }
        if self.hasUnpublishedChanges != nil {
            map["HasUnpublishedChanges"] = self.hasUnpublishedChanges!
        }
        if self.insightSlots != nil {
            map["InsightSlots"] = self.insightSlots!
        }
        if self.permission != nil {
            map["Permission"] = self.permission!
        }
        if self.publishedVersion != nil {
            map["PublishedVersion"] = self.publishedVersion!
        }
        if self.queries != nil {
            var tmp : [Any] = []
            for k in self.queries! {
                tmp.append(k.toMap())
            }
            map["Queries"] = tmp
        }
        if self.refreshIntervalSeconds != nil {
            map["RefreshIntervalSeconds"] = self.refreshIntervalSeconds!
        }
        if self.refreshPolicy != nil {
            map["RefreshPolicy"] = self.refreshPolicy!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.restoredFromVersion != nil {
            map["RestoredFromVersion"] = self.restoredFromVersion!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.timeZone != nil {
            map["TimeZone"] = self.timeZone!
        }
        if self.version != nil {
            map["Version"] = self.version!
        }
        if self.viewMode != nil {
            map["ViewMode"] = self.viewMode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ChangeOrigin"] as? String {
            self.changeOrigin = value
        }
        if let value = dict["CommitMessage"] as? String {
            self.commitMessage = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Dashboard"] as? [String: Any?] {
            var model = GetDashboardResponseBody.Dashboard()
            model.fromMap(value)
            self.dashboard = model
        }
        if let value = dict["DataUpdateTime"] as? Int64 {
            self.dataUpdateTime = value
        }
        if let value = dict["FilterValues"] as? String {
            self.filterValues = value
        }
        if let value = dict["Filters"] as? String {
            self.filters = value
        }
        if let value = dict["GmtCreate"] as? Int64 {
            self.gmtCreate = value
        }
        if let value = dict["HasUnpublishedChanges"] as? Bool {
            self.hasUnpublishedChanges = value
        }
        if let value = dict["InsightSlots"] as? String {
            self.insightSlots = value
        }
        if let value = dict["Permission"] as? String {
            self.permission = value
        }
        if let value = dict["PublishedVersion"] as? String {
            self.publishedVersion = value
        }
        if let value = dict["Queries"] as? [Any?] {
            var tmp : [GetDashboardResponseBody.Queries] = []
            for v in value {
                if v != nil {
                    var model = GetDashboardResponseBody.Queries()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.queries = tmp
        }
        if let value = dict["RefreshIntervalSeconds"] as? Int32 {
            self.refreshIntervalSeconds = value
        }
        if let value = dict["RefreshPolicy"] as? String {
            self.refreshPolicy = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["RestoredFromVersion"] as? String {
            self.restoredFromVersion = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["TimeZone"] as? String {
            self.timeZone = value
        }
        if let value = dict["Version"] as? String {
            self.version = value
        }
        if let value = dict["ViewMode"] as? String {
            self.viewMode = value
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

public class GetDashboardExecutionRequest : Tea.TeaModel {
    public var dashboardId: String?

    public var executionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.executionId != nil {
            map["ExecutionId"] = self.executionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["ExecutionId"] as? String {
            self.executionId = value
        }
    }
}

public class GetDashboardExecutionResponseBody : Tea.TeaModel {
    public class Error : Tea.TeaModel {
        public var code: String?

        public var message: String?

        public var retryable: Bool?

        public var upstreamCode: String?

        public override init() {
            super.init()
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
            if self.retryable != nil {
                map["Retryable"] = self.retryable!
            }
            if self.upstreamCode != nil {
                map["UpstreamCode"] = self.upstreamCode!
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
            if let value = dict["Retryable"] as? Bool {
                self.retryable = value
            }
            if let value = dict["UpstreamCode"] as? String {
                self.upstreamCode = value
            }
        }
    }
    public var autoPinStatus: String?

    public var deadlineAt: Int64?

    public var error: GetDashboardExecutionResponseBody.Error?

    public var executionId: String?

    public var finishedAt: Int64?

    public var gmtCreate: Int64?

    public var queryId: String?

    public var requestId: String?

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
        try self.error?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.autoPinStatus != nil {
            map["AutoPinStatus"] = self.autoPinStatus!
        }
        if self.deadlineAt != nil {
            map["DeadlineAt"] = self.deadlineAt!
        }
        if self.error != nil {
            map["Error"] = self.error?.toMap()
        }
        if self.executionId != nil {
            map["ExecutionId"] = self.executionId!
        }
        if self.finishedAt != nil {
            map["FinishedAt"] = self.finishedAt!
        }
        if self.gmtCreate != nil {
            map["GmtCreate"] = self.gmtCreate!
        }
        if self.queryId != nil {
            map["QueryId"] = self.queryId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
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
        if let value = dict["AutoPinStatus"] as? String {
            self.autoPinStatus = value
        }
        if let value = dict["DeadlineAt"] as? Int64 {
            self.deadlineAt = value
        }
        if let value = dict["Error"] as? [String: Any?] {
            var model = GetDashboardExecutionResponseBody.Error()
            model.fromMap(value)
            self.error = model
        }
        if let value = dict["ExecutionId"] as? String {
            self.executionId = value
        }
        if let value = dict["FinishedAt"] as? Int64 {
            self.finishedAt = value
        }
        if let value = dict["GmtCreate"] as? Int64 {
            self.gmtCreate = value
        }
        if let value = dict["QueryId"] as? String {
            self.queryId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Version"] as? String {
            self.version = value
        }
    }
}

public class GetDashboardExecutionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDashboardExecutionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetDashboardExecutionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetDashboardExecutionResultRequest : Tea.TeaModel {
    public var dashboardId: String?

    public var executionId: String?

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
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.executionId != nil {
            map["ExecutionId"] = self.executionId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["ExecutionId"] as? String {
            self.executionId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class GetDashboardExecutionResultResponseBody : Tea.TeaModel {
    public class Columns : Tea.TeaModel {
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
                map["Name"] = self.name!
            }
            if self.nullable != nil {
                map["Nullable"] = self.nullable!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Nullable"] as? Bool {
                self.nullable = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var columns: [GetDashboardExecutionResultResponseBody.Columns]?

    public var nextToken: String?

    public var requestId: String?

    public var rows: String?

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
        if self.columns != nil {
            var tmp : [Any] = []
            for k in self.columns! {
                tmp.append(k.toMap())
            }
            map["Columns"] = tmp
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.rows != nil {
            map["Rows"] = self.rows!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Columns"] as? [Any?] {
            var tmp : [GetDashboardExecutionResultResponseBody.Columns] = []
            for v in value {
                if v != nil {
                    var model = GetDashboardExecutionResultResponseBody.Columns()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.columns = tmp
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Rows"] as? String {
            self.rows = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class GetDashboardExecutionResultResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetDashboardExecutionResultResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetDashboardExecutionResultResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetEmbodiedOperatorTaskRequest : Tea.TeaModel {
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

public class GetEmbodiedOperatorTaskResponseBody : Tea.TeaModel {
    public class Input : Tea.TeaModel {
        public var datasetId: String?

        public var datasetUris: [String]?

        public var sourceId: String?

        public var type: String?

        public var versionId: String?

        public var videoUri: String?

        public override init() {
            super.init()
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
                map["DatasetId"] = self.datasetId!
            }
            if self.datasetUris != nil {
                map["DatasetUris"] = self.datasetUris!
            }
            if self.sourceId != nil {
                map["SourceId"] = self.sourceId!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            if self.versionId != nil {
                map["VersionId"] = self.versionId!
            }
            if self.videoUri != nil {
                map["VideoUri"] = self.videoUri!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DatasetId"] as? String {
                self.datasetId = value
            }
            if let value = dict["DatasetUris"] as? [String] {
                self.datasetUris = value
            }
            if let value = dict["SourceId"] as? String {
                self.sourceId = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
            if let value = dict["VersionId"] as? String {
                self.versionId = value
            }
            if let value = dict["VideoUri"] as? String {
                self.videoUri = value
            }
        }
    }
    public class Parameters : Tea.TeaModel {
        public var options: [String: Any]?

        public var timeoutSeconds: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.options != nil {
                map["Options"] = self.options!
            }
            if self.timeoutSeconds != nil {
                map["TimeoutSeconds"] = self.timeoutSeconds!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Options"] as? [String: Any] {
                self.options = value
            }
            if let value = dict["TimeoutSeconds"] as? Int32 {
                self.timeoutSeconds = value
            }
        }
    }
    public class Progress : Tea.TeaModel {
        public var failed: Int64?

        public var remaining: Int64?

        public var running: Int64?

        public var succeeded: Int64?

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
            if self.failed != nil {
                map["Failed"] = self.failed!
            }
            if self.remaining != nil {
                map["Remaining"] = self.remaining!
            }
            if self.running != nil {
                map["Running"] = self.running!
            }
            if self.succeeded != nil {
                map["Succeeded"] = self.succeeded!
            }
            if self.total != nil {
                map["Total"] = self.total!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Failed"] as? Int64 {
                self.failed = value
            }
            if let value = dict["Remaining"] as? Int64 {
                self.remaining = value
            }
            if let value = dict["Running"] as? Int64 {
                self.running = value
            }
            if let value = dict["Succeeded"] as? Int64 {
                self.succeeded = value
            }
            if let value = dict["Total"] as? Int64 {
                self.total = value
            }
        }
    }
    public var cancelRequested: Bool?

    public var createdAt: Int64?

    public var errorCode: String?

    public var errorMessage: String?

    public var input: GetEmbodiedOperatorTaskResponseBody.Input?

    public var name: String?

    public var operatorId: String?

    public var outputUri: String?

    public var parameters: GetEmbodiedOperatorTaskResponseBody.Parameters?

    public var progress: GetEmbodiedOperatorTaskResponseBody.Progress?

    public var requestId: String?

    public var resolvedVersion: String?

    public var resultErrorCode: String?

    public var resultStatus: String?

    public var state: String?

    public var success: Bool?

    public var taskId: String?

    public var updatedAt: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.input?.validate()
        try self.parameters?.validate()
        try self.progress?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cancelRequested != nil {
            map["CancelRequested"] = self.cancelRequested!
        }
        if self.createdAt != nil {
            map["CreatedAt"] = self.createdAt!
        }
        if self.errorCode != nil {
            map["ErrorCode"] = self.errorCode!
        }
        if self.errorMessage != nil {
            map["ErrorMessage"] = self.errorMessage!
        }
        if self.input != nil {
            map["Input"] = self.input?.toMap()
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.operatorId != nil {
            map["OperatorId"] = self.operatorId!
        }
        if self.outputUri != nil {
            map["OutputUri"] = self.outputUri!
        }
        if self.parameters != nil {
            map["Parameters"] = self.parameters?.toMap()
        }
        if self.progress != nil {
            map["Progress"] = self.progress?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.resolvedVersion != nil {
            map["ResolvedVersion"] = self.resolvedVersion!
        }
        if self.resultErrorCode != nil {
            map["ResultErrorCode"] = self.resultErrorCode!
        }
        if self.resultStatus != nil {
            map["ResultStatus"] = self.resultStatus!
        }
        if self.state != nil {
            map["State"] = self.state!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.updatedAt != nil {
            map["UpdatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CancelRequested"] as? Bool {
            self.cancelRequested = value
        }
        if let value = dict["CreatedAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["ErrorCode"] as? String {
            self.errorCode = value
        }
        if let value = dict["ErrorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["Input"] as? [String: Any?] {
            var model = GetEmbodiedOperatorTaskResponseBody.Input()
            model.fromMap(value)
            self.input = model
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["OperatorId"] as? String {
            self.operatorId = value
        }
        if let value = dict["OutputUri"] as? String {
            self.outputUri = value
        }
        if let value = dict["Parameters"] as? [String: Any?] {
            var model = GetEmbodiedOperatorTaskResponseBody.Parameters()
            model.fromMap(value)
            self.parameters = model
        }
        if let value = dict["Progress"] as? [String: Any?] {
            var model = GetEmbodiedOperatorTaskResponseBody.Progress()
            model.fromMap(value)
            self.progress = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResolvedVersion"] as? String {
            self.resolvedVersion = value
        }
        if let value = dict["ResultErrorCode"] as? String {
            self.resultErrorCode = value
        }
        if let value = dict["ResultStatus"] as? String {
            self.resultStatus = value
        }
        if let value = dict["State"] as? String {
            self.state = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["UpdatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class GetEmbodiedOperatorTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetEmbodiedOperatorTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetEmbodiedOperatorTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSkillRequest : Tea.TeaModel {
    public var name: String?

    public var network: String?

    public var skillVersion: Int64?

    public override init() {
        super.init()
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
        if self.network != nil {
            map["Network"] = self.network!
        }
        if self.skillVersion != nil {
            map["SkillVersion"] = self.skillVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Network"] as? String {
            self.network = value
        }
        if let value = dict["SkillVersion"] as? Int64 {
            self.skillVersion = value
        }
    }
}

public class GetSkillResponseBody : Tea.TeaModel {
    public var canDelete: Bool?

    public var canModify: Bool?

    public var createdAt: Int64?

    public var description_: String?

    public var displayName: String?

    public var downloadUrl: String?

    public var downloadUrlNetwork: String?

    public var iconUrl: String?

    public var metadata: Any?

    public var name: String?

    public var official: Bool?

    public var requestId: String?

    public var skillId: String?

    public var status: String?

    public var updatedAt: Int64?

    public var visibility: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.canDelete != nil {
            map["CanDelete"] = self.canDelete!
        }
        if self.canModify != nil {
            map["CanModify"] = self.canModify!
        }
        if self.createdAt != nil {
            map["CreatedAt"] = self.createdAt!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.downloadUrl != nil {
            map["DownloadUrl"] = self.downloadUrl!
        }
        if self.downloadUrlNetwork != nil {
            map["DownloadUrlNetwork"] = self.downloadUrlNetwork!
        }
        if self.iconUrl != nil {
            map["IconUrl"] = self.iconUrl!
        }
        if self.metadata != nil {
            map["Metadata"] = self.metadata!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.official != nil {
            map["Official"] = self.official!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.skillId != nil {
            map["SkillId"] = self.skillId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.updatedAt != nil {
            map["UpdatedAt"] = self.updatedAt!
        }
        if self.visibility != nil {
            map["Visibility"] = self.visibility!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CanDelete"] as? Bool {
            self.canDelete = value
        }
        if let value = dict["CanModify"] as? Bool {
            self.canModify = value
        }
        if let value = dict["CreatedAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["DownloadUrl"] as? String {
            self.downloadUrl = value
        }
        if let value = dict["DownloadUrlNetwork"] as? String {
            self.downloadUrlNetwork = value
        }
        if let value = dict["IconUrl"] as? String {
            self.iconUrl = value
        }
        if let value = dict["Metadata"] as? Any {
            self.metadata = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Official"] as? Bool {
            self.official = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SkillId"] as? String {
            self.skillId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["UpdatedAt"] as? Int64 {
            self.updatedAt = value
        }
        if let value = dict["Visibility"] as? String {
            self.visibility = value
        }
    }
}

public class GetSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSkillResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTransitMetaRequest : Tea.TeaModel {
    public var expireMs: Int64?

    public var filePath: String?

    public var network: String?

    public var transitId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expireMs != nil {
            map["ExpireMs"] = self.expireMs!
        }
        if self.filePath != nil {
            map["FilePath"] = self.filePath!
        }
        if self.network != nil {
            map["Network"] = self.network!
        }
        if self.transitId != nil {
            map["TransitId"] = self.transitId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpireMs"] as? Int64 {
            self.expireMs = value
        }
        if let value = dict["FilePath"] as? String {
            self.filePath = value
        }
        if let value = dict["Network"] as? String {
            self.network = value
        }
        if let value = dict["TransitId"] as? String {
            self.transitId = value
        }
    }
}

public class GetTransitMetaResponseBody : Tea.TeaModel {
    public var downloadUrl: String?

    public var expireAt: Int64?

    public var filePath: String?

    public var requestId: String?

    public var size: Int64?

    public var status: String?

    public var transitId: String?

    public override init() {
        super.init()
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
            map["DownloadUrl"] = self.downloadUrl!
        }
        if self.expireAt != nil {
            map["ExpireAt"] = self.expireAt!
        }
        if self.filePath != nil {
            map["FilePath"] = self.filePath!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.size != nil {
            map["Size"] = self.size!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.transitId != nil {
            map["TransitId"] = self.transitId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DownloadUrl"] as? String {
            self.downloadUrl = value
        }
        if let value = dict["ExpireAt"] as? Int64 {
            self.expireAt = value
        }
        if let value = dict["FilePath"] as? String {
            self.filePath = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Size"] as? Int64 {
            self.size = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["TransitId"] as? String {
            self.transitId = value
        }
    }
}

public class GetTransitMetaResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTransitMetaResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetTransitMetaResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetWorkflowGlobalEnvRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetWorkflowGlobalEnvResponseBody : Tea.TeaModel {
    public var content: String?

    public var exists: Bool?

    public var requestId: String?

    public var size: Int64?

    public var success: Bool?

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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.exists != nil {
            map["Exists"] = self.exists!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.size != nil {
            map["Size"] = self.size!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.updatedAt != nil {
            map["UpdatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["Exists"] as? Bool {
            self.exists = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Size"] as? Int64 {
            self.size = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["UpdatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class GetWorkflowGlobalEnvResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetWorkflowGlobalEnvResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetWorkflowGlobalEnvResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAgentSessionsRequest : Tea.TeaModel {
    public class Params : Tea.TeaModel {
        public var agentName: String?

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
            if self.agentName != nil {
                map["AgentName"] = self.agentName!
            }
            if self.maxResults != nil {
                map["MaxResults"] = self.maxResults!
            }
            if self.nextToken != nil {
                map["NextToken"] = self.nextToken!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AgentName"] as? String {
                self.agentName = value
            }
            if let value = dict["MaxResults"] as? Int32 {
                self.maxResults = value
            }
            if let value = dict["NextToken"] as? String {
                self.nextToken = value
            }
        }
    }
    public var id: String?

    public var jsonrpc: String?

    public var params: ListAgentSessionsRequest.Params?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.params?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? [String: Any?] {
            var model = ListAgentSessionsRequest.Params()
            model.fromMap(value)
            self.params = model
        }
    }
}

public class ListAgentSessionsShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class ListAgentSessionsResponseBody : Tea.TeaModel {
    public class JsonRpcResponse : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public var maxResults: Int32?

            public var nextToken: String?

            public var sessionList: Any?

            public override init() {
                super.init()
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
                if self.sessionList != nil {
                    map["SessionList"] = self.sessionList!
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
                if let value = dict["SessionList"] as? Any {
                    self.sessionList = value
                }
            }
        }
        public var id: String?

        public var jsonrpc: String?

        public var result: ListAgentSessionsResponseBody.JsonRpcResponse.Result?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.result?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.jsonrpc != nil {
                map["Jsonrpc"] = self.jsonrpc!
            }
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["Jsonrpc"] as? String {
                self.jsonrpc = value
            }
            if let value = dict["Result"] as? [String: Any?] {
                var model = ListAgentSessionsResponseBody.JsonRpcResponse.Result()
                model.fromMap(value)
                self.result = model
            }
        }
    }
    public var jsonRpcResponse: ListAgentSessionsResponseBody.JsonRpcResponse?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.jsonRpcResponse?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.jsonRpcResponse != nil {
            map["JsonRpcResponse"] = self.jsonRpcResponse?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JsonRpcResponse"] as? [String: Any?] {
            var model = ListAgentSessionsResponseBody.JsonRpcResponse()
            model.fromMap(value)
            self.jsonRpcResponse = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListAgentSessionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAgentSessionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListAgentSessionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAgentsRequest : Tea.TeaModel {
    public var creatorId: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public var q: String?

    public var requiredRuntime: String?

    public var scope: String?

    public var tag: String?

    public var visibility: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.creatorId != nil {
            map["CreatorId"] = self.creatorId!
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
        if self.q != nil {
            map["Q"] = self.q!
        }
        if self.requiredRuntime != nil {
            map["RequiredRuntime"] = self.requiredRuntime!
        }
        if self.scope != nil {
            map["Scope"] = self.scope!
        }
        if self.tag != nil {
            map["Tag"] = self.tag!
        }
        if self.visibility != nil {
            map["Visibility"] = self.visibility!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CreatorId"] as? String {
            self.creatorId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
        if let value = dict["Q"] as? String {
            self.q = value
        }
        if let value = dict["RequiredRuntime"] as? String {
            self.requiredRuntime = value
        }
        if let value = dict["Scope"] as? String {
            self.scope = value
        }
        if let value = dict["Tag"] as? String {
            self.tag = value
        }
        if let value = dict["Visibility"] as? String {
            self.visibility = value
        }
    }
}

public class ListAgentsResponseBody : Tea.TeaModel {
    public var agents: [Any]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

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
        if self.agents != nil {
            map["Agents"] = self.agents!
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Agents"] as? [Any] {
            self.agents = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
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
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListAgentsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAgentsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListAgentsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDashboardVersionsRequest : Tea.TeaModel {
    public var dashboardId: String?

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
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListDashboardVersionsResponseBody : Tea.TeaModel {
    public class Versions : Tea.TeaModel {
        public var changeOrigin: String?

        public var commitMessage: String?

        public var gmtCreate: Int64?

        public var restoredFromVersion: String?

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
            if self.changeOrigin != nil {
                map["ChangeOrigin"] = self.changeOrigin!
            }
            if self.commitMessage != nil {
                map["CommitMessage"] = self.commitMessage!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.restoredFromVersion != nil {
                map["RestoredFromVersion"] = self.restoredFromVersion!
            }
            if self.version != nil {
                map["Version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ChangeOrigin"] as? String {
                self.changeOrigin = value
            }
            if let value = dict["CommitMessage"] as? String {
                self.commitMessage = value
            }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["RestoredFromVersion"] as? String {
                self.restoredFromVersion = value
            }
            if let value = dict["Version"] as? String {
                self.version = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var versions: [ListDashboardVersionsResponseBody.Versions]?

    public override init() {
        super.init()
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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.versions != nil {
            var tmp : [Any] = []
            for k in self.versions! {
                tmp.append(k.toMap())
            }
            map["Versions"] = tmp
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Versions"] as? [Any?] {
            var tmp : [ListDashboardVersionsResponseBody.Versions] = []
            for v in value {
                if v != nil {
                    var model = ListDashboardVersionsResponseBody.Versions()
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

public class ListDashboardVersionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDashboardVersionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDashboardVersionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDashboardsRequest : Tea.TeaModel {
    public var keyword: String?

    public var maxResults: Int32?

    public var name: String?

    public var nextToken: String?

    public var sortBy: String?

    public var sortOrder: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.sortBy != nil {
            map["SortBy"] = self.sortBy!
        }
        if self.sortOrder != nil {
            map["SortOrder"] = self.sortOrder!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["SortBy"] as? String {
            self.sortBy = value
        }
        if let value = dict["SortOrder"] as? String {
            self.sortOrder = value
        }
    }
}

public class ListDashboardsResponseBody : Tea.TeaModel {
    public class Dashboards : Tea.TeaModel {
        public var dashboardId: String?

        public var description_: String?

        public var gmtCreate: Int64?

        public var gmtModified: Int64?

        public var latestVersion: String?

        public var name: String?

        public var permission: String?

        public var publishedVersion: String?

        public var revision: String?

        public var thumbnailUrl: String?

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
            if self.dashboardId != nil {
                map["DashboardId"] = self.dashboardId!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.latestVersion != nil {
                map["LatestVersion"] = self.latestVersion!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.permission != nil {
                map["Permission"] = self.permission!
            }
            if self.publishedVersion != nil {
                map["PublishedVersion"] = self.publishedVersion!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.thumbnailUrl != nil {
                map["ThumbnailUrl"] = self.thumbnailUrl!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DashboardId"] as? String {
                self.dashboardId = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? Int64 {
                self.gmtModified = value
            }
            if let value = dict["LatestVersion"] as? String {
                self.latestVersion = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Permission"] as? String {
                self.permission = value
            }
            if let value = dict["PublishedVersion"] as? String {
                self.publishedVersion = value
            }
            if let value = dict["Revision"] as? String {
                self.revision = value
            }
            if let value = dict["ThumbnailUrl"] as? String {
                self.thumbnailUrl = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
        }
    }
    public var dashboards: [ListDashboardsResponseBody.Dashboards]?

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
        if self.dashboards != nil {
            var tmp : [Any] = []
            for k in self.dashboards! {
                tmp.append(k.toMap())
            }
            map["Dashboards"] = tmp
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Dashboards"] as? [Any?] {
            var tmp : [ListDashboardsResponseBody.Dashboards] = []
            for v in value {
                if v != nil {
                    var model = ListDashboardsResponseBody.Dashboards()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.dashboards = tmp
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListDashboardsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDashboardsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDashboardsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDataPermissionCustomerIdentitiesRequest : Tea.TeaModel {
    public var connectorId: String?

    public var groupId: String?

    public var integrationId: String?

    public var keyword: String?

    public var mappingStatus: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var userSourceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.connectorId != nil {
            map["ConnectorId"] = self.connectorId!
        }
        if self.groupId != nil {
            map["GroupId"] = self.groupId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.mappingStatus != nil {
            map["MappingStatus"] = self.mappingStatus!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.userSourceId != nil {
            map["UserSourceId"] = self.userSourceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ConnectorId"] as? String {
            self.connectorId = value
        }
        if let value = dict["GroupId"] as? String {
            self.groupId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["MappingStatus"] as? String {
            self.mappingStatus = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["UserSourceId"] as? String {
            self.userSourceId = value
        }
    }
}

public class ListDataPermissionCustomerIdentitiesResponseBody : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public class UserSourceBindings : Tea.TeaModel {
            public var customerUserId: String?

            public var revision: Int64?

            public var userSourceId: String?

            public var userSourceName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.customerUserId != nil {
                    map["CustomerUserId"] = self.customerUserId!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.userSourceId != nil {
                    map["UserSourceId"] = self.userSourceId!
                }
                if self.userSourceName != nil {
                    map["UserSourceName"] = self.userSourceName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CustomerUserId"] as? String {
                    self.customerUserId = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["UserSourceId"] as? String {
                    self.userSourceId = value
                }
                if let value = dict["UserSourceName"] as? String {
                    self.userSourceName = value
                }
            }
        }
        public var authorizedTableCount: Int32?

        public var customerUserId: String?

        public var departmentNames: [String]?

        public var displayName: String?

        public var email: String?

        public var employeeId: String?

        public var engineUser: String?

        public var principalId: String?

        public var principalType: String?

        public var revision: Int64?

        public var userSourceBindings: [ListDataPermissionCustomerIdentitiesResponseBody.Items.UserSourceBindings]?

        public var userSourceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.authorizedTableCount != nil {
                map["AuthorizedTableCount"] = self.authorizedTableCount!
            }
            if self.customerUserId != nil {
                map["CustomerUserId"] = self.customerUserId!
            }
            if self.departmentNames != nil {
                map["DepartmentNames"] = self.departmentNames!
            }
            if self.displayName != nil {
                map["DisplayName"] = self.displayName!
            }
            if self.email != nil {
                map["Email"] = self.email!
            }
            if self.employeeId != nil {
                map["EmployeeId"] = self.employeeId!
            }
            if self.engineUser != nil {
                map["EngineUser"] = self.engineUser!
            }
            if self.principalId != nil {
                map["PrincipalId"] = self.principalId!
            }
            if self.principalType != nil {
                map["PrincipalType"] = self.principalType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.userSourceBindings != nil {
                var tmp : [Any] = []
                for k in self.userSourceBindings! {
                    tmp.append(k.toMap())
                }
                map["UserSourceBindings"] = tmp
            }
            if self.userSourceId != nil {
                map["UserSourceId"] = self.userSourceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AuthorizedTableCount"] as? Int32 {
                self.authorizedTableCount = value
            }
            if let value = dict["CustomerUserId"] as? String {
                self.customerUserId = value
            }
            if let value = dict["DepartmentNames"] as? [String] {
                self.departmentNames = value
            }
            if let value = dict["DisplayName"] as? String {
                self.displayName = value
            }
            if let value = dict["Email"] as? String {
                self.email = value
            }
            if let value = dict["EmployeeId"] as? String {
                self.employeeId = value
            }
            if let value = dict["EngineUser"] as? String {
                self.engineUser = value
            }
            if let value = dict["PrincipalId"] as? String {
                self.principalId = value
            }
            if let value = dict["PrincipalType"] as? String {
                self.principalType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
            if let value = dict["UserSourceBindings"] as? [Any?] {
                var tmp : [ListDataPermissionCustomerIdentitiesResponseBody.Items.UserSourceBindings] = []
                for v in value {
                    if v != nil {
                        var model = ListDataPermissionCustomerIdentitiesResponseBody.Items.UserSourceBindings()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.userSourceBindings = tmp
            }
            if let value = dict["UserSourceId"] as? String {
                self.userSourceId = value
            }
        }
    }
    public class Summary : Tea.TeaModel {
        public var mappedCount: Int32?

        public var totalCount: Int32?

        public var unmappedCount: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.mappedCount != nil {
                map["MappedCount"] = self.mappedCount!
            }
            if self.totalCount != nil {
                map["TotalCount"] = self.totalCount!
            }
            if self.unmappedCount != nil {
                map["UnmappedCount"] = self.unmappedCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["MappedCount"] as? Int32 {
                self.mappedCount = value
            }
            if let value = dict["TotalCount"] as? Int32 {
                self.totalCount = value
            }
            if let value = dict["UnmappedCount"] as? Int32 {
                self.unmappedCount = value
            }
        }
    }
    public var items: [ListDataPermissionCustomerIdentitiesResponseBody.Items]?

    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var summary: ListDataPermissionCustomerIdentitiesResponseBody.Summary?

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
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.summary != nil {
            map["Summary"] = self.summary?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Items"] as? [Any?] {
            var tmp : [ListDataPermissionCustomerIdentitiesResponseBody.Items] = []
            for v in value {
                if v != nil {
                    var model = ListDataPermissionCustomerIdentitiesResponseBody.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Summary"] as? [String: Any?] {
            var model = ListDataPermissionCustomerIdentitiesResponseBody.Summary()
            model.fromMap(value)
            self.summary = model
        }
    }
}

public class ListDataPermissionCustomerIdentitiesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDataPermissionCustomerIdentitiesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDataPermissionCustomerIdentitiesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDataPermissionGranularityRowsRequest : Tea.TeaModel {
    public var customerUserId: String?

    public var granularityId: String?

    public var keyword: String?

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
        if self.customerUserId != nil {
            map["CustomerUserId"] = self.customerUserId!
        }
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CustomerUserId"] as? String {
            self.customerUserId = value
        }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListDataPermissionGranularityRowsResponseBody : Tea.TeaModel {
    public class Rows : Tea.TeaModel {
        public class MatchedPrincipals : Tea.TeaModel {
            public var displayName: String?

            public var principalId: String?

            public var principalType: String?

            public override init() {
                super.init()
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
                if self.principalId != nil {
                    map["PrincipalId"] = self.principalId!
                }
                if self.principalType != nil {
                    map["PrincipalType"] = self.principalType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DisplayName"] as? String {
                    self.displayName = value
                }
                if let value = dict["PrincipalId"] as? String {
                    self.principalId = value
                }
                if let value = dict["PrincipalType"] as? String {
                    self.principalType = value
                }
            }
        }
        public var customerUserId: String?

        public var dimensions: [String: Any]?

        public var lastRequestId: String?

        public var matchedPrincipals: [ListDataPermissionGranularityRowsResponseBody.Rows.MatchedPrincipals]?

        public var remark: String?

        public var updatedAtMs: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.customerUserId != nil {
                map["CustomerUserId"] = self.customerUserId!
            }
            if self.dimensions != nil {
                map["Dimensions"] = self.dimensions!
            }
            if self.lastRequestId != nil {
                map["LastRequestId"] = self.lastRequestId!
            }
            if self.matchedPrincipals != nil {
                var tmp : [Any] = []
                for k in self.matchedPrincipals! {
                    tmp.append(k.toMap())
                }
                map["MatchedPrincipals"] = tmp
            }
            if self.remark != nil {
                map["Remark"] = self.remark!
            }
            if self.updatedAtMs != nil {
                map["UpdatedAtMs"] = self.updatedAtMs!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CustomerUserId"] as? String {
                self.customerUserId = value
            }
            if let value = dict["Dimensions"] as? [String: Any] {
                self.dimensions = value
            }
            if let value = dict["LastRequestId"] as? String {
                self.lastRequestId = value
            }
            if let value = dict["MatchedPrincipals"] as? [Any?] {
                var tmp : [ListDataPermissionGranularityRowsResponseBody.Rows.MatchedPrincipals] = []
                for v in value {
                    if v != nil {
                        var model = ListDataPermissionGranularityRowsResponseBody.Rows.MatchedPrincipals()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.matchedPrincipals = tmp
            }
            if let value = dict["Remark"] as? String {
                self.remark = value
            }
            if let value = dict["UpdatedAtMs"] as? Int64 {
                self.updatedAtMs = value
            }
        }
    }
    public class Slots : Tea.TeaModel {
        public var allowWildcard: Bool?

        public var dataType: String?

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
            if self.allowWildcard != nil {
                map["AllowWildcard"] = self.allowWildcard!
            }
            if self.dataType != nil {
                map["DataType"] = self.dataType!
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
            if let value = dict["AllowWildcard"] as? Bool {
                self.allowWildcard = value
            }
            if let value = dict["DataType"] as? String {
                self.dataType = value
            }
            if let value = dict["Key"] as? String {
                self.key = value
            }
            if let value = dict["Label"] as? String {
                self.label = value
            }
        }
    }
    public var granularityId: String?

    public var managedTableName: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var requestId: String?

    public var rows: [ListDataPermissionGranularityRowsResponseBody.Rows]?

    public var slots: [ListDataPermissionGranularityRowsResponseBody.Slots]?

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
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.managedTableName != nil {
            map["ManagedTableName"] = self.managedTableName!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.rows != nil {
            var tmp : [Any] = []
            for k in self.rows! {
                tmp.append(k.toMap())
            }
            map["Rows"] = tmp
        }
        if self.slots != nil {
            var tmp : [Any] = []
            for k in self.slots! {
                tmp.append(k.toMap())
            }
            map["Slots"] = tmp
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["ManagedTableName"] as? String {
            self.managedTableName = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Rows"] as? [Any?] {
            var tmp : [ListDataPermissionGranularityRowsResponseBody.Rows] = []
            for v in value {
                if v != nil {
                    var model = ListDataPermissionGranularityRowsResponseBody.Rows()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rows = tmp
        }
        if let value = dict["Slots"] as? [Any?] {
            var tmp : [ListDataPermissionGranularityRowsResponseBody.Slots] = []
            for v in value {
                if v != nil {
                    var model = ListDataPermissionGranularityRowsResponseBody.Slots()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.slots = tmp
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListDataPermissionGranularityRowsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDataPermissionGranularityRowsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDataPermissionGranularityRowsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListEmbodiedOperatorTasksRequest : Tea.TeaModel {
    public var keyword: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var operatorId: String?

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
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.operatorId != nil {
            map["OperatorId"] = self.operatorId!
        }
        if self.statuses != nil {
            map["Statuses"] = self.statuses!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["OperatorId"] as? String {
            self.operatorId = value
        }
        if let value = dict["Statuses"] as? String {
            self.statuses = value
        }
    }
}

public class ListEmbodiedOperatorTasksResponseBody : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public var cancelRequested: Bool?

        public var createdAt: Int64?

        public var errorCode: String?

        public var name: String?

        public var operatorId: String?

        public var resolvedVersion: String?

        public var resultStatus: String?

        public var state: String?

        public var taskId: String?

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
            if self.cancelRequested != nil {
                map["CancelRequested"] = self.cancelRequested!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.operatorId != nil {
                map["OperatorId"] = self.operatorId!
            }
            if self.resolvedVersion != nil {
                map["ResolvedVersion"] = self.resolvedVersion!
            }
            if self.resultStatus != nil {
                map["ResultStatus"] = self.resultStatus!
            }
            if self.state != nil {
                map["State"] = self.state!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.updatedAt != nil {
                map["UpdatedAt"] = self.updatedAt!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CancelRequested"] as? Bool {
                self.cancelRequested = value
            }
            if let value = dict["CreatedAt"] as? Int64 {
                self.createdAt = value
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["OperatorId"] as? String {
                self.operatorId = value
            }
            if let value = dict["ResolvedVersion"] as? String {
                self.resolvedVersion = value
            }
            if let value = dict["ResultStatus"] as? String {
                self.resultStatus = value
            }
            if let value = dict["State"] as? String {
                self.state = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UpdatedAt"] as? Int64 {
                self.updatedAt = value
            }
        }
    }
    public var items: [ListEmbodiedOperatorTasksResponseBody.Items]?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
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
        if let value = dict["Items"] as? [Any?] {
            var tmp : [ListEmbodiedOperatorTasksResponseBody.Items] = []
            for v in value {
                if v != nil {
                    var model = ListEmbodiedOperatorTasksResponseBody.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class ListEmbodiedOperatorTasksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListEmbodiedOperatorTasksResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListEmbodiedOperatorTasksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListModelsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var modelType: String?

    public var nextToken: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public override init() {
        super.init()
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
        if self.modelType != nil {
            map["ModelType"] = self.modelType!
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["ModelType"] as? String {
            self.modelType = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
    }
}

public class ListModelsResponseBody : Tea.TeaModel {
    public class Models : Tea.TeaModel {
        public class Capabilities : Tea.TeaModel {
            public var inputModalities: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.inputModalities != nil {
                    map["InputModalities"] = self.inputModalities!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["InputModalities"] as? [String] {
                    self.inputModalities = value
                }
            }
        }
        public var capabilities: ListModelsResponseBody.Models.Capabilities?

        public var contextWindow: Int64?

        public var created: Int64?

        public var creditsCoefficient: String?

        public var displayName: String?

        public var id: String?

        public var maxContextWindow: Int64?

        public var object: String?

        public var ownedBy: String?

        public var supportsThinking: Int32?

        public var thinkingLevel: String?

        public var thinkingLevels: [String]?

        public var thinkingMode: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.capabilities?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.capabilities != nil {
                map["Capabilities"] = self.capabilities?.toMap()
            }
            if self.contextWindow != nil {
                map["ContextWindow"] = self.contextWindow!
            }
            if self.created != nil {
                map["Created"] = self.created!
            }
            if self.creditsCoefficient != nil {
                map["CreditsCoefficient"] = self.creditsCoefficient!
            }
            if self.displayName != nil {
                map["DisplayName"] = self.displayName!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.maxContextWindow != nil {
                map["MaxContextWindow"] = self.maxContextWindow!
            }
            if self.object != nil {
                map["Object"] = self.object!
            }
            if self.ownedBy != nil {
                map["OwnedBy"] = self.ownedBy!
            }
            if self.supportsThinking != nil {
                map["SupportsThinking"] = self.supportsThinking!
            }
            if self.thinkingLevel != nil {
                map["ThinkingLevel"] = self.thinkingLevel!
            }
            if self.thinkingLevels != nil {
                map["ThinkingLevels"] = self.thinkingLevels!
            }
            if self.thinkingMode != nil {
                map["ThinkingMode"] = self.thinkingMode!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Capabilities"] as? [String: Any?] {
                var model = ListModelsResponseBody.Models.Capabilities()
                model.fromMap(value)
                self.capabilities = model
            }
            if let value = dict["ContextWindow"] as? Int64 {
                self.contextWindow = value
            }
            if let value = dict["Created"] as? Int64 {
                self.created = value
            }
            if let value = dict["CreditsCoefficient"] as? String {
                self.creditsCoefficient = value
            }
            if let value = dict["DisplayName"] as? String {
                self.displayName = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["MaxContextWindow"] as? Int64 {
                self.maxContextWindow = value
            }
            if let value = dict["Object"] as? String {
                self.object = value
            }
            if let value = dict["OwnedBy"] as? String {
                self.ownedBy = value
            }
            if let value = dict["SupportsThinking"] as? Int32 {
                self.supportsThinking = value
            }
            if let value = dict["ThinkingLevel"] as? String {
                self.thinkingLevel = value
            }
            if let value = dict["ThinkingLevels"] as? [String] {
                self.thinkingLevels = value
            }
            if let value = dict["ThinkingMode"] as? Int32 {
                self.thinkingMode = value
            }
        }
    }
    public var maxResults: Int32?

    public var models: [ListModelsResponseBody.Models]?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.models != nil {
            var tmp : [Any] = []
            for k in self.models! {
                tmp.append(k.toMap())
            }
            map["Models"] = tmp
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["Models"] as? [Any?] {
            var tmp : [ListModelsResponseBody.Models] = []
            for v in value {
                if v != nil {
                    var model = ListModelsResponseBody.Models()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.models = tmp
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListModelsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListModelsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListModelsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSkillsRequest : Tea.TeaModel {
    public var creatorId: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public var q: String?

    public var scope: String?

    public var visibility: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.creatorId != nil {
            map["CreatorId"] = self.creatorId!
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
        if self.q != nil {
            map["Q"] = self.q!
        }
        if self.scope != nil {
            map["Scope"] = self.scope!
        }
        if self.visibility != nil {
            map["Visibility"] = self.visibility!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CreatorId"] as? String {
            self.creatorId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
        if let value = dict["Q"] as? String {
            self.q = value
        }
        if let value = dict["Scope"] as? String {
            self.scope = value
        }
        if let value = dict["Visibility"] as? String {
            self.visibility = value
        }
    }
}

public class ListSkillsResponseBody : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public var requestId: String?

    public var skills: [Any]?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.skills != nil {
            map["Skills"] = self.skills!
        }
        if self.total != nil {
            map["Total"] = self.total!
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
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Skills"] as? [Any] {
            self.skills = value
        }
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListSkillsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSkillsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListSkillsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class LoadAgentSessionRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class LoadAgentSessionShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class LoadAgentSessionResponseBody : Tea.TeaModel {
    public var error: Any?

    public var id: String?

    public var jsonrpc: String?

    public var method: String?

    public var params: Any?

    public var requestId: String?

    public var result: Any?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.error != nil {
            map["Error"] = self.error!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.method != nil {
            map["Method"] = self.method!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.result != nil {
            map["Result"] = self.result!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Error"] as? Any {
            self.error = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Method"] as? String {
            self.method = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Result"] as? Any {
            self.result = value
        }
    }
}

public class LoadAgentSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: LoadAgentSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = LoadAgentSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PromptAgentSessionRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class PromptAgentSessionShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class PromptAgentSessionResponseBody : Tea.TeaModel {
    public var error: Any?

    public var id: String?

    public var jsonrpc: String?

    public var method: String?

    public var params: Any?

    public var requestId: String?

    public var result: Any?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.error != nil {
            map["Error"] = self.error!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.method != nil {
            map["Method"] = self.method!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.result != nil {
            map["Result"] = self.result!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Error"] as? Any {
            self.error = value
        }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Method"] as? String {
            self.method = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Result"] as? Any {
            self.result = value
        }
    }
}

public class PromptAgentSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PromptAgentSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PromptAgentSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PublishDashboardVersionRequest : Tea.TeaModel {
    public var dashboardId: String?

    public var dashboardVersion: String?

    public var expectedRevision: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.dashboardVersion != nil {
            map["DashboardVersion"] = self.dashboardVersion!
        }
        if self.expectedRevision != nil {
            map["ExpectedRevision"] = self.expectedRevision!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["DashboardVersion"] as? String {
            self.dashboardVersion = value
        }
        if let value = dict["ExpectedRevision"] as? String {
            self.expectedRevision = value
        }
    }
}

public class PublishDashboardVersionResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var revision: String?

    public override init() {
        super.init()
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
        if self.revision != nil {
            map["Revision"] = self.revision!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Revision"] as? String {
            self.revision = value
        }
    }
}

public class PublishDashboardVersionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PublishDashboardVersionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PublishDashboardVersionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ReplaceDataPermissionUserGranularityRowsRequest : Tea.TeaModel {
    public class Rows : Tea.TeaModel {
        public var dimensions: [String: Any]?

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
            if self.dimensions != nil {
                map["Dimensions"] = self.dimensions!
            }
            if self.remark != nil {
                map["Remark"] = self.remark!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Dimensions"] as? [String: Any] {
                self.dimensions = value
            }
            if let value = dict["Remark"] as? String {
                self.remark = value
            }
        }
    }
    public var customerUserId: String?

    public var granularityId: String?

    public var integrationId: String?

    public var rows: [ReplaceDataPermissionUserGranularityRowsRequest.Rows]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customerUserId != nil {
            map["CustomerUserId"] = self.customerUserId!
        }
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.rows != nil {
            var tmp : [Any] = []
            for k in self.rows! {
                tmp.append(k.toMap())
            }
            map["Rows"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CustomerUserId"] as? String {
            self.customerUserId = value
        }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["Rows"] as? [Any?] {
            var tmp : [ReplaceDataPermissionUserGranularityRowsRequest.Rows] = []
            for v in value {
                if v != nil {
                    var model = ReplaceDataPermissionUserGranularityRowsRequest.Rows()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rows = tmp
        }
    }
}

public class ReplaceDataPermissionUserGranularityRowsShrinkRequest : Tea.TeaModel {
    public var customerUserId: String?

    public var granularityId: String?

    public var integrationId: String?

    public var rowsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customerUserId != nil {
            map["CustomerUserId"] = self.customerUserId!
        }
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.rowsShrink != nil {
            map["Rows"] = self.rowsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CustomerUserId"] as? String {
            self.customerUserId = value
        }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["Rows"] as? String {
            self.rowsShrink = value
        }
    }
}

public class ReplaceDataPermissionUserGranularityRowsResponseBody : Tea.TeaModel {
    public var addedCount: Int32?

    public var currentRowCount: Int32?

    public var customerUserId: String?

    public var granularityId: String?

    public var previousRowCount: Int32?

    public var removedCount: Int32?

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
        if self.addedCount != nil {
            map["AddedCount"] = self.addedCount!
        }
        if self.currentRowCount != nil {
            map["CurrentRowCount"] = self.currentRowCount!
        }
        if self.customerUserId != nil {
            map["CustomerUserId"] = self.customerUserId!
        }
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.previousRowCount != nil {
            map["PreviousRowCount"] = self.previousRowCount!
        }
        if self.removedCount != nil {
            map["RemovedCount"] = self.removedCount!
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
        if let value = dict["AddedCount"] as? Int32 {
            self.addedCount = value
        }
        if let value = dict["CurrentRowCount"] as? Int32 {
            self.currentRowCount = value
        }
        if let value = dict["CustomerUserId"] as? String {
            self.customerUserId = value
        }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["PreviousRowCount"] as? Int32 {
            self.previousRowCount = value
        }
        if let value = dict["RemovedCount"] as? Int32 {
            self.removedCount = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class ReplaceDataPermissionUserGranularityRowsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ReplaceDataPermissionUserGranularityRowsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ReplaceDataPermissionUserGranularityRowsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ReplyAgentSessionRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class ReplyAgentSessionShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class ReplyAgentSessionResponseBody : Tea.TeaModel {
    public var jsonRpcResponse: Any?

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
        if self.jsonRpcResponse != nil {
            map["JsonRpcResponse"] = self.jsonRpcResponse!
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
        if let value = dict["JsonRpcResponse"] as? Any {
            self.jsonRpcResponse = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class ReplyAgentSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ReplyAgentSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ReplyAgentSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RestoreDashboardVersionRequest : Tea.TeaModel {
    public var dashboardId: String?

    public var dashboardVersion: String?

    public var expectedRevision: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.dashboardVersion != nil {
            map["DashboardVersion"] = self.dashboardVersion!
        }
        if self.expectedRevision != nil {
            map["ExpectedRevision"] = self.expectedRevision!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["DashboardVersion"] as? String {
            self.dashboardVersion = value
        }
        if let value = dict["ExpectedRevision"] as? String {
            self.expectedRevision = value
        }
    }
}

public class RestoreDashboardVersionResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var revision: String?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.revision != nil {
            map["Revision"] = self.revision!
        }
        if self.version != nil {
            map["Version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Revision"] as? String {
            self.revision = value
        }
        if let value = dict["Version"] as? String {
            self.version = value
        }
    }
}

public class RestoreDashboardVersionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RestoreDashboardVersionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RestoreDashboardVersionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SaveWorkflowGlobalEnvRequest : Tea.TeaModel {
    public var content: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? String {
            self.content = value
        }
    }
}

public class SaveWorkflowGlobalEnvResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var size: Int64?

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
        if self.size != nil {
            map["Size"] = self.size!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Size"] as? Int64 {
            self.size = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class SaveWorkflowGlobalEnvResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SaveWorkflowGlobalEnvResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SaveWorkflowGlobalEnvResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SetAgentSessionModelRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var params: Any?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.params != nil {
            map["Params"] = self.params!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? Any {
            self.params = value
        }
    }
}

public class SetAgentSessionModelShrinkRequest : Tea.TeaModel {
    public var id: String?

    public var jsonrpc: String?

    public var paramsShrink: String?

    public override init() {
        super.init()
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
            map["Id"] = self.id!
        }
        if self.jsonrpc != nil {
            map["Jsonrpc"] = self.jsonrpc!
        }
        if self.paramsShrink != nil {
            map["Params"] = self.paramsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? String {
            self.id = value
        }
        if let value = dict["Jsonrpc"] as? String {
            self.jsonrpc = value
        }
        if let value = dict["Params"] as? String {
            self.paramsShrink = value
        }
    }
}

public class SetAgentSessionModelResponseBody : Tea.TeaModel {
    public var jsonRpcResponse: Any?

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
        if self.jsonRpcResponse != nil {
            map["JsonRpcResponse"] = self.jsonRpcResponse!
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
        if let value = dict["JsonRpcResponse"] as? Any {
            self.jsonRpcResponse = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class SetAgentSessionModelResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SetAgentSessionModelResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SetAgentSessionModelResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SubmitEmbodiedOperatorTaskRequest : Tea.TeaModel {
    public class Input : Tea.TeaModel {
        public var datasetId: String?

        public var datasetUris: [String]?

        public var sourceId: String?

        public var type: String?

        public var versionId: String?

        public var videoUri: String?

        public override init() {
            super.init()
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
                map["DatasetId"] = self.datasetId!
            }
            if self.datasetUris != nil {
                map["DatasetUris"] = self.datasetUris!
            }
            if self.sourceId != nil {
                map["SourceId"] = self.sourceId!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            if self.versionId != nil {
                map["VersionId"] = self.versionId!
            }
            if self.videoUri != nil {
                map["VideoUri"] = self.videoUri!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DatasetId"] as? String {
                self.datasetId = value
            }
            if let value = dict["DatasetUris"] as? [String] {
                self.datasetUris = value
            }
            if let value = dict["SourceId"] as? String {
                self.sourceId = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
            if let value = dict["VersionId"] as? String {
                self.versionId = value
            }
            if let value = dict["VideoUri"] as? String {
                self.videoUri = value
            }
        }
    }
    public class Parameters : Tea.TeaModel {
        public var options: [String: Any]?

        public var timeoutSeconds: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.options != nil {
                map["Options"] = self.options!
            }
            if self.timeoutSeconds != nil {
                map["TimeoutSeconds"] = self.timeoutSeconds!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Options"] as? [String: Any] {
                self.options = value
            }
            if let value = dict["TimeoutSeconds"] as? Int32 {
                self.timeoutSeconds = value
            }
        }
    }
    public var clientToken: String?

    public var input: SubmitEmbodiedOperatorTaskRequest.Input?

    public var name: String?

    public var operatorId: String?

    public var operatorVersion: String?

    public var outputUri: String?

    public var parameters: SubmitEmbodiedOperatorTaskRequest.Parameters?

    public var targetSourceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.input?.validate()
        try self.parameters?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.input != nil {
            map["Input"] = self.input?.toMap()
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.operatorId != nil {
            map["OperatorId"] = self.operatorId!
        }
        if self.operatorVersion != nil {
            map["OperatorVersion"] = self.operatorVersion!
        }
        if self.outputUri != nil {
            map["OutputUri"] = self.outputUri!
        }
        if self.parameters != nil {
            map["Parameters"] = self.parameters?.toMap()
        }
        if self.targetSourceId != nil {
            map["TargetSourceId"] = self.targetSourceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["Input"] as? [String: Any?] {
            var model = SubmitEmbodiedOperatorTaskRequest.Input()
            model.fromMap(value)
            self.input = model
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["OperatorId"] as? String {
            self.operatorId = value
        }
        if let value = dict["OperatorVersion"] as? String {
            self.operatorVersion = value
        }
        if let value = dict["OutputUri"] as? String {
            self.outputUri = value
        }
        if let value = dict["Parameters"] as? [String: Any?] {
            var model = SubmitEmbodiedOperatorTaskRequest.Parameters()
            model.fromMap(value)
            self.parameters = model
        }
        if let value = dict["TargetSourceId"] as? String {
            self.targetSourceId = value
        }
    }
}

public class SubmitEmbodiedOperatorTaskShrinkRequest : Tea.TeaModel {
    public var clientToken: String?

    public var inputShrink: String?

    public var name: String?

    public var operatorId: String?

    public var operatorVersion: String?

    public var outputUri: String?

    public var parametersShrink: String?

    public var targetSourceId: String?

    public override init() {
        super.init()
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
            map["ClientToken"] = self.clientToken!
        }
        if self.inputShrink != nil {
            map["Input"] = self.inputShrink!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.operatorId != nil {
            map["OperatorId"] = self.operatorId!
        }
        if self.operatorVersion != nil {
            map["OperatorVersion"] = self.operatorVersion!
        }
        if self.outputUri != nil {
            map["OutputUri"] = self.outputUri!
        }
        if self.parametersShrink != nil {
            map["Parameters"] = self.parametersShrink!
        }
        if self.targetSourceId != nil {
            map["TargetSourceId"] = self.targetSourceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["Input"] as? String {
            self.inputShrink = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["OperatorId"] as? String {
            self.operatorId = value
        }
        if let value = dict["OperatorVersion"] as? String {
            self.operatorVersion = value
        }
        if let value = dict["OutputUri"] as? String {
            self.outputUri = value
        }
        if let value = dict["Parameters"] as? String {
            self.parametersShrink = value
        }
        if let value = dict["TargetSourceId"] as? String {
            self.targetSourceId = value
        }
    }
}

public class SubmitEmbodiedOperatorTaskResponseBody : Tea.TeaModel {
    public var createdAt: Int64?

    public var operatorId: String?

    public var requestId: String?

    public var resolvedVersion: String?

    public var state: String?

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
        if self.createdAt != nil {
            map["CreatedAt"] = self.createdAt!
        }
        if self.operatorId != nil {
            map["OperatorId"] = self.operatorId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.resolvedVersion != nil {
            map["ResolvedVersion"] = self.resolvedVersion!
        }
        if self.state != nil {
            map["State"] = self.state!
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
        if let value = dict["CreatedAt"] as? Int64 {
            self.createdAt = value
        }
        if let value = dict["OperatorId"] as? String {
            self.operatorId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResolvedVersion"] as? String {
            self.resolvedVersion = value
        }
        if let value = dict["State"] as? String {
            self.state = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class SubmitEmbodiedOperatorTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SubmitEmbodiedOperatorTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SubmitEmbodiedOperatorTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateAgentRequest : Tea.TeaModel {
    public var description_: String?

    public var displayName: String?

    public var expectedVersion: Int64?

    public var knowledgeBases: Any?

    public var name: String?

    public var skills: Any?

    public var systemPrompt: String?

    public var tools: Any?

    public var visibility: String?

    public override init() {
        super.init()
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
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.expectedVersion != nil {
            map["ExpectedVersion"] = self.expectedVersion!
        }
        if self.knowledgeBases != nil {
            map["KnowledgeBases"] = self.knowledgeBases!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.skills != nil {
            map["Skills"] = self.skills!
        }
        if self.systemPrompt != nil {
            map["SystemPrompt"] = self.systemPrompt!
        }
        if self.tools != nil {
            map["Tools"] = self.tools!
        }
        if self.visibility != nil {
            map["Visibility"] = self.visibility!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["ExpectedVersion"] as? Int64 {
            self.expectedVersion = value
        }
        if let value = dict["KnowledgeBases"] as? Any {
            self.knowledgeBases = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Skills"] as? Any {
            self.skills = value
        }
        if let value = dict["SystemPrompt"] as? String {
            self.systemPrompt = value
        }
        if let value = dict["Tools"] as? Any {
            self.tools = value
        }
        if let value = dict["Visibility"] as? String {
            self.visibility = value
        }
    }
}

public class UpdateAgentResponseBody : Tea.TeaModel {
    public var agentId: String?

    public var name: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.agentId != nil {
            map["AgentId"] = self.agentId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.updatedAt != nil {
            map["UpdatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentId"] as? String {
            self.agentId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["UpdatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class UpdateAgentResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateAgentResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateAgentResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDashboardRequest : Tea.TeaModel {
    public var commitMessage: String?

    public var dashboardId: String?

    public var description_: String?

    public var expectedRevision: String?

    public var filterValues: String?

    public var name: String?

    public var patch: String?

    public var source: String?

    public var sourceUploadId: String?

    public var thumbnailUploadId: String?

    public var thumbnailVersion: String?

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
        if self.commitMessage != nil {
            map["CommitMessage"] = self.commitMessage!
        }
        if self.dashboardId != nil {
            map["DashboardId"] = self.dashboardId!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.expectedRevision != nil {
            map["ExpectedRevision"] = self.expectedRevision!
        }
        if self.filterValues != nil {
            map["FilterValues"] = self.filterValues!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.patch != nil {
            map["Patch"] = self.patch!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.sourceUploadId != nil {
            map["SourceUploadId"] = self.sourceUploadId!
        }
        if self.thumbnailUploadId != nil {
            map["ThumbnailUploadId"] = self.thumbnailUploadId!
        }
        if self.thumbnailVersion != nil {
            map["ThumbnailVersion"] = self.thumbnailVersion!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CommitMessage"] as? String {
            self.commitMessage = value
        }
        if let value = dict["DashboardId"] as? String {
            self.dashboardId = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["ExpectedRevision"] as? String {
            self.expectedRevision = value
        }
        if let value = dict["FilterValues"] as? String {
            self.filterValues = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Patch"] as? String {
            self.patch = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["SourceUploadId"] as? String {
            self.sourceUploadId = value
        }
        if let value = dict["ThumbnailUploadId"] as? String {
            self.thumbnailUploadId = value
        }
        if let value = dict["ThumbnailVersion"] as? String {
            self.thumbnailVersion = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
    }
}

public class UpdateDashboardResponseBody : Tea.TeaModel {
    public class Dashboard : Tea.TeaModel {
        public var dashboardId: String?

        public var description_: String?

        public var gmtCreate: Int64?

        public var gmtModified: Int64?

        public var latestVersion: String?

        public var name: String?

        public var permission: String?

        public var publishedVersion: String?

        public var revision: String?

        public var thumbnailUrl: String?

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
            if self.dashboardId != nil {
                map["DashboardId"] = self.dashboardId!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.latestVersion != nil {
                map["LatestVersion"] = self.latestVersion!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.permission != nil {
                map["Permission"] = self.permission!
            }
            if self.publishedVersion != nil {
                map["PublishedVersion"] = self.publishedVersion!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.thumbnailUrl != nil {
                map["ThumbnailUrl"] = self.thumbnailUrl!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DashboardId"] as? String {
                self.dashboardId = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? Int64 {
                self.gmtModified = value
            }
            if let value = dict["LatestVersion"] as? String {
                self.latestVersion = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Permission"] as? String {
                self.permission = value
            }
            if let value = dict["PublishedVersion"] as? String {
                self.publishedVersion = value
            }
            if let value = dict["Revision"] as? String {
                self.revision = value
            }
            if let value = dict["ThumbnailUrl"] as? String {
                self.thumbnailUrl = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
        }
    }
    public var dashboard: UpdateDashboardResponseBody.Dashboard?

    public var requestId: String?

    public var revision: String?

    public var version: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.dashboard?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dashboard != nil {
            map["Dashboard"] = self.dashboard?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.revision != nil {
            map["Revision"] = self.revision!
        }
        if self.version != nil {
            map["Version"] = self.version!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Dashboard"] as? [String: Any?] {
            var model = UpdateDashboardResponseBody.Dashboard()
            model.fromMap(value)
            self.dashboard = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Revision"] as? String {
            self.revision = value
        }
        if let value = dict["Version"] as? String {
            self.version = value
        }
    }
}

public class UpdateDashboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDashboardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateDashboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateSkillRequest : Tea.TeaModel {
    public var description_: String?

    public var displayName: String?

    public var expectedVersion: Int64?

    public var metadata: Any?

    public var name: String?

    public var visibility: String?

    public override init() {
        super.init()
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
        if self.displayName != nil {
            map["DisplayName"] = self.displayName!
        }
        if self.expectedVersion != nil {
            map["ExpectedVersion"] = self.expectedVersion!
        }
        if self.metadata != nil {
            map["Metadata"] = self.metadata!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.visibility != nil {
            map["Visibility"] = self.visibility!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DisplayName"] as? String {
            self.displayName = value
        }
        if let value = dict["ExpectedVersion"] as? Int64 {
            self.expectedVersion = value
        }
        if let value = dict["Metadata"] as? Any {
            self.metadata = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["Visibility"] as? String {
            self.visibility = value
        }
    }
}

public class UpdateSkillResponseBody : Tea.TeaModel {
    public var name: String?

    public var requestId: String?

    public var skillId: String?

    public var success: Bool?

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
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.skillId != nil {
            map["SkillId"] = self.skillId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.updatedAt != nil {
            map["UpdatedAt"] = self.updatedAt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SkillId"] as? String {
            self.skillId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["UpdatedAt"] as? Int64 {
            self.updatedAt = value
        }
    }
}

public class UpdateSkillResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateSkillResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateSkillResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpsertDataPermissionGranularityRowsRequest : Tea.TeaModel {
    public class Rows : Tea.TeaModel {
        public var customerUserId: String?

        public var dimensions: [String: Any]?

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
            if self.customerUserId != nil {
                map["CustomerUserId"] = self.customerUserId!
            }
            if self.dimensions != nil {
                map["Dimensions"] = self.dimensions!
            }
            if self.remark != nil {
                map["Remark"] = self.remark!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CustomerUserId"] as? String {
                self.customerUserId = value
            }
            if let value = dict["Dimensions"] as? [String: Any] {
                self.dimensions = value
            }
            if let value = dict["Remark"] as? String {
                self.remark = value
            }
        }
    }
    public var granularityId: String?

    public var integrationId: String?

    public var rows: [UpsertDataPermissionGranularityRowsRequest.Rows]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.rows != nil {
            var tmp : [Any] = []
            for k in self.rows! {
                tmp.append(k.toMap())
            }
            map["Rows"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["Rows"] as? [Any?] {
            var tmp : [UpsertDataPermissionGranularityRowsRequest.Rows] = []
            for v in value {
                if v != nil {
                    var model = UpsertDataPermissionGranularityRowsRequest.Rows()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.rows = tmp
        }
    }
}

public class UpsertDataPermissionGranularityRowsShrinkRequest : Tea.TeaModel {
    public var granularityId: String?

    public var integrationId: String?

    public var rowsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
        }
        if self.integrationId != nil {
            map["IntegrationId"] = self.integrationId!
        }
        if self.rowsShrink != nil {
            map["Rows"] = self.rowsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
        }
        if let value = dict["IntegrationId"] as? String {
            self.integrationId = value
        }
        if let value = dict["Rows"] as? String {
            self.rowsShrink = value
        }
    }
}

public class UpsertDataPermissionGranularityRowsResponseBody : Tea.TeaModel {
    public var granularityId: String?

    public var requestId: String?

    public var success: Bool?

    public var totalCount: Int32?

    public var upsertedCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.granularityId != nil {
            map["GranularityId"] = self.granularityId!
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
        if self.upsertedCount != nil {
            map["UpsertedCount"] = self.upsertedCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GranularityId"] as? String {
            self.granularityId = value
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
        if let value = dict["UpsertedCount"] as? Int32 {
            self.upsertedCount = value
        }
    }
}

public class UpsertDataPermissionGranularityRowsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpsertDataPermissionGranularityRowsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpsertDataPermissionGranularityRowsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
