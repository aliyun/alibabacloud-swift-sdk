import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class GetApprovalRequest : Tea.TeaModel {
    public var approvalReqId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.approvalReqId != nil {
            map["ApprovalReqId"] = self.approvalReqId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ApprovalReqId"] as? String {
            self.approvalReqId = value
        }
    }
}

public class GetApprovalResponseBody : Tea.TeaModel {
    public class AssignedApproverInfo : Tea.TeaModel {
        public class Approvers : Tea.TeaModel {
            public var approverPrincipalId: String?

            public var approverPrincipalName: String?

            public var approverPrincipalType: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.approverPrincipalId != nil {
                    map["ApproverPrincipalId"] = self.approverPrincipalId!
                }
                if self.approverPrincipalName != nil {
                    map["ApproverPrincipalName"] = self.approverPrincipalName!
                }
                if self.approverPrincipalType != nil {
                    map["ApproverPrincipalType"] = self.approverPrincipalType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ApproverPrincipalId"] as? String {
                    self.approverPrincipalId = value
                }
                if let value = dict["ApproverPrincipalName"] as? String {
                    self.approverPrincipalName = value
                }
                if let value = dict["ApproverPrincipalType"] as? String {
                    self.approverPrincipalType = value
                }
            }
        }
        public var approvers: [GetApprovalResponseBody.AssignedApproverInfo.Approvers]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.approvers != nil {
                var tmp : [Any] = []
                for k in self.approvers! {
                    tmp.append(k.toMap())
                }
                map["Approvers"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Approvers"] as? [Any?] {
                var tmp : [GetApprovalResponseBody.AssignedApproverInfo.Approvers] = []
                for v in value {
                    if v != nil {
                        var model = GetApprovalResponseBody.AssignedApproverInfo.Approvers()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.approvers = tmp
            }
        }
    }
    public class PostApprovalExecution : Tea.TeaModel {
        public var defaultMode: String?

        public var selectedMode: String?

        public var supportedModes: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.defaultMode != nil {
                map["DefaultMode"] = self.defaultMode!
            }
            if self.selectedMode != nil {
                map["SelectedMode"] = self.selectedMode!
            }
            if self.supportedModes != nil {
                map["SupportedModes"] = self.supportedModes!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DefaultMode"] as? String {
                self.defaultMode = value
            }
            if let value = dict["SelectedMode"] as? String {
                self.selectedMode = value
            }
            if let value = dict["SupportedModes"] as? [String] {
                self.supportedModes = value
            }
        }
    }
    public var actionPlan: String?

    public var agentScene: String?

    public var approvalReqId: String?

    public var approvedAt: String?

    public var approverPrincipalId: String?

    public var approverPrincipalName: String?

    public var approverPrincipalType: String?

    public var assignedApproverInfo: GetApprovalResponseBody.AssignedApproverInfo?

    public var clientAgentName: String?

    public var createdAt: String?

    public var description_: String?

    public var expiredAt: String?

    public var postApprovalExecution: GetApprovalResponseBody.PostApprovalExecution?

    public var regionId: String?

    public var requestId: String?

    public var requesterPrincipalId: String?

    public var requesterPrincipalName: String?

    public var requesterPrincipalType: String?

    public var riskSummary: String?

    public var serverAgentName: String?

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
        try self.assignedApproverInfo?.validate()
        try self.postApprovalExecution?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.actionPlan != nil {
            map["ActionPlan"] = self.actionPlan!
        }
        if self.agentScene != nil {
            map["AgentScene"] = self.agentScene!
        }
        if self.approvalReqId != nil {
            map["ApprovalReqId"] = self.approvalReqId!
        }
        if self.approvedAt != nil {
            map["ApprovedAt"] = self.approvedAt!
        }
        if self.approverPrincipalId != nil {
            map["ApproverPrincipalId"] = self.approverPrincipalId!
        }
        if self.approverPrincipalName != nil {
            map["ApproverPrincipalName"] = self.approverPrincipalName!
        }
        if self.approverPrincipalType != nil {
            map["ApproverPrincipalType"] = self.approverPrincipalType!
        }
        if self.assignedApproverInfo != nil {
            map["AssignedApproverInfo"] = self.assignedApproverInfo?.toMap()
        }
        if self.clientAgentName != nil {
            map["ClientAgentName"] = self.clientAgentName!
        }
        if self.createdAt != nil {
            map["CreatedAt"] = self.createdAt!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.expiredAt != nil {
            map["ExpiredAt"] = self.expiredAt!
        }
        if self.postApprovalExecution != nil {
            map["PostApprovalExecution"] = self.postApprovalExecution?.toMap()
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.requesterPrincipalId != nil {
            map["RequesterPrincipalId"] = self.requesterPrincipalId!
        }
        if self.requesterPrincipalName != nil {
            map["RequesterPrincipalName"] = self.requesterPrincipalName!
        }
        if self.requesterPrincipalType != nil {
            map["RequesterPrincipalType"] = self.requesterPrincipalType!
        }
        if self.riskSummary != nil {
            map["RiskSummary"] = self.riskSummary!
        }
        if self.serverAgentName != nil {
            map["ServerAgentName"] = self.serverAgentName!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ActionPlan"] as? String {
            self.actionPlan = value
        }
        if let value = dict["AgentScene"] as? String {
            self.agentScene = value
        }
        if let value = dict["ApprovalReqId"] as? String {
            self.approvalReqId = value
        }
        if let value = dict["ApprovedAt"] as? String {
            self.approvedAt = value
        }
        if let value = dict["ApproverPrincipalId"] as? String {
            self.approverPrincipalId = value
        }
        if let value = dict["ApproverPrincipalName"] as? String {
            self.approverPrincipalName = value
        }
        if let value = dict["ApproverPrincipalType"] as? String {
            self.approverPrincipalType = value
        }
        if let value = dict["AssignedApproverInfo"] as? [String: Any?] {
            var model = GetApprovalResponseBody.AssignedApproverInfo()
            model.fromMap(value)
            self.assignedApproverInfo = model
        }
        if let value = dict["ClientAgentName"] as? String {
            self.clientAgentName = value
        }
        if let value = dict["CreatedAt"] as? String {
            self.createdAt = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["ExpiredAt"] as? String {
            self.expiredAt = value
        }
        if let value = dict["PostApprovalExecution"] as? [String: Any?] {
            var model = GetApprovalResponseBody.PostApprovalExecution()
            model.fromMap(value)
            self.postApprovalExecution = model
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["RequesterPrincipalId"] as? String {
            self.requesterPrincipalId = value
        }
        if let value = dict["RequesterPrincipalName"] as? String {
            self.requesterPrincipalName = value
        }
        if let value = dict["RequesterPrincipalType"] as? String {
            self.requesterPrincipalType = value
        }
        if let value = dict["RiskSummary"] as? String {
            self.riskSummary = value
        }
        if let value = dict["ServerAgentName"] as? String {
            self.serverAgentName = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
    }
}

public class GetApprovalResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetApprovalResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetApprovalResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListApprovalsRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var statusFilter: String?

    public var viewType: String?

    public override init() {
        super.init()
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
        if self.statusFilter != nil {
            map["StatusFilter"] = self.statusFilter!
        }
        if self.viewType != nil {
            map["ViewType"] = self.viewType!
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
        if let value = dict["StatusFilter"] as? String {
            self.statusFilter = value
        }
        if let value = dict["ViewType"] as? String {
            self.viewType = value
        }
    }
}

public class ListApprovalsResponseBody : Tea.TeaModel {
    public class Approvals : Tea.TeaModel {
        public var agentScene: String?

        public var approvalReqId: String?

        public var clientAgentName: String?

        public var createdAt: String?

        public var expiredAt: String?

        public var regionId: String?

        public var requesterPrincipalId: String?

        public var requesterPrincipalType: String?

        public var riskSummary: String?

        public var serverAgentName: String?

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
            if self.agentScene != nil {
                map["AgentScene"] = self.agentScene!
            }
            if self.approvalReqId != nil {
                map["ApprovalReqId"] = self.approvalReqId!
            }
            if self.clientAgentName != nil {
                map["ClientAgentName"] = self.clientAgentName!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.expiredAt != nil {
                map["ExpiredAt"] = self.expiredAt!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.requesterPrincipalId != nil {
                map["RequesterPrincipalId"] = self.requesterPrincipalId!
            }
            if self.requesterPrincipalType != nil {
                map["RequesterPrincipalType"] = self.requesterPrincipalType!
            }
            if self.riskSummary != nil {
                map["RiskSummary"] = self.riskSummary!
            }
            if self.serverAgentName != nil {
                map["ServerAgentName"] = self.serverAgentName!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AgentScene"] as? String {
                self.agentScene = value
            }
            if let value = dict["ApprovalReqId"] as? String {
                self.approvalReqId = value
            }
            if let value = dict["ClientAgentName"] as? String {
                self.clientAgentName = value
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["ExpiredAt"] as? String {
                self.expiredAt = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["RequesterPrincipalId"] as? String {
                self.requesterPrincipalId = value
            }
            if let value = dict["RequesterPrincipalType"] as? String {
                self.requesterPrincipalType = value
            }
            if let value = dict["RiskSummary"] as? String {
                self.riskSummary = value
            }
            if let value = dict["ServerAgentName"] as? String {
                self.serverAgentName = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
        }
    }
    public var approvals: [ListApprovalsResponseBody.Approvals]?

    public var isTruncated: Bool?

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
        if self.approvals != nil {
            var tmp : [Any] = []
            for k in self.approvals! {
                tmp.append(k.toMap())
            }
            map["Approvals"] = tmp
        }
        if self.isTruncated != nil {
            map["IsTruncated"] = self.isTruncated!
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
        if let value = dict["Approvals"] as? [Any?] {
            var tmp : [ListApprovalsResponseBody.Approvals] = []
            for v in value {
                if v != nil {
                    var model = ListApprovalsResponseBody.Approvals()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.approvals = tmp
        }
        if let value = dict["IsTruncated"] as? Bool {
            self.isTruncated = value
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

public class ListApprovalsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListApprovalsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListApprovalsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ProcessApprovalRequest : Tea.TeaModel {
    public var approvalReqId: String?

    public var decision: String?

    public var postApprovalExecutionMode: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.approvalReqId != nil {
            map["ApprovalReqId"] = self.approvalReqId!
        }
        if self.decision != nil {
            map["Decision"] = self.decision!
        }
        if self.postApprovalExecutionMode != nil {
            map["PostApprovalExecutionMode"] = self.postApprovalExecutionMode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ApprovalReqId"] as? String {
            self.approvalReqId = value
        }
        if let value = dict["Decision"] as? String {
            self.decision = value
        }
        if let value = dict["PostApprovalExecutionMode"] as? String {
            self.postApprovalExecutionMode = value
        }
    }
}

public class ProcessApprovalResponseBody : Tea.TeaModel {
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

public class ProcessApprovalResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ProcessApprovalResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ProcessApprovalResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
