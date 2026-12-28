import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class ModelConfigFunctionCallingFunctionParametersPropertiesValue : Tea.TeaModel {
    public var description_: String?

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
            map["Description"] = self.description_!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class AppInfoListModelConfigFunctionCallingFunctionParametersPropertiesValue : Tea.TeaModel {
    public var description_: String?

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
            map["Description"] = self.description_!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class BindingConfigAgentsIntentFewShotConfigValue : Tea.TeaModel {
    public var query: String?

    public var parameters: [String: Any]?

    public override init() {
        super.init()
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
        if self.parameters != nil {
            map["Parameters"] = self.parameters!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Query"] as? String {
            self.query = value
        }
        if let value = dict["Parameters"] as? [String: Any] {
            self.parameters = value
        }
    }
}

public class CreateAudioAppRequest : Tea.TeaModel {
    public class ModelConfig : Tea.TeaModel {
        public class FunctionCalling : Tea.TeaModel {
            public class Function : Tea.TeaModel {
                public class Parameters : Tea.TeaModel {
                    public var properties: [String: ModelConfigFunctionCallingFunctionParametersPropertiesValue]?

                    public var required_: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.properties != nil {
                            var tmp : [String: Any] = [:]
                            for (k, v) in self.properties! {
                                tmp[k] = v.toMap()
                            }
                            map["Properties"] = tmp
                        }
                        if self.required_ != nil {
                            map["Required"] = self.required_!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Properties"] as? [String: Any?] {
                            var tmp : [String: ModelConfigFunctionCallingFunctionParametersPropertiesValue] = [:]
                            for (k, v) in value {
                                if v != nil {
                                    var model = ModelConfigFunctionCallingFunctionParametersPropertiesValue()
                                    model.fromMap(v as? [String: Any?])
                                    tmp[k] = model
                                }
                            }
                            self.properties = tmp
                        }
                        if let value = dict["Required"] as? [String] {
                            self.required_ = value
                        }
                    }
                }
                public var description_: String?

                public var name: String?

                public var parameters: CreateAudioAppRequest.ModelConfig.FunctionCalling.Function.Parameters?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.parameters?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.description_ != nil {
                        map["Description"] = self.description_!
                    }
                    if self.name != nil {
                        map["Name"] = self.name!
                    }
                    if self.parameters != nil {
                        map["Parameters"] = self.parameters?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["Name"] as? String {
                        self.name = value
                    }
                    if let value = dict["Parameters"] as? [String: Any?] {
                        var model = CreateAudioAppRequest.ModelConfig.FunctionCalling.Function.Parameters()
                        model.fromMap(value)
                        self.parameters = model
                    }
                }
            }
            public var function: CreateAudioAppRequest.ModelConfig.FunctionCalling.Function?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.function?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.function != nil {
                    map["Function"] = self.function?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Function"] as? [String: Any?] {
                    var model = CreateAudioAppRequest.ModelConfig.FunctionCalling.Function()
                    model.fromMap(value)
                    self.function = model
                }
            }
        }
        public class McpServers : Tea.TeaModel {
            public var allowedTools: [String]?

            public var authorization: String?

            public var headers: [String: String]?

            public var serverLabel: String?

            public var serverUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allowedTools != nil {
                    map["AllowedTools"] = self.allowedTools!
                }
                if self.authorization != nil {
                    map["Authorization"] = self.authorization!
                }
                if self.headers != nil {
                    map["Headers"] = self.headers!
                }
                if self.serverLabel != nil {
                    map["ServerLabel"] = self.serverLabel!
                }
                if self.serverUrl != nil {
                    map["ServerUrl"] = self.serverUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllowedTools"] as? [String] {
                    self.allowedTools = value
                }
                if let value = dict["Authorization"] as? String {
                    self.authorization = value
                }
                if let value = dict["Headers"] as? [String: String] {
                    self.headers = value
                }
                if let value = dict["ServerLabel"] as? String {
                    self.serverLabel = value
                }
                if let value = dict["ServerUrl"] as? String {
                    self.serverUrl = value
                }
            }
        }
        public class UserPromptParams : Tea.TeaModel {
            public var defaultValue: String?

            public var description_: String?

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
                    map["DefaultValue"] = self.defaultValue!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DefaultValue"] as? String {
                    self.defaultValue = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var audioModel: String?

        public var functionCalling: [CreateAudioAppRequest.ModelConfig.FunctionCalling]?

        public var historyLimit: Int32?

        public var language: String?

        public var mcpServers: [CreateAudioAppRequest.ModelConfig.McpServers]?

        public var openFunctionCalling: Bool?

        public var openMcp: Bool?

        public var openWebSearch: Bool?

        public var userPromptParams: [CreateAudioAppRequest.ModelConfig.UserPromptParams]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.audioModel != nil {
                map["AudioModel"] = self.audioModel!
            }
            if self.functionCalling != nil {
                var tmp : [Any] = []
                for k in self.functionCalling! {
                    tmp.append(k.toMap())
                }
                map["FunctionCalling"] = tmp
            }
            if self.historyLimit != nil {
                map["HistoryLimit"] = self.historyLimit!
            }
            if self.language != nil {
                map["Language"] = self.language!
            }
            if self.mcpServers != nil {
                var tmp : [Any] = []
                for k in self.mcpServers! {
                    tmp.append(k.toMap())
                }
                map["McpServers"] = tmp
            }
            if self.openFunctionCalling != nil {
                map["OpenFunctionCalling"] = self.openFunctionCalling!
            }
            if self.openMcp != nil {
                map["OpenMcp"] = self.openMcp!
            }
            if self.openWebSearch != nil {
                map["OpenWebSearch"] = self.openWebSearch!
            }
            if self.userPromptParams != nil {
                var tmp : [Any] = []
                for k in self.userPromptParams! {
                    tmp.append(k.toMap())
                }
                map["UserPromptParams"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AudioModel"] as? String {
                self.audioModel = value
            }
            if let value = dict["FunctionCalling"] as? [Any?] {
                var tmp : [CreateAudioAppRequest.ModelConfig.FunctionCalling] = []
                for v in value {
                    if v != nil {
                        var model = CreateAudioAppRequest.ModelConfig.FunctionCalling()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.functionCalling = tmp
            }
            if let value = dict["HistoryLimit"] as? Int32 {
                self.historyLimit = value
            }
            if let value = dict["Language"] as? String {
                self.language = value
            }
            if let value = dict["McpServers"] as? [Any?] {
                var tmp : [CreateAudioAppRequest.ModelConfig.McpServers] = []
                for v in value {
                    if v != nil {
                        var model = CreateAudioAppRequest.ModelConfig.McpServers()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mcpServers = tmp
            }
            if let value = dict["OpenFunctionCalling"] as? Bool {
                self.openFunctionCalling = value
            }
            if let value = dict["OpenMcp"] as? Bool {
                self.openMcp = value
            }
            if let value = dict["OpenWebSearch"] as? Bool {
                self.openWebSearch = value
            }
            if let value = dict["UserPromptParams"] as? [Any?] {
                var tmp : [CreateAudioAppRequest.ModelConfig.UserPromptParams] = []
                for v in value {
                    if v != nil {
                        var model = CreateAudioAppRequest.ModelConfig.UserPromptParams()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.userPromptParams = tmp
            }
        }
    }
    public var appName: String?

    public var modelConfig: CreateAudioAppRequest.ModelConfig?

    public var prompt: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.modelConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.modelConfig != nil {
            map["ModelConfig"] = self.modelConfig?.toMap()
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["ModelConfig"] as? [String: Any?] {
            var model = CreateAudioAppRequest.ModelConfig()
            model.fromMap(value)
            self.modelConfig = model
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateAudioAppShrinkRequest : Tea.TeaModel {
    public var appName: String?

    public var modelConfigShrink: String?

    public var prompt: String?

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
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.modelConfigShrink != nil {
            map["ModelConfig"] = self.modelConfigShrink!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["ModelConfig"] as? String {
            self.modelConfigShrink = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateAudioAppResponseBody : Tea.TeaModel {
    public var appId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateAudioAppResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateAudioAppResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateAudioAppResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateCommandRequest : Tea.TeaModel {
    public class ToolExamples : Tea.TeaModel {
        public var parameters: [String: String]?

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
            if self.parameters != nil {
                map["Parameters"] = self.parameters!
            }
            if self.query != nil {
                map["Query"] = self.query!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Parameters"] as? [String: String] {
                self.parameters = value
            }
            if let value = dict["Query"] as? String {
                self.query = value
            }
        }
    }
    public class ToolParams : Tea.TeaModel {
        public var paramDesc: String?

        public var paramExample: String?

        public var paramName: String?

        public var paramType: String?

        public var required_: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.paramDesc != nil {
                map["ParamDesc"] = self.paramDesc!
            }
            if self.paramExample != nil {
                map["ParamExample"] = self.paramExample!
            }
            if self.paramName != nil {
                map["ParamName"] = self.paramName!
            }
            if self.paramType != nil {
                map["ParamType"] = self.paramType!
            }
            if self.required_ != nil {
                map["Required"] = self.required_!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ParamDesc"] as? String {
                self.paramDesc = value
            }
            if let value = dict["ParamExample"] as? String {
                self.paramExample = value
            }
            if let value = dict["ParamName"] as? String {
                self.paramName = value
            }
            if let value = dict["ParamType"] as? String {
                self.paramType = value
            }
            if let value = dict["Required"] as? Bool {
                self.required_ = value
            }
        }
    }
    public var appId: String?

    public var domainCode: String?

    public var domainName: String?

    public var replyMode: String?

    public var toolDescription: String?

    public var toolExamples: [CreateCommandRequest.ToolExamples]?

    public var toolName: String?

    public var toolParams: [CreateCommandRequest.ToolParams]?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.domainName != nil {
            map["DomainName"] = self.domainName!
        }
        if self.replyMode != nil {
            map["ReplyMode"] = self.replyMode!
        }
        if self.toolDescription != nil {
            map["ToolDescription"] = self.toolDescription!
        }
        if self.toolExamples != nil {
            var tmp : [Any] = []
            for k in self.toolExamples! {
                tmp.append(k.toMap())
            }
            map["ToolExamples"] = tmp
        }
        if self.toolName != nil {
            map["ToolName"] = self.toolName!
        }
        if self.toolParams != nil {
            var tmp : [Any] = []
            for k in self.toolParams! {
                tmp.append(k.toMap())
            }
            map["ToolParams"] = tmp
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["DomainName"] as? String {
            self.domainName = value
        }
        if let value = dict["ReplyMode"] as? String {
            self.replyMode = value
        }
        if let value = dict["ToolDescription"] as? String {
            self.toolDescription = value
        }
        if let value = dict["ToolExamples"] as? [Any?] {
            var tmp : [CreateCommandRequest.ToolExamples] = []
            for v in value {
                if v != nil {
                    var model = CreateCommandRequest.ToolExamples()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolExamples = tmp
        }
        if let value = dict["ToolName"] as? String {
            self.toolName = value
        }
        if let value = dict["ToolParams"] as? [Any?] {
            var tmp : [CreateCommandRequest.ToolParams] = []
            for v in value {
                if v != nil {
                    var model = CreateCommandRequest.ToolParams()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolParams = tmp
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateCommandShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var domainCode: String?

    public var domainName: String?

    public var replyMode: String?

    public var toolDescription: String?

    public var toolExamplesShrink: String?

    public var toolName: String?

    public var toolParamsShrink: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.domainName != nil {
            map["DomainName"] = self.domainName!
        }
        if self.replyMode != nil {
            map["ReplyMode"] = self.replyMode!
        }
        if self.toolDescription != nil {
            map["ToolDescription"] = self.toolDescription!
        }
        if self.toolExamplesShrink != nil {
            map["ToolExamples"] = self.toolExamplesShrink!
        }
        if self.toolName != nil {
            map["ToolName"] = self.toolName!
        }
        if self.toolParamsShrink != nil {
            map["ToolParams"] = self.toolParamsShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["DomainName"] as? String {
            self.domainName = value
        }
        if let value = dict["ReplyMode"] as? String {
            self.replyMode = value
        }
        if let value = dict["ToolDescription"] as? String {
            self.toolDescription = value
        }
        if let value = dict["ToolExamples"] as? String {
            self.toolExamplesShrink = value
        }
        if let value = dict["ToolName"] as? String {
            self.toolName = value
        }
        if let value = dict["ToolParams"] as? String {
            self.toolParamsShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateCommandResponseBody : Tea.TeaModel {
    public var domainCode: String?

    public var requestId: String?

    public var toolId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.toolId != nil {
            map["ToolId"] = self.toolId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ToolId"] as? String {
            self.toolId = value
        }
    }
}

public class CreateCommandResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateCommandResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateCommandResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateMemoryRequest : Tea.TeaModel {
    public var appId: String?

    public var autoUpdate: Bool?

    public var content: String?

    public var expirationTime: Int32?

    public var messagesJson: String?

    public var metaData: [String: String]?

    public var projectId: String?

    public var prompt: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.autoUpdate != nil {
            map["AutoUpdate"] = self.autoUpdate!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.expirationTime != nil {
            map["ExpirationTime"] = self.expirationTime!
        }
        if self.messagesJson != nil {
            map["MessagesJson"] = self.messagesJson!
        }
        if self.metaData != nil {
            map["MetaData"] = self.metaData!
        }
        if self.projectId != nil {
            map["ProjectId"] = self.projectId!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AutoUpdate"] as? Bool {
            self.autoUpdate = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["ExpirationTime"] as? Int32 {
            self.expirationTime = value
        }
        if let value = dict["MessagesJson"] as? String {
            self.messagesJson = value
        }
        if let value = dict["MetaData"] as? [String: String] {
            self.metaData = value
        }
        if let value = dict["ProjectId"] as? String {
            self.projectId = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateMemoryShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var autoUpdate: Bool?

    public var content: String?

    public var expirationTime: Int32?

    public var messagesJson: String?

    public var metaDataShrink: String?

    public var projectId: String?

    public var prompt: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.autoUpdate != nil {
            map["AutoUpdate"] = self.autoUpdate!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.expirationTime != nil {
            map["ExpirationTime"] = self.expirationTime!
        }
        if self.messagesJson != nil {
            map["MessagesJson"] = self.messagesJson!
        }
        if self.metaDataShrink != nil {
            map["MetaData"] = self.metaDataShrink!
        }
        if self.projectId != nil {
            map["ProjectId"] = self.projectId!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AutoUpdate"] as? Bool {
            self.autoUpdate = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["ExpirationTime"] as? Int32 {
            self.expirationTime = value
        }
        if let value = dict["MessagesJson"] as? String {
            self.messagesJson = value
        }
        if let value = dict["MetaData"] as? String {
            self.metaDataShrink = value
        }
        if let value = dict["ProjectId"] as? String {
            self.projectId = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateMemoryResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class MemoryNodes : Tea.TeaModel {
            public var content: String?

            public var event: String?

            public var memoryNodeId: String?

            public var oldContent: String?

            public override init() {
                super.init()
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
                if self.event != nil {
                    map["Event"] = self.event!
                }
                if self.memoryNodeId != nil {
                    map["MemoryNodeId"] = self.memoryNodeId!
                }
                if self.oldContent != nil {
                    map["OldContent"] = self.oldContent!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Content"] as? String {
                    self.content = value
                }
                if let value = dict["Event"] as? String {
                    self.event = value
                }
                if let value = dict["MemoryNodeId"] as? String {
                    self.memoryNodeId = value
                }
                if let value = dict["OldContent"] as? String {
                    self.oldContent = value
                }
            }
        }
        public var memoryNodes: [CreateMemoryResponseBody.Data.MemoryNodes]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.memoryNodes != nil {
                var tmp : [Any] = []
                for k in self.memoryNodes! {
                    tmp.append(k.toMap())
                }
                map["MemoryNodes"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["MemoryNodes"] as? [Any?] {
                var tmp : [CreateMemoryResponseBody.Data.MemoryNodes] = []
                for v in value {
                    if v != nil {
                        var model = CreateMemoryResponseBody.Data.MemoryNodes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.memoryNodes = tmp
            }
        }
    }
    public var code: String?

    public var data: CreateMemoryResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = CreateMemoryResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class CreateMemoryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateMemoryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateMemoryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateMmAppRequest : Tea.TeaModel {
    public class BindingConfig : Tea.TeaModel {
        public class Commands : Tea.TeaModel {
            public class Tools : Tea.TeaModel {
                public var toolId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.toolId != nil {
                        map["ToolId"] = self.toolId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ToolId"] as? String {
                        self.toolId = value
                    }
                }
            }
            public var domainCode: String?

            public var tools: [CreateMmAppRequest.BindingConfig.Commands.Tools]?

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
                if self.domainCode != nil {
                    map["DomainCode"] = self.domainCode!
                }
                if self.tools != nil {
                    var tmp : [Any] = []
                    for k in self.tools! {
                        tmp.append(k.toMap())
                    }
                    map["Tools"] = tmp
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DomainCode"] as? String {
                    self.domainCode = value
                }
                if let value = dict["Tools"] as? [Any?] {
                    var tmp : [CreateMmAppRequest.BindingConfig.Commands.Tools] = []
                    for v in value {
                        if v != nil {
                            var model = CreateMmAppRequest.BindingConfig.Commands.Tools()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.tools = tmp
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var commands: [CreateMmAppRequest.BindingConfig.Commands]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.commands != nil {
                var tmp : [Any] = []
                for k in self.commands! {
                    tmp.append(k.toMap())
                }
                map["Commands"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Commands"] as? [Any?] {
                var tmp : [CreateMmAppRequest.BindingConfig.Commands] = []
                for v in value {
                    if v != nil {
                        var model = CreateMmAppRequest.BindingConfig.Commands()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.commands = tmp
            }
        }
    }
    public class ConversationConfig : Tea.TeaModel {
        public var asrModel: String?

        public var openAsr: Bool?

        public var openTts: Bool?

        public var ttsModel: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.asrModel != nil {
                map["AsrModel"] = self.asrModel!
            }
            if self.openAsr != nil {
                map["OpenAsr"] = self.openAsr!
            }
            if self.openTts != nil {
                map["OpenTts"] = self.openTts!
            }
            if self.ttsModel != nil {
                map["TtsModel"] = self.ttsModel!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AsrModel"] as? String {
                self.asrModel = value
            }
            if let value = dict["OpenAsr"] as? Bool {
                self.openAsr = value
            }
            if let value = dict["OpenTts"] as? Bool {
                self.openTts = value
            }
            if let value = dict["TtsModel"] as? String {
                self.ttsModel = value
            }
        }
    }
    public class ModelConfig : Tea.TeaModel {
        public var appType: String?

        public var historyLimit: Int32?

        public var modelType: String?

        public var openWebSearch: Bool?

        public var textModal: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.appType != nil {
                map["AppType"] = self.appType!
            }
            if self.historyLimit != nil {
                map["HistoryLimit"] = self.historyLimit!
            }
            if self.modelType != nil {
                map["ModelType"] = self.modelType!
            }
            if self.openWebSearch != nil {
                map["OpenWebSearch"] = self.openWebSearch!
            }
            if self.textModal != nil {
                map["TextModal"] = self.textModal!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AppType"] as? String {
                self.appType = value
            }
            if let value = dict["HistoryLimit"] as? Int32 {
                self.historyLimit = value
            }
            if let value = dict["ModelType"] as? String {
                self.modelType = value
            }
            if let value = dict["OpenWebSearch"] as? Bool {
                self.openWebSearch = value
            }
            if let value = dict["TextModal"] as? String {
                self.textModal = value
            }
        }
    }
    public var appName: String?

    public var bindingConfig: CreateMmAppRequest.BindingConfig?

    public var conversationConfig: CreateMmAppRequest.ConversationConfig?

    public var modelConfig: CreateMmAppRequest.ModelConfig?

    public var prompt: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.bindingConfig?.validate()
        try self.conversationConfig?.validate()
        try self.modelConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.bindingConfig != nil {
            map["BindingConfig"] = self.bindingConfig?.toMap()
        }
        if self.conversationConfig != nil {
            map["ConversationConfig"] = self.conversationConfig?.toMap()
        }
        if self.modelConfig != nil {
            map["ModelConfig"] = self.modelConfig?.toMap()
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["BindingConfig"] as? [String: Any?] {
            var model = CreateMmAppRequest.BindingConfig()
            model.fromMap(value)
            self.bindingConfig = model
        }
        if let value = dict["ConversationConfig"] as? [String: Any?] {
            var model = CreateMmAppRequest.ConversationConfig()
            model.fromMap(value)
            self.conversationConfig = model
        }
        if let value = dict["ModelConfig"] as? [String: Any?] {
            var model = CreateMmAppRequest.ModelConfig()
            model.fromMap(value)
            self.modelConfig = model
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateMmAppShrinkRequest : Tea.TeaModel {
    public var appName: String?

    public var bindingConfigShrink: String?

    public var conversationConfigShrink: String?

    public var modelConfigShrink: String?

    public var prompt: String?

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
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.bindingConfigShrink != nil {
            map["BindingConfig"] = self.bindingConfigShrink!
        }
        if self.conversationConfigShrink != nil {
            map["ConversationConfig"] = self.conversationConfigShrink!
        }
        if self.modelConfigShrink != nil {
            map["ModelConfig"] = self.modelConfigShrink!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["BindingConfig"] as? String {
            self.bindingConfigShrink = value
        }
        if let value = dict["ConversationConfig"] as? String {
            self.conversationConfigShrink = value
        }
        if let value = dict["ModelConfig"] as? String {
            self.modelConfigShrink = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateMmAppResponseBody : Tea.TeaModel {
    public var appId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateMmAppResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateMmAppResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateMmAppResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateProfileRequest : Tea.TeaModel {
    public class Attributes : Tea.TeaModel {
        public var defaultValue: String?

        public var description_: String?

        public var immutable: Bool?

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
            if self.defaultValue != nil {
                map["DefaultValue"] = self.defaultValue!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.immutable != nil {
                map["Immutable"] = self.immutable!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DefaultValue"] as? String {
                self.defaultValue = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Immutable"] as? Bool {
                self.immutable = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
        }
    }
    public var appId: String?

    public var attributes: [CreateProfileRequest.Attributes]?

    public var description_: String?

    public var name: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.attributes != nil {
            var tmp : [Any] = []
            for k in self.attributes! {
                tmp.append(k.toMap())
            }
            map["Attributes"] = tmp
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Attributes"] as? [Any?] {
            var tmp : [CreateProfileRequest.Attributes] = []
            for v in value {
                if v != nil {
                    var model = CreateProfileRequest.Attributes()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.attributes = tmp
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateProfileShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var attributesShrink: String?

    public var description_: String?

    public var name: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.attributesShrink != nil {
            map["Attributes"] = self.attributesShrink!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Attributes"] as? String {
            self.attributesShrink = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateProfileResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var description_: String?

        public var name: String?

        public var schemaId: String?

        public override init() {
            super.init()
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
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.schemaId != nil {
                map["SchemaId"] = self.schemaId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["SchemaId"] as? String {
                self.schemaId = value
            }
        }
    }
    public var code: String?

    public var data: CreateProfileResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = CreateProfileResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class CreateProfileResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateProfileResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateProfileResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteCommandRequest : Tea.TeaModel {
    public var appId: String?

    public var domainCode: String?

    public var toolId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.toolId != nil {
            map["ToolId"] = self.toolId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["ToolId"] as? String {
            self.toolId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DeleteCommandResponseBody : Tea.TeaModel {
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

public class DeleteCommandResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteCommandResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteCommandResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteMemoryRequest : Tea.TeaModel {
    public var appId: String?

    public var memoryNodeId: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.memoryNodeId != nil {
            map["MemoryNodeId"] = self.memoryNodeId!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["MemoryNodeId"] as? String {
            self.memoryNodeId = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DeleteMemoryResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: DeleteMemoryResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = DeleteMemoryResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class DeleteMemoryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteMemoryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteMemoryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteMmAppRequest : Tea.TeaModel {
    public var appId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DeleteMmAppResponseBody : Tea.TeaModel {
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

public class DeleteMmAppResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteMmAppResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteMmAppResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteProfileRequest : Tea.TeaModel {
    public var appId: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DeleteProfileResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var description_: String?

        public var name: String?

        public var schemaId: String?

        public override init() {
            super.init()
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
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.schemaId != nil {
                map["SchemaId"] = self.schemaId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["SchemaId"] as? String {
                self.schemaId = value
            }
        }
    }
    public var code: String?

    public var data: DeleteProfileResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = DeleteProfileResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class DeleteProfileResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteProfileResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteProfileResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeCommandRequest : Tea.TeaModel {
    public var appId: String?

    public var domainCode: String?

    public var toolId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.toolId != nil {
            map["ToolId"] = self.toolId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["ToolId"] as? String {
            self.toolId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DescribeCommandResponseBody : Tea.TeaModel {
    public class ToolExamples : Tea.TeaModel {
        public var parameters: [String: String]?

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
            if self.parameters != nil {
                map["Parameters"] = self.parameters!
            }
            if self.query != nil {
                map["Query"] = self.query!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Parameters"] as? [String: String] {
                self.parameters = value
            }
            if let value = dict["Query"] as? String {
                self.query = value
            }
        }
    }
    public class ToolParams : Tea.TeaModel {
        public var paramDesc: String?

        public var paramExample: String?

        public var paramName: String?

        public var paramType: String?

        public var required_: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.paramDesc != nil {
                map["ParamDesc"] = self.paramDesc!
            }
            if self.paramExample != nil {
                map["ParamExample"] = self.paramExample!
            }
            if self.paramName != nil {
                map["ParamName"] = self.paramName!
            }
            if self.paramType != nil {
                map["ParamType"] = self.paramType!
            }
            if self.required_ != nil {
                map["Required"] = self.required_!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ParamDesc"] as? String {
                self.paramDesc = value
            }
            if let value = dict["ParamExample"] as? String {
                self.paramExample = value
            }
            if let value = dict["ParamName"] as? String {
                self.paramName = value
            }
            if let value = dict["ParamType"] as? String {
                self.paramType = value
            }
            if let value = dict["Required"] as? Bool {
                self.required_ = value
            }
        }
    }
    public var appId: String?

    public var createUserId: String?

    public var createUserName: String?

    public var description_: String?

    public var domainCode: String?

    public var domainName: String?

    public var gmtCreate: String?

    public var gmtModified: String?

    public var modifyUserId: String?

    public var modifyUserName: String?

    public var replyMode: String?

    public var requestId: String?

    public var toolExamples: [DescribeCommandResponseBody.ToolExamples]?

    public var toolId: String?

    public var toolName: String?

    public var toolParams: [DescribeCommandResponseBody.ToolParams]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.createUserId != nil {
            map["CreateUserId"] = self.createUserId!
        }
        if self.createUserName != nil {
            map["CreateUserName"] = self.createUserName!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.domainName != nil {
            map["DomainName"] = self.domainName!
        }
        if self.gmtCreate != nil {
            map["GmtCreate"] = self.gmtCreate!
        }
        if self.gmtModified != nil {
            map["GmtModified"] = self.gmtModified!
        }
        if self.modifyUserId != nil {
            map["ModifyUserId"] = self.modifyUserId!
        }
        if self.modifyUserName != nil {
            map["ModifyUserName"] = self.modifyUserName!
        }
        if self.replyMode != nil {
            map["ReplyMode"] = self.replyMode!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.toolExamples != nil {
            var tmp : [Any] = []
            for k in self.toolExamples! {
                tmp.append(k.toMap())
            }
            map["ToolExamples"] = tmp
        }
        if self.toolId != nil {
            map["ToolId"] = self.toolId!
        }
        if self.toolName != nil {
            map["ToolName"] = self.toolName!
        }
        if self.toolParams != nil {
            var tmp : [Any] = []
            for k in self.toolParams! {
                tmp.append(k.toMap())
            }
            map["ToolParams"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["CreateUserId"] as? String {
            self.createUserId = value
        }
        if let value = dict["CreateUserName"] as? String {
            self.createUserName = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["DomainName"] as? String {
            self.domainName = value
        }
        if let value = dict["GmtCreate"] as? String {
            self.gmtCreate = value
        }
        if let value = dict["GmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["ModifyUserId"] as? String {
            self.modifyUserId = value
        }
        if let value = dict["ModifyUserName"] as? String {
            self.modifyUserName = value
        }
        if let value = dict["ReplyMode"] as? String {
            self.replyMode = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ToolExamples"] as? [Any?] {
            var tmp : [DescribeCommandResponseBody.ToolExamples] = []
            for v in value {
                if v != nil {
                    var model = DescribeCommandResponseBody.ToolExamples()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolExamples = tmp
        }
        if let value = dict["ToolId"] as? String {
            self.toolId = value
        }
        if let value = dict["ToolName"] as? String {
            self.toolName = value
        }
        if let value = dict["ToolParams"] as? [Any?] {
            var tmp : [DescribeCommandResponseBody.ToolParams] = []
            for v in value {
                if v != nil {
                    var model = DescribeCommandResponseBody.ToolParams()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolParams = tmp
        }
    }
}

public class DescribeCommandResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeCommandResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeCommandResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeMmAppRequest : Tea.TeaModel {
    public var appId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DescribeMmAppResponseBody : Tea.TeaModel {
    public class AppConfig : Tea.TeaModel {
        public var enableTransition: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enableTransition != nil {
                map["EnableTransition"] = self.enableTransition!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["EnableTransition"] as? Bool {
                self.enableTransition = value
            }
        }
    }
    public class BindingConfig : Tea.TeaModel {
        public class Commands : Tea.TeaModel {
            public var domainCode: String?

            public var tools: [String]?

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
                if self.domainCode != nil {
                    map["DomainCode"] = self.domainCode!
                }
                if self.tools != nil {
                    map["Tools"] = self.tools!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DomainCode"] as? String {
                    self.domainCode = value
                }
                if let value = dict["Tools"] as? [String] {
                    self.tools = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public class Mcps : Tea.TeaModel {
            public var code: String?

            public var toolList: [String]?

            public override init() {
                super.init()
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
                if self.toolList != nil {
                    map["ToolList"] = self.toolList!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Code"] as? String {
                    self.code = value
                }
                if let value = dict["ToolList"] as? [String] {
                    self.toolList = value
                }
            }
        }
        public class RagConfig : Tea.TeaModel {
            public var enableSearch: String?

            public var knowledgeBaseCodeList: [String]?

            public var promptStrategy: String?

            public var rankWeights: [String: Double]?

            public var retrieveMaxLength: Int32?

            public var topK: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enableSearch != nil {
                    map["EnableSearch"] = self.enableSearch!
                }
                if self.knowledgeBaseCodeList != nil {
                    map["KnowledgeBaseCodeList"] = self.knowledgeBaseCodeList!
                }
                if self.promptStrategy != nil {
                    map["PromptStrategy"] = self.promptStrategy!
                }
                if self.rankWeights != nil {
                    map["RankWeights"] = self.rankWeights!
                }
                if self.retrieveMaxLength != nil {
                    map["RetrieveMaxLength"] = self.retrieveMaxLength!
                }
                if self.topK != nil {
                    map["TopK"] = self.topK!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["EnableSearch"] as? String {
                    self.enableSearch = value
                }
                if let value = dict["KnowledgeBaseCodeList"] as? [String] {
                    self.knowledgeBaseCodeList = value
                }
                if let value = dict["PromptStrategy"] as? String {
                    self.promptStrategy = value
                }
                if let value = dict["RankWeights"] as? [String: Double] {
                    self.rankWeights = value
                }
                if let value = dict["RetrieveMaxLength"] as? Int32 {
                    self.retrieveMaxLength = value
                }
                if let value = dict["TopK"] as? Int32 {
                    self.topK = value
                }
            }
        }
        public var commands: [DescribeMmAppResponseBody.BindingConfig.Commands]?

        public var mcps: [DescribeMmAppResponseBody.BindingConfig.Mcps]?

        public var ragConfig: DescribeMmAppResponseBody.BindingConfig.RagConfig?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.ragConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.commands != nil {
                var tmp : [Any] = []
                for k in self.commands! {
                    tmp.append(k.toMap())
                }
                map["Commands"] = tmp
            }
            if self.mcps != nil {
                var tmp : [Any] = []
                for k in self.mcps! {
                    tmp.append(k.toMap())
                }
                map["Mcps"] = tmp
            }
            if self.ragConfig != nil {
                map["RagConfig"] = self.ragConfig?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Commands"] as? [Any?] {
                var tmp : [DescribeMmAppResponseBody.BindingConfig.Commands] = []
                for v in value {
                    if v != nil {
                        var model = DescribeMmAppResponseBody.BindingConfig.Commands()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.commands = tmp
            }
            if let value = dict["Mcps"] as? [Any?] {
                var tmp : [DescribeMmAppResponseBody.BindingConfig.Mcps] = []
                for v in value {
                    if v != nil {
                        var model = DescribeMmAppResponseBody.BindingConfig.Mcps()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mcps = tmp
            }
            if let value = dict["RagConfig"] as? [String: Any?] {
                var model = DescribeMmAppResponseBody.BindingConfig.RagConfig()
                model.fromMap(value)
                self.ragConfig = model
            }
        }
    }
    public class ConversationConfig : Tea.TeaModel {
        public var asrModel: String?

        public var openAsr: Bool?

        public var openTts: Bool?

        public var ttsModel: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.asrModel != nil {
                map["AsrModel"] = self.asrModel!
            }
            if self.openAsr != nil {
                map["OpenAsr"] = self.openAsr!
            }
            if self.openTts != nil {
                map["OpenTts"] = self.openTts!
            }
            if self.ttsModel != nil {
                map["TtsModel"] = self.ttsModel!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AsrModel"] as? String {
                self.asrModel = value
            }
            if let value = dict["OpenAsr"] as? Bool {
                self.openAsr = value
            }
            if let value = dict["OpenTts"] as? Bool {
                self.openTts = value
            }
            if let value = dict["TtsModel"] as? String {
                self.ttsModel = value
            }
        }
    }
    public class ModelConfig : Tea.TeaModel {
        public class FunctionCalling : Tea.TeaModel {
            public class Function : Tea.TeaModel {
                public class Parameters : Tea.TeaModel {
                    public var properties: [String: ModelConfigFunctionCallingFunctionParametersPropertiesValue]?

                    public var required_: [String]?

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
                        if self.properties != nil {
                            var tmp : [String: Any] = [:]
                            for (k, v) in self.properties! {
                                tmp[k] = v.toMap()
                            }
                            map["Properties"] = tmp
                        }
                        if self.required_ != nil {
                            map["Required"] = self.required_!
                        }
                        if self.type != nil {
                            map["Type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Properties"] as? [String: Any?] {
                            var tmp : [String: ModelConfigFunctionCallingFunctionParametersPropertiesValue] = [:]
                            for (k, v) in value {
                                if v != nil {
                                    var model = ModelConfigFunctionCallingFunctionParametersPropertiesValue()
                                    model.fromMap(v as? [String: Any?])
                                    tmp[k] = model
                                }
                            }
                            self.properties = tmp
                        }
                        if let value = dict["Required"] as? [String] {
                            self.required_ = value
                        }
                        if let value = dict["Type"] as? String {
                            self.type = value
                        }
                    }
                }
                public var description_: String?

                public var name: String?

                public var parameters: DescribeMmAppResponseBody.ModelConfig.FunctionCalling.Function.Parameters?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.parameters?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.description_ != nil {
                        map["Description"] = self.description_!
                    }
                    if self.name != nil {
                        map["Name"] = self.name!
                    }
                    if self.parameters != nil {
                        map["Parameters"] = self.parameters?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["Name"] as? String {
                        self.name = value
                    }
                    if let value = dict["Parameters"] as? [String: Any?] {
                        var model = DescribeMmAppResponseBody.ModelConfig.FunctionCalling.Function.Parameters()
                        model.fromMap(value)
                        self.parameters = model
                    }
                }
            }
            public var function: DescribeMmAppResponseBody.ModelConfig.FunctionCalling.Function?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.function?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.function != nil {
                    map["Function"] = self.function?.toMap()
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Function"] as? [String: Any?] {
                    var model = DescribeMmAppResponseBody.ModelConfig.FunctionCalling.Function()
                    model.fromMap(value)
                    self.function = model
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public class McpServers : Tea.TeaModel {
            public var allowedTools: [String]?

            public var authorization: String?

            public var headers: [String: String]?

            public var serverLabel: String?

            public var serverUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allowedTools != nil {
                    map["AllowedTools"] = self.allowedTools!
                }
                if self.authorization != nil {
                    map["Authorization"] = self.authorization!
                }
                if self.headers != nil {
                    map["Headers"] = self.headers!
                }
                if self.serverLabel != nil {
                    map["ServerLabel"] = self.serverLabel!
                }
                if self.serverUrl != nil {
                    map["ServerUrl"] = self.serverUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllowedTools"] as? [String] {
                    self.allowedTools = value
                }
                if let value = dict["Authorization"] as? String {
                    self.authorization = value
                }
                if let value = dict["Headers"] as? [String: String] {
                    self.headers = value
                }
                if let value = dict["ServerLabel"] as? String {
                    self.serverLabel = value
                }
                if let value = dict["ServerUrl"] as? String {
                    self.serverUrl = value
                }
            }
        }
        public class UserPromptParams : Tea.TeaModel {
            public var defaultValue: String?

            public var description_: String?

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
                    map["DefaultValue"] = self.defaultValue!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DefaultValue"] as? String {
                    self.defaultValue = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public class UserQueryParams : Tea.TeaModel {
            public var defaultValue: String?

            public var description_: String?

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
                    map["DefaultValue"] = self.defaultValue!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DefaultValue"] as? String {
                    self.defaultValue = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var audioModel: String?

        public var enableIntentRecognize: Bool?

        public var enableTransition: Bool?

        public var functionCalling: [DescribeMmAppResponseBody.ModelConfig.FunctionCalling]?

        public var historyLimit: Int32?

        public var intentOnlySwitch: Bool?

        public var language: String?

        public var mcpServers: [DescribeMmAppResponseBody.ModelConfig.McpServers]?

        public var modelType: String?

        public var openFunctionCalling: Bool?

        public var openMcp: Bool?

        public var openMemory: Bool?

        public var openWebSearch: Bool?

        public var searchModel: String?

        public var searchStrategy: String?

        public var textModal: String?

        public var userPromptParams: [DescribeMmAppResponseBody.ModelConfig.UserPromptParams]?

        public var userQueryParams: [DescribeMmAppResponseBody.ModelConfig.UserQueryParams]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.audioModel != nil {
                map["AudioModel"] = self.audioModel!
            }
            if self.enableIntentRecognize != nil {
                map["EnableIntentRecognize"] = self.enableIntentRecognize!
            }
            if self.enableTransition != nil {
                map["EnableTransition"] = self.enableTransition!
            }
            if self.functionCalling != nil {
                var tmp : [Any] = []
                for k in self.functionCalling! {
                    tmp.append(k.toMap())
                }
                map["FunctionCalling"] = tmp
            }
            if self.historyLimit != nil {
                map["HistoryLimit"] = self.historyLimit!
            }
            if self.intentOnlySwitch != nil {
                map["IntentOnlySwitch"] = self.intentOnlySwitch!
            }
            if self.language != nil {
                map["Language"] = self.language!
            }
            if self.mcpServers != nil {
                var tmp : [Any] = []
                for k in self.mcpServers! {
                    tmp.append(k.toMap())
                }
                map["McpServers"] = tmp
            }
            if self.modelType != nil {
                map["ModelType"] = self.modelType!
            }
            if self.openFunctionCalling != nil {
                map["OpenFunctionCalling"] = self.openFunctionCalling!
            }
            if self.openMcp != nil {
                map["OpenMcp"] = self.openMcp!
            }
            if self.openMemory != nil {
                map["OpenMemory"] = self.openMemory!
            }
            if self.openWebSearch != nil {
                map["OpenWebSearch"] = self.openWebSearch!
            }
            if self.searchModel != nil {
                map["SearchModel"] = self.searchModel!
            }
            if self.searchStrategy != nil {
                map["SearchStrategy"] = self.searchStrategy!
            }
            if self.textModal != nil {
                map["TextModal"] = self.textModal!
            }
            if self.userPromptParams != nil {
                var tmp : [Any] = []
                for k in self.userPromptParams! {
                    tmp.append(k.toMap())
                }
                map["UserPromptParams"] = tmp
            }
            if self.userQueryParams != nil {
                var tmp : [Any] = []
                for k in self.userQueryParams! {
                    tmp.append(k.toMap())
                }
                map["UserQueryParams"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AudioModel"] as? String {
                self.audioModel = value
            }
            if let value = dict["EnableIntentRecognize"] as? Bool {
                self.enableIntentRecognize = value
            }
            if let value = dict["EnableTransition"] as? Bool {
                self.enableTransition = value
            }
            if let value = dict["FunctionCalling"] as? [Any?] {
                var tmp : [DescribeMmAppResponseBody.ModelConfig.FunctionCalling] = []
                for v in value {
                    if v != nil {
                        var model = DescribeMmAppResponseBody.ModelConfig.FunctionCalling()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.functionCalling = tmp
            }
            if let value = dict["HistoryLimit"] as? Int32 {
                self.historyLimit = value
            }
            if let value = dict["IntentOnlySwitch"] as? Bool {
                self.intentOnlySwitch = value
            }
            if let value = dict["Language"] as? String {
                self.language = value
            }
            if let value = dict["McpServers"] as? [Any?] {
                var tmp : [DescribeMmAppResponseBody.ModelConfig.McpServers] = []
                for v in value {
                    if v != nil {
                        var model = DescribeMmAppResponseBody.ModelConfig.McpServers()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mcpServers = tmp
            }
            if let value = dict["ModelType"] as? String {
                self.modelType = value
            }
            if let value = dict["OpenFunctionCalling"] as? Bool {
                self.openFunctionCalling = value
            }
            if let value = dict["OpenMcp"] as? Bool {
                self.openMcp = value
            }
            if let value = dict["OpenMemory"] as? Bool {
                self.openMemory = value
            }
            if let value = dict["OpenWebSearch"] as? Bool {
                self.openWebSearch = value
            }
            if let value = dict["SearchModel"] as? String {
                self.searchModel = value
            }
            if let value = dict["SearchStrategy"] as? String {
                self.searchStrategy = value
            }
            if let value = dict["TextModal"] as? String {
                self.textModal = value
            }
            if let value = dict["UserPromptParams"] as? [Any?] {
                var tmp : [DescribeMmAppResponseBody.ModelConfig.UserPromptParams] = []
                for v in value {
                    if v != nil {
                        var model = DescribeMmAppResponseBody.ModelConfig.UserPromptParams()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.userPromptParams = tmp
            }
            if let value = dict["UserQueryParams"] as? [Any?] {
                var tmp : [DescribeMmAppResponseBody.ModelConfig.UserQueryParams] = []
                for v in value {
                    if v != nil {
                        var model = DescribeMmAppResponseBody.ModelConfig.UserQueryParams()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.userQueryParams = tmp
            }
        }
    }
    public var appConfig: DescribeMmAppResponseBody.AppConfig?

    public var appId: String?

    public var appName: String?

    public var bindingConfig: DescribeMmAppResponseBody.BindingConfig?

    public var conversationConfig: DescribeMmAppResponseBody.ConversationConfig?

    public var createUserId: String?

    public var createUserName: String?

    public var gmtCreate: String?

    public var gmtModified: String?

    public var modelConfig: DescribeMmAppResponseBody.ModelConfig?

    public var modifyUserId: String?

    public var modifyUserName: String?

    public var prompt: String?

    public var publishVersion: Int64?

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
        try self.appConfig?.validate()
        try self.bindingConfig?.validate()
        try self.conversationConfig?.validate()
        try self.modelConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appConfig != nil {
            map["AppConfig"] = self.appConfig?.toMap()
        }
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.bindingConfig != nil {
            map["BindingConfig"] = self.bindingConfig?.toMap()
        }
        if self.conversationConfig != nil {
            map["ConversationConfig"] = self.conversationConfig?.toMap()
        }
        if self.createUserId != nil {
            map["CreateUserId"] = self.createUserId!
        }
        if self.createUserName != nil {
            map["CreateUserName"] = self.createUserName!
        }
        if self.gmtCreate != nil {
            map["GmtCreate"] = self.gmtCreate!
        }
        if self.gmtModified != nil {
            map["GmtModified"] = self.gmtModified!
        }
        if self.modelConfig != nil {
            map["ModelConfig"] = self.modelConfig?.toMap()
        }
        if self.modifyUserId != nil {
            map["ModifyUserId"] = self.modifyUserId!
        }
        if self.modifyUserName != nil {
            map["ModifyUserName"] = self.modifyUserName!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.publishVersion != nil {
            map["PublishVersion"] = self.publishVersion!
        }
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
        if let value = dict["AppConfig"] as? [String: Any?] {
            var model = DescribeMmAppResponseBody.AppConfig()
            model.fromMap(value)
            self.appConfig = model
        }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["BindingConfig"] as? [String: Any?] {
            var model = DescribeMmAppResponseBody.BindingConfig()
            model.fromMap(value)
            self.bindingConfig = model
        }
        if let value = dict["ConversationConfig"] as? [String: Any?] {
            var model = DescribeMmAppResponseBody.ConversationConfig()
            model.fromMap(value)
            self.conversationConfig = model
        }
        if let value = dict["CreateUserId"] as? String {
            self.createUserId = value
        }
        if let value = dict["CreateUserName"] as? String {
            self.createUserName = value
        }
        if let value = dict["GmtCreate"] as? String {
            self.gmtCreate = value
        }
        if let value = dict["GmtModified"] as? String {
            self.gmtModified = value
        }
        if let value = dict["ModelConfig"] as? [String: Any?] {
            var model = DescribeMmAppResponseBody.ModelConfig()
            model.fromMap(value)
            self.modelConfig = model
        }
        if let value = dict["ModifyUserId"] as? String {
            self.modifyUserId = value
        }
        if let value = dict["ModifyUserName"] as? String {
            self.modifyUserName = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["PublishVersion"] as? Int64 {
            self.publishVersion = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class DescribeMmAppResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeMmAppResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DescribeMmAppResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DevicePageRequest : Tea.TeaModel {
    public var appId: String?

    public var deviceName: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.deviceName != nil {
            map["DeviceName"] = self.deviceName!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DeviceName"] as? String {
            self.deviceName = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DevicePageResponseBody : Tea.TeaModel {
    public class DeviceList : Tea.TeaModel {
        public var activeTime: String?

        public var aliyunUid: String?

        public var appId: String?

        public var dailyCount: Int32?

        public var deviceName: String?

        public var orderType: Int32?

        public var status: Int32?

        public var subAliyunUid: String?

        public var totalCount: Int32?

        public var userActiveTime: String?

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
            if self.activeTime != nil {
                map["ActiveTime"] = self.activeTime!
            }
            if self.aliyunUid != nil {
                map["AliyunUid"] = self.aliyunUid!
            }
            if self.appId != nil {
                map["AppId"] = self.appId!
            }
            if self.dailyCount != nil {
                map["DailyCount"] = self.dailyCount!
            }
            if self.deviceName != nil {
                map["DeviceName"] = self.deviceName!
            }
            if self.orderType != nil {
                map["OrderType"] = self.orderType!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.subAliyunUid != nil {
                map["SubAliyunUid"] = self.subAliyunUid!
            }
            if self.totalCount != nil {
                map["TotalCount"] = self.totalCount!
            }
            if self.userActiveTime != nil {
                map["UserActiveTime"] = self.userActiveTime!
            }
            if self.workspaceId != nil {
                map["WorkspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ActiveTime"] as? String {
                self.activeTime = value
            }
            if let value = dict["AliyunUid"] as? String {
                self.aliyunUid = value
            }
            if let value = dict["AppId"] as? String {
                self.appId = value
            }
            if let value = dict["DailyCount"] as? Int32 {
                self.dailyCount = value
            }
            if let value = dict["DeviceName"] as? String {
                self.deviceName = value
            }
            if let value = dict["OrderType"] as? Int32 {
                self.orderType = value
            }
            if let value = dict["Status"] as? Int32 {
                self.status = value
            }
            if let value = dict["SubAliyunUid"] as? String {
                self.subAliyunUid = value
            }
            if let value = dict["TotalCount"] as? Int32 {
                self.totalCount = value
            }
            if let value = dict["UserActiveTime"] as? String {
                self.userActiveTime = value
            }
            if let value = dict["WorkspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var deviceList: [DevicePageResponseBody.DeviceList]?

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
        if self.deviceList != nil {
            var tmp : [Any] = []
            for k in self.deviceList! {
                tmp.append(k.toMap())
            }
            map["DeviceList"] = tmp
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
        if let value = dict["DeviceList"] as? [Any?] {
            var tmp : [DevicePageResponseBody.DeviceList] = []
            for v in value {
                if v != nil {
                    var model = DevicePageResponseBody.DeviceList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.deviceList = tmp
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

public class DevicePageResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DevicePageResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DevicePageResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeviceUpdateRequest : Tea.TeaModel {
    public var appId: String?

    public var deviceName: String?

    public var remark: String?

    public var status: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.deviceName != nil {
            map["DeviceName"] = self.deviceName!
        }
        if self.remark != nil {
            map["Remark"] = self.remark!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DeviceName"] as? String {
            self.deviceName = value
        }
        if let value = dict["Remark"] as? String {
            self.remark = value
        }
        if let value = dict["Status"] as? Int32 {
            self.status = value
        }
    }
}

public class DeviceUpdateResponseBody : Tea.TeaModel {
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

public class DeviceUpdateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeviceUpdateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeviceUpdateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class InterruptForArbitrationRequest : Tea.TeaModel {
    public class Interrupt : Tea.TeaModel {
        public var submit: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.submit != nil {
                map["Submit"] = self.submit!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Submit"] as? Bool {
                self.submit = value
            }
        }
    }
    public var appId: String?

    public var chatId: String?

    public var hubRequestId: String?

    public var interrupt: InterruptForArbitrationRequest.Interrupt?

    public var sessionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.interrupt?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.chatId != nil {
            map["ChatId"] = self.chatId!
        }
        if self.hubRequestId != nil {
            map["HubRequestId"] = self.hubRequestId!
        }
        if self.interrupt != nil {
            map["Interrupt"] = self.interrupt?.toMap()
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["ChatId"] as? String {
            self.chatId = value
        }
        if let value = dict["HubRequestId"] as? String {
            self.hubRequestId = value
        }
        if let value = dict["Interrupt"] as? [String: Any?] {
            var model = InterruptForArbitrationRequest.Interrupt()
            model.fromMap(value)
            self.interrupt = model
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
    }
}

public class InterruptForArbitrationShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var chatId: String?

    public var hubRequestId: String?

    public var interruptShrink: String?

    public var sessionId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.chatId != nil {
            map["ChatId"] = self.chatId!
        }
        if self.hubRequestId != nil {
            map["HubRequestId"] = self.hubRequestId!
        }
        if self.interruptShrink != nil {
            map["Interrupt"] = self.interruptShrink!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["ChatId"] as? String {
            self.chatId = value
        }
        if let value = dict["HubRequestId"] as? String {
            self.hubRequestId = value
        }
        if let value = dict["Interrupt"] as? String {
            self.interruptShrink = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
    }
}

public class InterruptForArbitrationResponseBody : Tea.TeaModel {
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
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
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
    }
}

public class InterruptForArbitrationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: InterruptForArbitrationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = InterruptForArbitrationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListCommandRequest : Tea.TeaModel {
    public var appId: String?

    public var domainCode: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var toolName: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.toolName != nil {
            map["ToolName"] = self.toolName!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ToolName"] as? String {
            self.toolName = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListCommandResponseBody : Tea.TeaModel {
    public class ToolInfoList : Tea.TeaModel {
        public class ToolExamples : Tea.TeaModel {
            public var parameters: [String: Any]?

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
                if self.parameters != nil {
                    map["Parameters"] = self.parameters!
                }
                if self.query != nil {
                    map["Query"] = self.query!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Parameters"] as? [String: Any] {
                    self.parameters = value
                }
                if let value = dict["Query"] as? String {
                    self.query = value
                }
            }
        }
        public class ToolParams : Tea.TeaModel {
            public var paramDesc: String?

            public var paramExample: String?

            public var paramName: String?

            public var paramType: String?

            public var required_: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.paramDesc != nil {
                    map["ParamDesc"] = self.paramDesc!
                }
                if self.paramExample != nil {
                    map["ParamExample"] = self.paramExample!
                }
                if self.paramName != nil {
                    map["ParamName"] = self.paramName!
                }
                if self.paramType != nil {
                    map["ParamType"] = self.paramType!
                }
                if self.required_ != nil {
                    map["Required"] = self.required_!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ParamDesc"] as? String {
                    self.paramDesc = value
                }
                if let value = dict["ParamExample"] as? String {
                    self.paramExample = value
                }
                if let value = dict["ParamName"] as? String {
                    self.paramName = value
                }
                if let value = dict["ParamType"] as? String {
                    self.paramType = value
                }
                if let value = dict["Required"] as? Bool {
                    self.required_ = value
                }
            }
        }
        public var appId: String?

        public var createUserId: String?

        public var createUserName: String?

        public var description_: String?

        public var domainCode: String?

        public var domainName: String?

        public var gmtCreate: String?

        public var gmtModified: String?

        public var modifyUserId: String?

        public var modifyUserName: String?

        public var replyMode: String?

        public var toolExamples: [ListCommandResponseBody.ToolInfoList.ToolExamples]?

        public var toolId: String?

        public var toolName: String?

        public var toolParams: [ListCommandResponseBody.ToolInfoList.ToolParams]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.appId != nil {
                map["AppId"] = self.appId!
            }
            if self.createUserId != nil {
                map["CreateUserId"] = self.createUserId!
            }
            if self.createUserName != nil {
                map["CreateUserName"] = self.createUserName!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.domainCode != nil {
                map["DomainCode"] = self.domainCode!
            }
            if self.domainName != nil {
                map["DomainName"] = self.domainName!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.modifyUserId != nil {
                map["ModifyUserId"] = self.modifyUserId!
            }
            if self.modifyUserName != nil {
                map["ModifyUserName"] = self.modifyUserName!
            }
            if self.replyMode != nil {
                map["ReplyMode"] = self.replyMode!
            }
            if self.toolExamples != nil {
                var tmp : [Any] = []
                for k in self.toolExamples! {
                    tmp.append(k.toMap())
                }
                map["ToolExamples"] = tmp
            }
            if self.toolId != nil {
                map["ToolId"] = self.toolId!
            }
            if self.toolName != nil {
                map["ToolName"] = self.toolName!
            }
            if self.toolParams != nil {
                var tmp : [Any] = []
                for k in self.toolParams! {
                    tmp.append(k.toMap())
                }
                map["ToolParams"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AppId"] as? String {
                self.appId = value
            }
            if let value = dict["CreateUserId"] as? String {
                self.createUserId = value
            }
            if let value = dict["CreateUserName"] as? String {
                self.createUserName = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["DomainCode"] as? String {
                self.domainCode = value
            }
            if let value = dict["DomainName"] as? String {
                self.domainName = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["ModifyUserId"] as? String {
                self.modifyUserId = value
            }
            if let value = dict["ModifyUserName"] as? String {
                self.modifyUserName = value
            }
            if let value = dict["ReplyMode"] as? String {
                self.replyMode = value
            }
            if let value = dict["ToolExamples"] as? [Any?] {
                var tmp : [ListCommandResponseBody.ToolInfoList.ToolExamples] = []
                for v in value {
                    if v != nil {
                        var model = ListCommandResponseBody.ToolInfoList.ToolExamples()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.toolExamples = tmp
            }
            if let value = dict["ToolId"] as? String {
                self.toolId = value
            }
            if let value = dict["ToolName"] as? String {
                self.toolName = value
            }
            if let value = dict["ToolParams"] as? [Any?] {
                var tmp : [ListCommandResponseBody.ToolInfoList.ToolParams] = []
                for v in value {
                    if v != nil {
                        var model = ListCommandResponseBody.ToolInfoList.ToolParams()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.toolParams = tmp
            }
        }
    }
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var toolInfoList: [ListCommandResponseBody.ToolInfoList]?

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
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.toolInfoList != nil {
            var tmp : [Any] = []
            for k in self.toolInfoList! {
                tmp.append(k.toMap())
            }
            map["ToolInfoList"] = tmp
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ToolInfoList"] as? [Any?] {
            var tmp : [ListCommandResponseBody.ToolInfoList] = []
            for v in value {
                if v != nil {
                    var model = ListCommandResponseBody.ToolInfoList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolInfoList = tmp
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListCommandResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListCommandResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListCommandResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListDomainRequest : Tea.TeaModel {
    public var appId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class ListDomainResponseBody : Tea.TeaModel {
    public class DomainInfoList : Tea.TeaModel {
        public class ToolList : Tea.TeaModel {
            public var toolCode: String?

            public var toolName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.toolCode != nil {
                    map["ToolCode"] = self.toolCode!
                }
                if self.toolName != nil {
                    map["ToolName"] = self.toolName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ToolCode"] as? String {
                    self.toolCode = value
                }
                if let value = dict["ToolName"] as? String {
                    self.toolName = value
                }
            }
        }
        public var domainCode: String?

        public var domainName: String?

        public var toolCount: Int32?

        public var toolList: [ListDomainResponseBody.DomainInfoList.ToolList]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.domainCode != nil {
                map["DomainCode"] = self.domainCode!
            }
            if self.domainName != nil {
                map["DomainName"] = self.domainName!
            }
            if self.toolCount != nil {
                map["ToolCount"] = self.toolCount!
            }
            if self.toolList != nil {
                var tmp : [Any] = []
                for k in self.toolList! {
                    tmp.append(k.toMap())
                }
                map["ToolList"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DomainCode"] as? String {
                self.domainCode = value
            }
            if let value = dict["DomainName"] as? String {
                self.domainName = value
            }
            if let value = dict["ToolCount"] as? Int32 {
                self.toolCount = value
            }
            if let value = dict["ToolList"] as? [Any?] {
                var tmp : [ListDomainResponseBody.DomainInfoList.ToolList] = []
                for v in value {
                    if v != nil {
                        var model = ListDomainResponseBody.DomainInfoList.ToolList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.toolList = tmp
            }
        }
    }
    public var domainInfoList: [ListDomainResponseBody.DomainInfoList]?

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
        if self.domainInfoList != nil {
            var tmp : [Any] = []
            for k in self.domainInfoList! {
                tmp.append(k.toMap())
            }
            map["DomainInfoList"] = tmp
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
        if let value = dict["DomainInfoList"] as? [Any?] {
            var tmp : [ListDomainResponseBody.DomainInfoList] = []
            for v in value {
                if v != nil {
                    var model = ListDomainResponseBody.DomainInfoList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.domainInfoList = tmp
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

public class ListDomainResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListDomainResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListDomainResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListMmAppRequest : Tea.TeaModel {
    public var keyword: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var status: Int32?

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
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["Status"] as? Int32 {
            self.status = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListMmAppResponseBody : Tea.TeaModel {
    public class AppInfoList : Tea.TeaModel {
        public class ConversationConfig : Tea.TeaModel {
            public var asrModel: String?

            public var openAsr: Bool?

            public var openTts: Bool?

            public var ttsModel: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.asrModel != nil {
                    map["AsrModel"] = self.asrModel!
                }
                if self.openAsr != nil {
                    map["OpenAsr"] = self.openAsr!
                }
                if self.openTts != nil {
                    map["OpenTts"] = self.openTts!
                }
                if self.ttsModel != nil {
                    map["TtsModel"] = self.ttsModel!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AsrModel"] as? String {
                    self.asrModel = value
                }
                if let value = dict["OpenAsr"] as? Bool {
                    self.openAsr = value
                }
                if let value = dict["OpenTts"] as? Bool {
                    self.openTts = value
                }
                if let value = dict["TtsModel"] as? String {
                    self.ttsModel = value
                }
            }
        }
        public class ModelConfig : Tea.TeaModel {
            public class FunctionCalling : Tea.TeaModel {
                public class Function : Tea.TeaModel {
                    public class Parameters : Tea.TeaModel {
                        public var properties: [String: AppInfoListModelConfigFunctionCallingFunctionParametersPropertiesValue]?

                        public var required_: String?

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
                            if self.properties != nil {
                                var tmp : [String: Any] = [:]
                                for (k, v) in self.properties! {
                                    tmp[k] = v.toMap()
                                }
                                map["Properties"] = tmp
                            }
                            if self.required_ != nil {
                                map["Required"] = self.required_!
                            }
                            if self.type != nil {
                                map["Type"] = self.type!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Properties"] as? [String: Any?] {
                                var tmp : [String: AppInfoListModelConfigFunctionCallingFunctionParametersPropertiesValue] = [:]
                                for (k, v) in value {
                                    if v != nil {
                                        var model = AppInfoListModelConfigFunctionCallingFunctionParametersPropertiesValue()
                                        model.fromMap(v as? [String: Any?])
                                        tmp[k] = model
                                    }
                                }
                                self.properties = tmp
                            }
                            if let value = dict["Required"] as? String {
                                self.required_ = value
                            }
                            if let value = dict["Type"] as? String {
                                self.type = value
                            }
                        }
                    }
                    public var description_: String?

                    public var name: String?

                    public var parameters: ListMmAppResponseBody.AppInfoList.ModelConfig.FunctionCalling.Function.Parameters?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.parameters?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.description_ != nil {
                            map["Description"] = self.description_!
                        }
                        if self.name != nil {
                            map["Name"] = self.name!
                        }
                        if self.parameters != nil {
                            map["Parameters"] = self.parameters?.toMap()
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Description"] as? String {
                            self.description_ = value
                        }
                        if let value = dict["Name"] as? String {
                            self.name = value
                        }
                        if let value = dict["Parameters"] as? [String: Any?] {
                            var model = ListMmAppResponseBody.AppInfoList.ModelConfig.FunctionCalling.Function.Parameters()
                            model.fromMap(value)
                            self.parameters = model
                        }
                    }
                }
                public var function: ListMmAppResponseBody.AppInfoList.ModelConfig.FunctionCalling.Function?

                public var type: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.function?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.function != nil {
                        map["Function"] = self.function?.toMap()
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Function"] as? [String: Any?] {
                        var model = ListMmAppResponseBody.AppInfoList.ModelConfig.FunctionCalling.Function()
                        model.fromMap(value)
                        self.function = model
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public class McpServers : Tea.TeaModel {
                public var allowedTools: [String]?

                public var authorization: String?

                public var headers: [String: String]?

                public var serverLabel: String?

                public var serverUrl: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.allowedTools != nil {
                        map["AllowedTools"] = self.allowedTools!
                    }
                    if self.authorization != nil {
                        map["Authorization"] = self.authorization!
                    }
                    if self.headers != nil {
                        map["Headers"] = self.headers!
                    }
                    if self.serverLabel != nil {
                        map["ServerLabel"] = self.serverLabel!
                    }
                    if self.serverUrl != nil {
                        map["ServerUrl"] = self.serverUrl!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AllowedTools"] as? [String] {
                        self.allowedTools = value
                    }
                    if let value = dict["Authorization"] as? String {
                        self.authorization = value
                    }
                    if let value = dict["Headers"] as? [String: String] {
                        self.headers = value
                    }
                    if let value = dict["ServerLabel"] as? String {
                        self.serverLabel = value
                    }
                    if let value = dict["ServerUrl"] as? String {
                        self.serverUrl = value
                    }
                }
            }
            public class UserPromptParams : Tea.TeaModel {
                public var defaultValue: String?

                public var description_: String?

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
                        map["DefaultValue"] = self.defaultValue!
                    }
                    if self.description_ != nil {
                        map["Description"] = self.description_!
                    }
                    if self.name != nil {
                        map["Name"] = self.name!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["DefaultValue"] as? String {
                        self.defaultValue = value
                    }
                    if let value = dict["Description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["Name"] as? String {
                        self.name = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public class UserQueryParams : Tea.TeaModel {
                public var defaultValue: String?

                public var description_: String?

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
                        map["DefaultValue"] = self.defaultValue!
                    }
                    if self.description_ != nil {
                        map["Description"] = self.description_!
                    }
                    if self.name != nil {
                        map["Name"] = self.name!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["DefaultValue"] as? String {
                        self.defaultValue = value
                    }
                    if let value = dict["Description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["Name"] as? String {
                        self.name = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public var audioModel: String?

            public var enableIntentRecognize: Bool?

            public var enableTransition: Bool?

            public var functionCalling: [ListMmAppResponseBody.AppInfoList.ModelConfig.FunctionCalling]?

            public var historyLimit: String?

            public var intentOnlySwitch: Bool?

            public var language: String?

            public var mcpServers: [ListMmAppResponseBody.AppInfoList.ModelConfig.McpServers]?

            public var modelType: String?

            public var openFunctionCalling: Bool?

            public var openMcp: Bool?

            public var openMemory: Bool?

            public var openWebSearch: Bool?

            public var searchModel: String?

            public var searchStrategy: String?

            public var textModal: String?

            public var userPromptParams: [ListMmAppResponseBody.AppInfoList.ModelConfig.UserPromptParams]?

            public var userQueryParams: [ListMmAppResponseBody.AppInfoList.ModelConfig.UserQueryParams]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.audioModel != nil {
                    map["AudioModel"] = self.audioModel!
                }
                if self.enableIntentRecognize != nil {
                    map["EnableIntentRecognize"] = self.enableIntentRecognize!
                }
                if self.enableTransition != nil {
                    map["EnableTransition"] = self.enableTransition!
                }
                if self.functionCalling != nil {
                    var tmp : [Any] = []
                    for k in self.functionCalling! {
                        tmp.append(k.toMap())
                    }
                    map["FunctionCalling"] = tmp
                }
                if self.historyLimit != nil {
                    map["HistoryLimit"] = self.historyLimit!
                }
                if self.intentOnlySwitch != nil {
                    map["IntentOnlySwitch"] = self.intentOnlySwitch!
                }
                if self.language != nil {
                    map["Language"] = self.language!
                }
                if self.mcpServers != nil {
                    var tmp : [Any] = []
                    for k in self.mcpServers! {
                        tmp.append(k.toMap())
                    }
                    map["McpServers"] = tmp
                }
                if self.modelType != nil {
                    map["ModelType"] = self.modelType!
                }
                if self.openFunctionCalling != nil {
                    map["OpenFunctionCalling"] = self.openFunctionCalling!
                }
                if self.openMcp != nil {
                    map["OpenMcp"] = self.openMcp!
                }
                if self.openMemory != nil {
                    map["OpenMemory"] = self.openMemory!
                }
                if self.openWebSearch != nil {
                    map["OpenWebSearch"] = self.openWebSearch!
                }
                if self.searchModel != nil {
                    map["SearchModel"] = self.searchModel!
                }
                if self.searchStrategy != nil {
                    map["SearchStrategy"] = self.searchStrategy!
                }
                if self.textModal != nil {
                    map["TextModal"] = self.textModal!
                }
                if self.userPromptParams != nil {
                    var tmp : [Any] = []
                    for k in self.userPromptParams! {
                        tmp.append(k.toMap())
                    }
                    map["UserPromptParams"] = tmp
                }
                if self.userQueryParams != nil {
                    var tmp : [Any] = []
                    for k in self.userQueryParams! {
                        tmp.append(k.toMap())
                    }
                    map["UserQueryParams"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AudioModel"] as? String {
                    self.audioModel = value
                }
                if let value = dict["EnableIntentRecognize"] as? Bool {
                    self.enableIntentRecognize = value
                }
                if let value = dict["EnableTransition"] as? Bool {
                    self.enableTransition = value
                }
                if let value = dict["FunctionCalling"] as? [Any?] {
                    var tmp : [ListMmAppResponseBody.AppInfoList.ModelConfig.FunctionCalling] = []
                    for v in value {
                        if v != nil {
                            var model = ListMmAppResponseBody.AppInfoList.ModelConfig.FunctionCalling()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.functionCalling = tmp
                }
                if let value = dict["HistoryLimit"] as? String {
                    self.historyLimit = value
                }
                if let value = dict["IntentOnlySwitch"] as? Bool {
                    self.intentOnlySwitch = value
                }
                if let value = dict["Language"] as? String {
                    self.language = value
                }
                if let value = dict["McpServers"] as? [Any?] {
                    var tmp : [ListMmAppResponseBody.AppInfoList.ModelConfig.McpServers] = []
                    for v in value {
                        if v != nil {
                            var model = ListMmAppResponseBody.AppInfoList.ModelConfig.McpServers()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.mcpServers = tmp
                }
                if let value = dict["ModelType"] as? String {
                    self.modelType = value
                }
                if let value = dict["OpenFunctionCalling"] as? Bool {
                    self.openFunctionCalling = value
                }
                if let value = dict["OpenMcp"] as? Bool {
                    self.openMcp = value
                }
                if let value = dict["OpenMemory"] as? Bool {
                    self.openMemory = value
                }
                if let value = dict["OpenWebSearch"] as? Bool {
                    self.openWebSearch = value
                }
                if let value = dict["SearchModel"] as? String {
                    self.searchModel = value
                }
                if let value = dict["SearchStrategy"] as? String {
                    self.searchStrategy = value
                }
                if let value = dict["TextModal"] as? String {
                    self.textModal = value
                }
                if let value = dict["UserPromptParams"] as? [Any?] {
                    var tmp : [ListMmAppResponseBody.AppInfoList.ModelConfig.UserPromptParams] = []
                    for v in value {
                        if v != nil {
                            var model = ListMmAppResponseBody.AppInfoList.ModelConfig.UserPromptParams()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.userPromptParams = tmp
                }
                if let value = dict["UserQueryParams"] as? [Any?] {
                    var tmp : [ListMmAppResponseBody.AppInfoList.ModelConfig.UserQueryParams] = []
                    for v in value {
                        if v != nil {
                            var model = ListMmAppResponseBody.AppInfoList.ModelConfig.UserQueryParams()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.userQueryParams = tmp
                }
            }
        }
        public var appId: String?

        public var appName: String?

        public var conversationConfig: ListMmAppResponseBody.AppInfoList.ConversationConfig?

        public var createUserId: String?

        public var createUserName: String?

        public var gmtCreate: String?

        public var gmtModified: String?

        public var modelConfig: ListMmAppResponseBody.AppInfoList.ModelConfig?

        public var modifyUserId: String?

        public var modifyUserName: String?

        public var prompt: String?

        public var publishVersion: Int64?

        public var status: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.conversationConfig?.validate()
            try self.modelConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.appId != nil {
                map["AppId"] = self.appId!
            }
            if self.appName != nil {
                map["AppName"] = self.appName!
            }
            if self.conversationConfig != nil {
                map["ConversationConfig"] = self.conversationConfig?.toMap()
            }
            if self.createUserId != nil {
                map["CreateUserId"] = self.createUserId!
            }
            if self.createUserName != nil {
                map["CreateUserName"] = self.createUserName!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.modelConfig != nil {
                map["ModelConfig"] = self.modelConfig?.toMap()
            }
            if self.modifyUserId != nil {
                map["ModifyUserId"] = self.modifyUserId!
            }
            if self.modifyUserName != nil {
                map["ModifyUserName"] = self.modifyUserName!
            }
            if self.prompt != nil {
                map["Prompt"] = self.prompt!
            }
            if self.publishVersion != nil {
                map["PublishVersion"] = self.publishVersion!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AppId"] as? String {
                self.appId = value
            }
            if let value = dict["AppName"] as? String {
                self.appName = value
            }
            if let value = dict["ConversationConfig"] as? [String: Any?] {
                var model = ListMmAppResponseBody.AppInfoList.ConversationConfig()
                model.fromMap(value)
                self.conversationConfig = model
            }
            if let value = dict["CreateUserId"] as? String {
                self.createUserId = value
            }
            if let value = dict["CreateUserName"] as? String {
                self.createUserName = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GmtModified"] as? String {
                self.gmtModified = value
            }
            if let value = dict["ModelConfig"] as? [String: Any?] {
                var model = ListMmAppResponseBody.AppInfoList.ModelConfig()
                model.fromMap(value)
                self.modelConfig = model
            }
            if let value = dict["ModifyUserId"] as? String {
                self.modifyUserId = value
            }
            if let value = dict["ModifyUserName"] as? String {
                self.modifyUserName = value
            }
            if let value = dict["Prompt"] as? String {
                self.prompt = value
            }
            if let value = dict["PublishVersion"] as? Int64 {
                self.publishVersion = value
            }
            if let value = dict["Status"] as? Int32 {
                self.status = value
            }
        }
    }
    public var appInfoList: [ListMmAppResponseBody.AppInfoList]?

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
        if self.appInfoList != nil {
            var tmp : [Any] = []
            for k in self.appInfoList! {
                tmp.append(k.toMap())
            }
            map["AppInfoList"] = tmp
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
        if let value = dict["AppInfoList"] as? [Any?] {
            var tmp : [ListMmAppResponseBody.AppInfoList] = []
            for v in value {
                if v != nil {
                    var model = ListMmAppResponseBody.AppInfoList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.appInfoList = tmp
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

public class ListMmAppResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListMmAppResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListMmAppResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListPublishedMmAppRequest : Tea.TeaModel {
    public var appId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListPublishedMmAppResponseBody : Tea.TeaModel {
    public class PublishedVersionInfoList : Tea.TeaModel {
        public var appId: String?

        public var appName: String?

        public var createUserId: String?

        public var createUserName: String?

        public var description_: String?

        public var gmtCreate: String?

        public var publishTime: String?

        public var version: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.appId != nil {
                map["AppId"] = self.appId!
            }
            if self.appName != nil {
                map["AppName"] = self.appName!
            }
            if self.createUserId != nil {
                map["CreateUserId"] = self.createUserId!
            }
            if self.createUserName != nil {
                map["CreateUserName"] = self.createUserName!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.publishTime != nil {
                map["PublishTime"] = self.publishTime!
            }
            if self.version != nil {
                map["Version"] = self.version!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AppId"] as? String {
                self.appId = value
            }
            if let value = dict["AppName"] as? String {
                self.appName = value
            }
            if let value = dict["CreateUserId"] as? String {
                self.createUserId = value
            }
            if let value = dict["CreateUserName"] as? String {
                self.createUserName = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["PublishTime"] as? String {
                self.publishTime = value
            }
            if let value = dict["Version"] as? Int64 {
                self.version = value
            }
        }
    }
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var publishedVersionInfoList: [ListPublishedMmAppResponseBody.PublishedVersionInfoList]?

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
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.publishedVersionInfoList != nil {
            var tmp : [Any] = []
            for k in self.publishedVersionInfoList! {
                tmp.append(k.toMap())
            }
            map["PublishedVersionInfoList"] = tmp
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PublishedVersionInfoList"] as? [Any?] {
            var tmp : [ListPublishedMmAppResponseBody.PublishedVersionInfoList] = []
            for v in value {
                if v != nil {
                    var model = ListPublishedMmAppResponseBody.PublishedVersionInfoList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.publishedVersionInfoList = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListPublishedMmAppResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListPublishedMmAppResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListPublishedMmAppResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListVoiceRequest : Tea.TeaModel {
    public var modelId: String?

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
        if self.modelId != nil {
            map["ModelId"] = self.modelId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ModelId"] as? String {
            self.modelId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListVoiceResponseBody : Tea.TeaModel {
    public class VoiceList : Tea.TeaModel {
        public var gender: String?

        public var illustration: String?

        public var illustrationAudio: String?

        public var language: String?

        public var modelId: String?

        public var name: String?

        public var voice: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.gender != nil {
                map["Gender"] = self.gender!
            }
            if self.illustration != nil {
                map["Illustration"] = self.illustration!
            }
            if self.illustrationAudio != nil {
                map["IllustrationAudio"] = self.illustrationAudio!
            }
            if self.language != nil {
                map["Language"] = self.language!
            }
            if self.modelId != nil {
                map["ModelId"] = self.modelId!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.voice != nil {
                map["Voice"] = self.voice!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Gender"] as? String {
                self.gender = value
            }
            if let value = dict["Illustration"] as? String {
                self.illustration = value
            }
            if let value = dict["IllustrationAudio"] as? String {
                self.illustrationAudio = value
            }
            if let value = dict["Language"] as? String {
                self.language = value
            }
            if let value = dict["ModelId"] as? String {
                self.modelId = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Voice"] as? String {
                self.voice = value
            }
        }
    }
    public var requestId: String?

    public var voiceList: [ListVoiceResponseBody.VoiceList]?

    public override init() {
        super.init()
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
        if self.voiceList != nil {
            var tmp : [Any] = []
            for k in self.voiceList! {
                tmp.append(k.toMap())
            }
            map["VoiceList"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["VoiceList"] as? [Any?] {
            var tmp : [ListVoiceResponseBody.VoiceList] = []
            for v in value {
                if v != nil {
                    var model = ListVoiceResponseBody.VoiceList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.voiceList = tmp
        }
    }
}

public class ListVoiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListVoiceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListVoiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MmAppBindingMcpRequest : Tea.TeaModel {
    public class Mcps : Tea.TeaModel {
        public var code: String?

        public var toolList: [String]?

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
            if self.code != nil {
                map["Code"] = self.code!
            }
            if self.toolList != nil {
                map["ToolList"] = self.toolList!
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
            if let value = dict["ToolList"] as? [String] {
                self.toolList = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var appId: String?

    public var mcps: [MmAppBindingMcpRequest.Mcps]?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.mcps != nil {
            var tmp : [Any] = []
            for k in self.mcps! {
                tmp.append(k.toMap())
            }
            map["Mcps"] = tmp
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Mcps"] as? [Any?] {
            var tmp : [MmAppBindingMcpRequest.Mcps] = []
            for v in value {
                if v != nil {
                    var model = MmAppBindingMcpRequest.Mcps()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.mcps = tmp
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class MmAppBindingMcpShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var mcpsShrink: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.mcpsShrink != nil {
            map["Mcps"] = self.mcpsShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Mcps"] as? String {
            self.mcpsShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class MmAppBindingMcpResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
            if self.success != nil {
                map["Success"] = self.success!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
        }
    }
    public var code: String?

    public var data: MmAppBindingMcpResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = MmAppBindingMcpResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class MmAppBindingMcpResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MmAppBindingMcpResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MmAppBindingMcpResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MmAppBindingRagRequest : Tea.TeaModel {
    public var appId: String?

    public var knowledgeBaseCodeList: [String]?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.knowledgeBaseCodeList != nil {
            map["KnowledgeBaseCodeList"] = self.knowledgeBaseCodeList!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["KnowledgeBaseCodeList"] as? [String] {
            self.knowledgeBaseCodeList = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class MmAppBindingRagShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var knowledgeBaseCodeListShrink: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.knowledgeBaseCodeListShrink != nil {
            map["KnowledgeBaseCodeList"] = self.knowledgeBaseCodeListShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["KnowledgeBaseCodeList"] as? String {
            self.knowledgeBaseCodeListShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class MmAppBindingRagResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
            if self.success != nil {
                map["Success"] = self.success!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
        }
    }
    public var code: String?

    public var data: MmAppBindingRagResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = MmAppBindingRagResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class MmAppBindingRagResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MmAppBindingRagResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MmAppBindingRagResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PatchMemoryConfigRequest : Tea.TeaModel {
    public var appId: String?

    public var autoUpdate: Bool?

    public var expirationTime: Int32?

    public var prompt: String?

    public var threshold: Double?

    public var topK: Int32?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.autoUpdate != nil {
            map["AutoUpdate"] = self.autoUpdate!
        }
        if self.expirationTime != nil {
            map["ExpirationTime"] = self.expirationTime!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.threshold != nil {
            map["Threshold"] = self.threshold!
        }
        if self.topK != nil {
            map["TopK"] = self.topK!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AutoUpdate"] as? Bool {
            self.autoUpdate = value
        }
        if let value = dict["ExpirationTime"] as? Int32 {
            self.expirationTime = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["Threshold"] as? Double {
            self.threshold = value
        }
        if let value = dict["TopK"] as? Int32 {
            self.topK = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class PatchMemoryConfigResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var appId: String?

        public var autoUpdate: Bool?

        public var expirationTime: Int32?

        public var prompt: String?

        public var threshold: Double?

        public var topK: Int32?

        public var userDefinedId: String?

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
            if self.appId != nil {
                map["AppId"] = self.appId!
            }
            if self.autoUpdate != nil {
                map["AutoUpdate"] = self.autoUpdate!
            }
            if self.expirationTime != nil {
                map["ExpirationTime"] = self.expirationTime!
            }
            if self.prompt != nil {
                map["Prompt"] = self.prompt!
            }
            if self.threshold != nil {
                map["Threshold"] = self.threshold!
            }
            if self.topK != nil {
                map["TopK"] = self.topK!
            }
            if self.userDefinedId != nil {
                map["UserDefinedId"] = self.userDefinedId!
            }
            if self.workspaceId != nil {
                map["WorkspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AppId"] as? String {
                self.appId = value
            }
            if let value = dict["AutoUpdate"] as? Bool {
                self.autoUpdate = value
            }
            if let value = dict["ExpirationTime"] as? Int32 {
                self.expirationTime = value
            }
            if let value = dict["Prompt"] as? String {
                self.prompt = value
            }
            if let value = dict["Threshold"] as? Double {
                self.threshold = value
            }
            if let value = dict["TopK"] as? Int32 {
                self.topK = value
            }
            if let value = dict["UserDefinedId"] as? String {
                self.userDefinedId = value
            }
            if let value = dict["WorkspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var code: String?

    public var data: PatchMemoryConfigResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = PatchMemoryConfigResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class PatchMemoryConfigResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PatchMemoryConfigResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PatchMemoryConfigResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PublishMmAppRequest : Tea.TeaModel {
    public var appId: String?

    public var description_: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class PublishMmAppResponseBody : Tea.TeaModel {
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

public class PublishMmAppResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PublishMmAppResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PublishMmAppResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryAppQuotaRequest : Tea.TeaModel {
    public var appId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class QueryAppQuotaResponseBody : Tea.TeaModel {
    public var activeLicenseCount: Int32?

    public var appId: String?

    public var licenseCount: Int32?

    public var requestId: String?

    public var usagePercent: Double?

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
        if self.activeLicenseCount != nil {
            map["ActiveLicenseCount"] = self.activeLicenseCount!
        }
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.licenseCount != nil {
            map["LicenseCount"] = self.licenseCount!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.usagePercent != nil {
            map["UsagePercent"] = self.usagePercent!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ActiveLicenseCount"] as? Int32 {
            self.activeLicenseCount = value
        }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["LicenseCount"] as? Int32 {
            self.licenseCount = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["UsagePercent"] as? Double {
            self.usagePercent = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class QueryAppQuotaResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryAppQuotaResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QueryAppQuotaResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryMemoryConfigRequest : Tea.TeaModel {
    public var appId: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class QueryMemoryConfigResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var appId: String?

        public var autoUpdate: Bool?

        public var expirationTime: Int32?

        public var prompt: String?

        public var threshold: Double?

        public var topK: Int32?

        public var userDefinedId: String?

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
            if self.appId != nil {
                map["AppId"] = self.appId!
            }
            if self.autoUpdate != nil {
                map["AutoUpdate"] = self.autoUpdate!
            }
            if self.expirationTime != nil {
                map["ExpirationTime"] = self.expirationTime!
            }
            if self.prompt != nil {
                map["Prompt"] = self.prompt!
            }
            if self.threshold != nil {
                map["Threshold"] = self.threshold!
            }
            if self.topK != nil {
                map["TopK"] = self.topK!
            }
            if self.userDefinedId != nil {
                map["UserDefinedId"] = self.userDefinedId!
            }
            if self.workspaceId != nil {
                map["WorkspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AppId"] as? String {
                self.appId = value
            }
            if let value = dict["AutoUpdate"] as? Bool {
                self.autoUpdate = value
            }
            if let value = dict["ExpirationTime"] as? Int32 {
                self.expirationTime = value
            }
            if let value = dict["Prompt"] as? String {
                self.prompt = value
            }
            if let value = dict["Threshold"] as? Double {
                self.threshold = value
            }
            if let value = dict["TopK"] as? Int32 {
                self.topK = value
            }
            if let value = dict["UserDefinedId"] as? String {
                self.userDefinedId = value
            }
            if let value = dict["WorkspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var code: String?

    public var data: QueryMemoryConfigResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = QueryMemoryConfigResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class QueryMemoryConfigResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryMemoryConfigResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QueryMemoryConfigResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryMemoryListRequest : Tea.TeaModel {
    public var appId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var projectId: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.projectId != nil {
            map["ProjectId"] = self.projectId!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ProjectId"] as? String {
            self.projectId = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class QueryMemoryListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class MemoryNodes : Tea.TeaModel {
            public var content: String?

            public var createTime: Int64?

            public var event: String?

            public var memoryNodeId: String?

            public var metaData: [String: Any]?

            public var metaDataJson: String?

            public var oldContent: String?

            public var projectId: String?

            public var timestamp: Int64?

            public var updateTime: Int64?

            public override init() {
                super.init()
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
                if self.createTime != nil {
                    map["CreateTime"] = self.createTime!
                }
                if self.event != nil {
                    map["Event"] = self.event!
                }
                if self.memoryNodeId != nil {
                    map["MemoryNodeId"] = self.memoryNodeId!
                }
                if self.metaData != nil {
                    map["MetaData"] = self.metaData!
                }
                if self.metaDataJson != nil {
                    map["MetaDataJson"] = self.metaDataJson!
                }
                if self.oldContent != nil {
                    map["OldContent"] = self.oldContent!
                }
                if self.projectId != nil {
                    map["ProjectId"] = self.projectId!
                }
                if self.timestamp != nil {
                    map["Timestamp"] = self.timestamp!
                }
                if self.updateTime != nil {
                    map["UpdateTime"] = self.updateTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Content"] as? String {
                    self.content = value
                }
                if let value = dict["CreateTime"] as? Int64 {
                    self.createTime = value
                }
                if let value = dict["Event"] as? String {
                    self.event = value
                }
                if let value = dict["MemoryNodeId"] as? String {
                    self.memoryNodeId = value
                }
                if let value = dict["MetaData"] as? [String: Any] {
                    self.metaData = value
                }
                if let value = dict["MetaDataJson"] as? String {
                    self.metaDataJson = value
                }
                if let value = dict["OldContent"] as? String {
                    self.oldContent = value
                }
                if let value = dict["ProjectId"] as? String {
                    self.projectId = value
                }
                if let value = dict["Timestamp"] as? Int64 {
                    self.timestamp = value
                }
                if let value = dict["UpdateTime"] as? Int64 {
                    self.updateTime = value
                }
            }
        }
        public var memoryNodes: [QueryMemoryListResponseBody.Data.MemoryNodes]?

        public var pageNum: String?

        public var pageSize: String?

        public var total: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.memoryNodes != nil {
                var tmp : [Any] = []
                for k in self.memoryNodes! {
                    tmp.append(k.toMap())
                }
                map["MemoryNodes"] = tmp
            }
            if self.pageNum != nil {
                map["PageNum"] = self.pageNum!
            }
            if self.pageSize != nil {
                map["PageSize"] = self.pageSize!
            }
            if self.total != nil {
                map["Total"] = self.total!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["MemoryNodes"] as? [Any?] {
                var tmp : [QueryMemoryListResponseBody.Data.MemoryNodes] = []
                for v in value {
                    if v != nil {
                        var model = QueryMemoryListResponseBody.Data.MemoryNodes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.memoryNodes = tmp
            }
            if let value = dict["PageNum"] as? String {
                self.pageNum = value
            }
            if let value = dict["PageSize"] as? String {
                self.pageSize = value
            }
            if let value = dict["Total"] as? String {
                self.total = value
            }
        }
    }
    public var code: String?

    public var data: QueryMemoryListResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = QueryMemoryListResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class QueryMemoryListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryMemoryListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QueryMemoryListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryProfileRequest : Tea.TeaModel {
    public var appId: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class QueryProfileResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Attributes : Tea.TeaModel {
            public var attributeId: String?

            public var defaultValue: String?

            public var description_: String?

            public var immutable: String?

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
                if self.attributeId != nil {
                    map["AttributeId"] = self.attributeId!
                }
                if self.defaultValue != nil {
                    map["DefaultValue"] = self.defaultValue!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.immutable != nil {
                    map["Immutable"] = self.immutable!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AttributeId"] as? String {
                    self.attributeId = value
                }
                if let value = dict["DefaultValue"] as? String {
                    self.defaultValue = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Immutable"] as? String {
                    self.immutable = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
            }
        }
        public var attributes: [QueryProfileResponseBody.Data.Attributes]?

        public var description_: String?

        public var name: String?

        public var schemaId: String?

        public override init() {
            super.init()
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
                var tmp : [Any] = []
                for k in self.attributes! {
                    tmp.append(k.toMap())
                }
                map["Attributes"] = tmp
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.schemaId != nil {
                map["SchemaId"] = self.schemaId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Attributes"] as? [Any?] {
                var tmp : [QueryProfileResponseBody.Data.Attributes] = []
                for v in value {
                    if v != nil {
                        var model = QueryProfileResponseBody.Data.Attributes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.attributes = tmp
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["SchemaId"] as? String {
                self.schemaId = value
            }
        }
    }
    public var code: String?

    public var data: QueryProfileResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = QueryProfileResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class QueryProfileResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryProfileResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QueryProfileResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QuerySelectOptionsRequest : Tea.TeaModel {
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

public class QuerySelectOptionsResponseBody : Tea.TeaModel {
    public class SelectOptions : Tea.TeaModel {
        public class Children : Tea.TeaModel {
            public var bizConfig: [String: Any]?

            public var category: String?

            public var description_: String?

            public var label: String?

            public var tags: [String]?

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
                if self.bizConfig != nil {
                    map["BizConfig"] = self.bizConfig!
                }
                if self.category != nil {
                    map["Category"] = self.category!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.label != nil {
                    map["Label"] = self.label!
                }
                if self.tags != nil {
                    map["Tags"] = self.tags!
                }
                if self.value != nil {
                    map["Value"] = self.value!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BizConfig"] as? [String: Any] {
                    self.bizConfig = value
                }
                if let value = dict["Category"] as? String {
                    self.category = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Label"] as? String {
                    self.label = value
                }
                if let value = dict["Tags"] as? [String] {
                    self.tags = value
                }
                if let value = dict["Value"] as? String {
                    self.value = value
                }
            }
        }
        public var bizConfig: [String: Any]?

        public var category: String?

        public var children: [QuerySelectOptionsResponseBody.SelectOptions.Children]?

        public var description_: String?

        public var label: String?

        public var tags: [String]?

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
            if self.bizConfig != nil {
                map["BizConfig"] = self.bizConfig!
            }
            if self.category != nil {
                map["Category"] = self.category!
            }
            if self.children != nil {
                var tmp : [Any] = []
                for k in self.children! {
                    tmp.append(k.toMap())
                }
                map["Children"] = tmp
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.label != nil {
                map["Label"] = self.label!
            }
            if self.tags != nil {
                map["Tags"] = self.tags!
            }
            if self.value != nil {
                map["Value"] = self.value!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BizConfig"] as? [String: Any] {
                self.bizConfig = value
            }
            if let value = dict["Category"] as? String {
                self.category = value
            }
            if let value = dict["Children"] as? [Any?] {
                var tmp : [QuerySelectOptionsResponseBody.SelectOptions.Children] = []
                for v in value {
                    if v != nil {
                        var model = QuerySelectOptionsResponseBody.SelectOptions.Children()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.children = tmp
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Label"] as? String {
                self.label = value
            }
            if let value = dict["Tags"] as? [String] {
                self.tags = value
            }
            if let value = dict["Value"] as? String {
                self.value = value
            }
        }
    }
    public var requestId: String?

    public var selectOptions: [QuerySelectOptionsResponseBody.SelectOptions]?

    public override init() {
        super.init()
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
        if self.selectOptions != nil {
            var tmp : [Any] = []
            for k in self.selectOptions! {
                tmp.append(k.toMap())
            }
            map["SelectOptions"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SelectOptions"] as? [Any?] {
            var tmp : [QuerySelectOptionsResponseBody.SelectOptions] = []
            for v in value {
                if v != nil {
                    var model = QuerySelectOptionsResponseBody.SelectOptions()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.selectOptions = tmp
        }
    }
}

public class QuerySelectOptionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QuerySelectOptionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QuerySelectOptionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryUserProfileRequest : Tea.TeaModel {
    public var appId: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class QueryUserProfileResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Attributes : Tea.TeaModel {
            public var id: String?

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
                if self.id != nil {
                    map["Id"] = self.id!
                }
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
                if let value = dict["Id"] as? String {
                    self.id = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Value"] as? String {
                    self.value = value
                }
            }
        }
        public var attributes: [QueryUserProfileResponseBody.Data.Attributes]?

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
            if self.attributes != nil {
                var tmp : [Any] = []
                for k in self.attributes! {
                    tmp.append(k.toMap())
                }
                map["Attributes"] = tmp
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Attributes"] as? [Any?] {
                var tmp : [QueryUserProfileResponseBody.Data.Attributes] = []
                for v in value {
                    if v != nil {
                        var model = QueryUserProfileResponseBody.Data.Attributes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.attributes = tmp
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
        }
    }
    public var code: String?

    public var data: QueryUserProfileResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = QueryUserProfileResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class QueryUserProfileResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryUserProfileResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QueryUserProfileResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateAudioAppAndBindingRequest : Tea.TeaModel {
    public class ModelConfig : Tea.TeaModel {
        public class FunctionCalling : Tea.TeaModel {
            public class Function : Tea.TeaModel {
                public class Parameters : Tea.TeaModel {
                    public var properties: [String: ModelConfigFunctionCallingFunctionParametersPropertiesValue]?

                    public var required_: [String]?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.properties != nil {
                            var tmp : [String: Any] = [:]
                            for (k, v) in self.properties! {
                                tmp[k] = v.toMap()
                            }
                            map["Properties"] = tmp
                        }
                        if self.required_ != nil {
                            map["Required"] = self.required_!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Properties"] as? [String: Any?] {
                            var tmp : [String: ModelConfigFunctionCallingFunctionParametersPropertiesValue] = [:]
                            for (k, v) in value {
                                if v != nil {
                                    var model = ModelConfigFunctionCallingFunctionParametersPropertiesValue()
                                    model.fromMap(v as? [String: Any?])
                                    tmp[k] = model
                                }
                            }
                            self.properties = tmp
                        }
                        if let value = dict["Required"] as? [String] {
                            self.required_ = value
                        }
                    }
                }
                public var description_: String?

                public var name: String?

                public var parameters: UpdateAudioAppAndBindingRequest.ModelConfig.FunctionCalling.Function.Parameters?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.parameters?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.description_ != nil {
                        map["Description"] = self.description_!
                    }
                    if self.name != nil {
                        map["Name"] = self.name!
                    }
                    if self.parameters != nil {
                        map["Parameters"] = self.parameters?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["Name"] as? String {
                        self.name = value
                    }
                    if let value = dict["Parameters"] as? [String: Any?] {
                        var model = UpdateAudioAppAndBindingRequest.ModelConfig.FunctionCalling.Function.Parameters()
                        model.fromMap(value)
                        self.parameters = model
                    }
                }
            }
            public var function: UpdateAudioAppAndBindingRequest.ModelConfig.FunctionCalling.Function?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.function?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.function != nil {
                    map["Function"] = self.function?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Function"] as? [String: Any?] {
                    var model = UpdateAudioAppAndBindingRequest.ModelConfig.FunctionCalling.Function()
                    model.fromMap(value)
                    self.function = model
                }
            }
        }
        public class McpServers : Tea.TeaModel {
            public var allowedTools: [String]?

            public var authorization: String?

            public var headers: [String: String]?

            public var serverLabel: String?

            public var serverUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.allowedTools != nil {
                    map["AllowedTools"] = self.allowedTools!
                }
                if self.authorization != nil {
                    map["Authorization"] = self.authorization!
                }
                if self.headers != nil {
                    map["Headers"] = self.headers!
                }
                if self.serverLabel != nil {
                    map["ServerLabel"] = self.serverLabel!
                }
                if self.serverUrl != nil {
                    map["ServerUrl"] = self.serverUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AllowedTools"] as? [String] {
                    self.allowedTools = value
                }
                if let value = dict["Authorization"] as? String {
                    self.authorization = value
                }
                if let value = dict["Headers"] as? [String: String] {
                    self.headers = value
                }
                if let value = dict["ServerLabel"] as? String {
                    self.serverLabel = value
                }
                if let value = dict["ServerUrl"] as? String {
                    self.serverUrl = value
                }
            }
        }
        public class UserPromptParams : Tea.TeaModel {
            public var defaultValue: String?

            public var description_: String?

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
                    map["DefaultValue"] = self.defaultValue!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DefaultValue"] as? String {
                    self.defaultValue = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var audioModel: String?

        public var functionCalling: [UpdateAudioAppAndBindingRequest.ModelConfig.FunctionCalling]?

        public var historyLimit: Int32?

        public var language: String?

        public var mcpServers: [UpdateAudioAppAndBindingRequest.ModelConfig.McpServers]?

        public var openFunctionCalling: Bool?

        public var openMcp: Bool?

        public var openWebSearch: Bool?

        public var userPromptParams: [UpdateAudioAppAndBindingRequest.ModelConfig.UserPromptParams]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.audioModel != nil {
                map["AudioModel"] = self.audioModel!
            }
            if self.functionCalling != nil {
                var tmp : [Any] = []
                for k in self.functionCalling! {
                    tmp.append(k.toMap())
                }
                map["FunctionCalling"] = tmp
            }
            if self.historyLimit != nil {
                map["HistoryLimit"] = self.historyLimit!
            }
            if self.language != nil {
                map["Language"] = self.language!
            }
            if self.mcpServers != nil {
                var tmp : [Any] = []
                for k in self.mcpServers! {
                    tmp.append(k.toMap())
                }
                map["McpServers"] = tmp
            }
            if self.openFunctionCalling != nil {
                map["OpenFunctionCalling"] = self.openFunctionCalling!
            }
            if self.openMcp != nil {
                map["OpenMcp"] = self.openMcp!
            }
            if self.openWebSearch != nil {
                map["OpenWebSearch"] = self.openWebSearch!
            }
            if self.userPromptParams != nil {
                var tmp : [Any] = []
                for k in self.userPromptParams! {
                    tmp.append(k.toMap())
                }
                map["UserPromptParams"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AudioModel"] as? String {
                self.audioModel = value
            }
            if let value = dict["FunctionCalling"] as? [Any?] {
                var tmp : [UpdateAudioAppAndBindingRequest.ModelConfig.FunctionCalling] = []
                for v in value {
                    if v != nil {
                        var model = UpdateAudioAppAndBindingRequest.ModelConfig.FunctionCalling()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.functionCalling = tmp
            }
            if let value = dict["HistoryLimit"] as? Int32 {
                self.historyLimit = value
            }
            if let value = dict["Language"] as? String {
                self.language = value
            }
            if let value = dict["McpServers"] as? [Any?] {
                var tmp : [UpdateAudioAppAndBindingRequest.ModelConfig.McpServers] = []
                for v in value {
                    if v != nil {
                        var model = UpdateAudioAppAndBindingRequest.ModelConfig.McpServers()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mcpServers = tmp
            }
            if let value = dict["OpenFunctionCalling"] as? Bool {
                self.openFunctionCalling = value
            }
            if let value = dict["OpenMcp"] as? Bool {
                self.openMcp = value
            }
            if let value = dict["OpenWebSearch"] as? Bool {
                self.openWebSearch = value
            }
            if let value = dict["UserPromptParams"] as? [Any?] {
                var tmp : [UpdateAudioAppAndBindingRequest.ModelConfig.UserPromptParams] = []
                for v in value {
                    if v != nil {
                        var model = UpdateAudioAppAndBindingRequest.ModelConfig.UserPromptParams()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.userPromptParams = tmp
            }
        }
    }
    public var appId: String?

    public var appName: String?

    public var modelConfig: UpdateAudioAppAndBindingRequest.ModelConfig?

    public var prompt: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.modelConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.modelConfig != nil {
            map["ModelConfig"] = self.modelConfig?.toMap()
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["ModelConfig"] as? [String: Any?] {
            var model = UpdateAudioAppAndBindingRequest.ModelConfig()
            model.fromMap(value)
            self.modelConfig = model
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateAudioAppAndBindingShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var appName: String?

    public var modelConfigShrink: String?

    public var prompt: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.modelConfigShrink != nil {
            map["ModelConfig"] = self.modelConfigShrink!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["ModelConfig"] as? String {
            self.modelConfigShrink = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateAudioAppAndBindingResponseBody : Tea.TeaModel {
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

public class UpdateAudioAppAndBindingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateAudioAppAndBindingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateAudioAppAndBindingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateCommandRequest : Tea.TeaModel {
    public class ToolExamples : Tea.TeaModel {
        public var parameters: [String: String]?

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
            if self.parameters != nil {
                map["Parameters"] = self.parameters!
            }
            if self.query != nil {
                map["Query"] = self.query!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Parameters"] as? [String: String] {
                self.parameters = value
            }
            if let value = dict["Query"] as? String {
                self.query = value
            }
        }
    }
    public class ToolParams : Tea.TeaModel {
        public var paramDesc: String?

        public var paramExample: String?

        public var paramName: String?

        public var paramType: String?

        public var required_: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.paramDesc != nil {
                map["ParamDesc"] = self.paramDesc!
            }
            if self.paramExample != nil {
                map["ParamExample"] = self.paramExample!
            }
            if self.paramName != nil {
                map["ParamName"] = self.paramName!
            }
            if self.paramType != nil {
                map["ParamType"] = self.paramType!
            }
            if self.required_ != nil {
                map["Required"] = self.required_!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ParamDesc"] as? String {
                self.paramDesc = value
            }
            if let value = dict["ParamExample"] as? String {
                self.paramExample = value
            }
            if let value = dict["ParamName"] as? String {
                self.paramName = value
            }
            if let value = dict["ParamType"] as? String {
                self.paramType = value
            }
            if let value = dict["Required"] as? Bool {
                self.required_ = value
            }
        }
    }
    public var appId: String?

    public var domainCode: String?

    public var domainName: String?

    public var replyMode: String?

    public var toolDescription: String?

    public var toolExamples: [UpdateCommandRequest.ToolExamples]?

    public var toolId: String?

    public var toolName: String?

    public var toolParams: [UpdateCommandRequest.ToolParams]?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.domainName != nil {
            map["DomainName"] = self.domainName!
        }
        if self.replyMode != nil {
            map["ReplyMode"] = self.replyMode!
        }
        if self.toolDescription != nil {
            map["ToolDescription"] = self.toolDescription!
        }
        if self.toolExamples != nil {
            var tmp : [Any] = []
            for k in self.toolExamples! {
                tmp.append(k.toMap())
            }
            map["ToolExamples"] = tmp
        }
        if self.toolId != nil {
            map["ToolId"] = self.toolId!
        }
        if self.toolName != nil {
            map["ToolName"] = self.toolName!
        }
        if self.toolParams != nil {
            var tmp : [Any] = []
            for k in self.toolParams! {
                tmp.append(k.toMap())
            }
            map["ToolParams"] = tmp
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["DomainName"] as? String {
            self.domainName = value
        }
        if let value = dict["ReplyMode"] as? String {
            self.replyMode = value
        }
        if let value = dict["ToolDescription"] as? String {
            self.toolDescription = value
        }
        if let value = dict["ToolExamples"] as? [Any?] {
            var tmp : [UpdateCommandRequest.ToolExamples] = []
            for v in value {
                if v != nil {
                    var model = UpdateCommandRequest.ToolExamples()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolExamples = tmp
        }
        if let value = dict["ToolId"] as? String {
            self.toolId = value
        }
        if let value = dict["ToolName"] as? String {
            self.toolName = value
        }
        if let value = dict["ToolParams"] as? [Any?] {
            var tmp : [UpdateCommandRequest.ToolParams] = []
            for v in value {
                if v != nil {
                    var model = UpdateCommandRequest.ToolParams()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.toolParams = tmp
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateCommandShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var domainCode: String?

    public var domainName: String?

    public var replyMode: String?

    public var toolDescription: String?

    public var toolExamplesShrink: String?

    public var toolId: String?

    public var toolName: String?

    public var toolParamsShrink: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.domainCode != nil {
            map["DomainCode"] = self.domainCode!
        }
        if self.domainName != nil {
            map["DomainName"] = self.domainName!
        }
        if self.replyMode != nil {
            map["ReplyMode"] = self.replyMode!
        }
        if self.toolDescription != nil {
            map["ToolDescription"] = self.toolDescription!
        }
        if self.toolExamplesShrink != nil {
            map["ToolExamples"] = self.toolExamplesShrink!
        }
        if self.toolId != nil {
            map["ToolId"] = self.toolId!
        }
        if self.toolName != nil {
            map["ToolName"] = self.toolName!
        }
        if self.toolParamsShrink != nil {
            map["ToolParams"] = self.toolParamsShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["DomainCode"] as? String {
            self.domainCode = value
        }
        if let value = dict["DomainName"] as? String {
            self.domainName = value
        }
        if let value = dict["ReplyMode"] as? String {
            self.replyMode = value
        }
        if let value = dict["ToolDescription"] as? String {
            self.toolDescription = value
        }
        if let value = dict["ToolExamples"] as? String {
            self.toolExamplesShrink = value
        }
        if let value = dict["ToolId"] as? String {
            self.toolId = value
        }
        if let value = dict["ToolName"] as? String {
            self.toolName = value
        }
        if let value = dict["ToolParams"] as? String {
            self.toolParamsShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateCommandResponseBody : Tea.TeaModel {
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

public class UpdateCommandResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateCommandResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateCommandResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMemoryRequest : Tea.TeaModel {
    public var appId: String?

    public var content: String?

    public var memoryNodeId: String?

    public var metaData: [String: String]?

    public var source: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.memoryNodeId != nil {
            map["MemoryNodeId"] = self.memoryNodeId!
        }
        if self.metaData != nil {
            map["MetaData"] = self.metaData!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["MemoryNodeId"] as? String {
            self.memoryNodeId = value
        }
        if let value = dict["MetaData"] as? [String: String] {
            self.metaData = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMemoryShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var content: String?

    public var memoryNodeId: String?

    public var metaDataShrink: String?

    public var source: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.memoryNodeId != nil {
            map["MemoryNodeId"] = self.memoryNodeId!
        }
        if self.metaDataShrink != nil {
            map["MetaData"] = self.metaDataShrink!
        }
        if self.source != nil {
            map["Source"] = self.source!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["MemoryNodeId"] as? String {
            self.memoryNodeId = value
        }
        if let value = dict["MetaData"] as? String {
            self.metaDataShrink = value
        }
        if let value = dict["Source"] as? String {
            self.source = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMemoryResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: UpdateMemoryResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateMemoryResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class UpdateMemoryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMemoryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateMemoryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMmAppRequest : Tea.TeaModel {
    public class BindingConfig : Tea.TeaModel {
        public class Commands : Tea.TeaModel {
            public class Tools : Tea.TeaModel {
                public var toolId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.toolId != nil {
                        map["ToolId"] = self.toolId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ToolId"] as? String {
                        self.toolId = value
                    }
                }
            }
            public var domainCode: String?

            public var tools: [UpdateMmAppRequest.BindingConfig.Commands.Tools]?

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
                if self.domainCode != nil {
                    map["DomainCode"] = self.domainCode!
                }
                if self.tools != nil {
                    var tmp : [Any] = []
                    for k in self.tools! {
                        tmp.append(k.toMap())
                    }
                    map["Tools"] = tmp
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DomainCode"] as? String {
                    self.domainCode = value
                }
                if let value = dict["Tools"] as? [Any?] {
                    var tmp : [UpdateMmAppRequest.BindingConfig.Commands.Tools] = []
                    for v in value {
                        if v != nil {
                            var model = UpdateMmAppRequest.BindingConfig.Commands.Tools()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.tools = tmp
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var commands: [UpdateMmAppRequest.BindingConfig.Commands]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.commands != nil {
                var tmp : [Any] = []
                for k in self.commands! {
                    tmp.append(k.toMap())
                }
                map["Commands"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Commands"] as? [Any?] {
                var tmp : [UpdateMmAppRequest.BindingConfig.Commands] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMmAppRequest.BindingConfig.Commands()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.commands = tmp
            }
        }
    }
    public class ConversationConfig : Tea.TeaModel {
        public var asrModel: String?

        public var openAsr: Bool?

        public var openTts: Bool?

        public var ttsModel: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.asrModel != nil {
                map["AsrModel"] = self.asrModel!
            }
            if self.openAsr != nil {
                map["OpenAsr"] = self.openAsr!
            }
            if self.openTts != nil {
                map["OpenTts"] = self.openTts!
            }
            if self.ttsModel != nil {
                map["TtsModel"] = self.ttsModel!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AsrModel"] as? String {
                self.asrModel = value
            }
            if let value = dict["OpenAsr"] as? Bool {
                self.openAsr = value
            }
            if let value = dict["OpenTts"] as? Bool {
                self.openTts = value
            }
            if let value = dict["TtsModel"] as? String {
                self.ttsModel = value
            }
        }
    }
    public class ModelConfig : Tea.TeaModel {
        public var historyLimit: Int32?

        public var modelType: String?

        public var openWebSearch: Bool?

        public var textModal: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.historyLimit != nil {
                map["HistoryLimit"] = self.historyLimit!
            }
            if self.modelType != nil {
                map["ModelType"] = self.modelType!
            }
            if self.openWebSearch != nil {
                map["OpenWebSearch"] = self.openWebSearch!
            }
            if self.textModal != nil {
                map["TextModal"] = self.textModal!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HistoryLimit"] as? Int32 {
                self.historyLimit = value
            }
            if let value = dict["ModelType"] as? String {
                self.modelType = value
            }
            if let value = dict["OpenWebSearch"] as? Bool {
                self.openWebSearch = value
            }
            if let value = dict["TextModal"] as? String {
                self.textModal = value
            }
        }
    }
    public var appId: String?

    public var appName: String?

    public var bindingConfig: UpdateMmAppRequest.BindingConfig?

    public var conversationConfig: UpdateMmAppRequest.ConversationConfig?

    public var modelConfig: UpdateMmAppRequest.ModelConfig?

    public var prompt: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.bindingConfig?.validate()
        try self.conversationConfig?.validate()
        try self.modelConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.bindingConfig != nil {
            map["BindingConfig"] = self.bindingConfig?.toMap()
        }
        if self.conversationConfig != nil {
            map["ConversationConfig"] = self.conversationConfig?.toMap()
        }
        if self.modelConfig != nil {
            map["ModelConfig"] = self.modelConfig?.toMap()
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["BindingConfig"] as? [String: Any?] {
            var model = UpdateMmAppRequest.BindingConfig()
            model.fromMap(value)
            self.bindingConfig = model
        }
        if let value = dict["ConversationConfig"] as? [String: Any?] {
            var model = UpdateMmAppRequest.ConversationConfig()
            model.fromMap(value)
            self.conversationConfig = model
        }
        if let value = dict["ModelConfig"] as? [String: Any?] {
            var model = UpdateMmAppRequest.ModelConfig()
            model.fromMap(value)
            self.modelConfig = model
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var appName: String?

    public var bindingConfigShrink: String?

    public var conversationConfigShrink: String?

    public var modelConfigShrink: String?

    public var prompt: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.bindingConfigShrink != nil {
            map["BindingConfig"] = self.bindingConfigShrink!
        }
        if self.conversationConfigShrink != nil {
            map["ConversationConfig"] = self.conversationConfigShrink!
        }
        if self.modelConfigShrink != nil {
            map["ModelConfig"] = self.modelConfigShrink!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["BindingConfig"] as? String {
            self.bindingConfigShrink = value
        }
        if let value = dict["ConversationConfig"] as? String {
            self.conversationConfigShrink = value
        }
        if let value = dict["ModelConfig"] as? String {
            self.modelConfigShrink = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppResponseBody : Tea.TeaModel {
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

public class UpdateMmAppResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMmAppResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateMmAppResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMmAppAndBindingRequest : Tea.TeaModel {
    public class BindingConfig : Tea.TeaModel {
        public class Agents : Tea.TeaModel {
            public var agentCode: String?

            public var agentName: String?

            public var agentType: String?

            public var centralConfig: [String: Any]?

            public var description_: String?

            public var intentFewShotConfig: [String: [BindingConfigAgentsIntentFewShotConfigValue]]?

            public var ownConfig: [String: Any]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.agentCode != nil {
                    map["AgentCode"] = self.agentCode!
                }
                if self.agentName != nil {
                    map["AgentName"] = self.agentName!
                }
                if self.agentType != nil {
                    map["AgentType"] = self.agentType!
                }
                if self.centralConfig != nil {
                    map["CentralConfig"] = self.centralConfig!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.intentFewShotConfig != nil {
                    var tmp : [String: Any] = [:]
                    for (k, v) in self.intentFewShotConfig! {
                        var l1 : [Any] = []
                        for k1 in v {
                            l1.append(k1.toMap())
                        }
                        tmp[k] = l1
                    }
                    map["IntentFewShotConfig"] = tmp
                }
                if self.ownConfig != nil {
                    map["OwnConfig"] = self.ownConfig!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AgentCode"] as? String {
                    self.agentCode = value
                }
                if let value = dict["AgentName"] as? String {
                    self.agentName = value
                }
                if let value = dict["AgentType"] as? String {
                    self.agentType = value
                }
                if let value = dict["CentralConfig"] as? [String: Any] {
                    self.centralConfig = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["IntentFewShotConfig"] as? [String: Any?] {
                    var tmp : [String: [BindingConfigAgentsIntentFewShotConfigValue]] = [:]
                    for (k, v) in value {
                        var l1 : [BindingConfigAgentsIntentFewShotConfigValue] = []
                        for v1 in v as! [Any?] {
                            if v1 != nil {
                                var model = BindingConfigAgentsIntentFewShotConfigValue()
                                if v1 != nil {
                                    model.fromMap(v1 as? [String: Any?])
                                }
                                l1.append(model)
                            }
                        }
                        tmp[k] = l1
                    }
                    self.intentFewShotConfig = tmp
                }
                if let value = dict["OwnConfig"] as? [String: Any] {
                    self.ownConfig = value
                }
            }
        }
        public class Commands : Tea.TeaModel {
            public class Tools : Tea.TeaModel {
                public class ToolExamples : Tea.TeaModel {
                    public var parameters: [String: Any]?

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
                        if self.parameters != nil {
                            map["Parameters"] = self.parameters!
                        }
                        if self.query != nil {
                            map["Query"] = self.query!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Parameters"] as? [String: Any] {
                            self.parameters = value
                        }
                        if let value = dict["Query"] as? String {
                            self.query = value
                        }
                    }
                }
                public class ToolParams : Tea.TeaModel {
                    public var paramDesc: String?

                    public var paramExample: String?

                    public var paramName: String?

                    public var paramType: String?

                    public var required_: Bool?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.paramDesc != nil {
                            map["ParamDesc"] = self.paramDesc!
                        }
                        if self.paramExample != nil {
                            map["ParamExample"] = self.paramExample!
                        }
                        if self.paramName != nil {
                            map["ParamName"] = self.paramName!
                        }
                        if self.paramType != nil {
                            map["ParamType"] = self.paramType!
                        }
                        if self.required_ != nil {
                            map["Required"] = self.required_!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["ParamDesc"] as? String {
                            self.paramDesc = value
                        }
                        if let value = dict["ParamExample"] as? String {
                            self.paramExample = value
                        }
                        if let value = dict["ParamName"] as? String {
                            self.paramName = value
                        }
                        if let value = dict["ParamType"] as? String {
                            self.paramType = value
                        }
                        if let value = dict["Required"] as? Bool {
                            self.required_ = value
                        }
                    }
                }
                public var replyMode: String?

                public var toolDescription: String?

                public var toolExamples: [UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools.ToolExamples]?

                public var toolId: String?

                public var toolName: String?

                public var toolParams: [UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools.ToolParams]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.replyMode != nil {
                        map["ReplyMode"] = self.replyMode!
                    }
                    if self.toolDescription != nil {
                        map["ToolDescription"] = self.toolDescription!
                    }
                    if self.toolExamples != nil {
                        var tmp : [Any] = []
                        for k in self.toolExamples! {
                            tmp.append(k.toMap())
                        }
                        map["ToolExamples"] = tmp
                    }
                    if self.toolId != nil {
                        map["ToolId"] = self.toolId!
                    }
                    if self.toolName != nil {
                        map["ToolName"] = self.toolName!
                    }
                    if self.toolParams != nil {
                        var tmp : [Any] = []
                        for k in self.toolParams! {
                            tmp.append(k.toMap())
                        }
                        map["ToolParams"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ReplyMode"] as? String {
                        self.replyMode = value
                    }
                    if let value = dict["ToolDescription"] as? String {
                        self.toolDescription = value
                    }
                    if let value = dict["ToolExamples"] as? [Any?] {
                        var tmp : [UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools.ToolExamples] = []
                        for v in value {
                            if v != nil {
                                var model = UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools.ToolExamples()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.toolExamples = tmp
                    }
                    if let value = dict["ToolId"] as? String {
                        self.toolId = value
                    }
                    if let value = dict["ToolName"] as? String {
                        self.toolName = value
                    }
                    if let value = dict["ToolParams"] as? [Any?] {
                        var tmp : [UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools.ToolParams] = []
                        for v in value {
                            if v != nil {
                                var model = UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools.ToolParams()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.toolParams = tmp
                    }
                }
            }
            public var domainCode: String?

            public var domainName: String?

            public var tools: [UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools]?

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
                if self.domainCode != nil {
                    map["DomainCode"] = self.domainCode!
                }
                if self.domainName != nil {
                    map["DomainName"] = self.domainName!
                }
                if self.tools != nil {
                    var tmp : [Any] = []
                    for k in self.tools! {
                        tmp.append(k.toMap())
                    }
                    map["Tools"] = tmp
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DomainCode"] as? String {
                    self.domainCode = value
                }
                if let value = dict["DomainName"] as? String {
                    self.domainName = value
                }
                if let value = dict["Tools"] as? [Any?] {
                    var tmp : [UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools] = []
                    for v in value {
                        if v != nil {
                            var model = UpdateMmAppAndBindingRequest.BindingConfig.Commands.Tools()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.tools = tmp
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public class Mcps : Tea.TeaModel {
            public var code: String?

            public var toolList: [String]?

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
                if self.code != nil {
                    map["Code"] = self.code!
                }
                if self.toolList != nil {
                    map["ToolList"] = self.toolList!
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
                if let value = dict["ToolList"] as? [String] {
                    self.toolList = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public class Plugins : Tea.TeaModel {
            public var pluginCode: String?

            public var pluginName: String?

            public var pluginType: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.pluginCode != nil {
                    map["PluginCode"] = self.pluginCode!
                }
                if self.pluginName != nil {
                    map["PluginName"] = self.pluginName!
                }
                if self.pluginType != nil {
                    map["PluginType"] = self.pluginType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["PluginCode"] as? String {
                    self.pluginCode = value
                }
                if let value = dict["PluginName"] as? String {
                    self.pluginName = value
                }
                if let value = dict["PluginType"] as? String {
                    self.pluginType = value
                }
            }
        }
        public class RagConfig : Tea.TeaModel {
            public var enableSearch: Bool?

            public var knowledgeBaseCodeList: [String]?

            public var promptStrategy: String?

            public var rankWeights: [String: Double]?

            public var retrieveMaxLength: Int32?

            public var topK: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.enableSearch != nil {
                    map["EnableSearch"] = self.enableSearch!
                }
                if self.knowledgeBaseCodeList != nil {
                    map["KnowledgeBaseCodeList"] = self.knowledgeBaseCodeList!
                }
                if self.promptStrategy != nil {
                    map["PromptStrategy"] = self.promptStrategy!
                }
                if self.rankWeights != nil {
                    map["RankWeights"] = self.rankWeights!
                }
                if self.retrieveMaxLength != nil {
                    map["RetrieveMaxLength"] = self.retrieveMaxLength!
                }
                if self.topK != nil {
                    map["TopK"] = self.topK!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["EnableSearch"] as? Bool {
                    self.enableSearch = value
                }
                if let value = dict["KnowledgeBaseCodeList"] as? [String] {
                    self.knowledgeBaseCodeList = value
                }
                if let value = dict["PromptStrategy"] as? String {
                    self.promptStrategy = value
                }
                if let value = dict["RankWeights"] as? [String: Double] {
                    self.rankWeights = value
                }
                if let value = dict["RetrieveMaxLength"] as? Int32 {
                    self.retrieveMaxLength = value
                }
                if let value = dict["TopK"] as? Int32 {
                    self.topK = value
                }
            }
        }
        public var agents: [UpdateMmAppAndBindingRequest.BindingConfig.Agents]?

        public var commands: [UpdateMmAppAndBindingRequest.BindingConfig.Commands]?

        public var mcps: [UpdateMmAppAndBindingRequest.BindingConfig.Mcps]?

        public var plugins: [UpdateMmAppAndBindingRequest.BindingConfig.Plugins]?

        public var ragConfig: UpdateMmAppAndBindingRequest.BindingConfig.RagConfig?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.ragConfig?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.agents != nil {
                var tmp : [Any] = []
                for k in self.agents! {
                    tmp.append(k.toMap())
                }
                map["Agents"] = tmp
            }
            if self.commands != nil {
                var tmp : [Any] = []
                for k in self.commands! {
                    tmp.append(k.toMap())
                }
                map["Commands"] = tmp
            }
            if self.mcps != nil {
                var tmp : [Any] = []
                for k in self.mcps! {
                    tmp.append(k.toMap())
                }
                map["Mcps"] = tmp
            }
            if self.plugins != nil {
                var tmp : [Any] = []
                for k in self.plugins! {
                    tmp.append(k.toMap())
                }
                map["Plugins"] = tmp
            }
            if self.ragConfig != nil {
                map["RagConfig"] = self.ragConfig?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Agents"] as? [Any?] {
                var tmp : [UpdateMmAppAndBindingRequest.BindingConfig.Agents] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMmAppAndBindingRequest.BindingConfig.Agents()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.agents = tmp
            }
            if let value = dict["Commands"] as? [Any?] {
                var tmp : [UpdateMmAppAndBindingRequest.BindingConfig.Commands] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMmAppAndBindingRequest.BindingConfig.Commands()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.commands = tmp
            }
            if let value = dict["Mcps"] as? [Any?] {
                var tmp : [UpdateMmAppAndBindingRequest.BindingConfig.Mcps] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMmAppAndBindingRequest.BindingConfig.Mcps()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.mcps = tmp
            }
            if let value = dict["Plugins"] as? [Any?] {
                var tmp : [UpdateMmAppAndBindingRequest.BindingConfig.Plugins] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMmAppAndBindingRequest.BindingConfig.Plugins()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.plugins = tmp
            }
            if let value = dict["RagConfig"] as? [String: Any?] {
                var model = UpdateMmAppAndBindingRequest.BindingConfig.RagConfig()
                model.fromMap(value)
                self.ragConfig = model
            }
        }
    }
    public class ConversationConfig : Tea.TeaModel {
        public var asrModel: String?

        public var openAsr: Bool?

        public var openTts: Bool?

        public var stopOrRejectFlag: Bool?

        public var ttsModel: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.asrModel != nil {
                map["AsrModel"] = self.asrModel!
            }
            if self.openAsr != nil {
                map["OpenAsr"] = self.openAsr!
            }
            if self.openTts != nil {
                map["OpenTts"] = self.openTts!
            }
            if self.stopOrRejectFlag != nil {
                map["StopOrRejectFlag"] = self.stopOrRejectFlag!
            }
            if self.ttsModel != nil {
                map["TtsModel"] = self.ttsModel!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AsrModel"] as? String {
                self.asrModel = value
            }
            if let value = dict["OpenAsr"] as? Bool {
                self.openAsr = value
            }
            if let value = dict["OpenTts"] as? Bool {
                self.openTts = value
            }
            if let value = dict["StopOrRejectFlag"] as? Bool {
                self.stopOrRejectFlag = value
            }
            if let value = dict["TtsModel"] as? String {
                self.ttsModel = value
            }
        }
    }
    public class MemoryConfig : Tea.TeaModel {
        public class Attributes : Tea.TeaModel {
            public var desc: String?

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
                    map["Desc"] = self.desc!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Desc"] as? String {
                    self.desc = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
            }
        }
        public var attributes: [UpdateMmAppAndBindingRequest.MemoryConfig.Attributes]?

        public var desc: String?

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
            if self.attributes != nil {
                var tmp : [Any] = []
                for k in self.attributes! {
                    tmp.append(k.toMap())
                }
                map["Attributes"] = tmp
            }
            if self.desc != nil {
                map["Desc"] = self.desc!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Attributes"] as? [Any?] {
                var tmp : [UpdateMmAppAndBindingRequest.MemoryConfig.Attributes] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMmAppAndBindingRequest.MemoryConfig.Attributes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.attributes = tmp
            }
            if let value = dict["Desc"] as? String {
                self.desc = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
        }
    }
    public class ModelConfig : Tea.TeaModel {
        public class UserPromptParams : Tea.TeaModel {
            public var defaultValue: String?

            public var description_: String?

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
                    map["DefaultValue"] = self.defaultValue!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DefaultValue"] as? String {
                    self.defaultValue = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public class UserQueryParams : Tea.TeaModel {
            public var defaultValue: String?

            public var description_: String?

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
                    map["DefaultValue"] = self.defaultValue!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DefaultValue"] as? String {
                    self.defaultValue = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var enableIntentRecognize: Bool?

        public var enableTransition: Bool?

        public var historyLimit: Int32?

        public var intentOnlySwitch: Bool?

        public var modelType: String?

        public var openMemory: Bool?

        public var openWebSearch: Bool?

        public var searchModel: String?

        public var searchStrategy: String?

        public var textModal: String?

        public var userPromptParams: [UpdateMmAppAndBindingRequest.ModelConfig.UserPromptParams]?

        public var userQueryParams: [UpdateMmAppAndBindingRequest.ModelConfig.UserQueryParams]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.enableIntentRecognize != nil {
                map["EnableIntentRecognize"] = self.enableIntentRecognize!
            }
            if self.enableTransition != nil {
                map["EnableTransition"] = self.enableTransition!
            }
            if self.historyLimit != nil {
                map["HistoryLimit"] = self.historyLimit!
            }
            if self.intentOnlySwitch != nil {
                map["IntentOnlySwitch"] = self.intentOnlySwitch!
            }
            if self.modelType != nil {
                map["ModelType"] = self.modelType!
            }
            if self.openMemory != nil {
                map["OpenMemory"] = self.openMemory!
            }
            if self.openWebSearch != nil {
                map["OpenWebSearch"] = self.openWebSearch!
            }
            if self.searchModel != nil {
                map["SearchModel"] = self.searchModel!
            }
            if self.searchStrategy != nil {
                map["SearchStrategy"] = self.searchStrategy!
            }
            if self.textModal != nil {
                map["TextModal"] = self.textModal!
            }
            if self.userPromptParams != nil {
                var tmp : [Any] = []
                for k in self.userPromptParams! {
                    tmp.append(k.toMap())
                }
                map["UserPromptParams"] = tmp
            }
            if self.userQueryParams != nil {
                var tmp : [Any] = []
                for k in self.userQueryParams! {
                    tmp.append(k.toMap())
                }
                map["userQueryParams"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["EnableIntentRecognize"] as? Bool {
                self.enableIntentRecognize = value
            }
            if let value = dict["EnableTransition"] as? Bool {
                self.enableTransition = value
            }
            if let value = dict["HistoryLimit"] as? Int32 {
                self.historyLimit = value
            }
            if let value = dict["IntentOnlySwitch"] as? Bool {
                self.intentOnlySwitch = value
            }
            if let value = dict["ModelType"] as? String {
                self.modelType = value
            }
            if let value = dict["OpenMemory"] as? Bool {
                self.openMemory = value
            }
            if let value = dict["OpenWebSearch"] as? Bool {
                self.openWebSearch = value
            }
            if let value = dict["SearchModel"] as? String {
                self.searchModel = value
            }
            if let value = dict["SearchStrategy"] as? String {
                self.searchStrategy = value
            }
            if let value = dict["TextModal"] as? String {
                self.textModal = value
            }
            if let value = dict["UserPromptParams"] as? [Any?] {
                var tmp : [UpdateMmAppAndBindingRequest.ModelConfig.UserPromptParams] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMmAppAndBindingRequest.ModelConfig.UserPromptParams()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.userPromptParams = tmp
            }
            if let value = dict["userQueryParams"] as? [Any?] {
                var tmp : [UpdateMmAppAndBindingRequest.ModelConfig.UserQueryParams] = []
                for v in value {
                    if v != nil {
                        var model = UpdateMmAppAndBindingRequest.ModelConfig.UserQueryParams()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.userQueryParams = tmp
            }
        }
    }
    public var appId: String?

    public var appName: String?

    public var bindingConfig: UpdateMmAppAndBindingRequest.BindingConfig?

    public var conversationConfig: UpdateMmAppAndBindingRequest.ConversationConfig?

    public var memoryConfig: UpdateMmAppAndBindingRequest.MemoryConfig?

    public var modelConfig: UpdateMmAppAndBindingRequest.ModelConfig?

    public var prompt: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.bindingConfig?.validate()
        try self.conversationConfig?.validate()
        try self.memoryConfig?.validate()
        try self.modelConfig?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.bindingConfig != nil {
            map["BindingConfig"] = self.bindingConfig?.toMap()
        }
        if self.conversationConfig != nil {
            map["ConversationConfig"] = self.conversationConfig?.toMap()
        }
        if self.memoryConfig != nil {
            map["MemoryConfig"] = self.memoryConfig?.toMap()
        }
        if self.modelConfig != nil {
            map["ModelConfig"] = self.modelConfig?.toMap()
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["BindingConfig"] as? [String: Any?] {
            var model = UpdateMmAppAndBindingRequest.BindingConfig()
            model.fromMap(value)
            self.bindingConfig = model
        }
        if let value = dict["ConversationConfig"] as? [String: Any?] {
            var model = UpdateMmAppAndBindingRequest.ConversationConfig()
            model.fromMap(value)
            self.conversationConfig = model
        }
        if let value = dict["MemoryConfig"] as? [String: Any?] {
            var model = UpdateMmAppAndBindingRequest.MemoryConfig()
            model.fromMap(value)
            self.memoryConfig = model
        }
        if let value = dict["ModelConfig"] as? [String: Any?] {
            var model = UpdateMmAppAndBindingRequest.ModelConfig()
            model.fromMap(value)
            self.modelConfig = model
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppAndBindingShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var appName: String?

    public var bindingConfigShrink: String?

    public var conversationConfigShrink: String?

    public var memoryConfigShrink: String?

    public var modelConfigShrink: String?

    public var prompt: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.appName != nil {
            map["AppName"] = self.appName!
        }
        if self.bindingConfigShrink != nil {
            map["BindingConfig"] = self.bindingConfigShrink!
        }
        if self.conversationConfigShrink != nil {
            map["ConversationConfig"] = self.conversationConfigShrink!
        }
        if self.memoryConfigShrink != nil {
            map["MemoryConfig"] = self.memoryConfigShrink!
        }
        if self.modelConfigShrink != nil {
            map["ModelConfig"] = self.modelConfigShrink!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AppName"] as? String {
            self.appName = value
        }
        if let value = dict["BindingConfig"] as? String {
            self.bindingConfigShrink = value
        }
        if let value = dict["ConversationConfig"] as? String {
            self.conversationConfigShrink = value
        }
        if let value = dict["MemoryConfig"] as? String {
            self.memoryConfigShrink = value
        }
        if let value = dict["ModelConfig"] as? String {
            self.modelConfigShrink = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppAndBindingResponseBody : Tea.TeaModel {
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

public class UpdateMmAppAndBindingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMmAppAndBindingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateMmAppAndBindingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMmAppMemoryRequest : Tea.TeaModel {
    public var appId: String?

    public var status: Bool?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Status"] as? Bool {
            self.status = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppMemoryResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
            if self.success != nil {
                map["Success"] = self.success!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
        }
    }
    public var code: String?

    public var data: UpdateMmAppMemoryResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateMmAppMemoryResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class UpdateMmAppMemoryResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMmAppMemoryResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateMmAppMemoryResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMmAppRagRequest : Tea.TeaModel {
    public var appId: String?

    public var status: Bool?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Status"] as? Bool {
            self.status = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppRagResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
            if self.success != nil {
                map["Success"] = self.success!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
        }
    }
    public var code: String?

    public var data: UpdateMmAppRagResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateMmAppRagResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class UpdateMmAppRagResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMmAppRagResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateMmAppRagResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMmAppRagConfigRequest : Tea.TeaModel {
    public var appId: String?

    public var promptStrategy: String?

    public var retrieveMaxLength: Int32?

    public var topK: Int32?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.promptStrategy != nil {
            map["PromptStrategy"] = self.promptStrategy!
        }
        if self.retrieveMaxLength != nil {
            map["RetrieveMaxLength"] = self.retrieveMaxLength!
        }
        if self.topK != nil {
            map["TopK"] = self.topK!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["PromptStrategy"] as? String {
            self.promptStrategy = value
        }
        if let value = dict["RetrieveMaxLength"] as? Int32 {
            self.retrieveMaxLength = value
        }
        if let value = dict["TopK"] as? Int32 {
            self.topK = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppRagConfigResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
            if self.success != nil {
                map["Success"] = self.success!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
        }
    }
    public var code: String?

    public var data: UpdateMmAppRagConfigResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateMmAppRagConfigResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class UpdateMmAppRagConfigResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMmAppRagConfigResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateMmAppRagConfigResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMmAppRagWeightRequest : Tea.TeaModel {
    public var appId: String?

    public var rankWeights: [String: Double]?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.rankWeights != nil {
            map["RankWeights"] = self.rankWeights!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["RankWeights"] as? [String: Double] {
            self.rankWeights = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppRagWeightShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var rankWeightsShrink: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.rankWeightsShrink != nil {
            map["RankWeights"] = self.rankWeightsShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["RankWeights"] as? String {
            self.rankWeightsShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppRagWeightResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
            if self.success != nil {
                map["Success"] = self.success!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
        }
    }
    public var code: String?

    public var data: UpdateMmAppRagWeightResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateMmAppRagWeightResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class UpdateMmAppRagWeightResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMmAppRagWeightResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateMmAppRagWeightResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateMmAppTransitionRequest : Tea.TeaModel {
    public var appId: String?

    public var status: Bool?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["Status"] as? Bool {
            self.status = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateMmAppTransitionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
            if self.success != nil {
                map["Success"] = self.success!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
        }
    }
    public var code: String?

    public var data: UpdateMmAppTransitionResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateMmAppTransitionResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class UpdateMmAppTransitionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateMmAppTransitionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateMmAppTransitionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateProfileRequest : Tea.TeaModel {
    public class AttributesOperations : Tea.TeaModel {
        public var attributeId: String?

        public var defaultValue: String?

        public var description_: String?

        public var name: String?

        public var op: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.attributeId != nil {
                map["AttributeId"] = self.attributeId!
            }
            if self.defaultValue != nil {
                map["DefaultValue"] = self.defaultValue!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.op != nil {
                map["Op"] = self.op!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AttributeId"] as? String {
                self.attributeId = value
            }
            if let value = dict["DefaultValue"] as? String {
                self.defaultValue = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Op"] as? String {
                self.op = value
            }
        }
    }
    public var appId: String?

    public var attributesOperations: [UpdateProfileRequest.AttributesOperations]?

    public var description_: String?

    public var name: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.attributesOperations != nil {
            var tmp : [Any] = []
            for k in self.attributesOperations! {
                tmp.append(k.toMap())
            }
            map["AttributesOperations"] = tmp
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AttributesOperations"] as? [Any?] {
            var tmp : [UpdateProfileRequest.AttributesOperations] = []
            for v in value {
                if v != nil {
                    var model = UpdateProfileRequest.AttributesOperations()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.attributesOperations = tmp
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateProfileShrinkRequest : Tea.TeaModel {
    public var appId: String?

    public var attributesOperationsShrink: String?

    public var description_: String?

    public var name: String?

    public var userDefinedId: String?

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
        if self.appId != nil {
            map["AppId"] = self.appId!
        }
        if self.attributesOperationsShrink != nil {
            map["AttributesOperations"] = self.attributesOperationsShrink!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.userDefinedId != nil {
            map["UserDefinedId"] = self.userDefinedId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AppId"] as? String {
            self.appId = value
        }
        if let value = dict["AttributesOperations"] as? String {
            self.attributesOperationsShrink = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["UserDefinedId"] as? String {
            self.userDefinedId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateProfileResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var description_: String?

        public var name: String?

        public var schemaId: String?

        public override init() {
            super.init()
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
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.schemaId != nil {
                map["SchemaId"] = self.schemaId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["SchemaId"] as? String {
                self.schemaId = value
            }
        }
    }
    public var code: String?

    public var data: UpdateProfileResponseBody.Data?

    public var httpStatusCode: Int32?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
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
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateProfileResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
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

public class UpdateProfileResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateProfileResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateProfileResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
