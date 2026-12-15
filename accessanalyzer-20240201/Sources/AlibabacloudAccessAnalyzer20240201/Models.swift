import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class FindingsStatisticsExternalAccessFindingsStatisticsResourceTypeStatisticsValue : Tea.TeaModel {
    public var totalActiveCrossAccount: Int64?

    public var totalActivePublic: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.totalActiveCrossAccount != nil {
            map["TotalActiveCrossAccount"] = self.totalActiveCrossAccount!
        }
        if self.totalActivePublic != nil {
            map["TotalActivePublic"] = self.totalActivePublic!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["TotalActiveCrossAccount"] as? Int64 {
            self.totalActiveCrossAccount = value
        }
        if let value = dict["TotalActivePublic"] as? Int64 {
            self.totalActivePublic = value
        }
    }
}

public class ApplyArchiveRuleRequest : Tea.TeaModel {
    public var analyzerName: String?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.ruleName != nil {
            map["RuleName"] = self.ruleName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["RuleName"] as? String {
            self.ruleName = value
        }
    }
}

public class ApplyArchiveRuleResponseBody : Tea.TeaModel {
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

public class ApplyArchiveRuleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ApplyArchiveRuleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ApplyArchiveRuleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateAnalyzerRequest : Tea.TeaModel {
    public class Configuration : Tea.TeaModel {
        public class OverPrivilegedConfiguration : Tea.TeaModel {
            public var unusedAccessAge: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.unusedAccessAge != nil {
                    map["UnusedAccessAge"] = self.unusedAccessAge!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["UnusedAccessAge"] as? Int32 {
                    self.unusedAccessAge = value
                }
            }
        }
        public var overPrivilegedConfiguration: CreateAnalyzerRequest.Configuration.OverPrivilegedConfiguration?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.overPrivilegedConfiguration?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.overPrivilegedConfiguration != nil {
                map["OverPrivilegedConfiguration"] = self.overPrivilegedConfiguration?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["OverPrivilegedConfiguration"] as? [String: Any?] {
                var model = CreateAnalyzerRequest.Configuration.OverPrivilegedConfiguration()
                model.fromMap(value)
                self.overPrivilegedConfiguration = model
            }
        }
    }
    public var analyzerName: String?

    public var configuration: CreateAnalyzerRequest.Configuration?

    public var scope: String?

    public var type: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.configuration?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.configuration != nil {
            map["Configuration"] = self.configuration?.toMap()
        }
        if self.scope != nil {
            map["Scope"] = self.scope!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["Configuration"] as? [String: Any?] {
            var model = CreateAnalyzerRequest.Configuration()
            model.fromMap(value)
            self.configuration = model
        }
        if let value = dict["Scope"] as? String {
            self.scope = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class CreateAnalyzerResponseBody : Tea.TeaModel {
    public var analyzerArn: String?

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
        if self.analyzerArn != nil {
            map["AnalyzerArn"] = self.analyzerArn!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerArn"] as? String {
            self.analyzerArn = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateAnalyzerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateAnalyzerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateAnalyzerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateArchiveRuleRequest : Tea.TeaModel {
    public class Filter : Tea.TeaModel {
        public var key: String?

        public var matchType: String?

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
            if self.key != nil {
                map["Key"] = self.key!
            }
            if self.matchType != nil {
                map["MatchType"] = self.matchType!
            }
            if self.values != nil {
                map["Values"] = self.values!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Key"] as? String {
                self.key = value
            }
            if let value = dict["MatchType"] as? String {
                self.matchType = value
            }
            if let value = dict["Values"] as? [String] {
                self.values = value
            }
        }
    }
    public var analyzerName: String?

    public var filter: [CreateArchiveRuleRequest.Filter]?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.filter != nil {
            var tmp : [Any] = []
            for k in self.filter! {
                tmp.append(k.toMap())
            }
            map["Filter"] = tmp
        }
        if self.ruleName != nil {
            map["RuleName"] = self.ruleName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["Filter"] as? [Any?] {
            var tmp : [CreateArchiveRuleRequest.Filter] = []
            for v in value {
                if v != nil {
                    var model = CreateArchiveRuleRequest.Filter()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.filter = tmp
        }
        if let value = dict["RuleName"] as? String {
            self.ruleName = value
        }
    }
}

public class CreateArchiveRuleResponseBody : Tea.TeaModel {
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

public class CreateArchiveRuleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateArchiveRuleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateArchiveRuleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteAnalyzerRequest : Tea.TeaModel {
    public var analyzerName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
    }
}

public class DeleteAnalyzerResponseBody : Tea.TeaModel {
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

public class DeleteAnalyzerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteAnalyzerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteAnalyzerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteArchiveRuleRequest : Tea.TeaModel {
    public var analyzerName: String?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.ruleName != nil {
            map["RuleName"] = self.ruleName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["RuleName"] as? String {
            self.ruleName = value
        }
    }
}

public class DeleteArchiveRuleResponseBody : Tea.TeaModel {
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

public class DeleteArchiveRuleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteArchiveRuleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteArchiveRuleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GenerateFindingRecommendationRequest : Tea.TeaModel {
    public var analyzerName: String?

    public var findingId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.findingId != nil {
            map["FindingId"] = self.findingId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["FindingId"] as? String {
            self.findingId = value
        }
    }
}

public class GenerateFindingRecommendationResponseBody : Tea.TeaModel {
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

public class GenerateFindingRecommendationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GenerateFindingRecommendationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GenerateFindingRecommendationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAnalyzedResourceRequest : Tea.TeaModel {
    public var analyzerName: String?

    public var resourceArn: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.resourceArn != nil {
            map["ResourceArn"] = self.resourceArn!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["ResourceArn"] as? String {
            self.resourceArn = value
        }
    }
}

public class GetAnalyzedResourceResponseBody : Tea.TeaModel {
    public class Resource : Tea.TeaModel {
        public var actions: [String]?

        public var analyzedTime: String?

        public var createdTime: String?

        public var error: String?

        public var isPublic: Bool?

        public var resourceArn: String?

        public var resourceOwnerAccount: String?

        public var resourceType: String?

        public var sourceTypes: [String]?

        public var status: String?

        public var updatedTime: String?

        public override init() {
            super.init()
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
                map["Actions"] = self.actions!
            }
            if self.analyzedTime != nil {
                map["AnalyzedTime"] = self.analyzedTime!
            }
            if self.createdTime != nil {
                map["CreatedTime"] = self.createdTime!
            }
            if self.error != nil {
                map["Error"] = self.error!
            }
            if self.isPublic != nil {
                map["IsPublic"] = self.isPublic!
            }
            if self.resourceArn != nil {
                map["ResourceArn"] = self.resourceArn!
            }
            if self.resourceOwnerAccount != nil {
                map["ResourceOwnerAccount"] = self.resourceOwnerAccount!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.sourceTypes != nil {
                map["SourceTypes"] = self.sourceTypes!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.updatedTime != nil {
                map["UpdatedTime"] = self.updatedTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Actions"] as? [String] {
                self.actions = value
            }
            if let value = dict["AnalyzedTime"] as? String {
                self.analyzedTime = value
            }
            if let value = dict["CreatedTime"] as? String {
                self.createdTime = value
            }
            if let value = dict["Error"] as? String {
                self.error = value
            }
            if let value = dict["IsPublic"] as? Bool {
                self.isPublic = value
            }
            if let value = dict["ResourceArn"] as? String {
                self.resourceArn = value
            }
            if let value = dict["ResourceOwnerAccount"] as? String {
                self.resourceOwnerAccount = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["SourceTypes"] as? [String] {
                self.sourceTypes = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UpdatedTime"] as? String {
                self.updatedTime = value
            }
        }
    }
    public var requestId: String?

    public var resource: GetAnalyzedResourceResponseBody.Resource?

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
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.resource != nil {
            map["Resource"] = self.resource?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Resource"] as? [String: Any?] {
            var model = GetAnalyzedResourceResponseBody.Resource()
            model.fromMap(value)
            self.resource = model
        }
    }
}

public class GetAnalyzedResourceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAnalyzedResourceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAnalyzedResourceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAnalyzerRequest : Tea.TeaModel {
    public var analyzerName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
    }
}

public class GetAnalyzerResponseBody : Tea.TeaModel {
    public class Analyzer : Tea.TeaModel {
        public class AnalyzerError : Tea.TeaModel {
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
                    map["Code"] = self.code!
                }
                if self.message != nil {
                    map["Message"] = self.message!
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
            }
        }
        public class Configuration : Tea.TeaModel {
            public class OverPrivilegedConfiguration : Tea.TeaModel {
                public var unusedAccessAge: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.unusedAccessAge != nil {
                        map["UnusedAccessAge"] = self.unusedAccessAge!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["UnusedAccessAge"] as? Int32 {
                        self.unusedAccessAge = value
                    }
                }
            }
            public var overPrivilegedConfiguration: GetAnalyzerResponseBody.Analyzer.Configuration.OverPrivilegedConfiguration?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.overPrivilegedConfiguration?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.overPrivilegedConfiguration != nil {
                    map["OverPrivilegedConfiguration"] = self.overPrivilegedConfiguration?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["OverPrivilegedConfiguration"] as? [String: Any?] {
                    var model = GetAnalyzerResponseBody.Analyzer.Configuration.OverPrivilegedConfiguration()
                    model.fromMap(value)
                    self.overPrivilegedConfiguration = model
                }
            }
        }
        public class LastAnalyzedResource : Tea.TeaModel {
            public var analyzedTime: String?

            public var resourceArn: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.analyzedTime != nil {
                    map["AnalyzedTime"] = self.analyzedTime!
                }
                if self.resourceArn != nil {
                    map["ResourceArn"] = self.resourceArn!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AnalyzedTime"] as? String {
                    self.analyzedTime = value
                }
                if let value = dict["ResourceArn"] as? String {
                    self.resourceArn = value
                }
            }
        }
        public var analyzerError: GetAnalyzerResponseBody.Analyzer.AnalyzerError?

        public var arn: String?

        public var configuration: GetAnalyzerResponseBody.Analyzer.Configuration?

        public var createdTime: String?

        public var lastAnalyzedResource: GetAnalyzerResponseBody.Analyzer.LastAnalyzedResource?

        public var name: String?

        public var scope: String?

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
            try self.analyzerError?.validate()
            try self.configuration?.validate()
            try self.lastAnalyzedResource?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.analyzerError != nil {
                map["AnalyzerError"] = self.analyzerError?.toMap()
            }
            if self.arn != nil {
                map["Arn"] = self.arn!
            }
            if self.configuration != nil {
                map["Configuration"] = self.configuration?.toMap()
            }
            if self.createdTime != nil {
                map["CreatedTime"] = self.createdTime!
            }
            if self.lastAnalyzedResource != nil {
                map["LastAnalyzedResource"] = self.lastAnalyzedResource?.toMap()
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.scope != nil {
                map["Scope"] = self.scope!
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
            if let value = dict["AnalyzerError"] as? [String: Any?] {
                var model = GetAnalyzerResponseBody.Analyzer.AnalyzerError()
                model.fromMap(value)
                self.analyzerError = model
            }
            if let value = dict["Arn"] as? String {
                self.arn = value
            }
            if let value = dict["Configuration"] as? [String: Any?] {
                var model = GetAnalyzerResponseBody.Analyzer.Configuration()
                model.fromMap(value)
                self.configuration = model
            }
            if let value = dict["CreatedTime"] as? String {
                self.createdTime = value
            }
            if let value = dict["LastAnalyzedResource"] as? [String: Any?] {
                var model = GetAnalyzerResponseBody.Analyzer.LastAnalyzedResource()
                model.fromMap(value)
                self.lastAnalyzedResource = model
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Scope"] as? String {
                self.scope = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var analyzer: GetAnalyzerResponseBody.Analyzer?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.analyzer?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzer != nil {
            map["Analyzer"] = self.analyzer?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Analyzer"] as? [String: Any?] {
            var model = GetAnalyzerResponseBody.Analyzer()
            model.fromMap(value)
            self.analyzer = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetAnalyzerResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAnalyzerResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAnalyzerResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetArchiveRuleRequest : Tea.TeaModel {
    public var analyzerName: String?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.ruleName != nil {
            map["RuleName"] = self.ruleName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["RuleName"] as? String {
            self.ruleName = value
        }
    }
}

public class GetArchiveRuleResponseBody : Tea.TeaModel {
    public class ArchiveRule : Tea.TeaModel {
        public class Filter : Tea.TeaModel {
            public var key: String?

            public var matchType: String?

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
                if self.key != nil {
                    map["Key"] = self.key!
                }
                if self.matchType != nil {
                    map["MatchType"] = self.matchType!
                }
                if self.values != nil {
                    map["Values"] = self.values!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Key"] as? String {
                    self.key = value
                }
                if let value = dict["MatchType"] as? String {
                    self.matchType = value
                }
                if let value = dict["Values"] as? [String] {
                    self.values = value
                }
            }
        }
        public var createdTime: String?

        public var filter: [GetArchiveRuleResponseBody.ArchiveRule.Filter]?

        public var ruleName: String?

        public var updatedTime: String?

        public override init() {
            super.init()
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
            if self.filter != nil {
                var tmp : [Any] = []
                for k in self.filter! {
                    tmp.append(k.toMap())
                }
                map["Filter"] = tmp
            }
            if self.ruleName != nil {
                map["RuleName"] = self.ruleName!
            }
            if self.updatedTime != nil {
                map["UpdatedTime"] = self.updatedTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CreatedTime"] as? String {
                self.createdTime = value
            }
            if let value = dict["Filter"] as? [Any?] {
                var tmp : [GetArchiveRuleResponseBody.ArchiveRule.Filter] = []
                for v in value {
                    if v != nil {
                        var model = GetArchiveRuleResponseBody.ArchiveRule.Filter()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.filter = tmp
            }
            if let value = dict["RuleName"] as? String {
                self.ruleName = value
            }
            if let value = dict["UpdatedTime"] as? String {
                self.updatedTime = value
            }
        }
    }
    public var archiveRule: GetArchiveRuleResponseBody.ArchiveRule?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.archiveRule?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.archiveRule != nil {
            map["ArchiveRule"] = self.archiveRule?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ArchiveRule"] as? [String: Any?] {
            var model = GetArchiveRuleResponseBody.ArchiveRule()
            model.fromMap(value)
            self.archiveRule = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetArchiveRuleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetArchiveRuleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetArchiveRuleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetFindingRequest : Tea.TeaModel {
    public var analyzerName: String?

    public var findingId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.findingId != nil {
            map["FindingId"] = self.findingId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["FindingId"] as? String {
            self.findingId = value
        }
    }
}

public class GetFindingResponseBody : Tea.TeaModel {
    public class Finding : Tea.TeaModel {
        public class FindingDetail : Tea.TeaModel {
            public class ExternalAccessDetail : Tea.TeaModel {
                public class Sources : Tea.TeaModel {
                    public class Detail : Tea.TeaModel {
                        public class AccessPointDetail : Tea.TeaModel {
                            public var accessPointArn: String?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.accessPointArn != nil {
                                    map["AccessPointArn"] = self.accessPointArn!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["AccessPointArn"] as? String {
                                    self.accessPointArn = value
                                }
                            }
                        }
                        public var accessPointDetail: GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail.Sources.Detail.AccessPointDetail?

                        public var aclDetail: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                            try self.accessPointDetail?.validate()
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessPointDetail != nil {
                                map["AccessPointDetail"] = self.accessPointDetail?.toMap()
                            }
                            if self.aclDetail != nil {
                                map["AclDetail"] = self.aclDetail!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["AccessPointDetail"] as? [String: Any?] {
                                var model = GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail.Sources.Detail.AccessPointDetail()
                                model.fromMap(value)
                                self.accessPointDetail = model
                            }
                            if let value = dict["AclDetail"] as? String {
                                self.aclDetail = value
                            }
                        }
                    }
                    public var detail: GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail.Sources.Detail?

                    public var type: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.detail?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.detail != nil {
                            map["Detail"] = self.detail?.toMap()
                        }
                        if self.type != nil {
                            map["Type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Detail"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail.Sources.Detail()
                            model.fromMap(value)
                            self.detail = model
                        }
                        if let value = dict["Type"] as? String {
                            self.type = value
                        }
                    }
                }
                public var action: [String]?

                public var condition: [String: String]?

                public var isPublic: Bool?

                public var principal: [String: String]?

                public var sources: [GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail.Sources]?

                public override init() {
                    super.init()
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
                        map["Action"] = self.action!
                    }
                    if self.condition != nil {
                        map["Condition"] = self.condition!
                    }
                    if self.isPublic != nil {
                        map["IsPublic"] = self.isPublic!
                    }
                    if self.principal != nil {
                        map["Principal"] = self.principal!
                    }
                    if self.sources != nil {
                        var tmp : [Any] = []
                        for k in self.sources! {
                            tmp.append(k.toMap())
                        }
                        map["Sources"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Action"] as? [String] {
                        self.action = value
                    }
                    if let value = dict["Condition"] as? [String: String] {
                        self.condition = value
                    }
                    if let value = dict["IsPublic"] as? Bool {
                        self.isPublic = value
                    }
                    if let value = dict["Principal"] as? [String: String] {
                        self.principal = value
                    }
                    if let value = dict["Sources"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail.Sources] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail.Sources()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.sources = tmp
                    }
                }
            }
            public class InactiveRoleDetail : Tea.TeaModel {
                public class IdentityDetail : Tea.TeaModel {
                    public var createdTime: String?

                    public var id: String?

                    public var lastActiveTime: String?

                    public override init() {
                        super.init()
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
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.lastActiveTime != nil {
                            map["LastActiveTime"] = self.lastActiveTime!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CreatedTime"] as? String {
                            self.createdTime = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["LastActiveTime"] as? String {
                            self.lastActiveTime = value
                        }
                    }
                }
                public class ServiceDetails : Tea.TeaModel {
                    public class ActionDetails : Tea.TeaModel {
                        public var actionName: String?

                        public var isPrivilege: Bool?

                        public var lastAccessedTime: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.actionName != nil {
                                map["ActionName"] = self.actionName!
                            }
                            if self.isPrivilege != nil {
                                map["IsPrivilege"] = self.isPrivilege!
                            }
                            if self.lastAccessedTime != nil {
                                map["LastAccessedTime"] = self.lastAccessedTime!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ActionName"] as? String {
                                self.actionName = value
                            }
                            if let value = dict["IsPrivilege"] as? Bool {
                                self.isPrivilege = value
                            }
                            if let value = dict["LastAccessedTime"] as? String {
                                self.lastAccessedTime = value
                            }
                        }
                    }
                    public class ActionSummary : Tea.TeaModel {
                        public var accessed: Int32?

                        public var granted: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessed != nil {
                                map["Accessed"] = self.accessed!
                            }
                            if self.granted != nil {
                                map["Granted"] = self.granted!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Accessed"] as? Int32 {
                                self.accessed = value
                            }
                            if let value = dict["Granted"] as? Int32 {
                                self.granted = value
                            }
                        }
                    }
                    public var actionDetails: [GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceDetails.ActionDetails]?

                    public var actionSummary: GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceDetails.ActionSummary?

                    public var lastAccessedTime: String?

                    public var RAMCode: String?

                    public var serviceCodes: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.actionSummary?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.actionDetails != nil {
                            var tmp : [Any] = []
                            for k in self.actionDetails! {
                                tmp.append(k.toMap())
                            }
                            map["ActionDetails"] = tmp
                        }
                        if self.actionSummary != nil {
                            map["ActionSummary"] = self.actionSummary?.toMap()
                        }
                        if self.lastAccessedTime != nil {
                            map["LastAccessedTime"] = self.lastAccessedTime!
                        }
                        if self.RAMCode != nil {
                            map["RAMCode"] = self.RAMCode!
                        }
                        if self.serviceCodes != nil {
                            map["ServiceCodes"] = self.serviceCodes!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ActionDetails"] as? [Any?] {
                            var tmp : [GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceDetails.ActionDetails] = []
                            for v in value {
                                if v != nil {
                                    var model = GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceDetails.ActionDetails()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.actionDetails = tmp
                        }
                        if let value = dict["ActionSummary"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceDetails.ActionSummary()
                            model.fromMap(value)
                            self.actionSummary = model
                        }
                        if let value = dict["LastAccessedTime"] as? String {
                            self.lastAccessedTime = value
                        }
                        if let value = dict["RAMCode"] as? String {
                            self.RAMCode = value
                        }
                        if let value = dict["ServiceCodes"] as? [String] {
                            self.serviceCodes = value
                        }
                    }
                }
                public class ServiceSummary : Tea.TeaModel {
                    public var accessed: Int32?

                    public var granted: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessed != nil {
                            map["Accessed"] = self.accessed!
                        }
                        if self.granted != nil {
                            map["Granted"] = self.granted!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Accessed"] as? Int32 {
                            self.accessed = value
                        }
                        if let value = dict["Granted"] as? Int32 {
                            self.granted = value
                        }
                    }
                }
                public var identityDetail: GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.IdentityDetail?

                public var serviceDetails: [GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceDetails]?

                public var serviceSummary: GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceSummary?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.identityDetail?.validate()
                    try self.serviceSummary?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.identityDetail != nil {
                        map["IdentityDetail"] = self.identityDetail?.toMap()
                    }
                    if self.serviceDetails != nil {
                        var tmp : [Any] = []
                        for k in self.serviceDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ServiceDetails"] = tmp
                    }
                    if self.serviceSummary != nil {
                        map["ServiceSummary"] = self.serviceSummary?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["IdentityDetail"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.IdentityDetail()
                        model.fromMap(value)
                        self.identityDetail = model
                    }
                    if let value = dict["ServiceDetails"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.serviceDetails = tmp
                    }
                    if let value = dict["ServiceSummary"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail.ServiceSummary()
                        model.fromMap(value)
                        self.serviceSummary = model
                    }
                }
            }
            public class InactiveUserDetail : Tea.TeaModel {
                public class IdentityDetail : Tea.TeaModel {
                    public var createdTime: String?

                    public var id: String?

                    public var lastActiveTime: String?

                    public override init() {
                        super.init()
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
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.lastActiveTime != nil {
                            map["LastActiveTime"] = self.lastActiveTime!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CreatedTime"] as? String {
                            self.createdTime = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["LastActiveTime"] as? String {
                            self.lastActiveTime = value
                        }
                    }
                }
                public class ServiceDetails : Tea.TeaModel {
                    public class ActionDetails : Tea.TeaModel {
                        public var actionName: String?

                        public var isPrivilege: Bool?

                        public var lastAccessedTime: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.actionName != nil {
                                map["ActionName"] = self.actionName!
                            }
                            if self.isPrivilege != nil {
                                map["IsPrivilege"] = self.isPrivilege!
                            }
                            if self.lastAccessedTime != nil {
                                map["LastAccessedTime"] = self.lastAccessedTime!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ActionName"] as? String {
                                self.actionName = value
                            }
                            if let value = dict["IsPrivilege"] as? Bool {
                                self.isPrivilege = value
                            }
                            if let value = dict["LastAccessedTime"] as? String {
                                self.lastAccessedTime = value
                            }
                        }
                    }
                    public class ActionSummary : Tea.TeaModel {
                        public var accessed: Int32?

                        public var granted: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessed != nil {
                                map["Accessed"] = self.accessed!
                            }
                            if self.granted != nil {
                                map["Granted"] = self.granted!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Accessed"] as? Int32 {
                                self.accessed = value
                            }
                            if let value = dict["Granted"] as? Int32 {
                                self.granted = value
                            }
                        }
                    }
                    public var actionDetails: [GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceDetails.ActionDetails]?

                    public var actionSummary: GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceDetails.ActionSummary?

                    public var lastAccessedTime: String?

                    public var RAMCode: String?

                    public var serviceCodes: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.actionSummary?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.actionDetails != nil {
                            var tmp : [Any] = []
                            for k in self.actionDetails! {
                                tmp.append(k.toMap())
                            }
                            map["ActionDetails"] = tmp
                        }
                        if self.actionSummary != nil {
                            map["ActionSummary"] = self.actionSummary?.toMap()
                        }
                        if self.lastAccessedTime != nil {
                            map["LastAccessedTime"] = self.lastAccessedTime!
                        }
                        if self.RAMCode != nil {
                            map["RAMCode"] = self.RAMCode!
                        }
                        if self.serviceCodes != nil {
                            map["ServiceCodes"] = self.serviceCodes!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ActionDetails"] as? [Any?] {
                            var tmp : [GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceDetails.ActionDetails] = []
                            for v in value {
                                if v != nil {
                                    var model = GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceDetails.ActionDetails()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.actionDetails = tmp
                        }
                        if let value = dict["ActionSummary"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceDetails.ActionSummary()
                            model.fromMap(value)
                            self.actionSummary = model
                        }
                        if let value = dict["LastAccessedTime"] as? String {
                            self.lastAccessedTime = value
                        }
                        if let value = dict["RAMCode"] as? String {
                            self.RAMCode = value
                        }
                        if let value = dict["ServiceCodes"] as? [String] {
                            self.serviceCodes = value
                        }
                    }
                }
                public class ServiceSummary : Tea.TeaModel {
                    public var accessed: Int32?

                    public var granted: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessed != nil {
                            map["Accessed"] = self.accessed!
                        }
                        if self.granted != nil {
                            map["Granted"] = self.granted!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Accessed"] as? Int32 {
                            self.accessed = value
                        }
                        if let value = dict["Granted"] as? Int32 {
                            self.granted = value
                        }
                    }
                }
                public var identityDetail: GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.IdentityDetail?

                public var serviceDetails: [GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceDetails]?

                public var serviceSummary: GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceSummary?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.identityDetail?.validate()
                    try self.serviceSummary?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.identityDetail != nil {
                        map["IdentityDetail"] = self.identityDetail?.toMap()
                    }
                    if self.serviceDetails != nil {
                        var tmp : [Any] = []
                        for k in self.serviceDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ServiceDetails"] = tmp
                    }
                    if self.serviceSummary != nil {
                        map["ServiceSummary"] = self.serviceSummary?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["IdentityDetail"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.IdentityDetail()
                        model.fromMap(value)
                        self.identityDetail = model
                    }
                    if let value = dict["ServiceDetails"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.serviceDetails = tmp
                    }
                    if let value = dict["ServiceSummary"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail.ServiceSummary()
                        model.fromMap(value)
                        self.serviceSummary = model
                    }
                }
            }
            public class OverPrivilegedRoleDetail : Tea.TeaModel {
                public class IdentityDetail : Tea.TeaModel {
                    public var createdTime: String?

                    public var id: String?

                    public var lastActiveTime: String?

                    public override init() {
                        super.init()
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
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.lastActiveTime != nil {
                            map["LastActiveTime"] = self.lastActiveTime!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CreatedTime"] as? String {
                            self.createdTime = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["LastActiveTime"] as? String {
                            self.lastActiveTime = value
                        }
                    }
                }
                public class ServiceDetails : Tea.TeaModel {
                    public class ActionDetails : Tea.TeaModel {
                        public var actionName: String?

                        public var isPrivilege: Bool?

                        public var lastAccessedTime: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.actionName != nil {
                                map["ActionName"] = self.actionName!
                            }
                            if self.isPrivilege != nil {
                                map["IsPrivilege"] = self.isPrivilege!
                            }
                            if self.lastAccessedTime != nil {
                                map["LastAccessedTime"] = self.lastAccessedTime!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ActionName"] as? String {
                                self.actionName = value
                            }
                            if let value = dict["IsPrivilege"] as? Bool {
                                self.isPrivilege = value
                            }
                            if let value = dict["LastAccessedTime"] as? String {
                                self.lastAccessedTime = value
                            }
                        }
                    }
                    public class ActionSummary : Tea.TeaModel {
                        public var accessed: Int32?

                        public var granted: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessed != nil {
                                map["Accessed"] = self.accessed!
                            }
                            if self.granted != nil {
                                map["Granted"] = self.granted!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Accessed"] as? Int32 {
                                self.accessed = value
                            }
                            if let value = dict["Granted"] as? Int32 {
                                self.granted = value
                            }
                        }
                    }
                    public var actionDetails: [GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceDetails.ActionDetails]?

                    public var actionSummary: GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceDetails.ActionSummary?

                    public var lastAccessedTime: String?

                    public var RAMCode: String?

                    public var serviceCodes: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.actionSummary?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.actionDetails != nil {
                            var tmp : [Any] = []
                            for k in self.actionDetails! {
                                tmp.append(k.toMap())
                            }
                            map["ActionDetails"] = tmp
                        }
                        if self.actionSummary != nil {
                            map["ActionSummary"] = self.actionSummary?.toMap()
                        }
                        if self.lastAccessedTime != nil {
                            map["LastAccessedTime"] = self.lastAccessedTime!
                        }
                        if self.RAMCode != nil {
                            map["RAMCode"] = self.RAMCode!
                        }
                        if self.serviceCodes != nil {
                            map["ServiceCodes"] = self.serviceCodes!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ActionDetails"] as? [Any?] {
                            var tmp : [GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceDetails.ActionDetails] = []
                            for v in value {
                                if v != nil {
                                    var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceDetails.ActionDetails()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.actionDetails = tmp
                        }
                        if let value = dict["ActionSummary"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceDetails.ActionSummary()
                            model.fromMap(value)
                            self.actionSummary = model
                        }
                        if let value = dict["LastAccessedTime"] as? String {
                            self.lastAccessedTime = value
                        }
                        if let value = dict["RAMCode"] as? String {
                            self.RAMCode = value
                        }
                        if let value = dict["ServiceCodes"] as? [String] {
                            self.serviceCodes = value
                        }
                    }
                }
                public class ServiceSummary : Tea.TeaModel {
                    public var accessed: Int32?

                    public var granted: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessed != nil {
                            map["Accessed"] = self.accessed!
                        }
                        if self.granted != nil {
                            map["Granted"] = self.granted!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Accessed"] as? Int32 {
                            self.accessed = value
                        }
                        if let value = dict["Granted"] as? Int32 {
                            self.granted = value
                        }
                    }
                }
                public var identityDetail: GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.IdentityDetail?

                public var serviceDetails: [GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceDetails]?

                public var serviceSummary: GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceSummary?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.identityDetail?.validate()
                    try self.serviceSummary?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.identityDetail != nil {
                        map["IdentityDetail"] = self.identityDetail?.toMap()
                    }
                    if self.serviceDetails != nil {
                        var tmp : [Any] = []
                        for k in self.serviceDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ServiceDetails"] = tmp
                    }
                    if self.serviceSummary != nil {
                        map["ServiceSummary"] = self.serviceSummary?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["IdentityDetail"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.IdentityDetail()
                        model.fromMap(value)
                        self.identityDetail = model
                    }
                    if let value = dict["ServiceDetails"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.serviceDetails = tmp
                    }
                    if let value = dict["ServiceSummary"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail.ServiceSummary()
                        model.fromMap(value)
                        self.serviceSummary = model
                    }
                }
            }
            public class OverPrivilegedUserDetail : Tea.TeaModel {
                public class IdentityDetail : Tea.TeaModel {
                    public var createdTime: String?

                    public var id: String?

                    public var lastActiveTime: String?

                    public override init() {
                        super.init()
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
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.lastActiveTime != nil {
                            map["LastActiveTime"] = self.lastActiveTime!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CreatedTime"] as? String {
                            self.createdTime = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["LastActiveTime"] as? String {
                            self.lastActiveTime = value
                        }
                    }
                }
                public class ServiceDetails : Tea.TeaModel {
                    public class ActionDetails : Tea.TeaModel {
                        public var actionName: String?

                        public var isPrivilege: Bool?

                        public var lastAccessedTime: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.actionName != nil {
                                map["ActionName"] = self.actionName!
                            }
                            if self.isPrivilege != nil {
                                map["IsPrivilege"] = self.isPrivilege!
                            }
                            if self.lastAccessedTime != nil {
                                map["LastAccessedTime"] = self.lastAccessedTime!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ActionName"] as? String {
                                self.actionName = value
                            }
                            if let value = dict["IsPrivilege"] as? Bool {
                                self.isPrivilege = value
                            }
                            if let value = dict["LastAccessedTime"] as? String {
                                self.lastAccessedTime = value
                            }
                        }
                    }
                    public class ActionSummary : Tea.TeaModel {
                        public var accessed: Int32?

                        public var granted: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessed != nil {
                                map["Accessed"] = self.accessed!
                            }
                            if self.granted != nil {
                                map["Granted"] = self.granted!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Accessed"] as? Int32 {
                                self.accessed = value
                            }
                            if let value = dict["Granted"] as? Int32 {
                                self.granted = value
                            }
                        }
                    }
                    public var actionDetails: [GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceDetails.ActionDetails]?

                    public var actionSummary: GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceDetails.ActionSummary?

                    public var lastAccessedTime: String?

                    public var RAMCode: String?

                    public var serviceCodes: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.actionSummary?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.actionDetails != nil {
                            var tmp : [Any] = []
                            for k in self.actionDetails! {
                                tmp.append(k.toMap())
                            }
                            map["ActionDetails"] = tmp
                        }
                        if self.actionSummary != nil {
                            map["ActionSummary"] = self.actionSummary?.toMap()
                        }
                        if self.lastAccessedTime != nil {
                            map["LastAccessedTime"] = self.lastAccessedTime!
                        }
                        if self.RAMCode != nil {
                            map["RAMCode"] = self.RAMCode!
                        }
                        if self.serviceCodes != nil {
                            map["ServiceCodes"] = self.serviceCodes!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ActionDetails"] as? [Any?] {
                            var tmp : [GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceDetails.ActionDetails] = []
                            for v in value {
                                if v != nil {
                                    var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceDetails.ActionDetails()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.actionDetails = tmp
                        }
                        if let value = dict["ActionSummary"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceDetails.ActionSummary()
                            model.fromMap(value)
                            self.actionSummary = model
                        }
                        if let value = dict["LastAccessedTime"] as? String {
                            self.lastAccessedTime = value
                        }
                        if let value = dict["RAMCode"] as? String {
                            self.RAMCode = value
                        }
                        if let value = dict["ServiceCodes"] as? [String] {
                            self.serviceCodes = value
                        }
                    }
                }
                public class ServiceSummary : Tea.TeaModel {
                    public var accessed: Int32?

                    public var granted: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessed != nil {
                            map["Accessed"] = self.accessed!
                        }
                        if self.granted != nil {
                            map["Granted"] = self.granted!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Accessed"] as? Int32 {
                            self.accessed = value
                        }
                        if let value = dict["Granted"] as? Int32 {
                            self.granted = value
                        }
                    }
                }
                public var identityDetail: GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.IdentityDetail?

                public var serviceDetails: [GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceDetails]?

                public var serviceSummary: GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceSummary?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.identityDetail?.validate()
                    try self.serviceSummary?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.identityDetail != nil {
                        map["IdentityDetail"] = self.identityDetail?.toMap()
                    }
                    if self.serviceDetails != nil {
                        var tmp : [Any] = []
                        for k in self.serviceDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ServiceDetails"] = tmp
                    }
                    if self.serviceSummary != nil {
                        map["ServiceSummary"] = self.serviceSummary?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["IdentityDetail"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.IdentityDetail()
                        model.fromMap(value)
                        self.identityDetail = model
                    }
                    if let value = dict["ServiceDetails"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.serviceDetails = tmp
                    }
                    if let value = dict["ServiceSummary"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail.ServiceSummary()
                        model.fromMap(value)
                        self.serviceSummary = model
                    }
                }
            }
            public class PrivilegeEscalationRoleDetail : Tea.TeaModel {
                public class IdentityDetail : Tea.TeaModel {
                    public var createdTime: String?

                    public var id: String?

                    public var lastActiveTime: String?

                    public override init() {
                        super.init()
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
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.lastActiveTime != nil {
                            map["LastActiveTime"] = self.lastActiveTime!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CreatedTime"] as? String {
                            self.createdTime = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["LastActiveTime"] as? String {
                            self.lastActiveTime = value
                        }
                    }
                }
                public class ServiceDetails : Tea.TeaModel {
                    public class ActionDetails : Tea.TeaModel {
                        public var actionName: String?

                        public var isPrivilege: Bool?

                        public var lastAccessedTime: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.actionName != nil {
                                map["ActionName"] = self.actionName!
                            }
                            if self.isPrivilege != nil {
                                map["IsPrivilege"] = self.isPrivilege!
                            }
                            if self.lastAccessedTime != nil {
                                map["LastAccessedTime"] = self.lastAccessedTime!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ActionName"] as? String {
                                self.actionName = value
                            }
                            if let value = dict["IsPrivilege"] as? Bool {
                                self.isPrivilege = value
                            }
                            if let value = dict["LastAccessedTime"] as? String {
                                self.lastAccessedTime = value
                            }
                        }
                    }
                    public class ActionSummary : Tea.TeaModel {
                        public var accessed: Int32?

                        public var granted: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessed != nil {
                                map["Accessed"] = self.accessed!
                            }
                            if self.granted != nil {
                                map["Granted"] = self.granted!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Accessed"] as? Int32 {
                                self.accessed = value
                            }
                            if let value = dict["Granted"] as? Int32 {
                                self.granted = value
                            }
                        }
                    }
                    public var actionDetails: [GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceDetails.ActionDetails]?

                    public var actionSummary: GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceDetails.ActionSummary?

                    public var lastAccessedTime: String?

                    public var RAMCode: String?

                    public var serviceCodes: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.actionSummary?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.actionDetails != nil {
                            var tmp : [Any] = []
                            for k in self.actionDetails! {
                                tmp.append(k.toMap())
                            }
                            map["ActionDetails"] = tmp
                        }
                        if self.actionSummary != nil {
                            map["ActionSummary"] = self.actionSummary?.toMap()
                        }
                        if self.lastAccessedTime != nil {
                            map["LastAccessedTime"] = self.lastAccessedTime!
                        }
                        if self.RAMCode != nil {
                            map["RAMCode"] = self.RAMCode!
                        }
                        if self.serviceCodes != nil {
                            map["ServiceCodes"] = self.serviceCodes!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ActionDetails"] as? [Any?] {
                            var tmp : [GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceDetails.ActionDetails] = []
                            for v in value {
                                if v != nil {
                                    var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceDetails.ActionDetails()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.actionDetails = tmp
                        }
                        if let value = dict["ActionSummary"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceDetails.ActionSummary()
                            model.fromMap(value)
                            self.actionSummary = model
                        }
                        if let value = dict["LastAccessedTime"] as? String {
                            self.lastAccessedTime = value
                        }
                        if let value = dict["RAMCode"] as? String {
                            self.RAMCode = value
                        }
                        if let value = dict["ServiceCodes"] as? [String] {
                            self.serviceCodes = value
                        }
                    }
                }
                public class ServiceSummary : Tea.TeaModel {
                    public var accessed: Int32?

                    public var granted: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessed != nil {
                            map["Accessed"] = self.accessed!
                        }
                        if self.granted != nil {
                            map["Granted"] = self.granted!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Accessed"] as? Int32 {
                            self.accessed = value
                        }
                        if let value = dict["Granted"] as? Int32 {
                            self.granted = value
                        }
                    }
                }
                public var identityDetail: GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.IdentityDetail?

                public var serviceDetails: [GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceDetails]?

                public var serviceSummary: GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceSummary?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.identityDetail?.validate()
                    try self.serviceSummary?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.identityDetail != nil {
                        map["IdentityDetail"] = self.identityDetail?.toMap()
                    }
                    if self.serviceDetails != nil {
                        var tmp : [Any] = []
                        for k in self.serviceDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ServiceDetails"] = tmp
                    }
                    if self.serviceSummary != nil {
                        map["ServiceSummary"] = self.serviceSummary?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["IdentityDetail"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.IdentityDetail()
                        model.fromMap(value)
                        self.identityDetail = model
                    }
                    if let value = dict["ServiceDetails"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.serviceDetails = tmp
                    }
                    if let value = dict["ServiceSummary"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail.ServiceSummary()
                        model.fromMap(value)
                        self.serviceSummary = model
                    }
                }
            }
            public class PrivilegeEscalationUserDetail : Tea.TeaModel {
                public class IdentityDetail : Tea.TeaModel {
                    public var createdTime: String?

                    public var id: String?

                    public var lastActiveTime: String?

                    public override init() {
                        super.init()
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
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.lastActiveTime != nil {
                            map["LastActiveTime"] = self.lastActiveTime!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CreatedTime"] as? String {
                            self.createdTime = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["LastActiveTime"] as? String {
                            self.lastActiveTime = value
                        }
                    }
                }
                public class ServiceDetails : Tea.TeaModel {
                    public class ActionDetails : Tea.TeaModel {
                        public var actionName: String?

                        public var isPrivilege: Bool?

                        public var lastAccessedTime: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.actionName != nil {
                                map["ActionName"] = self.actionName!
                            }
                            if self.isPrivilege != nil {
                                map["IsPrivilege"] = self.isPrivilege!
                            }
                            if self.lastAccessedTime != nil {
                                map["LastAccessedTime"] = self.lastAccessedTime!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ActionName"] as? String {
                                self.actionName = value
                            }
                            if let value = dict["IsPrivilege"] as? Bool {
                                self.isPrivilege = value
                            }
                            if let value = dict["LastAccessedTime"] as? String {
                                self.lastAccessedTime = value
                            }
                        }
                    }
                    public class ActionSummary : Tea.TeaModel {
                        public var accessed: Int32?

                        public var granted: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessed != nil {
                                map["Accessed"] = self.accessed!
                            }
                            if self.granted != nil {
                                map["Granted"] = self.granted!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Accessed"] as? Int32 {
                                self.accessed = value
                            }
                            if let value = dict["Granted"] as? Int32 {
                                self.granted = value
                            }
                        }
                    }
                    public var actionDetails: [GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceDetails.ActionDetails]?

                    public var actionSummary: GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceDetails.ActionSummary?

                    public var lastAccessedTime: String?

                    public var RAMCode: String?

                    public var serviceCodes: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.actionSummary?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.actionDetails != nil {
                            var tmp : [Any] = []
                            for k in self.actionDetails! {
                                tmp.append(k.toMap())
                            }
                            map["ActionDetails"] = tmp
                        }
                        if self.actionSummary != nil {
                            map["ActionSummary"] = self.actionSummary?.toMap()
                        }
                        if self.lastAccessedTime != nil {
                            map["LastAccessedTime"] = self.lastAccessedTime!
                        }
                        if self.RAMCode != nil {
                            map["RAMCode"] = self.RAMCode!
                        }
                        if self.serviceCodes != nil {
                            map["ServiceCodes"] = self.serviceCodes!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ActionDetails"] as? [Any?] {
                            var tmp : [GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceDetails.ActionDetails] = []
                            for v in value {
                                if v != nil {
                                    var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceDetails.ActionDetails()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.actionDetails = tmp
                        }
                        if let value = dict["ActionSummary"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceDetails.ActionSummary()
                            model.fromMap(value)
                            self.actionSummary = model
                        }
                        if let value = dict["LastAccessedTime"] as? String {
                            self.lastAccessedTime = value
                        }
                        if let value = dict["RAMCode"] as? String {
                            self.RAMCode = value
                        }
                        if let value = dict["ServiceCodes"] as? [String] {
                            self.serviceCodes = value
                        }
                    }
                }
                public class ServiceSummary : Tea.TeaModel {
                    public var accessed: Int32?

                    public var granted: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessed != nil {
                            map["Accessed"] = self.accessed!
                        }
                        if self.granted != nil {
                            map["Granted"] = self.granted!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Accessed"] as? Int32 {
                            self.accessed = value
                        }
                        if let value = dict["Granted"] as? Int32 {
                            self.granted = value
                        }
                    }
                }
                public var identityDetail: GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.IdentityDetail?

                public var serviceDetails: [GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceDetails]?

                public var serviceSummary: GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceSummary?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.identityDetail?.validate()
                    try self.serviceSummary?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.identityDetail != nil {
                        map["IdentityDetail"] = self.identityDetail?.toMap()
                    }
                    if self.serviceDetails != nil {
                        var tmp : [Any] = []
                        for k in self.serviceDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ServiceDetails"] = tmp
                    }
                    if self.serviceSummary != nil {
                        map["ServiceSummary"] = self.serviceSummary?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["IdentityDetail"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.IdentityDetail()
                        model.fromMap(value)
                        self.identityDetail = model
                    }
                    if let value = dict["ServiceDetails"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.serviceDetails = tmp
                    }
                    if let value = dict["ServiceSummary"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail.ServiceSummary()
                        model.fromMap(value)
                        self.serviceSummary = model
                    }
                }
            }
            public class SuperRoleDetail : Tea.TeaModel {
                public class IdentityDetail : Tea.TeaModel {
                    public var createdTime: String?

                    public var id: String?

                    public var lastActiveTime: String?

                    public override init() {
                        super.init()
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
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.lastActiveTime != nil {
                            map["LastActiveTime"] = self.lastActiveTime!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CreatedTime"] as? String {
                            self.createdTime = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["LastActiveTime"] as? String {
                            self.lastActiveTime = value
                        }
                    }
                }
                public class ServiceDetails : Tea.TeaModel {
                    public class ActionDetails : Tea.TeaModel {
                        public var actionName: String?

                        public var isPrivilege: Bool?

                        public var lastAccessedTime: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.actionName != nil {
                                map["ActionName"] = self.actionName!
                            }
                            if self.isPrivilege != nil {
                                map["IsPrivilege"] = self.isPrivilege!
                            }
                            if self.lastAccessedTime != nil {
                                map["LastAccessedTime"] = self.lastAccessedTime!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ActionName"] as? String {
                                self.actionName = value
                            }
                            if let value = dict["IsPrivilege"] as? Bool {
                                self.isPrivilege = value
                            }
                            if let value = dict["LastAccessedTime"] as? String {
                                self.lastAccessedTime = value
                            }
                        }
                    }
                    public class ActionSummary : Tea.TeaModel {
                        public var accessed: Int32?

                        public var granted: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessed != nil {
                                map["Accessed"] = self.accessed!
                            }
                            if self.granted != nil {
                                map["Granted"] = self.granted!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Accessed"] as? Int32 {
                                self.accessed = value
                            }
                            if let value = dict["Granted"] as? Int32 {
                                self.granted = value
                            }
                        }
                    }
                    public var actionDetails: [GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceDetails.ActionDetails]?

                    public var actionSummary: GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceDetails.ActionSummary?

                    public var lastAccessedTime: String?

                    public var RAMCode: String?

                    public var serviceCodes: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.actionSummary?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.actionDetails != nil {
                            var tmp : [Any] = []
                            for k in self.actionDetails! {
                                tmp.append(k.toMap())
                            }
                            map["ActionDetails"] = tmp
                        }
                        if self.actionSummary != nil {
                            map["ActionSummary"] = self.actionSummary?.toMap()
                        }
                        if self.lastAccessedTime != nil {
                            map["LastAccessedTime"] = self.lastAccessedTime!
                        }
                        if self.RAMCode != nil {
                            map["RAMCode"] = self.RAMCode!
                        }
                        if self.serviceCodes != nil {
                            map["ServiceCodes"] = self.serviceCodes!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ActionDetails"] as? [Any?] {
                            var tmp : [GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceDetails.ActionDetails] = []
                            for v in value {
                                if v != nil {
                                    var model = GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceDetails.ActionDetails()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.actionDetails = tmp
                        }
                        if let value = dict["ActionSummary"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceDetails.ActionSummary()
                            model.fromMap(value)
                            self.actionSummary = model
                        }
                        if let value = dict["LastAccessedTime"] as? String {
                            self.lastAccessedTime = value
                        }
                        if let value = dict["RAMCode"] as? String {
                            self.RAMCode = value
                        }
                        if let value = dict["ServiceCodes"] as? [String] {
                            self.serviceCodes = value
                        }
                    }
                }
                public class ServiceSummary : Tea.TeaModel {
                    public var accessed: Int32?

                    public var granted: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessed != nil {
                            map["Accessed"] = self.accessed!
                        }
                        if self.granted != nil {
                            map["Granted"] = self.granted!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Accessed"] as? Int32 {
                            self.accessed = value
                        }
                        if let value = dict["Granted"] as? Int32 {
                            self.granted = value
                        }
                    }
                }
                public var identityDetail: GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.IdentityDetail?

                public var serviceDetails: [GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceDetails]?

                public var serviceSummary: GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceSummary?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.identityDetail?.validate()
                    try self.serviceSummary?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.identityDetail != nil {
                        map["IdentityDetail"] = self.identityDetail?.toMap()
                    }
                    if self.serviceDetails != nil {
                        var tmp : [Any] = []
                        for k in self.serviceDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ServiceDetails"] = tmp
                    }
                    if self.serviceSummary != nil {
                        map["ServiceSummary"] = self.serviceSummary?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["IdentityDetail"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.IdentityDetail()
                        model.fromMap(value)
                        self.identityDetail = model
                    }
                    if let value = dict["ServiceDetails"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.serviceDetails = tmp
                    }
                    if let value = dict["ServiceSummary"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail.ServiceSummary()
                        model.fromMap(value)
                        self.serviceSummary = model
                    }
                }
            }
            public class SuperUserDetail : Tea.TeaModel {
                public class IdentityDetail : Tea.TeaModel {
                    public var createdTime: String?

                    public var id: String?

                    public var lastActiveTime: String?

                    public override init() {
                        super.init()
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
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.lastActiveTime != nil {
                            map["LastActiveTime"] = self.lastActiveTime!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CreatedTime"] as? String {
                            self.createdTime = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["LastActiveTime"] as? String {
                            self.lastActiveTime = value
                        }
                    }
                }
                public class ServiceDetails : Tea.TeaModel {
                    public class ActionDetails : Tea.TeaModel {
                        public var actionName: String?

                        public var isPrivilege: Bool?

                        public var lastAccessedTime: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.actionName != nil {
                                map["ActionName"] = self.actionName!
                            }
                            if self.isPrivilege != nil {
                                map["IsPrivilege"] = self.isPrivilege!
                            }
                            if self.lastAccessedTime != nil {
                                map["LastAccessedTime"] = self.lastAccessedTime!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["ActionName"] as? String {
                                self.actionName = value
                            }
                            if let value = dict["IsPrivilege"] as? Bool {
                                self.isPrivilege = value
                            }
                            if let value = dict["LastAccessedTime"] as? String {
                                self.lastAccessedTime = value
                            }
                        }
                    }
                    public class ActionSummary : Tea.TeaModel {
                        public var accessed: Int32?

                        public var granted: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessed != nil {
                                map["Accessed"] = self.accessed!
                            }
                            if self.granted != nil {
                                map["Granted"] = self.granted!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Accessed"] as? Int32 {
                                self.accessed = value
                            }
                            if let value = dict["Granted"] as? Int32 {
                                self.granted = value
                            }
                        }
                    }
                    public var actionDetails: [GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceDetails.ActionDetails]?

                    public var actionSummary: GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceDetails.ActionSummary?

                    public var lastAccessedTime: String?

                    public var RAMCode: String?

                    public var serviceCodes: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.actionSummary?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.actionDetails != nil {
                            var tmp : [Any] = []
                            for k in self.actionDetails! {
                                tmp.append(k.toMap())
                            }
                            map["ActionDetails"] = tmp
                        }
                        if self.actionSummary != nil {
                            map["ActionSummary"] = self.actionSummary?.toMap()
                        }
                        if self.lastAccessedTime != nil {
                            map["LastAccessedTime"] = self.lastAccessedTime!
                        }
                        if self.RAMCode != nil {
                            map["RAMCode"] = self.RAMCode!
                        }
                        if self.serviceCodes != nil {
                            map["ServiceCodes"] = self.serviceCodes!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ActionDetails"] as? [Any?] {
                            var tmp : [GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceDetails.ActionDetails] = []
                            for v in value {
                                if v != nil {
                                    var model = GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceDetails.ActionDetails()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.actionDetails = tmp
                        }
                        if let value = dict["ActionSummary"] as? [String: Any?] {
                            var model = GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceDetails.ActionSummary()
                            model.fromMap(value)
                            self.actionSummary = model
                        }
                        if let value = dict["LastAccessedTime"] as? String {
                            self.lastAccessedTime = value
                        }
                        if let value = dict["RAMCode"] as? String {
                            self.RAMCode = value
                        }
                        if let value = dict["ServiceCodes"] as? [String] {
                            self.serviceCodes = value
                        }
                    }
                }
                public class ServiceSummary : Tea.TeaModel {
                    public var accessed: Int32?

                    public var granted: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessed != nil {
                            map["Accessed"] = self.accessed!
                        }
                        if self.granted != nil {
                            map["Granted"] = self.granted!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Accessed"] as? Int32 {
                            self.accessed = value
                        }
                        if let value = dict["Granted"] as? Int32 {
                            self.granted = value
                        }
                    }
                }
                public var identityDetail: GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.IdentityDetail?

                public var serviceDetails: [GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceDetails]?

                public var serviceSummary: GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceSummary?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.identityDetail?.validate()
                    try self.serviceSummary?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.identityDetail != nil {
                        map["IdentityDetail"] = self.identityDetail?.toMap()
                    }
                    if self.serviceDetails != nil {
                        var tmp : [Any] = []
                        for k in self.serviceDetails! {
                            tmp.append(k.toMap())
                        }
                        map["ServiceDetails"] = tmp
                    }
                    if self.serviceSummary != nil {
                        map["ServiceSummary"] = self.serviceSummary?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["IdentityDetail"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.IdentityDetail()
                        model.fromMap(value)
                        self.identityDetail = model
                    }
                    if let value = dict["ServiceDetails"] as? [Any?] {
                        var tmp : [GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceDetails] = []
                        for v in value {
                            if v != nil {
                                var model = GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceDetails()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.serviceDetails = tmp
                    }
                    if let value = dict["ServiceSummary"] as? [String: Any?] {
                        var model = GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail.ServiceSummary()
                        model.fromMap(value)
                        self.serviceSummary = model
                    }
                }
            }
            public var externalAccessDetail: GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail?

            public var inactiveRoleDetail: GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail?

            public var inactiveUserDetail: GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail?

            public var overPrivilegedRoleDetail: GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail?

            public var overPrivilegedUserDetail: GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail?

            public var privilegeEscalationRoleDetail: GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail?

            public var privilegeEscalationUserDetail: GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail?

            public var superRoleDetail: GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail?

            public var superUserDetail: GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.externalAccessDetail?.validate()
                try self.inactiveRoleDetail?.validate()
                try self.inactiveUserDetail?.validate()
                try self.overPrivilegedRoleDetail?.validate()
                try self.overPrivilegedUserDetail?.validate()
                try self.privilegeEscalationRoleDetail?.validate()
                try self.privilegeEscalationUserDetail?.validate()
                try self.superRoleDetail?.validate()
                try self.superUserDetail?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.externalAccessDetail != nil {
                    map["ExternalAccessDetail"] = self.externalAccessDetail?.toMap()
                }
                if self.inactiveRoleDetail != nil {
                    map["InactiveRoleDetail"] = self.inactiveRoleDetail?.toMap()
                }
                if self.inactiveUserDetail != nil {
                    map["InactiveUserDetail"] = self.inactiveUserDetail?.toMap()
                }
                if self.overPrivilegedRoleDetail != nil {
                    map["OverPrivilegedRoleDetail"] = self.overPrivilegedRoleDetail?.toMap()
                }
                if self.overPrivilegedUserDetail != nil {
                    map["OverPrivilegedUserDetail"] = self.overPrivilegedUserDetail?.toMap()
                }
                if self.privilegeEscalationRoleDetail != nil {
                    map["PrivilegeEscalationRoleDetail"] = self.privilegeEscalationRoleDetail?.toMap()
                }
                if self.privilegeEscalationUserDetail != nil {
                    map["PrivilegeEscalationUserDetail"] = self.privilegeEscalationUserDetail?.toMap()
                }
                if self.superRoleDetail != nil {
                    map["SuperRoleDetail"] = self.superRoleDetail?.toMap()
                }
                if self.superUserDetail != nil {
                    map["SuperUserDetail"] = self.superUserDetail?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ExternalAccessDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.ExternalAccessDetail()
                    model.fromMap(value)
                    self.externalAccessDetail = model
                }
                if let value = dict["InactiveRoleDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.InactiveRoleDetail()
                    model.fromMap(value)
                    self.inactiveRoleDetail = model
                }
                if let value = dict["InactiveUserDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.InactiveUserDetail()
                    model.fromMap(value)
                    self.inactiveUserDetail = model
                }
                if let value = dict["OverPrivilegedRoleDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedRoleDetail()
                    model.fromMap(value)
                    self.overPrivilegedRoleDetail = model
                }
                if let value = dict["OverPrivilegedUserDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.OverPrivilegedUserDetail()
                    model.fromMap(value)
                    self.overPrivilegedUserDetail = model
                }
                if let value = dict["PrivilegeEscalationRoleDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationRoleDetail()
                    model.fromMap(value)
                    self.privilegeEscalationRoleDetail = model
                }
                if let value = dict["PrivilegeEscalationUserDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.PrivilegeEscalationUserDetail()
                    model.fromMap(value)
                    self.privilegeEscalationUserDetail = model
                }
                if let value = dict["SuperRoleDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.SuperRoleDetail()
                    model.fromMap(value)
                    self.superRoleDetail = model
                }
                if let value = dict["SuperUserDetail"] as? [String: Any?] {
                    var model = GetFindingResponseBody.Finding.FindingDetail.SuperUserDetail()
                    model.fromMap(value)
                    self.superUserDetail = model
                }
            }
        }
        public var analyzedTime: String?

        public var createdTime: String?

        public var error: String?

        public var findingDetail: GetFindingResponseBody.Finding.FindingDetail?

        public var findingType: String?

        public var id: String?

        public var resourceArn: String?

        public var resourceOwnerAccount: String?

        public var resourceType: String?

        public var status: String?

        public var updatedTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.findingDetail?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.analyzedTime != nil {
                map["AnalyzedTime"] = self.analyzedTime!
            }
            if self.createdTime != nil {
                map["CreatedTime"] = self.createdTime!
            }
            if self.error != nil {
                map["Error"] = self.error!
            }
            if self.findingDetail != nil {
                map["FindingDetail"] = self.findingDetail?.toMap()
            }
            if self.findingType != nil {
                map["FindingType"] = self.findingType!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.resourceArn != nil {
                map["ResourceArn"] = self.resourceArn!
            }
            if self.resourceOwnerAccount != nil {
                map["ResourceOwnerAccount"] = self.resourceOwnerAccount!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.updatedTime != nil {
                map["UpdatedTime"] = self.updatedTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AnalyzedTime"] as? String {
                self.analyzedTime = value
            }
            if let value = dict["CreatedTime"] as? String {
                self.createdTime = value
            }
            if let value = dict["Error"] as? String {
                self.error = value
            }
            if let value = dict["FindingDetail"] as? [String: Any?] {
                var model = GetFindingResponseBody.Finding.FindingDetail()
                model.fromMap(value)
                self.findingDetail = model
            }
            if let value = dict["FindingType"] as? String {
                self.findingType = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ResourceArn"] as? String {
                self.resourceArn = value
            }
            if let value = dict["ResourceOwnerAccount"] as? String {
                self.resourceOwnerAccount = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UpdatedTime"] as? String {
                self.updatedTime = value
            }
        }
    }
    public var finding: GetFindingResponseBody.Finding?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.finding?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.finding != nil {
            map["Finding"] = self.finding?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Finding"] as? [String: Any?] {
            var model = GetFindingResponseBody.Finding()
            model.fromMap(value)
            self.finding = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetFindingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetFindingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetFindingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetFindingRecommendationRequest : Tea.TeaModel {
    public var analyzerName: String?

    public var findingId: String?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.findingId != nil {
            map["FindingId"] = self.findingId!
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
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["FindingId"] as? String {
            self.findingId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class GetFindingRecommendationResponseBody : Tea.TeaModel {
    public class Error : Tea.TeaModel {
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
                map["Code"] = self.code!
            }
            if self.message != nil {
                map["Message"] = self.message!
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
        }
    }
    public class RecommendedSteps : Tea.TeaModel {
        public class OverPrivilegedRecommendedStep : Tea.TeaModel {
            public var policyArn: String?

            public var policyAttachedScopes: [String]?

            public var policyUpdateTime: String?

            public var recommendedAction: String?

            public var recommendedPolicyArn: String?

            public var recommendedPolicyAttachedScopes: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.policyArn != nil {
                    map["PolicyArn"] = self.policyArn!
                }
                if self.policyAttachedScopes != nil {
                    map["PolicyAttachedScopes"] = self.policyAttachedScopes!
                }
                if self.policyUpdateTime != nil {
                    map["PolicyUpdateTime"] = self.policyUpdateTime!
                }
                if self.recommendedAction != nil {
                    map["RecommendedAction"] = self.recommendedAction!
                }
                if self.recommendedPolicyArn != nil {
                    map["RecommendedPolicyArn"] = self.recommendedPolicyArn!
                }
                if self.recommendedPolicyAttachedScopes != nil {
                    map["RecommendedPolicyAttachedScopes"] = self.recommendedPolicyAttachedScopes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["PolicyArn"] as? String {
                    self.policyArn = value
                }
                if let value = dict["PolicyAttachedScopes"] as? [String] {
                    self.policyAttachedScopes = value
                }
                if let value = dict["PolicyUpdateTime"] as? String {
                    self.policyUpdateTime = value
                }
                if let value = dict["RecommendedAction"] as? String {
                    self.recommendedAction = value
                }
                if let value = dict["RecommendedPolicyArn"] as? String {
                    self.recommendedPolicyArn = value
                }
                if let value = dict["RecommendedPolicyAttachedScopes"] as? [String] {
                    self.recommendedPolicyAttachedScopes = value
                }
            }
        }
        public var overPrivilegedRecommendedStep: GetFindingRecommendationResponseBody.RecommendedSteps.OverPrivilegedRecommendedStep?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.overPrivilegedRecommendedStep?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.overPrivilegedRecommendedStep != nil {
                map["OverPrivilegedRecommendedStep"] = self.overPrivilegedRecommendedStep?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["OverPrivilegedRecommendedStep"] as? [String: Any?] {
                var model = GetFindingRecommendationResponseBody.RecommendedSteps.OverPrivilegedRecommendedStep()
                model.fromMap(value)
                self.overPrivilegedRecommendedStep = model
            }
        }
    }
    public var completedTime: String?

    public var error: GetFindingRecommendationResponseBody.Error?

    public var nextToken: String?

    public var recommendationType: String?

    public var recommendedSteps: [GetFindingRecommendationResponseBody.RecommendedSteps]?

    public var requestId: String?

    public var resourceArn: String?

    public var startedTime: String?

    public var status: String?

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
        if self.completedTime != nil {
            map["CompletedTime"] = self.completedTime!
        }
        if self.error != nil {
            map["Error"] = self.error?.toMap()
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.recommendationType != nil {
            map["RecommendationType"] = self.recommendationType!
        }
        if self.recommendedSteps != nil {
            var tmp : [Any] = []
            for k in self.recommendedSteps! {
                tmp.append(k.toMap())
            }
            map["RecommendedSteps"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.resourceArn != nil {
            map["ResourceArn"] = self.resourceArn!
        }
        if self.startedTime != nil {
            map["StartedTime"] = self.startedTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CompletedTime"] as? String {
            self.completedTime = value
        }
        if let value = dict["Error"] as? [String: Any?] {
            var model = GetFindingRecommendationResponseBody.Error()
            model.fromMap(value)
            self.error = model
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RecommendationType"] as? String {
            self.recommendationType = value
        }
        if let value = dict["RecommendedSteps"] as? [Any?] {
            var tmp : [GetFindingRecommendationResponseBody.RecommendedSteps] = []
            for v in value {
                if v != nil {
                    var model = GetFindingRecommendationResponseBody.RecommendedSteps()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.recommendedSteps = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ResourceArn"] as? String {
            self.resourceArn = value
        }
        if let value = dict["StartedTime"] as? String {
            self.startedTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class GetFindingRecommendationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetFindingRecommendationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetFindingRecommendationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetFindingsStatisticsRequest : Tea.TeaModel {
    public var analyzerName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
    }
}

public class GetFindingsStatisticsResponseBody : Tea.TeaModel {
    public class FindingsStatistics : Tea.TeaModel {
        public class ExternalAccessFindingsStatistics : Tea.TeaModel {
            public var resourceTypeStatistics: [String: FindingsStatisticsExternalAccessFindingsStatisticsResourceTypeStatisticsValue]?

            public var totalActiveFindings: Int64?

            public var totalArchivedFindings: Int64?

            public var totalResolvedFindings: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.resourceTypeStatistics != nil {
                    var tmp : [String: Any] = [:]
                    for (k, v) in self.resourceTypeStatistics! {
                        tmp[k] = v.toMap()
                    }
                    map["ResourceTypeStatistics"] = tmp
                }
                if self.totalActiveFindings != nil {
                    map["TotalActiveFindings"] = self.totalActiveFindings!
                }
                if self.totalArchivedFindings != nil {
                    map["TotalArchivedFindings"] = self.totalArchivedFindings!
                }
                if self.totalResolvedFindings != nil {
                    map["TotalResolvedFindings"] = self.totalResolvedFindings!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ResourceTypeStatistics"] as? [String: Any?] {
                    var tmp : [String: FindingsStatisticsExternalAccessFindingsStatisticsResourceTypeStatisticsValue] = [:]
                    for (k, v) in value {
                        if v != nil {
                            var model = FindingsStatisticsExternalAccessFindingsStatisticsResourceTypeStatisticsValue()
                            model.fromMap(v as? [String: Any?])
                            tmp[k] = model
                        }
                    }
                    self.resourceTypeStatistics = tmp
                }
                if let value = dict["TotalActiveFindings"] as? Int64 {
                    self.totalActiveFindings = value
                }
                if let value = dict["TotalArchivedFindings"] as? Int64 {
                    self.totalArchivedFindings = value
                }
                if let value = dict["TotalResolvedFindings"] as? Int64 {
                    self.totalResolvedFindings = value
                }
            }
        }
        public class OverPrivilegedFindingsStatistics : Tea.TeaModel {
            public class OverPrivilegedTypeStatistics : Tea.TeaModel {
                public var activeFindingsCount: Int64?

                public var overPrivilegedType: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.activeFindingsCount != nil {
                        map["ActiveFindingsCount"] = self.activeFindingsCount!
                    }
                    if self.overPrivilegedType != nil {
                        map["OverPrivilegedType"] = self.overPrivilegedType!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ActiveFindingsCount"] as? Int64 {
                        self.activeFindingsCount = value
                    }
                    if let value = dict["OverPrivilegedType"] as? String {
                        self.overPrivilegedType = value
                    }
                }
            }
            public class TopAccounts : Tea.TeaModel {
                public var accountId: String?

                public var activeFindingsCount: Int64?

                public var details: [String: Int64]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.accountId != nil {
                        map["AccountId"] = self.accountId!
                    }
                    if self.activeFindingsCount != nil {
                        map["ActiveFindingsCount"] = self.activeFindingsCount!
                    }
                    if self.details != nil {
                        map["Details"] = self.details!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AccountId"] as? String {
                        self.accountId = value
                    }
                    if let value = dict["ActiveFindingsCount"] as? Int64 {
                        self.activeFindingsCount = value
                    }
                    if let value = dict["Details"] as? [String: Int64] {
                        self.details = value
                    }
                }
            }
            public var overPrivilegedTypeStatistics: [GetFindingsStatisticsResponseBody.FindingsStatistics.OverPrivilegedFindingsStatistics.OverPrivilegedTypeStatistics]?

            public var topAccounts: [GetFindingsStatisticsResponseBody.FindingsStatistics.OverPrivilegedFindingsStatistics.TopAccounts]?

            public var totalActiveFindings: Int64?

            public var totalArchivedFindings: Int64?

            public var totalResolvedFindings: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.overPrivilegedTypeStatistics != nil {
                    var tmp : [Any] = []
                    for k in self.overPrivilegedTypeStatistics! {
                        tmp.append(k.toMap())
                    }
                    map["OverPrivilegedTypeStatistics"] = tmp
                }
                if self.topAccounts != nil {
                    var tmp : [Any] = []
                    for k in self.topAccounts! {
                        tmp.append(k.toMap())
                    }
                    map["TopAccounts"] = tmp
                }
                if self.totalActiveFindings != nil {
                    map["TotalActiveFindings"] = self.totalActiveFindings!
                }
                if self.totalArchivedFindings != nil {
                    map["TotalArchivedFindings"] = self.totalArchivedFindings!
                }
                if self.totalResolvedFindings != nil {
                    map["TotalResolvedFindings"] = self.totalResolvedFindings!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["OverPrivilegedTypeStatistics"] as? [Any?] {
                    var tmp : [GetFindingsStatisticsResponseBody.FindingsStatistics.OverPrivilegedFindingsStatistics.OverPrivilegedTypeStatistics] = []
                    for v in value {
                        if v != nil {
                            var model = GetFindingsStatisticsResponseBody.FindingsStatistics.OverPrivilegedFindingsStatistics.OverPrivilegedTypeStatistics()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.overPrivilegedTypeStatistics = tmp
                }
                if let value = dict["TopAccounts"] as? [Any?] {
                    var tmp : [GetFindingsStatisticsResponseBody.FindingsStatistics.OverPrivilegedFindingsStatistics.TopAccounts] = []
                    for v in value {
                        if v != nil {
                            var model = GetFindingsStatisticsResponseBody.FindingsStatistics.OverPrivilegedFindingsStatistics.TopAccounts()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.topAccounts = tmp
                }
                if let value = dict["TotalActiveFindings"] as? Int64 {
                    self.totalActiveFindings = value
                }
                if let value = dict["TotalArchivedFindings"] as? Int64 {
                    self.totalArchivedFindings = value
                }
                if let value = dict["TotalResolvedFindings"] as? Int64 {
                    self.totalResolvedFindings = value
                }
            }
        }
        public var externalAccessFindingsStatistics: GetFindingsStatisticsResponseBody.FindingsStatistics.ExternalAccessFindingsStatistics?

        public var overPrivilegedFindingsStatistics: GetFindingsStatisticsResponseBody.FindingsStatistics.OverPrivilegedFindingsStatistics?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.externalAccessFindingsStatistics?.validate()
            try self.overPrivilegedFindingsStatistics?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.externalAccessFindingsStatistics != nil {
                map["ExternalAccessFindingsStatistics"] = self.externalAccessFindingsStatistics?.toMap()
            }
            if self.overPrivilegedFindingsStatistics != nil {
                map["OverPrivilegedFindingsStatistics"] = self.overPrivilegedFindingsStatistics?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ExternalAccessFindingsStatistics"] as? [String: Any?] {
                var model = GetFindingsStatisticsResponseBody.FindingsStatistics.ExternalAccessFindingsStatistics()
                model.fromMap(value)
                self.externalAccessFindingsStatistics = model
            }
            if let value = dict["OverPrivilegedFindingsStatistics"] as? [String: Any?] {
                var model = GetFindingsStatisticsResponseBody.FindingsStatistics.OverPrivilegedFindingsStatistics()
                model.fromMap(value)
                self.overPrivilegedFindingsStatistics = model
            }
        }
    }
    public var findingsStatistics: GetFindingsStatisticsResponseBody.FindingsStatistics?

    public var lastUpdatedTime: String?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.findingsStatistics?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.findingsStatistics != nil {
            map["FindingsStatistics"] = self.findingsStatistics?.toMap()
        }
        if self.lastUpdatedTime != nil {
            map["LastUpdatedTime"] = self.lastUpdatedTime!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FindingsStatistics"] as? [String: Any?] {
            var model = GetFindingsStatisticsResponseBody.FindingsStatistics()
            model.fromMap(value)
            self.findingsStatistics = model
        }
        if let value = dict["LastUpdatedTime"] as? String {
            self.lastUpdatedTime = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetFindingsStatisticsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetFindingsStatisticsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetFindingsStatisticsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAnalyzedResourcesRequest : Tea.TeaModel {
    public var analyzerName: String?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
    }
}

public class ListAnalyzedResourcesResponseBody : Tea.TeaModel {
    public class AnalyzedResources : Tea.TeaModel {
        public var resourceArn: String?

        public var resourceOwnerAccount: String?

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
            if self.resourceArn != nil {
                map["ResourceArn"] = self.resourceArn!
            }
            if self.resourceOwnerAccount != nil {
                map["ResourceOwnerAccount"] = self.resourceOwnerAccount!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ResourceArn"] as? String {
                self.resourceArn = value
            }
            if let value = dict["ResourceOwnerAccount"] as? String {
                self.resourceOwnerAccount = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
        }
    }
    public var analyzedResources: [ListAnalyzedResourcesResponseBody.AnalyzedResources]?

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
        if self.analyzedResources != nil {
            var tmp : [Any] = []
            for k in self.analyzedResources! {
                tmp.append(k.toMap())
            }
            map["AnalyzedResources"] = tmp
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
        if let value = dict["AnalyzedResources"] as? [Any?] {
            var tmp : [ListAnalyzedResourcesResponseBody.AnalyzedResources] = []
            for v in value {
                if v != nil {
                    var model = ListAnalyzedResourcesResponseBody.AnalyzedResources()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.analyzedResources = tmp
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListAnalyzedResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAnalyzedResourcesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListAnalyzedResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAnalyzersRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var scope: String?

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
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.scope != nil {
            map["Scope"] = self.scope!
        }
        if self.type != nil {
            map["Type"] = self.type!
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
        if let value = dict["Scope"] as? String {
            self.scope = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class ListAnalyzersResponseBody : Tea.TeaModel {
    public class Analyzers : Tea.TeaModel {
        public class AnalyzerError : Tea.TeaModel {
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
                    map["Code"] = self.code!
                }
                if self.message != nil {
                    map["Message"] = self.message!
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
            }
        }
        public class LastAnalyzedResource : Tea.TeaModel {
            public var analyzedTime: String?

            public var resourceArn: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.analyzedTime != nil {
                    map["AnalyzedTime"] = self.analyzedTime!
                }
                if self.resourceArn != nil {
                    map["ResourceArn"] = self.resourceArn!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AnalyzedTime"] as? String {
                    self.analyzedTime = value
                }
                if let value = dict["ResourceArn"] as? String {
                    self.resourceArn = value
                }
            }
        }
        public var analyzerError: ListAnalyzersResponseBody.Analyzers.AnalyzerError?

        public var arn: String?

        public var createdTime: String?

        public var lastAnalyzedResource: ListAnalyzersResponseBody.Analyzers.LastAnalyzedResource?

        public var name: String?

        public var scope: String?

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
            try self.analyzerError?.validate()
            try self.lastAnalyzedResource?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.analyzerError != nil {
                map["AnalyzerError"] = self.analyzerError?.toMap()
            }
            if self.arn != nil {
                map["Arn"] = self.arn!
            }
            if self.createdTime != nil {
                map["CreatedTime"] = self.createdTime!
            }
            if self.lastAnalyzedResource != nil {
                map["LastAnalyzedResource"] = self.lastAnalyzedResource?.toMap()
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.scope != nil {
                map["Scope"] = self.scope!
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
            if let value = dict["AnalyzerError"] as? [String: Any?] {
                var model = ListAnalyzersResponseBody.Analyzers.AnalyzerError()
                model.fromMap(value)
                self.analyzerError = model
            }
            if let value = dict["Arn"] as? String {
                self.arn = value
            }
            if let value = dict["CreatedTime"] as? String {
                self.createdTime = value
            }
            if let value = dict["LastAnalyzedResource"] as? [String: Any?] {
                var model = ListAnalyzersResponseBody.Analyzers.LastAnalyzedResource()
                model.fromMap(value)
                self.lastAnalyzedResource = model
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Scope"] as? String {
                self.scope = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var analyzers: [ListAnalyzersResponseBody.Analyzers]?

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
        if self.analyzers != nil {
            var tmp : [Any] = []
            for k in self.analyzers! {
                tmp.append(k.toMap())
            }
            map["Analyzers"] = tmp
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
        if let value = dict["Analyzers"] as? [Any?] {
            var tmp : [ListAnalyzersResponseBody.Analyzers] = []
            for v in value {
                if v != nil {
                    var model = ListAnalyzersResponseBody.Analyzers()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.analyzers = tmp
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListAnalyzersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAnalyzersResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListAnalyzersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListArchiveRulesRequest : Tea.TeaModel {
    public var analyzerName: String?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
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
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListArchiveRulesResponseBody : Tea.TeaModel {
    public class ArchiveRules : Tea.TeaModel {
        public class Filter : Tea.TeaModel {
            public var key: String?

            public var matchType: String?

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
                if self.key != nil {
                    map["Key"] = self.key!
                }
                if self.matchType != nil {
                    map["MatchType"] = self.matchType!
                }
                if self.values != nil {
                    map["Values"] = self.values!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Key"] as? String {
                    self.key = value
                }
                if let value = dict["MatchType"] as? String {
                    self.matchType = value
                }
                if let value = dict["Values"] as? [String] {
                    self.values = value
                }
            }
        }
        public var createdTime: String?

        public var filter: [ListArchiveRulesResponseBody.ArchiveRules.Filter]?

        public var ruleName: String?

        public var updatedTime: String?

        public override init() {
            super.init()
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
            if self.filter != nil {
                var tmp : [Any] = []
                for k in self.filter! {
                    tmp.append(k.toMap())
                }
                map["Filter"] = tmp
            }
            if self.ruleName != nil {
                map["RuleName"] = self.ruleName!
            }
            if self.updatedTime != nil {
                map["UpdatedTime"] = self.updatedTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CreatedTime"] as? String {
                self.createdTime = value
            }
            if let value = dict["Filter"] as? [Any?] {
                var tmp : [ListArchiveRulesResponseBody.ArchiveRules.Filter] = []
                for v in value {
                    if v != nil {
                        var model = ListArchiveRulesResponseBody.ArchiveRules.Filter()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.filter = tmp
            }
            if let value = dict["RuleName"] as? String {
                self.ruleName = value
            }
            if let value = dict["UpdatedTime"] as? String {
                self.updatedTime = value
            }
        }
    }
    public var archiveRules: [ListArchiveRulesResponseBody.ArchiveRules]?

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
        if self.archiveRules != nil {
            var tmp : [Any] = []
            for k in self.archiveRules! {
                tmp.append(k.toMap())
            }
            map["ArchiveRules"] = tmp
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
        if let value = dict["ArchiveRules"] as? [Any?] {
            var tmp : [ListArchiveRulesResponseBody.ArchiveRules] = []
            for v in value {
                if v != nil {
                    var model = ListArchiveRulesResponseBody.ArchiveRules()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.archiveRules = tmp
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListArchiveRulesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListArchiveRulesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListArchiveRulesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListFindingsRequest : Tea.TeaModel {
    public class Filter : Tea.TeaModel {
        public var key: String?

        public var matchType: String?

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
            if self.key != nil {
                map["Key"] = self.key!
            }
            if self.matchType != nil {
                map["MatchType"] = self.matchType!
            }
            if self.values != nil {
                map["Values"] = self.values!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Key"] as? String {
                self.key = value
            }
            if let value = dict["MatchType"] as? String {
                self.matchType = value
            }
            if let value = dict["Values"] as? [String] {
                self.values = value
            }
        }
    }
    public var analyzerName: String?

    public var filter: [ListFindingsRequest.Filter]?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.filter != nil {
            var tmp : [Any] = []
            for k in self.filter! {
                tmp.append(k.toMap())
            }
            map["Filter"] = tmp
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
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["Filter"] as? [Any?] {
            var tmp : [ListFindingsRequest.Filter] = []
            for v in value {
                if v != nil {
                    var model = ListFindingsRequest.Filter()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.filter = tmp
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
    }
}

public class ListFindingsResponseBody : Tea.TeaModel {
    public class Findings : Tea.TeaModel {
        public var analyzedTime: String?

        public var createdTime: String?

        public var error: String?

        public var findingType: String?

        public var id: String?

        public var resourceArn: String?

        public var resourceOwnerAccount: String?

        public var resourceType: String?

        public var status: String?

        public var updatedTime: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.analyzedTime != nil {
                map["AnalyzedTime"] = self.analyzedTime!
            }
            if self.createdTime != nil {
                map["CreatedTime"] = self.createdTime!
            }
            if self.error != nil {
                map["Error"] = self.error!
            }
            if self.findingType != nil {
                map["FindingType"] = self.findingType!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.resourceArn != nil {
                map["ResourceArn"] = self.resourceArn!
            }
            if self.resourceOwnerAccount != nil {
                map["ResourceOwnerAccount"] = self.resourceOwnerAccount!
            }
            if self.resourceType != nil {
                map["ResourceType"] = self.resourceType!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.updatedTime != nil {
                map["UpdatedTime"] = self.updatedTime!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AnalyzedTime"] as? String {
                self.analyzedTime = value
            }
            if let value = dict["CreatedTime"] as? String {
                self.createdTime = value
            }
            if let value = dict["Error"] as? String {
                self.error = value
            }
            if let value = dict["FindingType"] as? String {
                self.findingType = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ResourceArn"] as? String {
                self.resourceArn = value
            }
            if let value = dict["ResourceOwnerAccount"] as? String {
                self.resourceOwnerAccount = value
            }
            if let value = dict["ResourceType"] as? String {
                self.resourceType = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UpdatedTime"] as? String {
                self.updatedTime = value
            }
        }
    }
    public var findings: [ListFindingsResponseBody.Findings]?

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
        if self.findings != nil {
            var tmp : [Any] = []
            for k in self.findings! {
                tmp.append(k.toMap())
            }
            map["Findings"] = tmp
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
        if let value = dict["Findings"] as? [Any?] {
            var tmp : [ListFindingsResponseBody.Findings] = []
            for v in value {
                if v != nil {
                    var model = ListFindingsResponseBody.Findings()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.findings = tmp
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListFindingsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListFindingsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListFindingsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartResourceScanRequest : Tea.TeaModel {
    public var analyzerName: String?

    public var resourceArn: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.resourceArn != nil {
            map["ResourceArn"] = self.resourceArn!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["ResourceArn"] as? String {
            self.resourceArn = value
        }
    }
}

public class StartResourceScanResponseBody : Tea.TeaModel {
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

public class StartResourceScanResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartResourceScanResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartResourceScanResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateArchiveRuleRequest : Tea.TeaModel {
    public class Filter : Tea.TeaModel {
        public var key: String?

        public var matchType: String?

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
            if self.key != nil {
                map["Key"] = self.key!
            }
            if self.matchType != nil {
                map["MatchType"] = self.matchType!
            }
            if self.values != nil {
                map["Values"] = self.values!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Key"] as? String {
                self.key = value
            }
            if let value = dict["MatchType"] as? String {
                self.matchType = value
            }
            if let value = dict["Values"] as? [String] {
                self.values = value
            }
        }
    }
    public var analyzerName: String?

    public var filter: [UpdateArchiveRuleRequest.Filter]?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.filter != nil {
            var tmp : [Any] = []
            for k in self.filter! {
                tmp.append(k.toMap())
            }
            map["Filter"] = tmp
        }
        if self.ruleName != nil {
            map["RuleName"] = self.ruleName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["Filter"] as? [Any?] {
            var tmp : [UpdateArchiveRuleRequest.Filter] = []
            for v in value {
                if v != nil {
                    var model = UpdateArchiveRuleRequest.Filter()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.filter = tmp
        }
        if let value = dict["RuleName"] as? String {
            self.ruleName = value
        }
    }
}

public class UpdateArchiveRuleResponseBody : Tea.TeaModel {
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

public class UpdateArchiveRuleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateArchiveRuleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateArchiveRuleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateFindingsRequest : Tea.TeaModel {
    public var analyzerName: String?

    public var findingIds: [String]?

    public var resourceArn: String?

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
        if self.analyzerName != nil {
            map["AnalyzerName"] = self.analyzerName!
        }
        if self.findingIds != nil {
            map["FindingIds"] = self.findingIds!
        }
        if self.resourceArn != nil {
            map["ResourceArn"] = self.resourceArn!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnalyzerName"] as? String {
            self.analyzerName = value
        }
        if let value = dict["FindingIds"] as? [String] {
            self.findingIds = value
        }
        if let value = dict["ResourceArn"] as? String {
            self.resourceArn = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class UpdateFindingsResponseBody : Tea.TeaModel {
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

public class UpdateFindingsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateFindingsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateFindingsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ValidatePolicyRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var policyDocument: String?

    public var policyType: String?

    public var validatePolicyResourceType: String?

    public override init() {
        super.init()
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
        if self.policyDocument != nil {
            map["PolicyDocument"] = self.policyDocument!
        }
        if self.policyType != nil {
            map["PolicyType"] = self.policyType!
        }
        if self.validatePolicyResourceType != nil {
            map["ValidatePolicyResourceType"] = self.validatePolicyResourceType!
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
        if let value = dict["PolicyDocument"] as? String {
            self.policyDocument = value
        }
        if let value = dict["PolicyType"] as? String {
            self.policyType = value
        }
        if let value = dict["ValidatePolicyResourceType"] as? String {
            self.validatePolicyResourceType = value
        }
    }
}

public class ValidatePolicyResponseBody : Tea.TeaModel {
    public class Findings : Tea.TeaModel {
        public var findingType: String?

        public var issueCode: String?

        public var paths: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.findingType != nil {
                map["FindingType"] = self.findingType!
            }
            if self.issueCode != nil {
                map["IssueCode"] = self.issueCode!
            }
            if self.paths != nil {
                map["Paths"] = self.paths!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["FindingType"] as? String {
                self.findingType = value
            }
            if let value = dict["IssueCode"] as? String {
                self.issueCode = value
            }
            if let value = dict["Paths"] as? [String] {
                self.paths = value
            }
        }
    }
    public var findings: [ValidatePolicyResponseBody.Findings]?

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
        if self.findings != nil {
            var tmp : [Any] = []
            for k in self.findings! {
                tmp.append(k.toMap())
            }
            map["Findings"] = tmp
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
        if let value = dict["Findings"] as? [Any?] {
            var tmp : [ValidatePolicyResponseBody.Findings] = []
            for v in value {
                if v != nil {
                    var model = ValidatePolicyResponseBody.Findings()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.findings = tmp
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ValidatePolicyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ValidatePolicyResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ValidatePolicyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
