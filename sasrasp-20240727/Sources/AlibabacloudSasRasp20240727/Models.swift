import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class DescribeAttackProtectionCountRequest : Tea.TeaModel {
    public var agentType: String?

    public var endTimestamp: Int32?

    public var startTimestamp: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentType != nil {
            map["AgentType"] = self.agentType!
        }
        if self.endTimestamp != nil {
            map["EndTimestamp"] = self.endTimestamp!
        }
        if self.startTimestamp != nil {
            map["StartTimestamp"] = self.startTimestamp!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentType"] as? String {
            self.agentType = value
        }
        if let value = dict["EndTimestamp"] as? Int32 {
            self.endTimestamp = value
        }
        if let value = dict["StartTimestamp"] as? Int32 {
            self.startTimestamp = value
        }
    }
}

public class DescribeAttackProtectionCountResponseBody : Tea.TeaModel {
    public var blockHighCount: Int64?

    public var blockLowCount: Int64?

    public var blockMediumCount: Int64?

    public var monitorHighCount: Int64?

    public var monitorLowCount: Int64?

    public var monitorMediumCount: Int64?

    public var requestId: String?

    public var totalRequestCount: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.blockHighCount != nil {
            map["BlockHighCount"] = self.blockHighCount!
        }
        if self.blockLowCount != nil {
            map["BlockLowCount"] = self.blockLowCount!
        }
        if self.blockMediumCount != nil {
            map["BlockMediumCount"] = self.blockMediumCount!
        }
        if self.monitorHighCount != nil {
            map["MonitorHighCount"] = self.monitorHighCount!
        }
        if self.monitorLowCount != nil {
            map["MonitorLowCount"] = self.monitorLowCount!
        }
        if self.monitorMediumCount != nil {
            map["MonitorMediumCount"] = self.monitorMediumCount!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.totalRequestCount != nil {
            map["TotalRequestCount"] = self.totalRequestCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BlockHighCount"] as? Int64 {
            self.blockHighCount = value
        }
        if let value = dict["BlockLowCount"] as? Int64 {
            self.blockLowCount = value
        }
        if let value = dict["BlockMediumCount"] as? Int64 {
            self.blockMediumCount = value
        }
        if let value = dict["MonitorHighCount"] as? Int64 {
            self.monitorHighCount = value
        }
        if let value = dict["MonitorLowCount"] as? Int64 {
            self.monitorLowCount = value
        }
        if let value = dict["MonitorMediumCount"] as? Int64 {
            self.monitorMediumCount = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalRequestCount"] as? Int64 {
            self.totalRequestCount = value
        }
    }
}

public class DescribeAttackProtectionCountResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeAttackProtectionCountResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeAttackProtectionCountResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeAttacksRequest : Tea.TeaModel {
    public var agentType: String?

    public var applicationId: String?

    public var attackHostId: String?

    public var attackType: String?

    public var attackUrl: String?

    public var endTimestamp: Int64?

    public var handleStatus: Int32?

    public var handlerType: String?

    public var hostname: String?

    public var ip: String?

    public var lang: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public var pid: String?

    public var raspType: String?

    public var region: String?

    public var remote: String?

    public var severity: String?

    public var startTimestamp: Int64?

    public var unionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.agentType != nil {
            map["AgentType"] = self.agentType!
        }
        if self.applicationId != nil {
            map["ApplicationId"] = self.applicationId!
        }
        if self.attackHostId != nil {
            map["AttackHostId"] = self.attackHostId!
        }
        if self.attackType != nil {
            map["AttackType"] = self.attackType!
        }
        if self.attackUrl != nil {
            map["AttackUrl"] = self.attackUrl!
        }
        if self.endTimestamp != nil {
            map["EndTimestamp"] = self.endTimestamp!
        }
        if self.handleStatus != nil {
            map["HandleStatus"] = self.handleStatus!
        }
        if self.handlerType != nil {
            map["HandlerType"] = self.handlerType!
        }
        if self.hostname != nil {
            map["Hostname"] = self.hostname!
        }
        if self.ip != nil {
            map["Ip"] = self.ip!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.pid != nil {
            map["Pid"] = self.pid!
        }
        if self.raspType != nil {
            map["RaspType"] = self.raspType!
        }
        if self.region != nil {
            map["Region"] = self.region!
        }
        if self.remote != nil {
            map["Remote"] = self.remote!
        }
        if self.severity != nil {
            map["Severity"] = self.severity!
        }
        if self.startTimestamp != nil {
            map["StartTimestamp"] = self.startTimestamp!
        }
        if self.unionId != nil {
            map["UnionId"] = self.unionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AgentType"] as? String {
            self.agentType = value
        }
        if let value = dict["ApplicationId"] as? String {
            self.applicationId = value
        }
        if let value = dict["AttackHostId"] as? String {
            self.attackHostId = value
        }
        if let value = dict["AttackType"] as? String {
            self.attackType = value
        }
        if let value = dict["AttackUrl"] as? String {
            self.attackUrl = value
        }
        if let value = dict["EndTimestamp"] as? Int64 {
            self.endTimestamp = value
        }
        if let value = dict["HandleStatus"] as? Int32 {
            self.handleStatus = value
        }
        if let value = dict["HandlerType"] as? String {
            self.handlerType = value
        }
        if let value = dict["Hostname"] as? String {
            self.hostname = value
        }
        if let value = dict["Ip"] as? String {
            self.ip = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
        if let value = dict["Pid"] as? String {
            self.pid = value
        }
        if let value = dict["RaspType"] as? String {
            self.raspType = value
        }
        if let value = dict["Region"] as? String {
            self.region = value
        }
        if let value = dict["Remote"] as? String {
            self.remote = value
        }
        if let value = dict["Severity"] as? String {
            self.severity = value
        }
        if let value = dict["StartTimestamp"] as? Int64 {
            self.startTimestamp = value
        }
        if let value = dict["UnionId"] as? String {
            self.unionId = value
        }
    }
}

public class DescribeAttacksResponseBody : Tea.TeaModel {
    public class Attacks : Tea.TeaModel {
        public class InputParamItemList : Tea.TeaModel {
            public var processedKey: String?

            public var rawKey: String?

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
                if self.processedKey != nil {
                    map["ProcessedKey"] = self.processedKey!
                }
                if self.rawKey != nil {
                    map["RawKey"] = self.rawKey!
                }
                if self.value != nil {
                    map["Value"] = self.value!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ProcessedKey"] as? String {
                    self.processedKey = value
                }
                if let value = dict["RawKey"] as? String {
                    self.rawKey = value
                }
                if let value = dict["Value"] as? String {
                    self.value = value
                }
            }
        }
        public var appDir: String?

        public var appId: String?

        public var appName: String?

        public var avd: String?

        public var cmdline: String?

        public var confidence: String?

        public var content: String?

        public var contentLength: Int64?

        public var count: Int64?

        public var data: String?

        public var handleStatus: Int32?

        public var handleTimestamp: Int64?

        public var headers: String?

        public var hostId: String?

        public var hostname: String?

        public var inputParamItemList: [DescribeAttacksResponseBody.Attacks.InputParamItemList]?

        public var installType: Int64?

        public var ip: String?

        public var jdk: String?

        public var language: String?

        public var languageVersion: String?

        public var llmAsset: Bool?

        public var maxTimestamp: Int64?

        public var message: String?

        public var method: String?

        public var middlewareInstanceId: String?

        public var minTimestamp: Int64?

        public var os: String?

        public var osArch: String?

        public var osVersion: String?

        public var param: String?

        public var payload: String?

        public var payloadLength: Int64?

        public var pid: String?

        public var raspVersion: String?

        public var region: String?

        public var remote: String?

        public var result: String?

        public var ruleResult: String?

        public var severity: String?

        public var stacktrace: [String]?

        public var time: String?

        public var timestamp: Int64?

        public var type: String?

        public var unionId: String?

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
            if self.appDir != nil {
                map["AppDir"] = self.appDir!
            }
            if self.appId != nil {
                map["AppId"] = self.appId!
            }
            if self.appName != nil {
                map["AppName"] = self.appName!
            }
            if self.avd != nil {
                map["Avd"] = self.avd!
            }
            if self.cmdline != nil {
                map["Cmdline"] = self.cmdline!
            }
            if self.confidence != nil {
                map["Confidence"] = self.confidence!
            }
            if self.content != nil {
                map["Content"] = self.content!
            }
            if self.contentLength != nil {
                map["ContentLength"] = self.contentLength!
            }
            if self.count != nil {
                map["Count"] = self.count!
            }
            if self.data != nil {
                map["Data"] = self.data!
            }
            if self.handleStatus != nil {
                map["HandleStatus"] = self.handleStatus!
            }
            if self.handleTimestamp != nil {
                map["HandleTimestamp"] = self.handleTimestamp!
            }
            if self.headers != nil {
                map["Headers"] = self.headers!
            }
            if self.hostId != nil {
                map["HostId"] = self.hostId!
            }
            if self.hostname != nil {
                map["Hostname"] = self.hostname!
            }
            if self.inputParamItemList != nil {
                var tmp : [Any] = []
                for k in self.inputParamItemList! {
                    tmp.append(k.toMap())
                }
                map["InputParamItemList"] = tmp
            }
            if self.installType != nil {
                map["InstallType"] = self.installType!
            }
            if self.ip != nil {
                map["Ip"] = self.ip!
            }
            if self.jdk != nil {
                map["Jdk"] = self.jdk!
            }
            if self.language != nil {
                map["Language"] = self.language!
            }
            if self.languageVersion != nil {
                map["LanguageVersion"] = self.languageVersion!
            }
            if self.llmAsset != nil {
                map["LlmAsset"] = self.llmAsset!
            }
            if self.maxTimestamp != nil {
                map["MaxTimestamp"] = self.maxTimestamp!
            }
            if self.message != nil {
                map["Message"] = self.message!
            }
            if self.method != nil {
                map["Method"] = self.method!
            }
            if self.middlewareInstanceId != nil {
                map["MiddlewareInstanceId"] = self.middlewareInstanceId!
            }
            if self.minTimestamp != nil {
                map["MinTimestamp"] = self.minTimestamp!
            }
            if self.os != nil {
                map["Os"] = self.os!
            }
            if self.osArch != nil {
                map["OsArch"] = self.osArch!
            }
            if self.osVersion != nil {
                map["OsVersion"] = self.osVersion!
            }
            if self.param != nil {
                map["Param"] = self.param!
            }
            if self.payload != nil {
                map["Payload"] = self.payload!
            }
            if self.payloadLength != nil {
                map["PayloadLength"] = self.payloadLength!
            }
            if self.pid != nil {
                map["Pid"] = self.pid!
            }
            if self.raspVersion != nil {
                map["RaspVersion"] = self.raspVersion!
            }
            if self.region != nil {
                map["Region"] = self.region!
            }
            if self.remote != nil {
                map["Remote"] = self.remote!
            }
            if self.result != nil {
                map["Result"] = self.result!
            }
            if self.ruleResult != nil {
                map["RuleResult"] = self.ruleResult!
            }
            if self.severity != nil {
                map["Severity"] = self.severity!
            }
            if self.stacktrace != nil {
                map["Stacktrace"] = self.stacktrace!
            }
            if self.time != nil {
                map["Time"] = self.time!
            }
            if self.timestamp != nil {
                map["Timestamp"] = self.timestamp!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            if self.unionId != nil {
                map["UnionId"] = self.unionId!
            }
            if self.url != nil {
                map["Url"] = self.url!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AppDir"] as? String {
                self.appDir = value
            }
            if let value = dict["AppId"] as? String {
                self.appId = value
            }
            if let value = dict["AppName"] as? String {
                self.appName = value
            }
            if let value = dict["Avd"] as? String {
                self.avd = value
            }
            if let value = dict["Cmdline"] as? String {
                self.cmdline = value
            }
            if let value = dict["Confidence"] as? String {
                self.confidence = value
            }
            if let value = dict["Content"] as? String {
                self.content = value
            }
            if let value = dict["ContentLength"] as? Int64 {
                self.contentLength = value
            }
            if let value = dict["Count"] as? Int64 {
                self.count = value
            }
            if let value = dict["Data"] as? String {
                self.data = value
            }
            if let value = dict["HandleStatus"] as? Int32 {
                self.handleStatus = value
            }
            if let value = dict["HandleTimestamp"] as? Int64 {
                self.handleTimestamp = value
            }
            if let value = dict["Headers"] as? String {
                self.headers = value
            }
            if let value = dict["HostId"] as? String {
                self.hostId = value
            }
            if let value = dict["Hostname"] as? String {
                self.hostname = value
            }
            if let value = dict["InputParamItemList"] as? [Any?] {
                var tmp : [DescribeAttacksResponseBody.Attacks.InputParamItemList] = []
                for v in value {
                    if v != nil {
                        var model = DescribeAttacksResponseBody.Attacks.InputParamItemList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.inputParamItemList = tmp
            }
            if let value = dict["InstallType"] as? Int64 {
                self.installType = value
            }
            if let value = dict["Ip"] as? String {
                self.ip = value
            }
            if let value = dict["Jdk"] as? String {
                self.jdk = value
            }
            if let value = dict["Language"] as? String {
                self.language = value
            }
            if let value = dict["LanguageVersion"] as? String {
                self.languageVersion = value
            }
            if let value = dict["LlmAsset"] as? Bool {
                self.llmAsset = value
            }
            if let value = dict["MaxTimestamp"] as? Int64 {
                self.maxTimestamp = value
            }
            if let value = dict["Message"] as? String {
                self.message = value
            }
            if let value = dict["Method"] as? String {
                self.method = value
            }
            if let value = dict["MiddlewareInstanceId"] as? String {
                self.middlewareInstanceId = value
            }
            if let value = dict["MinTimestamp"] as? Int64 {
                self.minTimestamp = value
            }
            if let value = dict["Os"] as? String {
                self.os = value
            }
            if let value = dict["OsArch"] as? String {
                self.osArch = value
            }
            if let value = dict["OsVersion"] as? String {
                self.osVersion = value
            }
            if let value = dict["Param"] as? String {
                self.param = value
            }
            if let value = dict["Payload"] as? String {
                self.payload = value
            }
            if let value = dict["PayloadLength"] as? Int64 {
                self.payloadLength = value
            }
            if let value = dict["Pid"] as? String {
                self.pid = value
            }
            if let value = dict["RaspVersion"] as? String {
                self.raspVersion = value
            }
            if let value = dict["Region"] as? String {
                self.region = value
            }
            if let value = dict["Remote"] as? String {
                self.remote = value
            }
            if let value = dict["Result"] as? String {
                self.result = value
            }
            if let value = dict["RuleResult"] as? String {
                self.ruleResult = value
            }
            if let value = dict["Severity"] as? String {
                self.severity = value
            }
            if let value = dict["Stacktrace"] as? [String] {
                self.stacktrace = value
            }
            if let value = dict["Time"] as? String {
                self.time = value
            }
            if let value = dict["Timestamp"] as? Int64 {
                self.timestamp = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
            if let value = dict["UnionId"] as? String {
                self.unionId = value
            }
            if let value = dict["Url"] as? String {
                self.url = value
            }
        }
    }
    public var attacks: [DescribeAttacksResponseBody.Attacks]?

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
        if self.attacks != nil {
            var tmp : [Any] = []
            for k in self.attacks! {
                tmp.append(k.toMap())
            }
            map["Attacks"] = tmp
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
        if let value = dict["Attacks"] as? [Any?] {
            var tmp : [DescribeAttacksResponseBody.Attacks] = []
            for v in value {
                if v != nil {
                    var model = DescribeAttacksResponseBody.Attacks()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.attacks = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeAttacksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeAttacksResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeAttacksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSaeMsgByPodListRequest : Tea.TeaModel {
    public var lang: String?

    public var podIdList: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.podIdList != nil {
            map["PodIdList"] = self.podIdList!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["PodIdList"] as? [String] {
            self.podIdList = value
        }
    }
}

public class DescribeSaeMsgByPodListResponseBody : Tea.TeaModel {
    public class PodAccessRaspList : Tea.TeaModel {
        public var accessRaspState: Bool?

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
            if self.accessRaspState != nil {
                map["AccessRaspState"] = self.accessRaspState!
            }
            if self.podId != nil {
                map["PodId"] = self.podId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccessRaspState"] as? Bool {
                self.accessRaspState = value
            }
            if let value = dict["PodId"] as? String {
                self.podId = value
            }
        }
    }
    public var podAccessRaspList: [DescribeSaeMsgByPodListResponseBody.PodAccessRaspList]?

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
        if self.podAccessRaspList != nil {
            var tmp : [Any] = []
            for k in self.podAccessRaspList! {
                tmp.append(k.toMap())
            }
            map["PodAccessRaspList"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PodAccessRaspList"] as? [Any?] {
            var tmp : [DescribeSaeMsgByPodListResponseBody.PodAccessRaspList] = []
            for v in value {
                if v != nil {
                    var model = DescribeSaeMsgByPodListResponseBody.PodAccessRaspList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.podAccessRaspList = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DescribeSaeMsgByPodListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSaeMsgByPodListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSaeMsgByPodListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSasApplicationsRequest : Tea.TeaModel {
    public var applicationName: String?

    public var excludeHasIpTask: Bool?

    public var maxResults: Int32?

    public var nextToken: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public var protectionMode: String?

    public var protectionSwitch: Bool?

    public var raspType: String?

    public var sortField: String?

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
        if self.applicationName != nil {
            map["ApplicationName"] = self.applicationName!
        }
        if self.excludeHasIpTask != nil {
            map["ExcludeHasIpTask"] = self.excludeHasIpTask!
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
        if self.protectionMode != nil {
            map["ProtectionMode"] = self.protectionMode!
        }
        if self.protectionSwitch != nil {
            map["ProtectionSwitch"] = self.protectionSwitch!
        }
        if self.raspType != nil {
            map["RaspType"] = self.raspType!
        }
        if self.sortField != nil {
            map["SortField"] = self.sortField!
        }
        if self.sortOrder != nil {
            map["SortOrder"] = self.sortOrder!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ApplicationName"] as? String {
            self.applicationName = value
        }
        if let value = dict["ExcludeHasIpTask"] as? Bool {
            self.excludeHasIpTask = value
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
        if let value = dict["ProtectionMode"] as? String {
            self.protectionMode = value
        }
        if let value = dict["ProtectionSwitch"] as? Bool {
            self.protectionSwitch = value
        }
        if let value = dict["RaspType"] as? String {
            self.raspType = value
        }
        if let value = dict["SortField"] as? String {
            self.sortField = value
        }
        if let value = dict["SortOrder"] as? String {
            self.sortOrder = value
        }
    }
}

public class DescribeSasApplicationsResponseBody : Tea.TeaModel {
    public class Applications : Tea.TeaModel {
        public class ApplicationConfig : Tea.TeaModel {
            public var checkTimeout: Int64?

            public var checkTypes: [String]?

            public var closeMem: Bool?

            public var closeMemEnable: String?

            public var closeWeak: Bool?

            public var closeWeakEnable: String?

            public var customHeader: String?

            public var dubboEnable: Bool?

            public var monitorCpuMax: Int64?

            public var monitorEnable: Bool?

            public var monitorJvmMemoryAvailableMin: Int64?

            public var monitorJvmMemoryPercentMax: Int64?

            public var multipartHardening: Bool?

            public var protectionMode: String?

            public var protectionSwitch: Bool?

            public var ruleGroupId: String?

            public var URLCheckTimeout: Int64?

            public var whitelistAISwitch: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.checkTimeout != nil {
                    map["CheckTimeout"] = self.checkTimeout!
                }
                if self.checkTypes != nil {
                    map["CheckTypes"] = self.checkTypes!
                }
                if self.closeMem != nil {
                    map["CloseMem"] = self.closeMem!
                }
                if self.closeMemEnable != nil {
                    map["CloseMemEnable"] = self.closeMemEnable!
                }
                if self.closeWeak != nil {
                    map["CloseWeak"] = self.closeWeak!
                }
                if self.closeWeakEnable != nil {
                    map["CloseWeakEnable"] = self.closeWeakEnable!
                }
                if self.customHeader != nil {
                    map["CustomHeader"] = self.customHeader!
                }
                if self.dubboEnable != nil {
                    map["DubboEnable"] = self.dubboEnable!
                }
                if self.monitorCpuMax != nil {
                    map["MonitorCpuMax"] = self.monitorCpuMax!
                }
                if self.monitorEnable != nil {
                    map["MonitorEnable"] = self.monitorEnable!
                }
                if self.monitorJvmMemoryAvailableMin != nil {
                    map["MonitorJvmMemoryAvailableMin"] = self.monitorJvmMemoryAvailableMin!
                }
                if self.monitorJvmMemoryPercentMax != nil {
                    map["MonitorJvmMemoryPercentMax"] = self.monitorJvmMemoryPercentMax!
                }
                if self.multipartHardening != nil {
                    map["MultipartHardening"] = self.multipartHardening!
                }
                if self.protectionMode != nil {
                    map["ProtectionMode"] = self.protectionMode!
                }
                if self.protectionSwitch != nil {
                    map["ProtectionSwitch"] = self.protectionSwitch!
                }
                if self.ruleGroupId != nil {
                    map["RuleGroupId"] = self.ruleGroupId!
                }
                if self.URLCheckTimeout != nil {
                    map["URLCheckTimeout"] = self.URLCheckTimeout!
                }
                if self.whitelistAISwitch != nil {
                    map["WhitelistAISwitch"] = self.whitelistAISwitch!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CheckTimeout"] as? Int64 {
                    self.checkTimeout = value
                }
                if let value = dict["CheckTypes"] as? [String] {
                    self.checkTypes = value
                }
                if let value = dict["CloseMem"] as? Bool {
                    self.closeMem = value
                }
                if let value = dict["CloseMemEnable"] as? String {
                    self.closeMemEnable = value
                }
                if let value = dict["CloseWeak"] as? Bool {
                    self.closeWeak = value
                }
                if let value = dict["CloseWeakEnable"] as? String {
                    self.closeWeakEnable = value
                }
                if let value = dict["CustomHeader"] as? String {
                    self.customHeader = value
                }
                if let value = dict["DubboEnable"] as? Bool {
                    self.dubboEnable = value
                }
                if let value = dict["MonitorCpuMax"] as? Int64 {
                    self.monitorCpuMax = value
                }
                if let value = dict["MonitorEnable"] as? Bool {
                    self.monitorEnable = value
                }
                if let value = dict["MonitorJvmMemoryAvailableMin"] as? Int64 {
                    self.monitorJvmMemoryAvailableMin = value
                }
                if let value = dict["MonitorJvmMemoryPercentMax"] as? Int64 {
                    self.monitorJvmMemoryPercentMax = value
                }
                if let value = dict["MultipartHardening"] as? Bool {
                    self.multipartHardening = value
                }
                if let value = dict["ProtectionMode"] as? String {
                    self.protectionMode = value
                }
                if let value = dict["ProtectionSwitch"] as? Bool {
                    self.protectionSwitch = value
                }
                if let value = dict["RuleGroupId"] as? String {
                    self.ruleGroupId = value
                }
                if let value = dict["URLCheckTimeout"] as? Int64 {
                    self.URLCheckTimeout = value
                }
                if let value = dict["WhitelistAISwitch"] as? Bool {
                    self.whitelistAISwitch = value
                }
            }
        }
        public var applicationConfig: DescribeSasApplicationsResponseBody.Applications.ApplicationConfig?

        public var applicationId: String?

        public var applicationName: String?

        public var applicationNote: String?

        public var raspType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.applicationConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.applicationConfig != nil {
                map["ApplicationConfig"] = self.applicationConfig?.toMap()
            }
            if self.applicationId != nil {
                map["ApplicationId"] = self.applicationId!
            }
            if self.applicationName != nil {
                map["ApplicationName"] = self.applicationName!
            }
            if self.applicationNote != nil {
                map["ApplicationNote"] = self.applicationNote!
            }
            if self.raspType != nil {
                map["RaspType"] = self.raspType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ApplicationConfig"] as? [String: Any?] {
                var model = DescribeSasApplicationsResponseBody.Applications.ApplicationConfig()
                model.fromMap(value)
                self.applicationConfig = model
            }
            if let value = dict["ApplicationId"] as? String {
                self.applicationId = value
            }
            if let value = dict["ApplicationName"] as? String {
                self.applicationName = value
            }
            if let value = dict["ApplicationNote"] as? String {
                self.applicationNote = value
            }
            if let value = dict["RaspType"] as? String {
                self.raspType = value
            }
        }
    }
    public var applications: [DescribeSasApplicationsResponseBody.Applications]?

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
        if self.applications != nil {
            var tmp : [Any] = []
            for k in self.applications! {
                tmp.append(k.toMap())
            }
            map["Applications"] = tmp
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Applications"] as? [Any?] {
            var tmp : [DescribeSasApplicationsResponseBody.Applications] = []
            for v in value {
                if v != nil {
                    var model = DescribeSasApplicationsResponseBody.Applications()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.applications = tmp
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
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeSasApplicationsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSasApplicationsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSasApplicationsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSasAttachRecordsRequest : Tea.TeaModel {
    public var applicationId: String?

    public var attachRegionId: String?

    public var attachState: Int64?

    public var attachSwitch: String?

    public var ecsUuID: String?

    public var hostIdList: [String]?

    public var installState: String?

    public var instanceName: String?

    public var internetIp: String?

    public var intranetIp: String?

    public var lang: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public var saeAppId: String?

    public var vendorName: String?

    public override init() {
        super.init()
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
            map["ApplicationId"] = self.applicationId!
        }
        if self.attachRegionId != nil {
            map["AttachRegionId"] = self.attachRegionId!
        }
        if self.attachState != nil {
            map["AttachState"] = self.attachState!
        }
        if self.attachSwitch != nil {
            map["AttachSwitch"] = self.attachSwitch!
        }
        if self.ecsUuID != nil {
            map["EcsUuID"] = self.ecsUuID!
        }
        if self.hostIdList != nil {
            map["HostIdList"] = self.hostIdList!
        }
        if self.installState != nil {
            map["InstallState"] = self.installState!
        }
        if self.instanceName != nil {
            map["InstanceName"] = self.instanceName!
        }
        if self.internetIp != nil {
            map["InternetIp"] = self.internetIp!
        }
        if self.intranetIp != nil {
            map["IntranetIp"] = self.intranetIp!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.saeAppId != nil {
            map["SaeAppId"] = self.saeAppId!
        }
        if self.vendorName != nil {
            map["VendorName"] = self.vendorName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ApplicationId"] as? String {
            self.applicationId = value
        }
        if let value = dict["AttachRegionId"] as? String {
            self.attachRegionId = value
        }
        if let value = dict["AttachState"] as? Int64 {
            self.attachState = value
        }
        if let value = dict["AttachSwitch"] as? String {
            self.attachSwitch = value
        }
        if let value = dict["EcsUuID"] as? String {
            self.ecsUuID = value
        }
        if let value = dict["HostIdList"] as? [String] {
            self.hostIdList = value
        }
        if let value = dict["InstallState"] as? String {
            self.installState = value
        }
        if let value = dict["InstanceName"] as? String {
            self.instanceName = value
        }
        if let value = dict["InternetIp"] as? String {
            self.internetIp = value
        }
        if let value = dict["IntranetIp"] as? String {
            self.intranetIp = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
        if let value = dict["SaeAppId"] as? String {
            self.saeAppId = value
        }
        if let value = dict["VendorName"] as? String {
            self.vendorName = value
        }
    }
}

public class DescribeSasAttachRecordsResponseBody : Tea.TeaModel {
    public class AccessList : Tea.TeaModel {
        public var allAttachNum: Int64?

        public var assetType: String?

        public var attachRegionId: String?

        public var attachState: Int64?

        public var attachSwitch: String?

        public var installMsg: String?

        public var installState: Int64?

        public var instanceName: String?

        public var internetIp: String?

        public var intranetIp: String?

        public var successAttachNum: Int64?

        public var targetId: String?

        public var vendorName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.allAttachNum != nil {
                map["AllAttachNum"] = self.allAttachNum!
            }
            if self.assetType != nil {
                map["AssetType"] = self.assetType!
            }
            if self.attachRegionId != nil {
                map["AttachRegionId"] = self.attachRegionId!
            }
            if self.attachState != nil {
                map["AttachState"] = self.attachState!
            }
            if self.attachSwitch != nil {
                map["AttachSwitch"] = self.attachSwitch!
            }
            if self.installMsg != nil {
                map["InstallMsg"] = self.installMsg!
            }
            if self.installState != nil {
                map["InstallState"] = self.installState!
            }
            if self.instanceName != nil {
                map["InstanceName"] = self.instanceName!
            }
            if self.internetIp != nil {
                map["InternetIp"] = self.internetIp!
            }
            if self.intranetIp != nil {
                map["IntranetIp"] = self.intranetIp!
            }
            if self.successAttachNum != nil {
                map["SuccessAttachNum"] = self.successAttachNum!
            }
            if self.targetId != nil {
                map["TargetId"] = self.targetId!
            }
            if self.vendorName != nil {
                map["VendorName"] = self.vendorName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AllAttachNum"] as? Int64 {
                self.allAttachNum = value
            }
            if let value = dict["AssetType"] as? String {
                self.assetType = value
            }
            if let value = dict["AttachRegionId"] as? String {
                self.attachRegionId = value
            }
            if let value = dict["AttachState"] as? Int64 {
                self.attachState = value
            }
            if let value = dict["AttachSwitch"] as? String {
                self.attachSwitch = value
            }
            if let value = dict["InstallMsg"] as? String {
                self.installMsg = value
            }
            if let value = dict["InstallState"] as? Int64 {
                self.installState = value
            }
            if let value = dict["InstanceName"] as? String {
                self.instanceName = value
            }
            if let value = dict["InternetIp"] as? String {
                self.internetIp = value
            }
            if let value = dict["IntranetIp"] as? String {
                self.intranetIp = value
            }
            if let value = dict["SuccessAttachNum"] as? Int64 {
                self.successAttachNum = value
            }
            if let value = dict["TargetId"] as? String {
                self.targetId = value
            }
            if let value = dict["VendorName"] as? String {
                self.vendorName = value
            }
        }
    }
    public var accessList: [DescribeSasAttachRecordsResponseBody.AccessList]?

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
        if self.accessList != nil {
            var tmp : [Any] = []
            for k in self.accessList! {
                tmp.append(k.toMap())
            }
            map["AccessList"] = tmp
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
        if let value = dict["AccessList"] as? [Any?] {
            var tmp : [DescribeSasAttachRecordsResponseBody.AccessList] = []
            for v in value {
                if v != nil {
                    var model = DescribeSasAttachRecordsResponseBody.AccessList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.accessList = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeSasAttachRecordsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSasAttachRecordsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSasAttachRecordsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSasEcsAttachMsgRequest : Tea.TeaModel {
    public var ecsUuID: String?

    public var lang: String?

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
        if self.ecsUuID != nil {
            map["EcsUuID"] = self.ecsUuID!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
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
        if let value = dict["EcsUuID"] as? String {
            self.ecsUuID = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
    }
}

public class DescribeSasEcsAttachMsgResponseBody : Tea.TeaModel {
    public class EcsAttachMsgList : Tea.TeaModel {
        public var attachState: Int32?

        public var attachTime: Int64?

        public var cmdLine: String?

        public var errorMsg: String?

        public var pid: Int32?

        public var rawMessage: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.attachState != nil {
                map["AttachState"] = self.attachState!
            }
            if self.attachTime != nil {
                map["AttachTime"] = self.attachTime!
            }
            if self.cmdLine != nil {
                map["CmdLine"] = self.cmdLine!
            }
            if self.errorMsg != nil {
                map["ErrorMsg"] = self.errorMsg!
            }
            if self.pid != nil {
                map["Pid"] = self.pid!
            }
            if self.rawMessage != nil {
                map["RawMessage"] = self.rawMessage!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AttachState"] as? Int32 {
                self.attachState = value
            }
            if let value = dict["AttachTime"] as? Int64 {
                self.attachTime = value
            }
            if let value = dict["CmdLine"] as? String {
                self.cmdLine = value
            }
            if let value = dict["ErrorMsg"] as? String {
                self.errorMsg = value
            }
            if let value = dict["Pid"] as? Int32 {
                self.pid = value
            }
            if let value = dict["RawMessage"] as? String {
                self.rawMessage = value
            }
        }
    }
    public var ecsAttachMsgList: [DescribeSasEcsAttachMsgResponseBody.EcsAttachMsgList]?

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
        if self.ecsAttachMsgList != nil {
            var tmp : [Any] = []
            for k in self.ecsAttachMsgList! {
                tmp.append(k.toMap())
            }
            map["EcsAttachMsgList"] = tmp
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
        if let value = dict["EcsAttachMsgList"] as? [Any?] {
            var tmp : [DescribeSasEcsAttachMsgResponseBody.EcsAttachMsgList] = []
            for v in value {
                if v != nil {
                    var model = DescribeSasEcsAttachMsgResponseBody.EcsAttachMsgList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ecsAttachMsgList = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeSasEcsAttachMsgResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSasEcsAttachMsgResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSasEcsAttachMsgResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeSasInstancesRequest : Tea.TeaModel {
    public var accessMethod: String?

    public var agentVersion: String?

    public var applicationId: String?

    public var circuitSwitch: Bool?

    public var hostIdList: [String]?

    public var hostName: String?

    public var hostname: String?

    public var ip: String?

    public var pageNumber: Int64?

    public var pageSize: Int64?

    public var raspType: String?

    public var saleValidity: Int32?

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
        if self.accessMethod != nil {
            map["AccessMethod"] = self.accessMethod!
        }
        if self.agentVersion != nil {
            map["AgentVersion"] = self.agentVersion!
        }
        if self.applicationId != nil {
            map["ApplicationId"] = self.applicationId!
        }
        if self.circuitSwitch != nil {
            map["CircuitSwitch"] = self.circuitSwitch!
        }
        if self.hostIdList != nil {
            map["HostIdList"] = self.hostIdList!
        }
        if self.hostName != nil {
            map["HostName"] = self.hostName!
        }
        if self.hostname != nil {
            map["Hostname"] = self.hostname!
        }
        if self.ip != nil {
            map["Ip"] = self.ip!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.raspType != nil {
            map["RaspType"] = self.raspType!
        }
        if self.saleValidity != nil {
            map["SaleValidity"] = self.saleValidity!
        }
        if self.state != nil {
            map["State"] = self.state!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessMethod"] as? String {
            self.accessMethod = value
        }
        if let value = dict["AgentVersion"] as? String {
            self.agentVersion = value
        }
        if let value = dict["ApplicationId"] as? String {
            self.applicationId = value
        }
        if let value = dict["CircuitSwitch"] as? Bool {
            self.circuitSwitch = value
        }
        if let value = dict["HostIdList"] as? [String] {
            self.hostIdList = value
        }
        if let value = dict["HostName"] as? String {
            self.hostName = value
        }
        if let value = dict["Hostname"] as? String {
            self.hostname = value
        }
        if let value = dict["Ip"] as? String {
            self.ip = value
        }
        if let value = dict["PageNumber"] as? Int64 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int64 {
            self.pageSize = value
        }
        if let value = dict["RaspType"] as? String {
            self.raspType = value
        }
        if let value = dict["SaleValidity"] as? Int32 {
            self.saleValidity = value
        }
        if let value = dict["State"] as? String {
            self.state = value
        }
    }
}

public class DescribeSasInstancesResponseBody : Tea.TeaModel {
    public class Instances : Tea.TeaModel {
        public var accessMethod: String?

        public var agentVersion: String?

        public var applicationId: String?

        public var applicationName: String?

        public var circuitSwitch: Bool?

        public var hostId: String?

        public var hostname: String?

        public var ip: String?

        public var language: String?

        public var languageVersion: String?

        public var osName: String?

        public var osVersion: String?

        public var pid: String?

        public var raspType: String?

        public var saleValidity: Int32?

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
            if self.accessMethod != nil {
                map["AccessMethod"] = self.accessMethod!
            }
            if self.agentVersion != nil {
                map["AgentVersion"] = self.agentVersion!
            }
            if self.applicationId != nil {
                map["ApplicationId"] = self.applicationId!
            }
            if self.applicationName != nil {
                map["ApplicationName"] = self.applicationName!
            }
            if self.circuitSwitch != nil {
                map["CircuitSwitch"] = self.circuitSwitch!
            }
            if self.hostId != nil {
                map["HostId"] = self.hostId!
            }
            if self.hostname != nil {
                map["Hostname"] = self.hostname!
            }
            if self.ip != nil {
                map["Ip"] = self.ip!
            }
            if self.language != nil {
                map["Language"] = self.language!
            }
            if self.languageVersion != nil {
                map["LanguageVersion"] = self.languageVersion!
            }
            if self.osName != nil {
                map["OsName"] = self.osName!
            }
            if self.osVersion != nil {
                map["OsVersion"] = self.osVersion!
            }
            if self.pid != nil {
                map["Pid"] = self.pid!
            }
            if self.raspType != nil {
                map["RaspType"] = self.raspType!
            }
            if self.saleValidity != nil {
                map["SaleValidity"] = self.saleValidity!
            }
            if self.state != nil {
                map["State"] = self.state!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccessMethod"] as? String {
                self.accessMethod = value
            }
            if let value = dict["AgentVersion"] as? String {
                self.agentVersion = value
            }
            if let value = dict["ApplicationId"] as? String {
                self.applicationId = value
            }
            if let value = dict["ApplicationName"] as? String {
                self.applicationName = value
            }
            if let value = dict["CircuitSwitch"] as? Bool {
                self.circuitSwitch = value
            }
            if let value = dict["HostId"] as? String {
                self.hostId = value
            }
            if let value = dict["Hostname"] as? String {
                self.hostname = value
            }
            if let value = dict["Ip"] as? String {
                self.ip = value
            }
            if let value = dict["Language"] as? String {
                self.language = value
            }
            if let value = dict["LanguageVersion"] as? String {
                self.languageVersion = value
            }
            if let value = dict["OsName"] as? String {
                self.osName = value
            }
            if let value = dict["OsVersion"] as? String {
                self.osVersion = value
            }
            if let value = dict["Pid"] as? String {
                self.pid = value
            }
            if let value = dict["RaspType"] as? String {
                self.raspType = value
            }
            if let value = dict["SaleValidity"] as? Int32 {
                self.saleValidity = value
            }
            if let value = dict["State"] as? String {
                self.state = value
            }
        }
    }
    public var instances: [DescribeSasInstancesResponseBody.Instances]?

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
        if self.instances != nil {
            var tmp : [Any] = []
            for k in self.instances! {
                tmp.append(k.toMap())
            }
            map["Instances"] = tmp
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
        if let value = dict["Instances"] as? [Any?] {
            var tmp : [DescribeSasInstancesResponseBody.Instances] = []
            for v in value {
                if v != nil {
                    var model = DescribeSasInstancesResponseBody.Instances()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.instances = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class DescribeSasInstancesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeSasInstancesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeSasInstancesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
