import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class ActivateQwenCreateApiRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ActivateQwenCreateApiResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var failMessage: String?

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
            if self.failMessage != nil {
                map["failMessage"] = self.failMessage!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["failMessage"] as? String {
                self.failMessage = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
        }
    }
    public var code: String?

    public var data: ActivateQwenCreateApiResponseBody.Data?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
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
        if let value = dict["data"] as? [String: Any?] {
            var model = ActivateQwenCreateApiResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class ActivateQwenCreateApiResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ActivateQwenCreateApiResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ActivateQwenCreateApiResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateVideoTaskRequest : Tea.TeaModel {
    public class Input : Tea.TeaModel {
        public class Media : Tea.TeaModel {
            public var type: String?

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
                if self.type != nil {
                    map["type"] = self.type!
                }
                if self.url != nil {
                    map["url"] = self.url!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["type"] as? String {
                    self.type = value
                }
                if let value = dict["url"] as? String {
                    self.url = value
                }
            }
        }
        public var media: [CreateVideoTaskRequest.Input.Media]?

        public var prompt: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.media != nil {
                var tmp : [Any] = []
                for k in self.media! {
                    tmp.append(k.toMap())
                }
                map["media"] = tmp
            }
            if self.prompt != nil {
                map["prompt"] = self.prompt!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["media"] as? [Any?] {
                var tmp : [CreateVideoTaskRequest.Input.Media] = []
                for v in value {
                    if v != nil {
                        var model = CreateVideoTaskRequest.Input.Media()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.media = tmp
            }
            if let value = dict["prompt"] as? String {
                self.prompt = value
            }
        }
    }
    public class Parameters : Tea.TeaModel {
        public var aiWatermark: Bool?

        public var audio: Bool?

        public var brandWatermark: Bool?

        public var duration: Int32?

        public var outputFormat: String?

        public var ratio: String?

        public var referenceTaskType: String?

        public var resolution: String?

        public var returnLastFrame: Bool?

        public var seed: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aiWatermark != nil {
                map["aiWatermark"] = self.aiWatermark!
            }
            if self.audio != nil {
                map["audio"] = self.audio!
            }
            if self.brandWatermark != nil {
                map["brandWatermark"] = self.brandWatermark!
            }
            if self.duration != nil {
                map["duration"] = self.duration!
            }
            if self.outputFormat != nil {
                map["outputFormat"] = self.outputFormat!
            }
            if self.ratio != nil {
                map["ratio"] = self.ratio!
            }
            if self.referenceTaskType != nil {
                map["referenceTaskType"] = self.referenceTaskType!
            }
            if self.resolution != nil {
                map["resolution"] = self.resolution!
            }
            if self.returnLastFrame != nil {
                map["returnLastFrame"] = self.returnLastFrame!
            }
            if self.seed != nil {
                map["seed"] = self.seed!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["aiWatermark"] as? Bool {
                self.aiWatermark = value
            }
            if let value = dict["audio"] as? Bool {
                self.audio = value
            }
            if let value = dict["brandWatermark"] as? Bool {
                self.brandWatermark = value
            }
            if let value = dict["duration"] as? Int32 {
                self.duration = value
            }
            if let value = dict["outputFormat"] as? String {
                self.outputFormat = value
            }
            if let value = dict["ratio"] as? String {
                self.ratio = value
            }
            if let value = dict["referenceTaskType"] as? String {
                self.referenceTaskType = value
            }
            if let value = dict["resolution"] as? String {
                self.resolution = value
            }
            if let value = dict["returnLastFrame"] as? Bool {
                self.returnLastFrame = value
            }
            if let value = dict["seed"] as? Int32 {
                self.seed = value
            }
        }
    }
    public var input: CreateVideoTaskRequest.Input?

    public var model: String?

    public var parameters: CreateVideoTaskRequest.Parameters?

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
        if self.input != nil {
            map["input"] = self.input?.toMap()
        }
        if self.model != nil {
            map["model"] = self.model!
        }
        if self.parameters != nil {
            map["parameters"] = self.parameters?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["input"] as? [String: Any?] {
            var model = CreateVideoTaskRequest.Input()
            model.fromMap(value)
            self.input = model
        }
        if let value = dict["model"] as? String {
            self.model = value
        }
        if let value = dict["parameters"] as? [String: Any?] {
            var model = CreateVideoTaskRequest.Parameters()
            model.fromMap(value)
            self.parameters = model
        }
    }
}

public class CreateVideoTaskResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var code: String?

        public var endTime: String?

        public var message: String?

        public var submitTime: String?

        public var taskId: String?

        public var taskStatus: String?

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
                map["code"] = self.code!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.message != nil {
                map["message"] = self.message!
            }
            if self.submitTime != nil {
                map["submitTime"] = self.submitTime!
            }
            if self.taskId != nil {
                map["taskId"] = self.taskId!
            }
            if self.taskStatus != nil {
                map["taskStatus"] = self.taskStatus!
            }
            if self.taskType != nil {
                map["taskType"] = self.taskType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["code"] as? String {
                self.code = value
            }
            if let value = dict["endTime"] as? String {
                self.endTime = value
            }
            if let value = dict["message"] as? String {
                self.message = value
            }
            if let value = dict["submitTime"] as? String {
                self.submitTime = value
            }
            if let value = dict["taskId"] as? String {
                self.taskId = value
            }
            if let value = dict["taskStatus"] as? String {
                self.taskStatus = value
            }
            if let value = dict["taskType"] as? String {
                self.taskType = value
            }
        }
    }
    public var code: String?

    public var data: CreateVideoTaskResponseBody.Data?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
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
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateVideoTaskResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateVideoTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateVideoTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateVideoTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateViralReplicaTaskRequest : Tea.TeaModel {
    public class Input : Tea.TeaModel {
        public class LogoImage : Tea.TeaModel {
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
        public class OtherImage : Tea.TeaModel {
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
        public class ProductImages : Tea.TeaModel {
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
        public class RoleMaterials : Tea.TeaModel {
            public var type: String?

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
                if self.type != nil {
                    map["type"] = self.type!
                }
                if self.url != nil {
                    map["url"] = self.url!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["type"] as? String {
                    self.type = value
                }
                if let value = dict["url"] as? String {
                    self.url = value
                }
            }
        }
        public var logoImage: CreateViralReplicaTaskRequest.Input.LogoImage?

        public var otherImage: CreateViralReplicaTaskRequest.Input.OtherImage?

        public var productImages: [CreateViralReplicaTaskRequest.Input.ProductImages]?

        public var prompt: String?

        public var roleMaterials: [CreateViralReplicaTaskRequest.Input.RoleMaterials]?

        public var videoUrl: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.logoImage?.validate()
            try self.otherImage?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.logoImage != nil {
                map["logoImage"] = self.logoImage?.toMap()
            }
            if self.otherImage != nil {
                map["otherImage"] = self.otherImage?.toMap()
            }
            if self.productImages != nil {
                var tmp : [Any] = []
                for k in self.productImages! {
                    tmp.append(k.toMap())
                }
                map["productImages"] = tmp
            }
            if self.prompt != nil {
                map["prompt"] = self.prompt!
            }
            if self.roleMaterials != nil {
                var tmp : [Any] = []
                for k in self.roleMaterials! {
                    tmp.append(k.toMap())
                }
                map["roleMaterials"] = tmp
            }
            if self.videoUrl != nil {
                map["videoUrl"] = self.videoUrl!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["logoImage"] as? [String: Any?] {
                var model = CreateViralReplicaTaskRequest.Input.LogoImage()
                model.fromMap(value)
                self.logoImage = model
            }
            if let value = dict["otherImage"] as? [String: Any?] {
                var model = CreateViralReplicaTaskRequest.Input.OtherImage()
                model.fromMap(value)
                self.otherImage = model
            }
            if let value = dict["productImages"] as? [Any?] {
                var tmp : [CreateViralReplicaTaskRequest.Input.ProductImages] = []
                for v in value {
                    if v != nil {
                        var model = CreateViralReplicaTaskRequest.Input.ProductImages()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.productImages = tmp
            }
            if let value = dict["prompt"] as? String {
                self.prompt = value
            }
            if let value = dict["roleMaterials"] as? [Any?] {
                var tmp : [CreateViralReplicaTaskRequest.Input.RoleMaterials] = []
                for v in value {
                    if v != nil {
                        var model = CreateViralReplicaTaskRequest.Input.RoleMaterials()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.roleMaterials = tmp
            }
            if let value = dict["videoUrl"] as? String {
                self.videoUrl = value
            }
        }
    }
    public class Parameters : Tea.TeaModel {
        public var aiWatermark: Bool?

        public var brandWatermark: Bool?

        public var duration: Int32?

        public var language: String?

        public var resolution: String?

        public var size: String?

        public var subtitle: Bool?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aiWatermark != nil {
                map["aiWatermark"] = self.aiWatermark!
            }
            if self.brandWatermark != nil {
                map["brandWatermark"] = self.brandWatermark!
            }
            if self.duration != nil {
                map["duration"] = self.duration!
            }
            if self.language != nil {
                map["language"] = self.language!
            }
            if self.resolution != nil {
                map["resolution"] = self.resolution!
            }
            if self.size != nil {
                map["size"] = self.size!
            }
            if self.subtitle != nil {
                map["subtitle"] = self.subtitle!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["aiWatermark"] as? Bool {
                self.aiWatermark = value
            }
            if let value = dict["brandWatermark"] as? Bool {
                self.brandWatermark = value
            }
            if let value = dict["duration"] as? Int32 {
                self.duration = value
            }
            if let value = dict["language"] as? String {
                self.language = value
            }
            if let value = dict["resolution"] as? String {
                self.resolution = value
            }
            if let value = dict["size"] as? String {
                self.size = value
            }
            if let value = dict["subtitle"] as? Bool {
                self.subtitle = value
            }
        }
    }
    public var input: CreateViralReplicaTaskRequest.Input?

    public var parameters: CreateViralReplicaTaskRequest.Parameters?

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
        if self.input != nil {
            map["input"] = self.input?.toMap()
        }
        if self.parameters != nil {
            map["parameters"] = self.parameters?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["input"] as? [String: Any?] {
            var model = CreateViralReplicaTaskRequest.Input()
            model.fromMap(value)
            self.input = model
        }
        if let value = dict["parameters"] as? [String: Any?] {
            var model = CreateViralReplicaTaskRequest.Parameters()
            model.fromMap(value)
            self.parameters = model
        }
    }
}

public class CreateViralReplicaTaskResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var code: String?

        public var endTime: String?

        public var message: String?

        public var submitTime: String?

        public var taskId: String?

        public var taskStatus: String?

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
                map["code"] = self.code!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.message != nil {
                map["message"] = self.message!
            }
            if self.submitTime != nil {
                map["submitTime"] = self.submitTime!
            }
            if self.taskId != nil {
                map["taskId"] = self.taskId!
            }
            if self.taskStatus != nil {
                map["taskStatus"] = self.taskStatus!
            }
            if self.taskType != nil {
                map["taskType"] = self.taskType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["code"] as? String {
                self.code = value
            }
            if let value = dict["endTime"] as? String {
                self.endTime = value
            }
            if let value = dict["message"] as? String {
                self.message = value
            }
            if let value = dict["submitTime"] as? String {
                self.submitTime = value
            }
            if let value = dict["taskId"] as? String {
                self.taskId = value
            }
            if let value = dict["taskStatus"] as? String {
                self.taskStatus = value
            }
            if let value = dict["taskType"] as? String {
                self.taskType = value
            }
        }
    }
    public var code: String?

    public var data: CreateViralReplicaTaskResponseBody.Data?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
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
        if let value = dict["data"] as? [String: Any?] {
            var model = CreateViralReplicaTaskResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateViralReplicaTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateViralReplicaTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateViralReplicaTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetGenerationTaskRequest : Tea.TeaModel {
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
            map["taskId"] = self.taskId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["taskId"] as? String {
            self.taskId = value
        }
    }
}

public class GetGenerationTaskResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Results : Tea.TeaModel {
            public var lastFrameUrl: String?

            public var outputFormat: String?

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
                if self.lastFrameUrl != nil {
                    map["lastFrameUrl"] = self.lastFrameUrl!
                }
                if self.outputFormat != nil {
                    map["outputFormat"] = self.outputFormat!
                }
                if self.url != nil {
                    map["url"] = self.url!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["lastFrameUrl"] as? String {
                    self.lastFrameUrl = value
                }
                if let value = dict["outputFormat"] as? String {
                    self.outputFormat = value
                }
                if let value = dict["url"] as? String {
                    self.url = value
                }
            }
        }
        public class Usage : Tea.TeaModel {
            public var duration: Double?

            public var inputVideoDuration: Double?

            public var outputVideoDuration: Double?

            public var ratio: String?

            public var sr: Int32?

            public var videoCount: Int32?

            public override init() {
                super.init()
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
                    map["duration"] = self.duration!
                }
                if self.inputVideoDuration != nil {
                    map["inputVideoDuration"] = self.inputVideoDuration!
                }
                if self.outputVideoDuration != nil {
                    map["outputVideoDuration"] = self.outputVideoDuration!
                }
                if self.ratio != nil {
                    map["ratio"] = self.ratio!
                }
                if self.sr != nil {
                    map["sr"] = self.sr!
                }
                if self.videoCount != nil {
                    map["videoCount"] = self.videoCount!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["duration"] as? Double {
                    self.duration = value
                }
                if let value = dict["inputVideoDuration"] as? Double {
                    self.inputVideoDuration = value
                }
                if let value = dict["outputVideoDuration"] as? Double {
                    self.outputVideoDuration = value
                }
                if let value = dict["ratio"] as? String {
                    self.ratio = value
                }
                if let value = dict["sr"] as? Int32 {
                    self.sr = value
                }
                if let value = dict["videoCount"] as? Int32 {
                    self.videoCount = value
                }
            }
        }
        public var code: String?

        public var endTime: String?

        public var message: String?

        public var results: [GetGenerationTaskResponseBody.Data.Results]?

        public var submitTime: String?

        public var taskId: String?

        public var taskStatus: String?

        public var taskType: String?

        public var usage: GetGenerationTaskResponseBody.Data.Usage?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.usage?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.code != nil {
                map["code"] = self.code!
            }
            if self.endTime != nil {
                map["endTime"] = self.endTime!
            }
            if self.message != nil {
                map["message"] = self.message!
            }
            if self.results != nil {
                var tmp : [Any] = []
                for k in self.results! {
                    tmp.append(k.toMap())
                }
                map["results"] = tmp
            }
            if self.submitTime != nil {
                map["submitTime"] = self.submitTime!
            }
            if self.taskId != nil {
                map["taskId"] = self.taskId!
            }
            if self.taskStatus != nil {
                map["taskStatus"] = self.taskStatus!
            }
            if self.taskType != nil {
                map["taskType"] = self.taskType!
            }
            if self.usage != nil {
                map["usage"] = self.usage?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["code"] as? String {
                self.code = value
            }
            if let value = dict["endTime"] as? String {
                self.endTime = value
            }
            if let value = dict["message"] as? String {
                self.message = value
            }
            if let value = dict["results"] as? [Any?] {
                var tmp : [GetGenerationTaskResponseBody.Data.Results] = []
                for v in value {
                    if v != nil {
                        var model = GetGenerationTaskResponseBody.Data.Results()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.results = tmp
            }
            if let value = dict["submitTime"] as? String {
                self.submitTime = value
            }
            if let value = dict["taskId"] as? String {
                self.taskId = value
            }
            if let value = dict["taskStatus"] as? String {
                self.taskStatus = value
            }
            if let value = dict["taskType"] as? String {
                self.taskType = value
            }
            if let value = dict["usage"] as? [String: Any?] {
                var model = GetGenerationTaskResponseBody.Data.Usage()
                model.fromMap(value)
                self.usage = model
            }
        }
    }
    public var code: String?

    public var data: GetGenerationTaskResponseBody.Data?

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
        try self.data?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.data != nil {
            map["data"] = self.data?.toMap()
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
        if let value = dict["data"] as? [String: Any?] {
            var model = GetGenerationTaskResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["message"] as? String {
            self.message = value
        }
        if let value = dict["requestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetGenerationTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetGenerationTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetGenerationTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
